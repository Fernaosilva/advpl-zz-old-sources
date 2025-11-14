#Include "Protheus.ch"
#Include "UPDSGACH1.ch"

//---------------------------------------------------------------------
/*{Protheus.doc} UPDSGA37()
Update que cria os campos: TB1_COMPLE e TB1_CONFOR assim como o 
parâmetro MV_SGAWFCR

@author Juliani Schlickmann Damasceno
@since 19/02/2014
@version 11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA37()

Local cModulo := "SGA"
Local nVersao := 1
Local bPrepar := {|| SGA37INI() } 
	
NgCriaUpd(cModulo, bPrepar, nVersao)	

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} SGA37INI
Funcao que carrega variáveis para alteração do dicionário.

@author Juliani Schlickmann Damasceno
@since 19/02/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function SGA37INI()
	
	aHelp := {} // Array contendo Helps para Inclusao/Alteracao
	aSX3  := {} // Array contendo Campos para Inclusao/Alteracao
	aSX6  := {} // Array contendo Parametros para inclusao
		
	//--------------------------------------------
	// Preparando SX3 - Campos
	//--------------------------------------------

	// -----------------------------------------------------------------------------------------------------------
	// TB1 - Retorno dos Critérios de Controle
	// -----------------------------------------------------------------------------------------------------------
		
	aAdd(aSX3, {"TB1","09","TB1_CONFOR","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0274,STR0274,STR0274,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0274,STR0274,STR0274,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"9",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1="+STR0281+";2="+STR0282,"1="+STR0281+";2="+STR0282,"1="+STR0281+";2="+STR0282,;//Box Port.,Box Esp.,Box Ing.
					"","","X3COMBO('TB1_CONFOR',2)","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {"TB1","10","TB1_COMPLE","M",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0275,STR0275,STR0275,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
					STR0275,STR0275,STR0275,;//Desc. Port.,Desc.Esp.,Desc.Ing.
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
					"","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//---------------------------
	//Inclui novo parâmetro SX6
	//---------------------------
		 			
	//Cria parâmetro MV_SGAWFCR para envio do Workflow de Não Conformidades 			
	aAdd(aSX6, {"MV_SGAWFCR","C",	STR0276,STR0276,STR0276,;//"Parâmetro pra a configuração"
										STR0277,STR0277,STR0277,;//"de envio de workflows ao responsável"
										STR0278,STR0278,STR0278,;//"pelo critério de controle. 1=Sim;2=Não;"
										"2","2","2","S"})	
	
	// TB1 - Retorno de Critérios de Controle
	aAdd( aHelp, { "TB1_CONFOR", STR0279 + "."} ) //"Define a conformidade do Critério de Controle. 1 = Sim; 2 = Não; e Vazio quando não deseja-se indicar a situação do critério de controle."
	aAdd( aHelp, { "TB1_COMPLE", STR0280 + "."	} ) //"Detalhamento da conformidade. Obrigatório o preenchimento quando o campo “Conformidade” estiver preenchido como “Não”." 
	
Return 