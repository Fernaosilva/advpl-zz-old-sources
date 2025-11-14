#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUpPONTO.CH"

/*/
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁATENCAO: 								                         Ё
Ё Na geracao de dados historicos nas tabelas : SP8/SPG, SP5/SPN	 Ё
Ё a data de apontamento corresponde a data da ocorrencia do even Ё
Ё to e nao a data de referencia. Isso foi assim definido pois a  Ё
Ё geraГЦo de calendario da epoca demandaria muito tempo.         Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/

/*/
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
ЁVerifica se a Execucao eh no AS/400                          Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
#IFDEF TOP
	Static lExInAs400 := ExeInAs400()
#ENDIF

/*
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRhUpPonto   Ё Autor ЁMauricio MR		   Ё Data Ё25/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁPrograma de Compatibilizacao de Banco de Dados dos Modulos deЁ
Ё          ЁRecursos Humanos - SIGAPON                                   Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁRHUpPonto()            			     		  			 	 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<VOID>                                               		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                            	     	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁAtualizacao de Versao                                        Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/

MAIN Function RhUpPonto()
Local cTMPNameFile	:= 'TMP_UPON' 
Local cTMPAlias		:= 'TMP_'
Local cTMPDrive 	:= ''

cArqEmp 			:= "SigaMat.Emp"
nModulo				:= 16    //SIGAPON
__cInterNet 		:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 	:= {}
PRIVATE aREOPEN	 	:= {} 

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

lHistorico 	:= MsgYesNo(STR0009, STR0010) // "Deseja efetuar a atualizacao de campos do SIGAPON ? Um backup completo devera ser efetuado e esta rotina devera ser utilizada em modo exclusivo!!"##"AtenГЦo"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0011  //"Atualizacao"
	
ACTIVATE 	WINDOW oMainWnd ;
			ON INIT If(lHistorico,(Processa({|lEnd| FilPONProc(cTMPNameFile, cTMPAlias, cTMPDrive)},STR0012,STR0013,.F.) , oMainWnd:End()),oMainWnd:End()) //"Processando"### "Aguarde , processando preparacao dos arquivos"
																		
Return


/*
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁFilPONProc()Ё Autor ЁMauricio MR		   Ё Data Ё25/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁPrograma de Compatibilizacao de Banco de Dados dos Modulos deЁ
Ё          ЁRecursos Humanos - SIGAPON                                   Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁFilPONProc(cTMPNameFile, cTMPAlias, cTMPDrive) 			 	 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<VOID>                                               		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                                            	     	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁAtualizacao de Versao                                        Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
*/
Static Function FilPONProc(cTMPNameFile, cTMPAlias, cTMPDrive)
Local cTexto		:= ''
Local cFile    		:="LogPon.LOG"
Local cMask    		:= "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  		:= "DM"
Local nRecno 		:= 0
Local nX     		:= 0 

Local cSavFil   
Local cSavEmp	 	:= '!!'   

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
ProcRegua(100)
dbGotop()
While !Eof()
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	
		cTexto += Replicate("-",128) + CHR(13) + CHR(10)
		cTexto += STR0001 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ' + STR0014 + SM0->M0_CODFIL + ' ' + SM0->M0_FILIAL + CHR(13) + CHR(10)  //"Empresa  : "###"Filial : "
		cTexto += Replicate("-",128) + CHR(13) + CHR(10) 
		
		cTMPDrive 	:= __LocalDrive   
	    
	    //зддддддддддддддддддддддддддддддддддддддддд©
		//ЁVerifica o drive de criacao do temporarioЁ
		//юддддддддддддддддддддддддддддддддддддддддды
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				cTMPDrive := __cRDD
			EndIf
		#ENDIF
			
	
		IncProc(STR0001 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ' + STR0014 + SM0->M0_CODFIL + ' ' + SM0->M0_FILIAL + CHR(13) + CHR(10) )  //"Empresa  : "###"Filial : "
		
			
		//зддддддддддддддддддддддддддддддд©
		//ЁAtualiza as tabelas            Ё
		//юддддддддддддддддддддддддддддддды
	   
		 IF  ( cSavEmp <> SM0->M0_CODIGO ) 
		    
		    cSavEmp := SM0->M0_CODIGO
			//-- Elimina a Tabela Criada 
			If cTMPDrive == "TOPCONN"
				If TcCanOpen(cTMPNameFile)
				   MsErase(cTMPNameFile)    
				EndIf
			Else 
				IF ( MsFile( cTMPNameFile , NIL , cTMPDrive ) )
					FErase(cTMPNameFile+OrdBagExt())
				Endif
			Endif
			
			//Cria arquivo temporario
			If !fTemp( @cTMPNameFile, cTMPAlias, cTMPDrive)   
				cTexto += STR0024 // "Erro ao criar o arquivo temporario para a empresa "		
			    Exit	    	
	    	Endif
		Endif
		
		//-- Processa a Atualizacao das Bases de dados conforme novos campos de apuracao e controle.
	    cTexto += RCH_UpDt10(cTMPAlias, cTMPNameFile)  
				
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno)) 
		
		
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "SRA" })

