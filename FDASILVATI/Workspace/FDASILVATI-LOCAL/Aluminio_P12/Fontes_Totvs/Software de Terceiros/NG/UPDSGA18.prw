#Include "Protheus.ch"    
#Include "UPDSGACH.CH"
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA18
Update para SS 017801.

@author Alessandro Smaha
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA18()

	Local cModulo := "SGA"
	Local bPrepar := {|| fGAB01Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fGAB01Fim() }
	Local bVerEmp := {|| fSGA18PRE()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Ini
³Funcao que carrega variaveis para alteracao do dicionario.

@author Alessandro Smaha
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Ini()

	aSIX := {}  
	sSX3 := {}                                    
	aSX2 := {}
	aSX7 := {}
	aSX9 := {}
	aHelp := {}
	
	AADD(aSx2,{"TBV",Nil,Nil,Nil,Nil,Nil,Nil})
	                   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSX3,{	'TBV',Nil,'TBV_DESOCO','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0498,STR0498,STR0498,; //"Descricao"
				STR0499,STR0499,STR0499,;//"Descrição da Ocorrência"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
				
	aAdd(aSX3,{	'TBV',Nil,'TBV_ACIDEN','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0500,STR0500,STR0500,; //"Acidente"
				STR0501,STR0501,STR0501,;//"Acidente de Trabalho"
				'@!',;//Picture
				'ExistCpo("TNC")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TNCPAE',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
				
	aAdd(aSX3,{	'TBV',Nil,'TBV_DESACI','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0502,STR0502,STR0502,; //"Descrição"
				STR0503,STR0503,STR0503,;//"Descrição do Acidente"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IF(!INCLUI,POSICIONE("TNC",1,XFILIAL("TNC")+TBV->TBV_ACIDEN,"TNC_DESACI"),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{"TBV_DESOCO",STR0499})//"Descrição da Ocorrência"
	aAdd(aHelp,{"TBV_ACIDEN",STR0501})//"Acidente de Trabalho"
	aAdd(aHelp,{"TBV_DESACI",STR0503})//"Descrição do Acidente"


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao de Gatilhos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSx7,{'TBV_ACIDEN','001','TNC->TNC_DESACI',; //dominio, sequencia, regra
		'TBV_DESACI','P','S','TNC',1,'xFilial("TNC")+M->TBV_ACIDEN','','S'}) //contradominio,tipo,posiciona,alias,chave,condicao,propriedade
	
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSX9, {"TNC","   ","TBV","TNC_ACIDEN","TBV_ACIDEN","S","1","N"," ","S","S"})

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Fim
Define as mudancas a serem apos o termino do update.

@author Alessandro Smaha
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Fim()

Return .T.
                                                    

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA18PRE
Verifica se update de integração dos planos emergenciais foi aplicado.

@author Alessandro Smaha
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGA18PRE()    


Return .T.