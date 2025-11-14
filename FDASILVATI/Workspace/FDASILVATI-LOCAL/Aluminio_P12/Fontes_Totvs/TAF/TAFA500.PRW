#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWMILEDEF.CH" 
#INCLUDE "TAFA500.CH"      
#INCLUDE "TOPCONN.CH"   
#INCLUDE "FILEIO.CH"

STATIC aLayout :=	{ "TAFA050", "TAFA029", "TAFA079", "TAFA180", "TAFA051",;    
					  "TAFA053", "TAFA077", "TAFA060", "TAFA061", "TAFA065",;
					  "TAFA071", "TAFA076", "TAFA083", "TAFA087", "TAFA026",;
					  "TAFA031", "TAFA049", "TAFA052", "TAFA054", "TAFA055",;
					  "TAFA056", "TAFA059", "TAFA072", "TAFA073", "TAFA092",;
					  "TAFA098", "TAFA159", "TAFA187", "TAFA070", "TAFA057",;
					  "TAFA058", "TAFA027", "TAFA188", "TAFA068", "TAFA069",;
					  "TAFA084", "TAFA091", "TAFA074", "TAFA078", "TAFA089",;
					  "TAFA097", "TAFA063", "TAFA064", "TAFA075", "TAFA081",;
					  "TAFA085", "TAFA093", "TAFA094", "TAFA095", "TAFA067",;
					  "TAFA088", "TAFA096", "TAFA082", "TAFA086", "TAFA109",;
					  "TAFA062", "TAFA066", "TAFA307", "TAFA200", "TAFA201",;
					  "TAFA202", "TAFA203", "TAFA204", "TAFA205", "TAFA206",;
					  "TAFA207", "TAFA208", "TAFA448",;
					  "TAFA372", "TAFA371", "TAFA331", "TAFA311", "TAFA361",; //ECF
					  "TAFA330", "TAFA322", "TAFA319", "TAFA321", "TAFA323",; //ECF
					  "TAFA324", "TAFA325", "TAFA332", "TAFA334", "TAFA335",; //ECF
					  "TAFA336", "TAFA337", "TAFA338", "TAFA339", "TAFA340",; //ECF
					  "TAFA329", "TAFA341", "TAFA342", "TAFA343", "TAFA350",; //ECF
					  "TAFA344", "TAFA345", "TAFA346", "TAFA349", "TAFA351",; //ECF
					  "TAFA352", "TAFA353", "TAFA354", "TAFA355", "TAFA373",; //ECF
					  "TAFA356", "TAFA357", "TAFA358", "TAFA359", "TAFA360",; //ECF
					  "TAFA367", "TAFA209", "TAFA210" } //ECF

//------------------------------------------------------------------------- 
/*/{Protheus.doc} TAFA500 

Rotina para processamento de importacao de arquivos TXT baseados em
layout pre configurado

@Param   
aParam - [1] = Empresa, [2] = Filial quando a chamada da funcao for via Schedule, [3] =  Nome do arquivo a ser gerado

@return lOk - Flag de sucesso de processamento, .T. = Sucesso, .F. = Falha

@author Rodrigo Aguilar
@since 12/09/2012
@version P11   
      
/*/                                                         
//-----------------------------------------------------------------------
Function TAFA500( aParam ) 

Local cNomWiz			:= "A500"
Local cIDOperation	:= ""
Local cIdOper			:= ""
Local cDirRead      	:= "" 
Local cFileImp      	:= ""
Local cNomArq       	:= ""

Local nlI, nlY, nX  	:= 0					  
Local nQtdTrd       	:= 0 

Local aWizard			:= {}   
Local aArq          	:= {}

Local lOk				:= .T.	  
Local lMultitrd     	:= .F.   
Local lJob          	:= .F.  

Local cMvDImpTaf    	:=  ""
Local cTipImport		:=  ""
 						  
Local dStartDate  
Local oIpc           
Local aArqGerados

Local lSucesso := .F.
Local lMlToST2 := .T. 
Local cPerg	 := "TAFMST2"
Local lProcess := .F.
Local lOk		 := .T.
Local aEmpAux	 := {}
Local aFilInt  := {}
Local nFilSel	 :=0

Default aParam := {}    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define se rotina eh Job ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lJob := IIf(IsBlind(),.T.,.F.)   
                                                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quantidade de Threads que serao utilizadas na importacao³
//³( Quanto utilizada Multhi Thread ).                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtdTrd   := GetNewPar( "MV_MILMTRD", 0 ) 
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimento a variavel com o conteudo do parametro referente ao caminho³
//³de importacao	                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMvDImpTaf  :=  Alltrim( GetNewPar( "MV_DIMPTAF", "" ) )     