cTexto := STR0015 + CHR(13) + CHR(10) + cTexto    // "Log da atualizacao "
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL       //"Atualizacao concluida."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."


ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)


/*
зддддддддддбдддддддддддддддбдддддбдддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁRCH_UpDt10()   ЁAutorЁMauricio MR		   Ё Data Ё25/03/2008Ё
цддддддддддедддддддддддддддадддддадддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁAtualizacao do RCH                                           Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁSintaxe   ЁRCH_UpDt10()      			              			 	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<VOID>                                               		 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL                           	                     	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
Ё Uso      ЁAtualizacao de Versao                                        Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
Static Function RCH_UpDt10(cTMPAlias, cTMPNameFile)  
                                                                                               
//-- Tabelas para complementacao das informacoes de bases histtoricas
Local aFiles		:= {'SP8', 'SPC', 'SPG', 'SPH', 'SPL', 'SPI', 'SP5', 'SPN', 'SPB', 'SPK'}        
Local nLoop			:= 0   
                          
//-- Variavel para conter os periodos de apontamento para a atualizacao das bases historicas
Local aFilPer		:= {} 


Local cFilRCH		
Local cFilSPO		
Local cAno			:= ''
Local cMes			:= ''

Local cFilialP		:= ''
Local cFilialPAnt	:= '' 

Local cPeriodo		:= ''

Local cNumPag		:= '' 
Local nNumPag		:= 0

Local cFilProc  	:= '' 
Local cFilPer		:= '' 
Local lUsaProc		:= ''  

Local cText 		:= ""

//-- Altera a ordem do Historico do Periodo de Apontamento
SPO->( dbSetOrder(2))     //PO_FILIAL+DTOS(PO_DATAINI)
SPO->( dbGoTop() )

//-- Altera a ordem do Historico do Periodo de Apontamento
SRA->( dbSetOrder(16))     //RA_FILIAL+RA_PROCES+RA_MAT
SRA->( dbGoTop() )

//Correr a Tabela de Processos 
RCJ->( dbGoTop() )

cFilRCH		:= xFilial('RCH')
cFilSPO		:= xFilial('SPO') 
While RCJ->( !Eof() )
		
	RecLock( "RCJ" , .F. )    
	
	cProces	:= RCJ->RCJ_CODIGO
	    
    cFilProc := cFilAnt+cProces
       
	//Verifica se na filial existe algum funcionario atualmente no Processo lido
	lUsaProc := SRA->(MsSeek(cFilProc))

    //Gera Periodos para o processo utilizado conforme os Periodos de Apontamento
	If lUsaProc
		  
		//Corre a Tabela de Periodos de Apontamento SPO
		SPO->( dbGoTop() )
		
		While SPO->(!Eof() .AND. ( PO_FILIAL = cFilSPO ) )  
		  
		      cFilialP  := SPO->PO_FILIAL
		   	  cPeriodo 	:= Substr(Dtos(SPO->PO_DATAINI),1,6)  //Exemplo '200801'
		  
		      //Verifica quebra de periodo ( para uma mesma filial, se exclusivo ou para todas se compartilhado) 
		      If cFilPer <> ( cFilialP + cPeriodo )
		      	  cFilPer 	:= ( cFilialP + cPeriodo )
		      	  cAno		:= Substr(Dtos(SPO->PO_DATAINI),1,4) 
				  cMes		:= Substr(Dtos(SPO->PO_DATAINI),5,2)		      	  
  			  	  nNumpag	:= 0
			  Endif
			  
			  nNumpag++	                                   
			  cNumpag  		:= Strzero(nNumpag,2)
			  
			  //-- Se existe periodo devido a tabela SPO exclusiva (periodos de apontamento diferenciados por filial)
			  //-- Incrementa o numero de pagamento. 	     
			  While .T.
				  If RCH->( dbSeek( cFilRCH + cProces + cPeriodo + cNumpag+'PON', .F. ) )
				  	nNumpag++
					cNumpag  	:= Strzero(nNumpag,2)	
				  Else
				  	Exit
				  Endif   
			  End While	      
              
              //Gera  novo periodo de apontamento
			  RecLock( "RCH" , .T. )
			  RCH->RCH_FILIAL 	:= cFilRCH 
			  RCH->RCH_PROCES	:= cProces
			  RCH->RCH_PER		:= cPeriodo
			  RCH->RCH_NUMPAG	:= cNumpag
			  RCH->RCH_ROTEIR   := 'PON'
			  RCH->RCH_MES		:= cMes
		      RCH->RCH_ANO	    := cAno 	
              RCH->RCH_DTINI	:= SPO->PO_DATAINI
              RCH->RCH_DTFIM	:= SPO->PO_DATAFIM
              RCH->RCH_DTFECH	:= SPO->PO_DATAFIM   
		      RCH->RCH_DTPAGO	:= SPO->PO_DATAFIM     
		      RCH->RCH_DTCORT	:= SPO->PO_DATAFIM               
              RCH->RCH_MODULO   := 'PON'
              	
			  RCH->( MsUnLock() )
		      
		      //Msg de execucao  
			  cText += Space(3)+ STR0017 + cProces + ' ' + STR0019 + 'PON' + ' '+ STR0018 + cPeriodo + ' '+ STR0020 + cNumPag + ' ' + STR0021 + cFilialP + ' ' +;
		      			STR0022 + Dtoc(SPO->PO_DATAINI) + ' ' + STR0023 + Dtoc(SPO->PO_DATAFIM)
			  cText += CHR(13) + CHR(10) 

		      
		      //Gravar Temporario para gerar o conteudo dos campos de controle
		      fGravaTemp(cTMPAlias, @cFilialPAnt, cFilSPO, SPO->PO_DATAINI, SPO->PO_DATAFIM, cProces, 'PON', cPeriodo, cNumPag, aFilPer) 
		      Conout(cText) 
			  SPO->( dbSkip() ) 	  

		End while
		
			
		//Gera Identificadores de excecoes
	    AtuSP2()
		        
		//Atualiza campos com o ultimo fechamento
	    AtuSRA(cTMPAlias, cTMPNameFile, cFilSPO)
	    
		//Atualiza Processo/Roteiro/Periodo/NumPag/DataApo de tabelas historicas do funcionario
	   	For nLoop:= 1 to  Len(aFiles)
		    AtuProcPer( aFiles[nLoop], cTMPAlias, cTMPNameFile, aFilPer, cFilSPO )
	    Next nLoop
	
	Endif
				  
	RCJ->( MsUnLock() )
	
	RCJ->( dbSkip() )

End While                                            
	
Return(cText )


/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁfTemp    	Ё Autor ЁMauricio MR		   Ё Data Ё26/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁCria arquivo temporario 								     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢                   	
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁSIGAPON     												 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/  
Static Function fTemp( cTMPNameFile, cTMPAlias, cTMPDrive)
	Local lRet			:= .T.
   
	Local aFields		:= {}

	Local cPathSrv		:= Upper(GetPvProfString( GetEnvServer() , "StartPath" , "" , GetAdv97() ) )
	Local cExt			:= ".Dbf"   
   
	If cTMPDrive <> "TOPCONN"
	
		cTMPNameFile  := cPathSrv+"UPON"+cEmpAnt+cExt
		/*/
		зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		ЁVerifica a Existencia de "\" ou "/" barras separadoras de diretorio  Ё
		юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/
		IF !( Subst( cPathSrv , 1 , 1 ) $ "\/" )
			cPathSrv := "\"+cPathSrv
		EndIF
		IF !( Subst( cPathSrv , -1	) $ "\/" )
			cPathSrv+= "\"
		EndIF  	
	EndIf
			
	Begin Sequence

       	AADD(aFields, { "CFILAP"	,"C",TamSX3("P8_FILIAL")[1] 	,0} )	
   		AADD(aFields, { "DINI"		,"D",TamSX3("P8_DATA")[1]		,0} )	
		AADD(aFields, { "DFIM"		,"D",TamSX3("P8_DATA")[1]		,0} )	   		
		AADD(aFields, { "CPERAP"	,"C",TamSX3("P8_PAPONTA")[1]	,0} )	
		AADD(aFields, { "CFILPER"	,"C",TamSX3("P8_FILIAL")[1] + TamSX3("P8_PAPONTA")[1]	,0} )	
		AADD(aFields, { "CPROCES"	,"C",TamSX3("P8_PROCES")[1]		,0} )	
		AADD(aFields, { "CROTEIR"	,"C",TamSX3("P8_ROTEIR")[1]		,0} )	
		AADD(aFields, { "CPERIODO"	,"C",TamSX3("P8_PERIODO")[1]	,0} )         
		AADD(aFields, { "CNUMPAG"	,"C",TamSX3("P8_NUMPAG")[1]		,0} )     
		AADD(aFields, { "CULTIMO"	,"C",1							,0} )
			
		IF !( lRet := MsCreate( cTMPNameFile , aFields , cTMPDrive ) )
			Break				
		EndIF      
		
		IF !( lRet := MsOpenDbf( .T. , cTMPDrive , cTMPNameFile , cTMPAlias , .T. , .F. , .F. , .F. ) )
			Break
		EndIF
		
		IndRegua(cTMPAlias,cTMPNameFile,"CFILAP + CPROCES + CULTIMO")
			
		IF !( lRet := ( Select( cTMPAlias ) > 0 ) )
			Break
		EndIF
		
		If ! ( cTMPDrive == "TOPCONN" )
			DbSetIndex(cTMPNameFile+OrdBagExt())
		Endif
		
	End
		
