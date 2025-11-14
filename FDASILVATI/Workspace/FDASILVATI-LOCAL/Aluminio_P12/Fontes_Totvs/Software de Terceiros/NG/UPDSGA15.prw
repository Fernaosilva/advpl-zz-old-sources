#Include "Protheus.ch"    
#Include "UPDSGACH.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA15
Update para SS 017791.

@author Thiago Henrique dos Santos
@since 05/02/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA15()

	Local cModulo := "SGA"
	Local bPrepar := {|| fGAB15Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fGAB15Fim() }
	

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB15Ini
ณFuncao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 05/02/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB15Ini()


	
	sSX3 := {}               
	aSx3Alter := {}
	
	
	        
	                   
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ
	
	aAdd(aSx3Alter,{"TC4","TC4_NUMLIC"		,"X3_WHEN",".F."})	
	
	
	aAdd(aSX3,{	'TC4',Nil,'TC4_CODLEG','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0447,STR0447,STR0447,; //"Requisito"
				STR0448,STR0448,STR0448,;//"Requisito Legal"
				'@!',;//Picture
				'ExistCpo("TA0",M->TC4_CODLEG,1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
				
	aAdd(aSX3,{	'TC4',Nil,'TC4_EMENTA','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0050,STR0050,STR0050,; //"Descri็ใo"
				STR0051,STR0051,STR0051,;//"Desc. Licen็a Ambiental"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'IIF(!INCLUI,POSICIONE("TA0",1,XFILIAL("TA0")+TC4->TC4_CODLEG,"TA0_EMENTA"),"")',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
				
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInclusao de Gatilhos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aSx7 := {}
	
	aAdd(aSx7,{'TC4_CODLEG','001','TA0->TA0_EMENTA',; //dominio, sequencia, regra
		'TC4_EMENTA','P','S','TA0',1,'xFilial("TA0")+M->TC4_CODLEG','','S'}) //contradominio,tipo,posiciona,alias,chave,condicao,propriedade
	
	
	//ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ
	aAdd(aHelp,{"TC4_CODLEG",STR0449})//"C๓digo do Requisito legal para o sistema"
	aAdd(aHelp,{"TC4_EMENTA",STR0455})//"Descri็ใo da Ementa da Legisla็ใo"
	                                    
	
	
	//ษอออออออออออออออป
	//บPREPARANDO SX9 บ
	//ศอออออออออออออออผ
	aADD(aSX9, {"TA0","   ","TC4","TA0_CODLEG"	,"TC4_CODLEG" ,"S","1","N"," ","S","S"})
				
	
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB15Fim
Define as mudancas a serem apos o termino do update.

@author Thiago Henrique dos Santos
@since 05/02/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB15Fim()

Return .T.
                                                    