If Empty( cMvDImpTaf ) .And. lJob
	Conout( STR0013 ) //"Para processar via Job deve-se informar o diretório de leitura dos arquivos de importação no parâmetro MV_DIMPTAF "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao for Job ADMIN	monta o aWizard³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lJob .And. !Empty( cMvDImpTaf ) ) .Or. A500Wizard( cNomWiz ) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao for Job confirmo o processamento com o usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lJob .Or. ApMsgYesNo( STR0007 ) //"Confirma o processamento do layout TAF ?"		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao for Job carrego as informacoes da Wizard³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lJob .Or. XFUNLoadProf( cNomWiz , @aWizard )
		
			ctime:= DTOS(date()) + "-" + time()
			
			If !lJob
				cTipImport	:=	Val(SubStr(aWizard[ 1, 2 ],1,1))
				lMlToST2 := IIf (cTipImport>1,.T.,.F.)
			Else
				lMlToST2 := IIf (mv_par01 == 2,.T.,.F.)
				cTipImport	:=	mv_par01
				ConOut(STR0038 + IIf (mv_par01 == 1,"MILE",IIf (mv_par01 == 2,"Layout Totvs","e-Social"))) //"Modo de Integracao"
			EndIf 
		    			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caseo seja Job busco o caminho de leitura do parametro, caso³
			//³contrario informacao vem da Wizard                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lJob	  
																						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para Linux onde a barra e invertida                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If GetRemoteType() == 2 // REMOTE_LINUX  
					If ( SubStr( cMvDImpTaf, Len( cMvDImpTaf ), 1 ) <> "/" )
						cMvDImpTaf	+=	"/"
					EndIf
				Else
					If (SubStr( cMvDImpTaf, Len( cMvDImpTaf ), 1 ) <> "\" )
						cMvDImpTaf	+=	"\"
					EndIf
				EndIf   				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Leitura do caminho de onde serao lidos os arquivos de importacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
				cDirRead  := cMvDImpTaf 
												 																
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Crio dentro do diretorio apontado pelo cliente a patas de controle³
				//³de importacao com a Data de Importacao + codigo da filial         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cDirImp := cDirRead + DToS( dDataBase ) + "_" + StrTran( cFilAnt, " ", "" ) //+ "\"	
												                								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Crio o Diretorio de controle de importacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lMlToST2
	           	If FWMakeDir( cDirImp )
	                      				        					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Quando for Job a variavel aArq se refere a todos os arquivos .txt ( de importacao ) ³
						//³que estao dentro do caminho informado no parametro					    		   ³  
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
						aArq := Directory( cDirRead + "*.TXT" )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Caso nao seja possivel criar o diretorio o array aArq nao sera alimentado  ³
						//³e assim o processamento nao sera realizado, sera gravada informacao do erro³
						//³do Server via conout                                                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Else
						Conout( STR0014 + cValToChar( FError() ) ) //"Não foi possível criar o diretório. Erro: "
					EndIf
				Else
					If cTipImport == 3
						aArq := Directory( cDirRead + "*.xml" )
					Else
						
						If Len(aParam) == 3
							aArq := Directory( cDirRead + aParam[3] )
						Else
							aArq := Directory( cDirRead + "*.TXT" )
						EndIf
						
					EndIf
				EndIf		
														                            																					
			Else
				cDirRead  := aWizard[ 1, 1 ]  
				    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|Para rotina visual o caminho informado na wizard ja eh o  ³
				//| proprio arquivo a ser importado                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				Aadd( aArq, { cDirRead } )
			EndIf                        						
            
			If lMlToST2
				If !lJob
					If cTipImport==2
						FWMsgRun(,{|| lProcess := FMileToST2(cDirRead,aArq,lJob,@aFilInt) },,STR0036 ) //"Executando Importação dos arquivos... "
						If lProcess
							//guardo a empresa logada
						
/*							aAdd( aEmpAux , { cEmpAnt , cFilAnt } )
							//chamar as empresas que foram logadas
							DbSelectArea('C1E')
							DbSetOrder(1)
							For nFilSel:=1 to len(aFilInt)
								If C1E->(MsSeek(xfilial('C1E')+ aFilInt[nFilSel]))
									IF !(Empty(C1E->C1E_FILTAF))							
										If SM0->( MsSeek( cEmpAnt + C1E->C1E_FILTAF , .T. ) )
											cFilAnt	:=	FWGETCODFILIAL*/
											//Parte comentada acima e abaixo serve para integrar n filiais
											//Conforme alinhamento com a Inovação
											// deve integrar no taf apenas a filial corrente
											//para utilizar a parte comentada é necessario ajuste no tafticket
											TAFAInteg({},2,,@lOk)
/*										EndIF	
									EndIf
								EndIF		
							End
							DbCloseArea('C1E')
							//Termino da chamado
							//Restauro a filial que estava logado no inicio do processo
							SM0->( MsSeek( aEmpAux[ 1 , 1 ] + aEmpAux[ 1 , 2 ] , .T. ) )
							cFilAnt	:=	FWGETCODFILIAL*/
						Else
							lOk := .F.
						EndIf
					ElseIf cTipImport == 3
						cDrive:=	""
						cPath:=	""
						cNewFile:=	""
						cExt	:=	""					
						SplitPath(	cDirRead,;			//-> cArquivo
							@cDrive,;		//-> cDrive
							@cPath,;		//-> cDiretorio
							@cNewFile,;		//-> cNome
							@cExt)			//-> cExtensao
				
						TAFAInteg({},6,cDrive+cPath,@lOk,,,'3')
						IIf(lOk,TAFAInteg({},2,,@lOk,,,'3'),.F.)
					EndIf
					If lOk .And. Aviso( "Importação MILE", "Desejar realizar o processo de validação ?", { "Sim", "Não" }, 2 ) == 1
						TAFAInteg({},3)
					EndIf
					If lOk .And. cTipImport == 2 .And. Aviso( "Monitor de Integração", "Integração finalizada, deseja visualizar o monitor de integração ?", { "Sim", "Não" }, 2 ) == 1
							TAFTicket(.T.)
					EndIf
				Else
					If cTipImport == 3
						TAFAInteg({6,,,cEmpAnt,cEmpFil,,'3'},,,@lOk)
					ElseIf cTipImport == 2
						FMileToST2(cDirRead,aArq,lJob,aParam)
					EndIf
				EndIf
			Else 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa a importacao para todos os arquivos de importacao ³
				//³encontrados                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len( aArq )   
								
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Alimento variavel cDirRead com o arquivo txt que sera importado³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lJob
					
						cIdOper	:= ""															 					 						
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Seto para que a laitura do arquivo seja de dentro da pasta de ³
						//³controle de importacao                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cFileImp := cDirRead + aArq[ nX, 1 ]						 																			
					Else
						cFileImp := aArq[ nX, 1 ]
					EndIf
	                
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se nao for Job verifico se o caminho informado na Wizard existe³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lJob .Or. File( cFileImp )	
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Alimenta a tabela de importacao XXJ caso a mesma nao esteja³
						//³populada                                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If A500GerXXJ()	
							                                                
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Variavel que indica se o processamento eh Multhi Thread ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							lMultiTrd := !Empty( nQtdTrd ) 
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se for multhithread cria todas as tabelas do TAF           ³
							//³Isso evita problemas de concorrencia em criacao de tabelas ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
							If lMultiTrd
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Caso nao seja Job possor usar a funcao FWMsgRun³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !lJob
									FWMsgRun(,{ || TafCreateTab() } ,  , STR0015 ) //"Criando tabelas do módulo SIGATAF"
								Else							
									TafCreateTab()
								EndIf
							EndIf 												
														
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se for multi-thead, abre e configura FWIPCWAIT ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lMultiTrd    													
								oIPC := FWIPCWait():New( "MILEMVCIMP", 10000 )
								oIPC:SetThreads( nQtdTrd ) 
								oIPC:SetEnvironment( cEmpAnt, cFilAnt )							
								oIPC:Start( "FWMileMulti" )						
							EndIf
	
		                	If FwMakeDir( "\out" )
			                   ConOut(cFileImp + " " + Str(Len(aLayout)))
				                aArqGerados := MileSplitFile(cFileImp,aLayout,"\out","T001",.T.)
								
								For nX := 1 to Len(aArqGerados)
		
									Conout("Layout:"+ aArqGerados[nx][1] + " - Arquivo:"+ aArqGerados[nx][2])
				                						
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Processando os Layouts de importacao³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									//For nlY:=1 To Len( aLayout )
																	
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Zera Variavel de controle de inconssitencia de erros³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										cIDOperation	:=	''
					                    		                    		
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Seto os parametros para utilizacao da rotina de importacao³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										_aParametros := { cEmpAnt, cFilAnt, aArqGerados[nx][1],aArqGerados[nx][2], lOk}   					
					                    							
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Funcao de importacao dos Layouts³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										A500ProcMILE( _aParametros , @cIDOperation, oIpc )
																	
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Controle de inconsistencias encontradas³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If !Empty( cIDOperation )
											cIdOper	+=	cIDOperation + ','
																			
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³1 = TAFA050, se tiver erro no cadastro de empresa aborto tudo.³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											If nlY == 1		
												Exit
											EndIf
										EndIf
										lSucesso := .T.
									//Next
								Next nX		
							EndIf
	
						EndIf
											
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Encerra o IpcWait e zera o objeto ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lMultiTrd  
							oIPC:Stop()
							oIPC := Nil
						EndIf 		 
						
						If lJob 
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Neste momento copio o arquivo do caminho original para a pasta³
							//³de controle de importacao                                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							 If !( __CopyFile( cDirRead + aArq[ nX, 1 ] , cDirImp + aArq[ nX, 1 ] ) )					 	
								Conout( STR0016 + cValToChar( FError() ) ) //"Erro ao copiar arquivo. Erro: "
								Exit					 	
							 Else 						 	     
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Caso Exista inconsistencia na importacao³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							 	If !Empty( cIdOper )
								 								 	
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Monta novo nome do arquivo com o protocolo do erro no nome³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								 	cNomArq := cDirImp + SubStr( aArq[ nX, 1 ], 1 , Len( aArq[ nX, 1 ] ) - 4 ) + "_" + 	Alltrim( StrTran( cIdOper, ",", "_" ) ) 
	                                								
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Renomeia o arquivo com inconsistencia³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								 	If FRename( cDirImp + aArq[ nX, 1 ], Substr( cNomArq, 1, Len( cNomArq ) - 1 ) + ".txt" ) < 0
										Conout( STR0017 + cValToChar( FError() ) ) //"Erro ao renomear o arquivo. Erro: "
										Exit					 							 		
								 	EndIf   
								 EndIf
							 EndIf
							 
							If !FCLOSE(cDirRead + aArq[ nX, 1])
								Conout("Erro ao fechar o arquivo. Erro " +  cValToChar( FError()))
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Caso nao seja possivel deletar o arquivo de origem aborto a operacao³
							//³de importacao e indico o erro no server via conout                  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If FErase( cDirRead + aArq[ nX, 1 ] ) < 0									
								Conout( STR0018 + cValToChar( FError() ) ) // "Erro ao apagar arquivo de origem. Erro: "
								Exit
							EndIf						
						EndIf
																		
					Else
						ApMsgStop( STR0011 ) //"Problema encontrado ao carregar o arquivo! Arquivo nao existe no caminho informado!"
					EndIf  														
				Next 
			EndIf
			ctime += CRLF + DTOS(date()) + "-" + time()
			Conout( ctime )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Neste momento quando chamada da funcao foi realizada pelo          ³
			//³usuario exibo as inconsistencias encontradas, caso contrario apenas³
			//³encerro o processamento do Job.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lJob
				If !Empty( cIdOper ) 				
					If TAFAviso( STR0019 , STR0020 + CRLF + CRLF + STR0021 + CRLF + CRLF + STR0022 + CRLF + CRLF + StrTran( cIdOper , ',' , CRLF ) , { "Sim" , 'Não' } , 3 ) == 1		//'Atenção!!!' # "O arquivo não foi processado corretamente, pois foram encontradas inconsistências nos registros informados." #	"Os códigos dessas inconsistências estão relacionadas abaixo para consultas futuras no Painel de Inconsistências." # 'Deseja visualizar essas inconsistências agora ?'			
						CFGA650( "XXE_IDOPER $ '" + cIdOper + "'" )						
					Else 
						TAFAviso( STR0019 , STR0023 + CRLF + CRLF + StrTran( cIdOper , ',' , CRLF ) , { STR0024 } , 3 ) //'Atenção!!!' # "Para futura pesquisa das inconsistências, utilizar os códigos das ocorrências abaixo."
					EndIf
				Else
					If lSucesso .And. cTipImport == "1"
						MsgInfo( STR0025 )
					EndIf									
				EndIf
			EndIf				
		Else
			ApMsgStop( STR0009 ) //"Problema encontrado ao carregar o profile! Tente novamente!"
		EndIf
	Else
   		ApMsgStop( STR0010 ) //"Processamento cancelado."
	EndIf
EndIf	

Return ( lOk )

//-------------------------------------------------------------------     
/*/{Protheus.doc} A500Wizard   

Funcao responsavel pela montagem do Wizard da rotina

@param 
cNomWiz - Nome do Wizard utilizado no processamento dos layouts

@return 
lRet - Flag de sucesso de processamento, .T. = Wizard concluido com sucesso, .F. = Assistente cancelado

@author Rodrigo Aguilar
@since 12/09/2012
@version P11  
   
/*/
//------------------------------------------------------------------- 
Static Function A500Wizard ( cNomWiz ) 
                              
Local	cTitObj1		:=	""
Local	aTxtApre		:=	{}
Local	aPaineis		:=	{}
Local  aItens			:= {}
Local	lRet			:=	.T.

aAdd ( aTxtApre , STR0001 ) //"Rotina de Importação do Layout TAF - Totvs Automação Fiscal"
aAdd ( aTxtApre , "" )	
aAdd ( aTxtApre , STR0002 ) //"Preencha corretamente as informações solicitadas."
aAdd ( aTxtApre , STR0003 ) //"Informações necessárias para a importação do arquivo texto."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando Wizard ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aAdd ( aPaineis , {} )
nPos	:=	Len ( aPaineis )
aAdd ( aPaineis[nPos] , STR0004 ) //"Preencha corretamente as informações solicitadas."
aAdd ( aPaineis[nPos] , STR0005 ) //"Parâmetros da importação"
aAdd ( aPaineis[nPos] , {} )

aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})