Return (lRet)  

/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁfGravaTemp 	Ё Autor ЁMauricio MR		   Ё Data Ё27/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGrava registro no arquivo temporario 					     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢                   	
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁSIGAPON     												 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/  
//Gravar Temporario para gerar o conteudo dos campos de controle
Static Function fGravaTemp(cAlias   , cFilOld     , cFilSPO, dIni           , dFim           , cProces_, cRot_, cPer_, cNumPag_, aFilPer )   
				
 			       
   //Manter o ultimo periodo para a filial
   If cFilOld == cFilSPO 
	   //Registra o ultimo Periodo de Apontamento
	   RecLock(cAlias, .F.)
	  	 (cAlias)->cUltimo	:= ''
	   (cAlias)->(MsUnlock())	   
   Endif   
   
   //Gera Novo Periodo de Apontamento
   RecLock(cAlias, .T.)
   (cAlias)->cFilAp		:= cFilSPO
   (cAlias)->dIni		:= dIni
   (cAlias)->dFim		:= dFim    
   (cAlias)->cPerAp		:= Dtos(dIni)+Dtos(dFim)       
   (cAlias)->cFilPer	:= cFilSPO+ Dtos(dIni)+Dtos(dFim)
   (cAlias)->cProces	:= cProces_
   (cAlias)->cRoteir	:= cRot_
   (cAlias)->cPeriodo	:= cPer_
   (cAlias)->cNumPag	:= cNumPag_ 
   (cAlias)->cUltimo	:= '1'
   
   AADD(aFilPer, {                               	;
				   cFilSPO 							,;  //01 -  Filial do Apontamento
				   dIni                         	,;	//02 -  Data inicial do periodo de apontamento
				   dFim                         	,;	//03 -  Data final do periodo de apontamento
				   Dtos(dIni)+Dtos(dFim)        	,;	//04 -  Periodo de apontamento conforme SPO 
				   cFilSPO+ Dtos(dIni)+Dtos(dFim)  	,;	//05 -  Filial + Periodo de apontamento conforme SPO
				   cRot_                        	,;	//06 -  Roteiro
				   cProces_                     	,;	//07 -  Processo
				   cPer_                        	,;	//08 -  Periodo
				   cNumPag_                     	,;	//09 -  Numero de Pagamento
				   '1'                          	;	//10 -  Flagg do ultimo fechamento para o Processo
   				};
   		)
   
   (cAlias)->(MsUnlock())
   
   cFilOld	:= cFilSPO
   
