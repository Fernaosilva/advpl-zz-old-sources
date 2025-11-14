#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 1
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT48
Update que cri o campo TR7_REABRE responsavel por reabrir a O.S. em Lote                  

@author Tainã Alberto Cardoso
@since  17/09/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT83()

	Local cModulo := "MNT" 
	Local bPrepar := {||fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMNT83FIM()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fInicio()

@author Tainã Alberto Cardoso
@since 21/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInicio()
aSix  := {}
aSX2  := {}
aHelp := {}
aSX3  := {}

aAdd(aSX2,{"TR7"})
				
//---------------------
// PREPARANDO SX3 
//---------------------
aAdd(aSX3,{	"TR7",Nil,"TR7_REABRE","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0418,STR0418,STR0418,; //"Reaberto?"
				STR0418,STR0418,STR0418,;//"Reaberto?"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"IF(INCLUI,'2',TR7->TR7_REABRE)",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"1=Sim;2=Não","","",;//Box Port.,Box Esp.,Box Ing.
				"",".F.","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//---------------------------------------------------------------------
/*{Protheus.doc} fMNT48FIM
Função que faz alterações finais no dicionário.

@author Tainã Alberto Cardoso
@since  17/09/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
Static Function fMNT83FIM()

	dbSelectArea("TR7")
	dbGoTop()
	While !Eof()
		RecLock("TR7",.F.)
		TR7->TR7_REABRE := "2"
		MsUnlock("TR7")
		dbSelectArea("TR7")
		dbSkip()
	End
	
Return