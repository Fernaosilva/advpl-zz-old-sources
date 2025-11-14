#Include "Protheus.ch"    
#Include "UPDSGACH.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UP0SGA29
Update para SS 017799.

@author Thiago Henrique dos Santos
@since 24/01/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA14()

	Local cModulo := "SGA"
	Local bPrepar := {|| fGAB01Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fGAB01Fim() }
	Local bVerEmp := {|| fSGA14PRE()}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Ini
ณFuncao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 30/01/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Ini()

	
	aSIX := {}  
	sSX3 := {}                                    
	aSX2 := {}
	
	AADD(aSx2,{"TB7",Nil,Nil,Nil,Nil,Nil,Nil})
	AADD(aSx2,{"TDI",Nil,Nil,Nil,Nil,Nil,Nil})
	AADD(aSx2,{"TBA",Nil,Nil,Nil,Nil,Nil,Nil})
	
	//ษอออออออออออออออป
	//บPREPARANDO SIX บ
	//ศอออออออออออออออผ	
	
	aAdd(aSix,{	'TB7','2','TB7_FILIAL+TB7_CODTIP+TB7_TIPO',STR0062+" + "+STR0060,STR0062+" + "+STR0060,STR0062+" + "+STR0060,"S","S"})//"Cod. Tipo"###"Tipo"
	               
	                   
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ
	
	aAdd(aSX3,{	'TDI',Nil,'TDI_TIPDES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0062,STR0062,STR0062,; //"Tipo"
				STR0219,STR0219,STR0219,;//"Tipo de Destina็ใo"
				'@!',;//Picture
				'PERTENCE("123456")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0445,STR0445,STR0445,;//Box Port.,Box Esp.,Box Ing. //"1=Tratamento;2=Reutilizacao;3=Co-Processamento;4=Disposicao Final;5=Outros;6=Acondicionamento"                                   
				'','!Empty(M->TDI_CODRES)','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
				
	aAdd(aSX3,{	'TDI',Nil,'TDI_CODTIP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0060,STR0060,STR0060,; //"Cod. Tipo"
				STR0061,STR0061,STR0061,;//"Cod. Tipo de Destina็ใo"
				'@!',;//Picture
				'ExistCpo("TB7",M->TDI_CODRES+M->TDI_TIPDES+M->TDI_CODTIP,1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TB7MTR',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','!(Empty(M->TDI_TIPDES) .OR. Empty(M->TDI_CODRES))','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
				
	aAdd(aSX3,{	'TBA',Nil,'TBA_TIPDES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0062,STR0062,STR0062,; //"Tipo"
				STR0219,STR0219,STR0219,;//"Tipo de Destina็ใo"
				'@!',;//Picture
				'PERTENCE("123456")',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0445,STR0445,STR0445,;//Box Port.,Box Esp.,Box Ing. //"1=Tratamento;2=Reutilizacao;3=Co-Processamento;4=Disposicao Final;5=Outros;6=Acondicionamento"                                   
				'','!Empty(M->TBA_CODRES)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra   
				
	aAdd(aSX3,{	'TBA',Nil,'TBA_CODTIP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0060,STR0060,STR0060,; //"Cod. Tipo"
				STR0061,STR0061,STR0061,;//"Cod. Tipo de Destina็ใo"
				'@!',;//Picture
				'ExistCpo("TB7",M->TBA_CODRES+M->TBA_TIPDES+M->TBA_CODTIP,1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'TB7TRA',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing. 
				'','!(Empty(M->TBA_TIPDES) .OR. Empty(M->TBA_CODRES))','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
				
	
	//ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ
	aAdd(aHelp,{"TDI_TIPDES",STR0219})//Tipo de destina็ใo
	aAdd(aHelp,{"TDI_CODTIP",STR0218})//C๓digo do tipo de destina็ใo
	
	aAdd(aHelp,{"TBA_TIPDES",STR0219})//Tipo de destina็ใo
	aAdd(aHelp,{"TBA_CODTIP",STR0218})//C๓digo do tipo de destina็ใo               
	                                    
	
	
	//ษอออออออออออออออป
	//บPREPARANDO SX9 บ
	//ศอออออออออออออออผ
	aADD(aSX9, {"TB7","   ","TBA","TB7_CODTIP"	,"TBA_CODTIP" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TB7","   ","TDI","TB7_CODTIP"	,"TDI_CODTIP" ,"S","1","N"," ","S","S"})
				
	
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fGAB01Fim
Define as mudancas a serem apos o termino do update.

@author Thiago Henrique dos Santos
@since 24/01/2012
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGAB01Fim()

Return .T.
                                                    

//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA14PRE
Verifica se update do mtr foi executado

@author Thiago Henrique dos Santos
@since 24/01/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGA14PRE()
	Local lRet := AliasInDic("TDI")
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv(STR0446+" UPDSGA05.",.F.)
		EndIf
	EndIf
Return lRet