Return (NIL)   

/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁAtuSP2    	Ё Autor ЁMauricio MR		   Ё Data Ё27/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGera ID para Excecao				 					     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢                   	
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁSIGAPON     												 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/                  
Static Function  AtuSP2() 
		
Local lQueryOpened 	:= .F.   
Local cAliasQry		:= ''   


#IFDEF TOP
	Local aArea		:=	GetArea()	
	Local cExpWhr
   
    
	If !lExInAs400
	
		cAliasQry 	:= GetNextAlias()
		cExpWhr 	:= "% P2_FILIAL = '" + xFilial('SP2') +  "' %"
   
		BeginSql Alias cAliasQry
			SELECT 
				P2_FILIAL, P2_ID, P2_TPEXCE, R_E_C_N_O_  RECNO
			FROM 
				%Table:SP2% SP2
			WHERE 
				%Exp:cExpWhr% AND
				SP2.%NotDel% 		
			ORDER BY 
				%Order:SP2%
		EndSql
	Endif
	
#ENDIF

If !lQueryOpened  
    cAliasQry	:= 'SP2'
	(cAliasQry)->(MsSeek(cFilant))
Endif

While (cAliasQry)->(!Eof() .AND. ( P2_FILIAL = cFilAnt ) )
	
	//Posiciona na tabela original conforme Recno da Query
	If lQueryOpened
		SP2->( DbGoto( ( cAliasQry )->RECNO  ) )
	Endif
	
	//Gera o ID da excecao	
	If Empty(SP2->P2_ID)	
	
		RecLock('SP2',.F.)	
			SP2->P2_ID 		:= GetSx8Num("SP2","P2_ID")
	    	SP2->P2_TPEXCE  := If( Empty(P2_MAT), 'P', 'F') 
		SP2->(MsUnlock())
	
	EndIf      
	
	(cAliasQry)->(DbSkip())

