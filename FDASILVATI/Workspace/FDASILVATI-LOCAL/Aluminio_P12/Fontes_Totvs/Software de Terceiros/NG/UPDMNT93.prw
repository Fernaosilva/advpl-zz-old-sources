#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 2
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT89

Programa(s)	: UPDMNT93 – Criação do campo TRX_ITEMCT.
Tabela(s)	: TRX - Tabela De Cadastro de Multas.
Definição	: Criar o campo Item Contabil na rotian de cadasto de Multa.

@author Tainã Alberto Cardoso
@since	22/05/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT93()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar	:= {|| UPDMNT93INI()}
	Local bFinish	:= {|| () }
	Local bVerEmp	:= {|| NGUPDGFR()}
	
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish, bVerEmp  )	

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT93INI
Função que carrega as variáveis para alteração do dicionario.

@author Tainã Alberto Cardoso
@since  22/05/2014
@uso	SIGAMNT
//---------------------------------------------------------------------
*/
Static Function UPDMNT93INI()

	aHelp := {}
	aSX2  := {}
	aSX3  := {}
	
	
	//------------------------
	// PREPARANDO SX2 - Tabela
	//------------------------
	aAdd( aSX2, { "TRX" } )
	
	//------------------------
	// PREPARANDO SX3 - CAMPOS
	//------------------------
	aAdd(aSX3,{"TRX",Nil,"TRX_ITEMCT","C",TAMSX3("T9_ITEMCTA")[1],TAMSX3("T9_ITEMCTA")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0440,STR0440,STR0440,; //"Item Conta"
				STR0441,STR0441,STR0441,;//"Item da Conta Contabil"
				"@!",;//Picture
				"(Vazio().Or.Ctb105Item()) .And. A103VldCC()",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"CTD",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","lTemIte","","005","2",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TRX_ITEMCT",STR0442,Nil,Nil}) //"Indica qual será o Item Contábil que será utilizado para valorizar os custos com o Bem."
		

Return