cTitObj1	:=	STR0026 //"Selecione o Arquivo para importação:"				
aItens:= {"2-Importa TXT - Layout TOTVS","3-Importa XML - Layout eSocial"}


aAdd (aPaineis[nPos][3], {1,cTitObj1,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,,,.T.}) 
aAdd (aPaineis[nPos][3], {0,,,,,,,});					aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {1,STR0029,,,,,,});			aAdd (aPaineis[nPos][3], {3,,,,,aItens,,,,,,,{"xFunVldWiz","TAFA500-DIR"}} );  //"Método de Importação ?"

aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})

lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} A500ProcMILE

Funcao responsavel pelo processamento do layout MILE na sequencia de
sua chamada.

@param _aParametros   - Parametros necessarios para o Processamento
@param cIDOperation   - Variavel de controle de erros
@param oIpc 		  - Objeto de Controle de importacao

@Return 
lOk - Indica se foi finalizado o processamento ou nao

@author Rodrigo Aguilar
@since 12/09/2012
@version P11     

/*/
//-------------------------------------------------------------------     
Function A500ProcMILE( _aParametros , cIDOperation, oIpc )

Local   oFWMILE	  :=	Nil 
         
Local   cEmp      := _aParametros[1] 
Local   cFil      := _aParametros[2] 
Local   aLay	    := _aParametros[3]
Local   cFileImp  := _aParametros[4]
Local   lOk       := _aParametros[5]   
Local   lJob      := .F.

Default	cIDOperation:=	''

If lJob
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta Job para nao consumir licencas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RpcSetType(3)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta job para empresa filial desejada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RpcSetEnv( cEmp, cFil,,,"TAF")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializo o componente MILE e processo todos os layouts disponiveis e configurados no array "aLayout"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oFWMILE := FWMILE():New()	
	oFWMILE:SetInterface( !lJob )
	oFWMILE:SetSimulation( .F. )
	oFWMILE:SetTXTFile( cFileImp )
	oFWMILE:SetLayout( aLay )
	If( oFWMILE:Activate() )
	
		oFWMILE:Import(oIpc)
		If !( lOk := !oFWMILE:Error() )
			cIDOperation:= oFWMILE:GetIdOperation()
		EndIf
		oFWMILE:DeActivate()
	EndIf
EndIf        

Return ( lOk )

//-------------------------------------------------------------------     
/*{Protheus.doc} A500Logs   

Funcao responsavel montar a tela de consulta de LOG. Chamada atraves do MENU.

@author Rodrigo Aguilar
@since 12/09/2012
@version P11  
   
/*/
//-------------------------------------------------------------------
Function A500Logs()