EndDo

If lQueryOpened
	(cAliasQry)->(DbCloseArea())	
	RestArea(aArea)
Endif

Return ( Nil )                               	

/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁAtuSRA    	Ё Autor ЁMauricio MR		   Ё Data Ё28/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁGera campos do ultimo fechamento	 					     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢                   	
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁSIGAPON     												 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/      
Static Function AtuSRA(cTMPAlias,cTMPNameFile, cFilSPO)
Local aArea			:=GetArea()	
Local aStructAlias	

Local cAliasQry 	
Local cTMPSql		:= '% ' + cTMPNameFile + ' %' 		

Local cCpos			:= '% SRA.RA_FILIAL, SRA.RA_PROCES, SRA.R_E_C_N_O_ RECNO, CFILAP, CPROCES, CPERIODO  %'

Local cJoin			:= ''
Local cWhere		:= ''  

Local cFilPerAnt	:= ''

#IFDEF TOP
		If !lExInAs400               
	 
		    cAliasQry 		:= GetNextAlias()                                       
			aStructAlias	:= SRA->(DbStruct())
			cJoin 			:= "% "               
			
			IF !EMPTY(cFILSPO)
				cJoin			+= " CFILAP =  RA_FILIAL "			              
				cJoin			+= " AND "
			Endif
			cJoin			+= "CPROCES =  RA_PROCES "
			cJoin			+= " %"  
					
			cWhere 			:= "% CULTIMO ='1' %" 
						
			BeginSql Alias cAliasQry
			     SELECT %exp:cCpos%
			     FROM %Table:SRA% SRA
			     INNER JOIN  %exp:cTMPSql%     
			     ON %exp:cJoin%    
			     
			     WHERE 	SRA.RA_FILIAL = %exp:cFilAnt% 
			     		AND 	
						SRA.%NotDel%
			EndSql
		
			lQueryOpened	:=  .T. 
				
		Endif
#ENDIF   

If !lQueryOpened  
	cAliasQry	:= 'SRA'
	(cAliasQry)->(MsSeek(cFilant))
Endif	

