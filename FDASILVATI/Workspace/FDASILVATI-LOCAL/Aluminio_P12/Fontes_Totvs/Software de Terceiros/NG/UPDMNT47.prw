#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT47	
Update para criação de dois novos campos na tabela TQZ(Histórico de Pneus).

@return Nil

@sample
U_UPDMNT45()

@author Cezar Augusto Padilha
@since 21/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMNT47()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fInicio() }
	Local bFinish := {|| fTermin() }
	Local nVersao := UPDVERSAO

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fInicio()

@author Cezar Augusto Padilha
@since 21/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInicio()
aSix  := {}
aSX2  := {}
aHelp := {}
aSX3  := {}

aAdd(aSX2,{"TQZ"})
//---------------------
// PREPARANDO SIX
//---------------------
aAdd(aSix,{"TQZ","2","TQZ_FILIAL+TQZ_CODBEM+DTOS(TQZ_DTSTAT)+TQZ_HRSTAT+TQZ_STATUS+TQZ_PRODUT+TQZ_ALMOX",;
				STR0361,;					//"Codigo Bem + Data Alt. + Hora Alt. + Cod. Status + Produto + Almox."
				STR0361,;					//"Codigo Bem + Data Alt. + Hora Alt. + Cod. Status + Produto + Almox."
				STR0361,"S","   "," ","S"})//"Codigo Bem + Data Alt. + Hora Alt. + Cod. Status + Produto + Almox."
				
//---------------------
// PREPARANDO SX3 
//---------------------
aAdd(aSX3,{	"TQZ",Nil,"TQZ_PRODUT","C",TAMSX3("T9_CODESTO")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0357,STR0357,STR0357,; //"Produto"
				STR0357,STR0357,STR0357,;//"Produto"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","030","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aSX3,{	"TQZ",Nil,"TQZ_ALMOX","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0358,STR0358,STR0358,; //"Almoxarifado"
				STR0358,STR0358,STR0358,;//"Almoxarifado"
				"@!",;//Picture
				"",;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","024","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
aAdd(aHelp,{"TQZ_PRODUT",STR0359}) // "Indica o código do produto de controle de estoque do bem."
aAdd(aHelp,{"TQZ_ALMOX" ,STR0360}) // "Indica o almoxarifado de controle de estoque do bem."
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fTermin
Funcao que altera base para que os pneus ativos sejam relacionados ao estoque correto
na próxima movimentação.

@author Cezar Augusto Padilha
@since 27/03/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fTermin()
Local cControl := SuperGetMv("MV_NGSTAEN",.F.)+'/'+SuperGetMv("MV_NGSTAER",.F.)+'/'+SuperGetMv("MV_NGSTAEU",.F.)+'/'+SuperGetMv("MV_NGSTEST",.F.)+'/'+SuperGetMv("MV_NGSTARS",.F.)

dbSelectArea("ST9")
dbGoTop()
While ST9->(!Eof())
	If ST9->T9_CATBEM == '3'
		If !(ST9->T9_STATUS $ cControl)
			RecLock('ST9',.F.)
			ST9->T9_CODESTO := Space(Len('ST9->T9_CODESTO'))
			MsUnLock()
		EndIf
	EndIf
	dbSelectArea("ST9")
	dbSkip()
End
Return .T.
