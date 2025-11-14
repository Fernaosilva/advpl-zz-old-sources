#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH1.ch"

#DEFINE _nVERSAO 1 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT86
Update de alteração do dicion´ario SX3, criando o campo TMQ_POSAD1.

@sample
U_UPDMDT86()

@author Cezar Augusto Padilha
@since 15/07/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT86
	Local cModulo := "MDT"                                                                   
	Local bPrepar := {|| fUPDMDT86() }
	Local nVersao := _nVERSAO 
	
	NGCRIAUPD(cModulo,bPrepar,nVersao,,)
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fUPDMDT86
Função de alteração do dicion´ario SX3, criando o campo TMQ_POSAD1.

@author Cezar Augusto Padilha
@since 15/07/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fUPDMDT86()
	aSX2  := {}
	aSX3  := {}
	aHelp := {}

	//---------------------
	// PREPARANDO SX2 
	//---------------------	
	aAdd(aSX2,{"TMQ"})
					
	//---------------------
	// PREPARANDO SX3 
	//---------------------
	aAdd(aSX3,{	"TMQ",Nil,"TMQ_POSAD1","N",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0895,STR0895,STR0895,; //"Produto"  "Pós Admis. 2"
					STR0896,STR0896,STR0896,;//"Produto"  "Segunda Qnt Meses Pós Adm."
					"99",;//Picture
					"Positivo()",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aHelp,{"TMQ_POSAD1",STR0897}) //"Informe a segunda quantidade de meses após a admissão, que será considerada na programação dos exames periódicos após a realização do primeiro exame."
	
Return .T.