cFilPerAnt	:= '!!'	                        
While (cAliasQry)->(!Eof() .and. RA_FILIAL = cFilAnt) 
   	//Posiciona na tabela original conforme Recno da Query
	If lQueryOpened
	   	SRA->(MsGoto((cAliasQry)->RECNO )) 
  	Else                               
  	   //-- Procura pelo periodo fechado para o funcionario qdo ocorrer quebra
  	   If ( ( cFilSPO + SRA->RA_PROCES )  <> cFilPerAnt   )
  	      
  	        cFilPerAnt := ( cFilSPO + SRA->RA_PROCES )                                
  	        
	  	    //Ultimo Periodo Fechado para o Processo na Filial
	  	   	If !(cTMPAlias)->(MsSeek(cFilPerAnt+'1'))
	  	   		//Nao encontrou periodo de apontamento para o funcionario
	  	    	(cAliasQry)->(DBSKIP())
	  	    	Loop
	  	    Endif
  	   Endif
  	   
  	Endif
  	
	SRA->(RecLock('SRA',.F.))
		SRA->RA_PRCFCH		:= (cTMPAlias)->CPROCES
		SRA->RA_PERFCH 		:= (cTMPAlias)->CPERIODO
		SRA->RA_ROTFCH		:= (cTMPAlias)->CROTEIR
		SRA->RA_NUPFCH		:= (cTMPAlias)->CNUMPAG
	SRA->(MsUnlock())
    
    (cAliasQry)->(DBSKIP())
    
End While

If lQueryOpened
	(cAliasQry)->(DbCloseArea())	
	RestArea(aArea)
Endif

Return ( Nil )		

/*/
зддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©
ЁFun┤└o    ЁAtuProcPer 	Ё Autor ЁMauricio MR		   Ё Data Ё28/03/2008Ё
цддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢
ЁDescri┤└o ЁAtualiza Processo/Roteiro/Periodo e NumPago de Movimentos    Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢                   	
ЁSintaxe   Ё<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁParametrosЁ<Vide Parametros Formais>									 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁRetorno   ЁNIL															 Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁObserva┤└oЁ                                                      	     Ё
цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢
ЁUso       ЁSIGAPON     												 Ё
юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды/*/      
Static Function AtuProcPer(cAlias, cTMPAlias, cTMPNameFile, aFilPer, cFilSPO )
Local aArea			:= GetArea()	   

//-- Variaveis para tratamento de Query
Local aStructAlias	
Local cFrom			:= ''
Local cPrefixo		:= PrefixoCpo( cAlias ) + "_"   

Local cAliasQry 	
Local cTMPSql		:= '% ' + cTMPNameFile + ' %' 		
Local cCpos			:= ''
Local cJoin			:= ''
Local cWhere		:= ''  

//-- Variaveis para complementar informacoes de controle e de apuracao
Local cProces		:= ''
Local cPeriodo		:= ''
Local cRoteir		:= ''
Local cNumPag		:= ''
Local cDepto		:= ''
Local cPosto		:= ''
Local cCodFunc		:= '' 

//-- Variaveis para Localizacao de Periodo para bases historicas
Local dIniPer		
Local dFimPer
Local nPosFilPer

Local nOrdem		:= 1   

Local cFilPerAnt	:= '!!'	 
Local cFilMat		:= '!!'	

cAlias				:= Upper(cAlias)