Local 	cNomWiz	:=	"A500Log"
Local	aWizard	:=	{}


If A500WizLog( cNomWiz )
	If XFUNLoadProf( cNomWiz , @aWizard )
		
		If Empty( aWizard[1,1] )
			CFGA650( "XXE_IDOPER <> ' ' " )
		Else
			CFGA650( "XXE_IDOPER $ '" + AllTrim( aWizard[1,1] ) + "'" )
		EndIf
		
	EndIf
EndIf
Return

//-------------------------------------------------------------------     
/*/{Protheus.doc} A500WizLog   

Funcao responsavel pela montagem do Wizard da rotina

@param cNomWiz - Nome do Wizard utilizado no processamento dos layouts

@return lRet - Flag de sucesso de processamento, .T. = Wizard concluido com sucesso, .F. = Assistente cancelado

@author Rodrigo Aguilar
@since 12/09/2012
@version P11  
   
/*/
//------------------------------------------------------------------- 
Static Function A500WizLog ( cNomWiz ) 
                              
Local	cTitObj1		:=	""
Local	aTxtApre		:=	{}
Local	aPaineis		:=	{}
Local	lRet			:=	.T.

aAdd ( aTxtApre , STR0030 ) //"Painel de Inconsistencias" 
aAdd ( aTxtApre , "" )	
aAdd ( aTxtApre , STR0031 ) //"Painel de consulta das inconsistencias da importação"
aAdd ( aTxtApre , STR0032 ) //"Esta funcionalidade tem como objetivo apresentar todas as inconsitências encontradas durante o processo de importacao do arquivo texto formatado conforme exigências do layout TAF."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando Wizard ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aAdd ( aPaineis , {} )
nPos	:=	Len ( aPaineis )
aAdd ( aPaineis[nPos] , STR0033) //"Preencha corretamente as informações solicitadas."
aAdd ( aPaineis[nPos] , STR0034 ) //'O campo abaixo deve ser preenchido com os códigos das inconsistências obtidos durante o processo de importação. Caso não se tenha esses códigos, pode deixar o campo em <BRANCO>, assim todos as inconsistências serão apresentadas.' 
aAdd ( aPaineis[nPos] , {} )

aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})

cTitObj1	:=	STR0035 //"Informe os códigos"				

aAdd (aPaineis[nPos][3], {1,cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {2,,,1,,,,999,,}) 

aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})

lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz )

Return lRet 


//------------------------------------------------------------------- 
/*/{Protheus.doc} TafCreateTab 

Funcao para criar todas as tabelas do TAF em multithread 
Isso evita que uma thread caia porque a tabela esta sendo criada em outra 

@return nil 

@author 
@since 09/05/2012
@version P11   
      
/*/                                                         
//-------------------------------------------------------------------
Static Function TafCreateTab() 

Local aArea := GetArea() 
Local cAliasSX2 := GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre um outro SX2 para ler todas as tabelas ( nao filtrado )      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OpenSxs(,,,,,cAliasSX2,"SX2" + cEmpAnt + "0",,.F.,,,.F.) 
		  
DbSetIndex("SX2" + cEmpAnt + "0" )       

( cAliasSX2 )->( dbSetOrder( 1 ) ) 
( cAliasSX2 )->( dbSeek( "C00", .T. ) )

While !( cAliasSX2 )->( Eof() ) .And. ( cAliasSX2 )->X2_CHAVE < "CA1" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Da um dbselectarea para forcar a criacao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				 
    dbSelectArea( ( cAliasSX2 )->X2_CHAVE ) 
    
    ( cAliasSX2 )->( dbSkip() ) 
EndDo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo e apaga o indice                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
( cAliasSX2 )->( dbCloseArea() )  

RestArea( aArea ) 

Return() 