#IFDEF TOP
		If !lExInAs400               
	 
		    cAliasQry 		:= GetNextAlias()                                       
			aStructAlias	:= SRA->(DbStruct())  
			
			cColumns		:= '% ' +cPrefixo + 'DATA as Date  %'
		    
		    cCpos			:= '% '  
			cCpos			+= 		cPrefixo 	+ 'FILIAL,' 
			cCpos			+= 		cPrefixo  	+ 'PROCES,'            
			cCpos			+= 		cPrefixo  	+ 'DATA,'  
			cCpos			+= 		cAlias 		+ '.D_E_L_E_T_ , '
			cCpos			+= 		cAlias 		+ '.R_E_C_N_O_ RECNO, '
			cCpos			+= 		'CPROCES,	'	 
			cCpos			+= 		'CROTEIR, 	' 
			cCpos			+= 		'CPERIODO,  ' 
			cCpos			+= 		'CNUMPAG, 	'                 
			cCpos			+= 		'SRA.RA_MAT,  '
			cCpos			+= 		'SRA.RA_FILIAL,  '  
			cCpos			+= 		'SRA.RA_PROCES,  ' 
			cCpos			+= 		'SRA.RA_DEPTO,  ' 
			cCpos			+= 		'SRA.RA_POSTO,  '
			cCpos			+= 		'SRA.RA_CODFUNC,  ' 				 
			cCpos			+= 		'SRA.D_E_L_E_T_  '							
			cCpos			+= ' %' 
		   
		  	cFrom 			:= "%"
            cFrom 			+= 		RetSqlName(cAlias) + ' ' + cAlias
            cFrom 			+= "%" 
		 
			cJoin1			:= "% "                       
			
			IF !EMPTY(cFILSPO)
				cJoin1			+= 	" CFILAP =  " + cPrefixo + "FILIAL " 		
				cJoin1			+= 	" AND "  
			Endif
			cJoin1			+= 		" DINI <=  " + cPrefixo + "DATA  "   
			cJoin1			+= 		" AND "                             
			cJoin1			+= 		" DFIM >=  " + cPrefixo + "DATA  "   	
			cJoin1			+= " %"
			
			cJoin2			:= "% "
			cJoin2			+= 		" RA_FILIAL =  " + cPrefixo + "FILIAL  "   		
			cJoin2			+= 		" AND "                             
			cJoin2			+= 		" RA_MAT =  " 	+ cPrefixo + "MAT  "   		
			cJoin2			+= " %"
											
			cWhere 			:= "% " 
			cWhere			+= cPrefixo + "FILIAL = '" + cFilAnt 
			cWhere			+= "' AND " 
			cWhere			+= cAlias + ".D_E_L_E_T_ = ' ' "   
			cWhere			+= " AND " 
			cWhere			+= "SRA.D_E_L_E_T_ = ' ' "  			
			cWhere			+= " %" 
			
			
			If cAlias = 'SP8'		
			
				BeginSql Alias cAliasQry  
				     Column P8_DATA as date	   
				     
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql
			
			ElseIf cAlias = 'SPG'		
			
				BeginSql Alias cAliasQry  
				     Column PG_DATA as date	  
				     
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql 
				
			ElseIf cAlias = 'SP5'		
			
				BeginSql Alias cAliasQry  
				     Column P5_DATA as date	 
				     
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql   
				
			ElseIf cAlias = 'SPN'		
			
				BeginSql Alias cAliasQry  
				     Column PN_DATA as date	 
				     
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql  
				
			ElseIf cAlias = 'SPC'		
			
				BeginSql Alias cAliasQry  
				     Column PC_DATA as date	 
				     
				    SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql 
					 
			ElseIf cAlias = 'SPH'		
			
				BeginSql Alias cAliasQry  
				     Column PH_DATA as date	  
				     
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql	 	
			
			ElseIf cAlias = 'SPB'		
			
				BeginSql Alias cAliasQry  
				     Column PB_DATA as date	 
				     
				    SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql 
				
			ElseIf cAlias = 'SPL'		
			
				BeginSql Alias cAliasQry  
				     Column PL_DATA as date	
				                                                                                               '
				     SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql 
					 
			ElseIf cAlias = 'SPI'		
			
				BeginSql Alias cAliasQry  
				     Column PI_DATA as date	 
				     
				    SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql	 	
				
			ElseIf cAlias = 'SPK'		
			
				BeginSql Alias cAliasQry  
				     Column PK_DATA as date
				     	 
				    SELECT %exp:cCpos%
				     FROM %exp:cFrom%  
				     INNER JOIN  %exp:cTMPSql%      
				     ON %exp:cJoin1% 
				     INNER JOIN  %Table:SRA%   SRA  
	  			     ON %exp:cJoin2%    
	 			     WHERE %exp:cWhere%
				EndSql	 							
			
			
			Endif
					
			lQueryOpened	:=  .T. 
				
		Endif   
#ELSE
	nPosFilPer	:= Ascan(aFilPer,{|x| x[1] = cFilSPO } )
	dIniPer		:= aFilPer[ nPosFilPer, 2 ] 
	dFimPer		:= aFilPer[ nPosFilPer, 3 ]
			
#ENDIF   

If !lQueryOpened  
    cAliasQry	:= cAlias 
    
	SRA->(MsSeek(cFilant))  
	
	//-- Coloca em ordem de Filial + Mat + Data se houver o indice
	nOrdem		:= RetOrdem( cAliasQry , ( cPrefixo + "FILIAL" + cPrefixo + "MAT" + 'DTOS(' + cPrefixo + "DATA" + ')' ) ) 
	
	(cAliasQry)->( dbSetOrder( nOrdem) )
	
	(cAliasQry)->(MsSeek(cFilant))
	
Endif    
    
While (cAliasQry)->(!Eof() .and. &( cPrefixo + 'FILIAL = cFilAnt' )  )
   	
   	//Posiciona na tabela original conforme Recno da Query
	If lQueryOpened
	   	(cAlias)->(MsGoto((cAliasQry)->RECNO )) 
	   	cProces		:= (cTMPAlias)->cProces
		cPeriodo	:= (cTMPAlias)->cPeriodo
		cRoteir		:= (cTMPAlias)->cRoteir
		cNumPag		:= (cTMPAlias)->cNumPag	  
  	
  	Else                               
  	   //-- Procura pelo periodo fechado para o funcionario qdo ocorrer quebra
  	   IF  !( ;
  	   			((cAliasQry)->( &(cPrefixo+"DATA"		) )   >= dIniPer ) .and. 	;
  	   			((cAliasQry)->( &(cPrefixo+"DATA"		) )   <= dFimPer )		;
  	   		)	                                 
  	   		//-- Procura pelo novo periodo
  	        nPosFilPer := Ascan(aFilPer,{|x| x[1] = cFilSPO .and.                                  			;
  	          								 (cAliasQry)->( &(cPrefixo+"DATA"		) )  >= x[2]   .and. 	;
  	          								 (cAliasQry)->( &(cPrefixo+"DATA"		) )  <= x[3]    		;
  	          							} ;
  	          					)
  	   		dIniPer		:= aFilPer[ nPosFilPer, 2 ] 
			dFimPer		:= aFilPer[ nPosFilPer, 3 ]
			cProces		:= aFilPer[ nPosFilPer, 7 ] 
			cPeriodo	:= aFilPer[ nPosFilPer, 8 ] 
			cRoteir		:= aFilPer[ nPosFilPer, 6 ] 
			cNumPag		:= aFilPer[ nPosFilPer, 9 ] 
       Endif 
  	Endif
  	
	(cAlias)->(RecLock(cAlias,.F.))
	    cDepto									:= 	(cAlias)->( &(cPrefixo+"DEPTO"		) )
		cPosto									:= 	(cAlias)->( &(cPrefixo+"POSTO"		) )
		cCodFunc								:= 	(cAlias)->( &(cPrefixo+"CODFUNC"	) )
	
		(cAlias)->( &(cPrefixo+"PROCES"		) )	:= cProces
		(cAlias)->( &(cPrefixo+"PERIODO"	) )	:= cPeriodo
		(cAlias)->( &(cPrefixo+"ROTEIR"		) )	:= cRoteir
		(cAlias)->( &(cPrefixo+"NUMPAG"		) )	:= cNumPag	   
		(cAlias)->( &(cPrefixo+"DEPTO"		) )	:= IF( EMPTY(cDepto)	, SRA->RA_DEPTO		, cDepto 	) 
		(cAlias)->( &(cPrefixo+"POSTO"		) )	:= IF( EMPTY(cPosto)	, SRA->RA_POSTO		, cPosto 	) 
		(cAlias)->( &(cPrefixo+"CODFUNC"	) )	:= IF( EMPTY(cCodFunc)	, SRA->RA_CODFUNC	, cCodFunc 	) 
			  	                                                                      
		IF cAlias $'SP8.SPG.SP5' 
		     If !Empty((cAlias)->( &(cPrefixo+"ORDEM"	) ) )
				(cAlias)->( &(cPrefixo+"DATAAPO"	) )	:= (cAlias)->( &(cPrefixo+"DATA"		) )
			 Endif	
		ElseIf cAlias $ 'SPN'
			(cAlias)->( &(cPrefixo+"DATAAPO"	) )	:= (cAlias)->( &(cPrefixo+"DATA"		) )		
        Endif
        
	(cAlias)->(MsUnlock())
    
    (cAliasQry)->(DBSKIP())
    
End While

If lQueryOpened
	(cAliasQry)->(DbCloseArea())	
	RestArea(aArea)
Endif

Return ( Nil )