//----------------------------------------------------------------------
/*/{Protheus.doc} FMileToST2
Envia as informações do arquivo texto para a tabela TAFST2

@author Evandro dos Santos Oliveira
@since 21/04/2015
@version 1.0	

@param cDirRead	- Path do Arquivo
@param aArq 	  	- Array com nome dos arquivos
@param lJob 	  	- Verifica se é Job
@param nQtdTrd  	- Quantidade de Threads

@return Nil
/*/
//------------------------------------------------------------------------
Static Function FMileToST2(cDirRead,aArq,lJob,aFilInt)

	Local cMvDImpTaf 		:= ""	
	Local cArqTxt			:= ""
	Local nHandle			:= 0
	Local cBuffer			:= ""
	Local cEmpTaf			:= ""
	Local aLinha			:= {}
	Local oHash			:= Nil
	Local cValue			:= ""
	Local cChannel		:= ""
	Local cMsg				:= ""
	Local aTopInfo		:= {}
	Local aTabConf 		:= {}
	Local nHdlTaf			:= 0 
	Local aErros			:= {}
	Local lConn			:= .F.
	Local cQuebra			:= ""
	Local nX				:= 0
	Local nSeqChv			:= 1
	Local aRotinas		:= {} 
	Local aPath			:= {}
	Local cArqOut			:= ""
	Local cST2TAB			:= "TAFST2"
	Local cTCBuild  		:= "TCGetBuild" 	// Nome da funcao para verificao da Build 
	Local cBarra			:= ""
	Local cKey				:= "" 
	Local cDirProc		:= ""
	Local cDirFinz		:= ""
	Local cArqFinz		:= ""
	Local cAuxExt			:= ""
	Local cAuxFile		:= ""
	Local cTicket			:=	TAFGTicket()
	Local dDtTicket		:=	Date()
	Local cHrTicket		:=	Time()
	Local lProcess		:=	.F.
	Local nCopyFile		:= 0
	Local nTamRot			:= 0
	Local nTamFis			:= 0
	Local nTamEcf	       := 0
	Local nTamReinf		:= 0
	Local aTafFis			:= 0
	Local aTafEcf			:= 0
	Local aTafReinf		:= 0
	
	Default lJob := .F.
         
	If FindFunction(cTCBuild)
		cTopBuild := &cTCBuild.()
	EndIf
	cBancoDB := Upper(AllTrim(TcGetDB()))	
	cST2Alias	:= GetNextAlias()    
	
	aTafFis := tafRotinas(,,.T.,1)
	aTafEcf := tafRotinas(,,.T.,3)
	aTafReinf := tafRotinas(,,.T.,5)
	    
	nTamFis := Len( aTafFis )
	nTamEcf := Len( aTafEcf )
	nTamReinf := Len(aTafReinf)
	
	Aadd(aRotinas, aTafFis)
	Aadd(aRotinas, aTafEcf)
	Aadd(aRotinas, aTafReinf)
	
	
	//aRotinas := Array( ( nTamFis + nTamEcf + nTamReinf ), 5 )

	//aCopy( aTafFis, aRotinas, 1, nTamFis, 1 )
	//nTamRot += nTamFis

	//aCopy( aTafEcf, aRotinas, 1, nTamEcf, nTamRot + 1 )
	//nTamRot += nTamEcf

	//aCopy( aTafReinf, aRotinas, 1, nTamReinf, nTamRot + 1 )
	
	
	
	aTabConf 		:= xTAFGetStru("TAFST2")
	aTopInfo		:= FWGetTopInfo()
	
	For nX := 1 To Len(aArq)
		
		ConOut("Importando ... " +  AllTrim(Str(nX)))
		
		If isSrvUnix()
			aPath		:= Str2Arr(aArq[ nX, 1 ],"/")
			cBarra 	:= "/"
		Else
			aPath	 	:= Str2Arr(aArq[ nX, 1 ],"\")
			cBarra  	:= "\"
		EndIf
		
		cDirProc	:= cBarra + "out" + cBarra + "InProc"
		cDirFinz	:= cBarra + "out" + cBarra + "Imported"
		
		If !lJob
			cArqTxt := aArq[ nX, 1 ]
		ELse
			cArqTxt := cDirRead + aArq[ nX, 1 ]
		EndIf
		
		If File(cArqTxt)
			/*+-----------------------------------------------------+
			  | Copia o arquivo para pasta de processamento, antes  |
			  | verifico se o arquivo não está em uso.		    	|
			  +-----------------------------------------------------+*/ 
			If FVerExcl(cArqTxt)
				If FwMakeDir(cDirProc)
				
					//"Rotina de Importação do Layout TAF - Totvs Automação Fiscal"
					//"Para evitar duplicidade de importações, o arquivo " + cArqTxt
					//" está sendo enviado para um diretório interno do sistema."
					//"Para mais informações sobre a rotina manual de importação acesse: http://tdn.totvs.com/display/TAF/03.+Processamento+manual"
					
					If !lJob
						nCopyFile := TAFAviso( STR0001 , STR0059 + cArqTxt + STR0060 + CRLF + CRLF + STR0061 , {"Continua","Cancela"} , , STR0057 + aTail( aPath ) )
					Else
						nCopyFile := 1
					EndIf
					
					If nCopyFile == 1 .And. (__CopyFile( cArqTxt , cDirProc + cBarra + aTail(aPath))) 
						
						If FERASE(cArqTxt) <> -1

							FT_FUSE(cDirProc + cBarra + aTail(aPath))
							FT_FGOTOP()

								//Abre a Tabela TAFST2
								If !lConn
									lConn := xTAFCriaTB(,aTopInfo,cST2TAB,cST2Alias,__CRDD,aTabConf[1],aTabConf[2],cTopBuild,cBancoDB,.F.,lJob,@aErros, @nHdlTaf)        
							 	EndIf
								
							 	If lConn
							 	
							 		If FVldFil()
							 		
								 		Begin Transaction 
										
										//
										//O trecho dentro do laço funciona da seguinte forma:
										//  - Armazena e concatena o conteúdo que deve ser gravado em uma única linha da TAFST2
										//
										//  - Quando o laço chega em um registro de quebra, ou seja, um registro "pai" do Layout que deve ser
										//  gravado em outra linha da TAFST2, faço o RecLock e gravo o conteúdo que está em memória na variável cMsg
										//
										//  - Inicio novamente o processo de concatenção do conteúdo até a próxima linha "pai"
										//
										While ! FT_FEOF()
											
											//Armazeno o conteúdo da linha que está sendo lida do TXT
											cBuffer := FT_FREADLN()
											
											//Faço parser do conteúdo da linha em um array
											aLinha := Str2Arr(cBuffer,"|")
											
											//Trecho comentado, para que não afete a gravação da linha
											//cChannel := aLinha[2]
											
											//Identifico o registo de quebra, ou seja, pai na hierarquia
											cQuebra := FRetCanal(cBuffer)
											
											If aLinha[2]  == "T001"	
												cEmpTaf := aLinha[3]
												aadd(aFilInt,cEmpTaf)											
												cKey := DToS( dDataBase )+ StrTran(Time(), ":", "" ) +  StrTran( cFilAnt, " ", "" ) + "_" + StrZero(nSeqChv,10)
											ElseIf Empty(cEmpTaf)
												If lJob		 	
													ConOut(STR0045) //"Não encontrado layout T001 no inicio do arquivo"	
												Else
													ApMsgStop(STR0045) //"Não encontrado layout T001 no inicio do arquivo"
												EndIf
												Exit
											EndIF	
											
											//Procurando Registro Pai
											If (aScan(aRotinas[1], {|x| AllTrim(x[4]) == cQuebra } ) > 0) .Or. (aScan(aRotinas[2], {|x| AllTrim(x[4]) == cQuebra } ) > 0)
												If (!Empty(AllTrim(cMsg)))
													//Gravo Informações do registro Anterior
													If RecLock(cST2Alias,.T.) 
														(cST2Alias)->TAFFIL 		:= cEmpTaf 
														(cST2Alias)->TAFCODMSG 	:= "1"
														(cST2Alias)->TAFSEQ 		:= "001"
														(cST2Alias)->TAFTPREG 	:= cChannel
														(cST2Alias)->TAFKEY 		:= cKey
														(cST2Alias)->TAFMSG 		:= cMsg
														(cST2Alias)->TAFSTATUS 	:= "1"
														(cST2Alias)->TAFTICKET	:=	cTicket
														(cST2Alias)->TAFDATA		:=	dDtTicket
														(cST2Alias)->TAFHORA		:=	cHrTicket
														(cST2Alias)->(dbCommit(),MsUnLock()) 
														nSeqChv++
													EndIf
												EndIf
												cMsg 		:= cBuffer
												cChannel 	:= cQuebra
												cKey	  	:= DToS( dDataBase )+ StrTran(Time(), ":", "") + StrTran( cFilAnt, " ", "" ) + "_" + StrZero(nSeqChv,10)
											Else
												cMsg += CRLF + cBuffer
											EndIf
											
											FT_FSKIP()
										EndDo
									
										//Verifica se ficou alguma coisa na variável cMsg
										If !Empty(AllTrim(cMsg))
											If RecLock(cST2Alias,.T.) 
												(cST2Alias)->TAFFIL	 	:= cEmpTaf 
												(cST2Alias)->TAFCODMSG 	:= "1"
												(cST2Alias)->TAFSEQ 		:= "001"
												(cST2Alias)->TAFTPREG 	:= cChannel
												(cST2Alias)->TAFKEY 		:= cKey 
												(cST2Alias)->TAFMSG 		:= cMsg
												(cST2Alias)->TAFSTATUS 	:= "1"
												(cST2Alias)->TAFTICKET	:=	cTicket
												(cST2Alias)->TAFDATA		:=	dDtTicket
												(cST2Alias)->TAFHORA		:=	cHrTicket
												(cST2Alias)->(dbCommit(),MsUnLock()) 
											EndIf
										EndIf
										FT_FUse()
										cMsg := ""
										/*+-----------------------------------------------------+
										  | Copia o arquivo para pasta de arquivos processados, |
										  | se acontecer erro na cópia volto a transação	    	|
										  +-----------------------------------------------------+*/ 
										If FwMakeDir(cDirFinz)
											cAuxFile	:= Substr(aTail(aPath),1,AT(".",aTail(aPath))-1)
											cAuxExt	:= Substr(aTail(aPath),Len(cAuxFile)+2,Len(cAuxFile)+5)		
												
											cArqFinz := cDirFinz + cBarra +  cAuxFile + "_" + DToS( dDataBase )+ StrTran(Time(), ":", "" ) + "." +cAuxExt
											If ( __CopyFile( cDirProc + cBarra + aTail(aPath) , cArqFinz )) 
												If FERASE( cDirProc + cBarra  + cAuxFile + "." + cAuxExt)	== -1
													If lJob
														Conout(STR0039 + cValToChar( FError() )) //"Erro ao apagar arquivo em processamento. Erro: " 
													Else
														MsgInfo(STR0039 + cValToChar( FError() )) //"Erro ao apagar arquivo em processamento. Erro: " 
													EndIf
													DisarmTransaction()
												Else
													If lJob
														ConOut(aTail(aPath) + STR0040)
													Else
														MsgInfo(STR0041)
													EndIf
												EndIf
											Else
												ConOut(STR0042 + cDirProc + cBarra + STR0043 + cDirFinz + cBarra + "'") //"Erro ao Copiar arquivo do diretorio '"#"' para o diretorio '"
												DisarmTransaction()
											EndIf
										EndIf
										End Transaction 
										lProcess	:=	.T.
									Else
										//"O arquivo importado possui filiais não compatíveis com o Complemento de Empresa da filial logada."
										//"Necessário revisar os registros T001 do arquivo e/ou o Cadastro de Complemento de Empresa."
										//"Arquivo: " + cArqTxt
										//"O arquivo foi enviado ao diretório out\inproc do servidor."
										If lJob
											ConOut( STR0055 + STR0056 + STR0057 + cArqTxt + STR0058 )
										Else
											ApMsgStop( STR0055 + CRLF + CRLF + STR0056 + CRLF + CRLF + STR0057 + cArqTxt + CRLF + STR0058 )
										EndIf
									Endif
								Else
									If lJob
										ConOut(STR0044)//"Erro ao se conectar a tabela TAFST2"
									Else
										ApMsgStop(STR0044) //"Erro ao se conectar a tabela TAFST2"
									EndIf
								EndIf
							Else		
/*								If lJob		 	
									ConOut(STR0045) //"Não encontrado layout T001 no inicio do arquivo"	
								Else
									ApMsgStop(STR0045) //"Não encontrado layout T001 no inicio do arquivo"
								EndIf
							EndIf
						Else*/
							If lJob
								ConOut(STR0046 + cArqTxt + STR0047 + cValToChar( FError() )) //"Erro ao apagar arquivo '"# "Erro.       
							Else
								ApMsgStop(STR0046 + cArqTxt + STR0047 + cValToChar( FError() )) //"Erro ao apagar arquivo '"# "Erro. 
							EndIf	
						EndIf
					Else
						If lJob
							ConOut(STR0048 + cArqTxt + STR0049 + cDirProc + "'") //"Erro ao Copiar arquivo '"#"' para pasta de processamento '"
						Else
							ApMsgStop(STR0048 + cArqTxt + STR0049+ cDirProc + "'") //"Erro ao Copiar arquivo '"# "' para pasta de processamento '"
						EndIf
					EndIf		
				Else 
					If lJob
						ConOut(STR0050 + cDirProc ) //"Erro na criação do diretório: " 
					Else
						ApMsgStop(STR0050+ cDirProc) //"Erro na criação do diretório: " 
					EndIf
				EndIf
			Else
				If lJob
					ConOut(STR0051 + cArqTxt + STR0052) //" não pode ser aberto em modo exclusivo"         
				Else
					ApMsgStop(STR0051 + cArqTxt + STR0052) //" não pode ser aberto em modo exclusivo" 
				EndIf		
			EndIf		
		Else
			If lJob
				Conout(STR0053) //"Arquivo Inexistente" 
			Else
				ApMsgStop(STR0053) //"Arquivo Inexistente"
			EndIf	
		EndIf
	Next nX
	
	IIf (Len(aArq) == 0,STR0053 + cDirRead,.F.) //"Nenhum Arquivo encontrado em : " 
	
Return (lProcess)

//----------------------------------------------------------------------
/*/{Protheus.doc} FRetCanal
Retorna nome do Canal de acordo com a linha passada

@author Evandro dos Santos Oliveira
@since 21/04/2015
@version 1.0	

@param cLinha - Linha em processo

@return Nil
/*/
//------------------------------------------------------------------------
Static Function FRetCanal(cLinha)

	Local cCanal 	:= ""
	Local nPipe  	:= 0
	Local nI	 	:= 0
	
	For nI := 1 To Len(cLinha)
		If Substr(cLinha,nI,1) == "|"
			nPipe++
			If nPipe == 2
				Exit 
			EndIf
		Else
			cCanal += 	Substr(cLinha,nI,1)
		EndIf
	Next nI	
	
Return cCanal

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Informacoes de definicao dos parametros do schedule
@Return  Array com as informacoes de definicao dos parametros do schedule
		 Array[x,1] -> Caracter, Tipo: "P" - para Processo, "R" - para Relatorios
		 Array[x,2] -> Caracter, Nome do Pergunte
		 Array[x,3] -> Caracter, Alias(para Relatorio)
		 Array[x,4] -> Array, Ordem(para Relatorio)
		 Array[x,5] -> Caracter, Titulo(para Relatorio)

@author Evandro dos Santos Oliveira
@since  22/04/2015
@version 1.0

/*///----------------------------------------------------------------
Static Function SchedDef()

	Local aParam  := {}


	aParam := { "P";				//Tipo R para relatorio P para processo
	            ,"TAFMST2";		//Pergunte do relatorio, caso nao use passar ParamDef
	            ,;				//Alias
	            ,;				//Array de ordens
	            ,STR0037 } 		//Rotina para processamento de importacao de arquivos TXT

Return ( aParam )


//-------------------------------------------------------------------
/*/{Protheus.doc} FVerExcl
Verifica se o Arquivo não está em Uso

@author Evandro dos Santos Oliveira
@since  22/04/2015
@version 1.0

@param cArq   - Caminho do arquivo a ser verificado
@Return  lRet - Indica se o Arquivo está em uso

/*///----------------------------------------------------------------
Static Function FVerExcl(cArq)

	Local nHandle := 1
	Local lRet 	:= .F.


	nHandle := FOPEN(cArq,FO_EXCLUSIVE)
	lRet	 := IIf(nHandle < 0,.F.,.T.)
	FCLOSE(nHandle)
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FArrT500
Retorna o Array com os Layouts 

@author Evandro dos Santos Oliveira
@since  16/06/2015
@version 1.0

@Return  aLayout - Array com Layouts

/*///----------------------------------------------------------------
Function FArrT500()
Return(aLayout)

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldFil
Função responsável por validar se todas as filiais do arquivo que está sendo importado
são válidas, conforme de/para no Complemento de Empresa. 

@author Luccas Curcio
@since  07/06/2016
@version 1.0

@Return  lRet	-> Arquivo válido .T. / Arquivo inválido .F.

/*///----------------------------------------------------------------
static function FVldFil()

local	lRet	:=	.T.
local	cLinha	:=	''
local	cFilTAF	:=	''
local	aLinha	:=	{}

while !( ft_fEof() )
	
	//Armazeno o conteúdo da linha que está sendo lida do TXT
	cLinha := FT_FREADLN()
	
	//Faço parser do conteúdo da linha em um array
	aLinha := Str2Arr( cLinha , "|" )
	
	if aLinha[ 2 ]  == "T001"
	
		//caso não seja encontrada filial correspondente no Complemento de Empresa, aborta o processo
		cFilTAF	:=	fTAFGetFil( aLinha[ 3 ] )
		
		if empty( cFilTAF ) .or. cFilTAF <> cFilAnt
			lRet	:=	.F.
			exit
		endif
		
	endif
	
	ft_fSkip()
enddo

ft_fGoTop()

return lRet
