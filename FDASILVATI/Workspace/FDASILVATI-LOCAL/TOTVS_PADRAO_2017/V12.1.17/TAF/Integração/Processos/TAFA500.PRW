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
					  "TAFA207", "TAFA208",;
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
//------------------------------------------------------------------------
/*
Function TAFA500( aParam )

	Local oDlg 	  := Nil 
    Local oFolder := Nil 
	Local aCoors  := FWGetDialogSize( oMainWnd )
    Local aFolder := {}


	Define MsDialog oDlg From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel Title 'TESTE' 
		
	TButton():New(50,50, "botao 1",oDlg, {||retetete()}, 30, 12,,, .F., .T., .F.,, .F.,,, .F. )
	
	 Activate MsDialog oDlg Centered On Init Enchoicebar (oDlg,{||.T.,oDlg:End()},{||.T.,oDlg:End()},,,,,.F.,.F.,.F.,.T.,.F.,'PROFILE')

Return Nil

Function  retetete

	lOCAL CVAL := ""


	CVAL :=	cGetFile("Arquivo xml|*.xml", OemToAnsi( "Procurar" ), 0,"C:\", .F.,nOR(GETF_LOCALHARD, GETF_MULTISELECT), .T.,.T. ) 


return CVAL 
*/

Function TAFA500( aParam ) 

Local cNomWiz		as character
Local cDirRead	as character
Local cMVDImpTAF	as character
Local cOwner     	as character 
Local cFilTran     	as character 
Local nTipImport	as numeric
Local nX			as numeric
Local aWizard		as array
Local aArq			as array
Local aFilInt		as array
Local lOk			as logical
Local lJob			as logical
Local lMlToST2		as logical
Local lProcess		as logical
Local cDrive		as character
Local cPath			as character
Local cNewFile		as character
Local cExt			as character

Default aParam		:=	{}

cNomWiz		:=	"A500"
cDirRead	:=	""
cMVDImpTAF	:=	AllTrim( GetNewPar( "MV_DIMPTAF", "" ) )
nTipImport	:=	0
nX			:=	0
aWizard		:=	{}
aArq		:=	{}
aFilInt		:=	{}
lOk			:=	.T.
lJob		:=	Iif( IsBlind(), .T., .F. )
lMlToST2	:=	.T.
lProcess	:=	.F.
cOwner    	:= "" 
cFiltran   	:= "" 
cDrive 		:= ""
cPath 		:= ""
cNewFile 	:= ""
cExt 		:= ""

If Empty( cMVDImpTAF ) .and. lJob
	Conout( STR0013 ) //"Para processar via Job, deve-se informar o diretório de leitura dos arquivos de importação no parâmetro MV_DIMPTAF."
EndIf

//Se não for Job, monta o aWizard
If ( lJob .and. !Empty( cMVDImpTAF ) ) .or. A500Wizard( cNomWiz )

	//Se não for Job, confirmo o processamento com o usuário
	If lJob .or. ApMsgYesNo( "Confirma o processamento dos arquivos?" ) //"Confirma o processamento do Layout TAF ?"

		//Se não for Job, carrego as informações da Wizard
		If lJob .or. xFunLoadProf( cNomWiz, @aWizard )

			cTime := DToS( Date() ) + "-" + Time()

			If !lJob
				nTipImport := Val( SubStr( aWizard[1,2], 1, 1 ) )
				lMlToST2 := Iif( nTipImport > 1, .T., .F. )

				If nTipImport == 1
					MsgInfo( STR0038 + " MILE obsoleto para o processamento."  ) //"Modo de Integração"
				EndIf
			Else
				nTipImport := MV_PAR01
				lMlToST2 := Iif( nTipImport > 1, .T., .F. )
				ConOut( STR0038 + Iif( MV_PAR01 == 1, "MILE", Iif( MV_PAR01 == 2, "Layout Totvs", "e-Social" ) ) ) //"Modo de Integração"

				If nTipImport == 1
					ConOut( STR0038 + " MILE obsoleto para o processamento." ) //"Modo de Integração"
				EndIf
			EndIf

			//Caso seja Job, busco o caminho de leitura do parâmetro,
			//caso contrário, informação vem da Wizard
			If lJob
				//Tratamento para Linux onde a barra é invertida
				If GetRemoteType() == 2 //REMOTE_LINUX
					If ( SubStr( cMVDImpTAF, Len( cMVDImpTAF ), 1 ) <> "/" )
						cMVDImpTAF += "/"
					EndIf
				Else
					If ( SubStr( cMVDImpTAF, Len( cMVDImpTAF ), 1 ) <> "\" )
						cMVDImpTAF += "\"
					EndIf
				EndIf

				//Leitura do caminho de onde serão lidos os arquivos de importação
				cDirRead := cMVDImpTAF
												 																
				If nTipImport == 3
					aArq := Directory( cDirRead + "*.xml" )
				Else
					If Len( aParam ) == 3
						aArq := Directory( cDirRead + aParam[3] )
					Else
						aArq := Directory( cDirRead + "*.TXT" )
					EndIf
				EndIf
			Else

				cDirRead := aWizard[1,1]
				cOwner   := aWizard[1,3]				
				cFiltran := aWizard[1,4]
													
				//Para rotina visual o caminho informado na wizard já é o
				//próprio arquivo a ser importado
				If !GetRemoteType() == REMOTE_HTML
					aAdd( aArq, { cDirRead } )
				EndIf 

			EndIf

			aPaths := {}
			nX := 0
			cFileTemp := ""
			cDirTemp := "\tempTaf"
			lSuccess := .F. 
			cMsgErr := "" 

			If GetRemoteType() == REMOTE_HTML

				If (!ExistDir(cDirTemp))
					MakeDir(cDirTemp)
				EndIf

				If nTipImport == 3

					aPaths := getFileArray(cDirRead)

					For nX := 1 to Len(aPaths)

						cFileTemp:= aPaths[nX]

						lSuccess := CpyT2S(cFileTemp,cDirTemp, .T.)

						If (!lSuccess)
							nError:= FError()
							cMsgErr := " Erro na copia para o servidor: " + AllTrim(Str(nError)) 
						Else
							aAdd( aArq,{cFileTemp})
						Endif

						cFileTemp := ""
						cDrive := ""
						cPath := ""
						cNewFile := ""
						cExt := ""

					Next

				ElseIf nTipImport == 2

					lSuccess := CpyT2S(cDirRead,cDirTemp, .T.)

					If (!lSuccess)
						nError:= FError()
						cMsgErr := " Erro na copia para o servidor: " + AllTrim(Str(nError)) 
					Else

						SplitPath(	cDirRead,;	//cArquivo
									@cDrive,;	//cDrive
									@cPath,;	//cDiretorio
									@cNewFile,;	//cNome
									@cExt )		//cExtensao

						aAdd( aArq,{"\" +cNewFile + cExt})
					Endif
					
				EndIf 
			EndIf 

			If !Empty(cMsgErr)
				ApMsgStop(cMsgErr)
			Else
				If lMlToST2
					If !lJob
						If nTipImport == 2

							If GetRemoteType() == REMOTE_HTML
								cDirRead := cDirTemp
							EndIf 

							FWMsgRun( , { || lProcess := FMileToST2( cDirRead, aArq, lJob, @aFilInt ) },, STR0036 ) //"Executando Importação dos arquivos..."

							If lProcess
								TAFAInteg( {}, 2,, @lOk )
							Else
								lOk := .F.
							EndIf
						ElseIf nTipImport == 3

							If GetRemoteType() == REMOTE_HTML
								cPath := cDirTemp
							Else
								SplitPath(	cDirRead,;	//cArquivo
											@cDrive,;	//cDrive
											@cPath,;	//cDiretorio
											@cNewFile,;	//cNome
											@cExt )		//cExtensao
							EndIf

							TAFAInteg( {}, 6, cDrive + cPath, @lOk,,, "3",, cOwner, cFiltran )
							Iif( lOk, TAFAInteg( {}, 2,, @lOk,,, "3" ), .F. )
						EndIf

						If lOk .and. Aviso( "Validação de dados", "Desejar realizar o processo de validação ?", { "Sim", "Não" }, 2 ) == 1
							TAFAInteg( {}, 3 )
						EndIf

						If lOk .and. Aviso( "Monitor de Integração", "Integração finalizada, deseja visualizar o Monitor de Integração ?", { "Sim", "Não" }, 2 ) == 1
							TAFTicket( .T. )
						EndIf
					Else
						If nTipImport == 3
							TAFAInteg( { 6,,, aParam[1], aParam[2],, "3" },,, @lOk )
						ElseIf nTipImport == 2
							FMileToST2( cDirRead, aArq, lJob, aParam )
						EndIf
					EndIf
				EndIf

				cTime += CRLF + DToS( Date() ) + "-" + Time()
				ConOut( cTime )

			EndIf
		Else
			ApMsgStop( STR0009 ) //"Problema encontrado ao carregar o Profile! Tente novamente!"
		EndIf
	Else
		ApMsgStop( STR0010 ) //"Processamento cancelado."
	EndIf
EndIf

Return( lOk )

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
Local  aItens2       := {}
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

cTitObj1	:=	STR0026 //"Selecione o Arquivo para importação:"				
aItens := {"2-Importa TXT - Layout TOTVS","3-Importa XML - Layout eSocial"}

aAdd (aPaineis[nPos][3], {1,cTitObj1,,,,,,});		aAdd (aPaineis[nPos][3], {2,,,1,,,,,,.T.}) 
aAdd (aPaineis[nPos][3], {0,,,,,,,});				aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {1,STR0029,,,,,,});		aAdd( aPaineis[nPos][3], {3,,,,,aItens,,,,,,,{"xFunVldWiz","TAFA500-DIR"}} )  //"Método de Importação ?"
aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
aAdd (aPaineis[nPos][3], {1,STR0062,,,,,,});		aAdd (aPaineis[nPos][3], {2,,,1,,,,50});  //"ERP Proprietário"

aAdd (aPaineis[nPos][3], {0,,,,,,,});							aAdd (aPaineis[nPos][3], {0,,,,,,,})
aAdd (aPaineis[nPos][3], {1,STR0063,,,,,,});		aAdd (aPaineis[nPos][3], {2,,,1,,,,50});  //"Filial Origem da Transferencia"

lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz )

Return ( lRet )

//----------------------------------------------------------------------
/*/{Protheus.doc} FMileToST2
Envia as informações do arquivo texto para a tabela TAFST2

@author Evandro dos Santos Oliveira
@since 21/04/2015
@version 1.0	

@param cDirRead	- Path do Arquivo
@param aArq 	  	- Array com nome dos arquivos
@param lJob 	  	- Verifica se é Job

@return Nil
/*/
//------------------------------------------------------------------------
Static Function FMileToST2(cDirRead,aArq,lJob,aFilInt)

	Local cMVDImpTAF 		:= ""	
	Local cArqTxt			:= ""
	Local nHandle			:= 0
	Local cBuffer			:= ""
	Local cEmpTaf			:= ""
	Local aLinha			:= {}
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
	Local nCopyFile		:=	0
	Local nSmartSO      := 0
	Local nTAFSEQ       := 1
	Local nQtdLinhas    := 0
	
	Default lJob := .F.
         
	If FindFunction(cTCBuild)
		cTopBuild := &cTCBuild.()
	EndIf
	cBancoDB := Upper(AllTrim(TcGetDB()))	
	cST2Alias	:= GetNextAlias()          

	aAdd(aRotinas,TAFRtFis())
	aAdd(aRotinas,TAFRtECF())
	aTabConf 		:= xTAFGetStru("TAFST2")
	aTopInfo		:= FWGetTopInfo()
	
	For nX := 1 To Len(aArq)
		
		ConOut("Importando ... " +  AllTrim(Str(nX)))
		
		nSmartSO := GetRemoteType()
		If nSmartSO == 2 	//LINUX
			aPath		:= Str2Arr(aArq[ nX, 1 ],"/")
			cBarra 	:= "/"
		
		ElseIf nSmartSO == -1 //JOB
			If IsSrvUnix()
				aPath		:= Str2Arr(aArq[ nX, 1 ],"/")
				cBarra 	:= "/"
			Else
				aPath	 	:= Str2Arr(aArq[ nX, 1 ],"\")
				cBarra  	:= "\"
			EndIf
		
		Else			//WINDOWS
			aPath	 	:= Str2Arr(aArq[ nX, 1 ],"\")
			cBarra  	:= "\"
		EndIf
		
		//conforme orientação do frame não é preciso tratar as barras. Quando tratadas, ocorre erro no FwMakeDir
		cDirProc	:= "\out\inproc"
		cDirFinz	:= "\out\imported"
		
		If !lJob .And. nSmartSO != REMOTE_HTML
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
					
					If nCopyFile == 1 .And. (__CopyFile( cArqTxt , cDirProc +"\" + aTail(aPath))) 
						
						If FERASE(cArqTxt) <> -1

							FT_FUSE(cDirProc + "\" + aTail(aPath))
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
											IF(Len(cBuffer) >= 1023)
												FT_FSKIP()
												cBuffer += FT_FREADLN()
											EndIf
											
											nQtdLinhas++
											
											//Faço parser do conteúdo da linha em um array
											aLinha := Str2Arr(cBuffer,"|")
											
											//Trecho comentado, para que não afete a gravação da linha
											//cChannel := aLinha[2]
											
											//Identifico o registo de quebra, ou seja, pai na hierarquia
											cQuebra := FRetCanal(cBuffer)
											
											If Len( aLinha ) > 1  // Prevenção de erro de linha vazia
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
												If (aScan(aRotinas[1], {|x| AllTrim(x[5]) == cQuebra } ) > 0) .Or. (aScan(aRotinas[2], {|x| AllTrim(x[5]) == cQuebra } ) > 0)
													If (!Empty(AllTrim(cMsg)))
														//Gravo Informações do registro Anterior
														If RecLock(cST2Alias,.T.)
															(cST2Alias)->TAFFIL 		:= cEmpTaf 
															(cST2Alias)->TAFCODMSG 		:= "1"
															(cST2Alias)->TAFSEQ 		:= STRZERO(nTAFSEQ,3)
															(cST2Alias)->TAFTPREG 		:= cChannel
															(cST2Alias)->TAFKEY 		:= cKey
															(cST2Alias)->TAFMSG 		:= cMsg
															(cST2Alias)->TAFSTATUS 		:= "1"
															(cST2Alias)->TAFTICKET		:=	cTicket
															(cST2Alias)->TAFDATA		:=	dDtTicket
															(cST2Alias)->TAFHORA		:=	cHrTicket
															(cST2Alias)->(dbCommit(),MsUnLock()) 
															nSeqChv++
															nTAFSEQ := 1
														EndIf
													EndIf
													cMsg 		:= cBuffer
													cChannel 	:= cQuebra
													cKey	  	:= DToS( dDataBase )+ StrTran(Time(), ":", "") + StrTran( cFilAnt, " ", "" ) + "_" + StrZero(nSeqChv,10)
												Else
													If nQtdLinhas > 5000
														If (!Empty(AllTrim(cMsg)))
															//Gravo Informações do registro Anterior
															If RecLock(cST2Alias,.T.)
																(cST2Alias)->TAFFIL 		:= cEmpTaf 
																(cST2Alias)->TAFCODMSG 		:= "1"
																(cST2Alias)->TAFSEQ 		:= STRZERO(nTAFSEQ,3)
																(cST2Alias)->TAFTPREG 		:= cChannel
																(cST2Alias)->TAFKEY 		:= cKey
																(cST2Alias)->TAFMSG 		:= cMsg
																(cST2Alias)->TAFSTATUS 		:= "1"
																(cST2Alias)->TAFTICKET		:=	cTicket
																(cST2Alias)->TAFDATA		:=	dDtTicket
																(cST2Alias)->TAFHORA		:=	cHrTicket
																(cST2Alias)->(dbCommit(),MsUnLock())
																nTAFSEQ++
															EndIf
														EndIf													
														cMsg 		:= cBuffer
														nQtdLinhas  := 1													
													Else
														cMsg += CRLF + cBuffer
													EndIf												
												EndIf
											EndIf
											FT_FSKIP()
										EndDo
									
										If !Empty(cEmpTaf)
											//Verifica se ficou alguma coisa na variável cMsg
											If !Empty(AllTrim(cMsg))											
												If RecLock(cST2Alias,.T.)											 	
													(cST2Alias)->TAFFIL	 	:= cEmpTaf 
													(cST2Alias)->TAFCODMSG 	:= "1"
													(cST2Alias)->TAFSEQ 		:= STRZERO(nTAFSEQ,3)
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
													
												cArqFinz := cDirFinz + "\" +  cAuxFile + "_" + DToS( dDataBase )+ StrTran(Time(), ":", "" ) + "." +cAuxExt											 
												If ( __CopyFile( cDirProc + "\" + aTail(aPath) , cArqFinz )) 
													If FERASE( cDirProc + "\" + cAuxFile + "." + cAuxExt)	== -1
														If lJob
															Conout(STR0039 +" " +cValToChar( FError()))
															Conout(STR0039 + cValToChar( FError() )) //"Erro ao apagar arquivo em processamento. Erro: " 
														Else
															Conout(STR0039 +" " +cValToChar( FError()))
															MsgInfo(STR0039 + cValToChar( FError() )) //"Erro ao apagar arquivo em processamento. Erro: " 
														EndIf
														DisarmTransaction()
													Else
														If lJob
															Conout(STR0040 +" " +cValToChar( FError()))
															ConOut(aTail(aPath) + STR0040)
														Else
															Conout(STR0041 +" " +cValToChar( FError()))
															MsgInfo(STR0041)
														EndIf
													EndIf
												Else
													Conout(STR0042 +" " +cValToChar( FError()))
													ConOut(STR0042 + cDirProc + cBarra + STR0043 + cDirFinz + cBarra + "'") //"Erro ao Copiar arquivo do diretorio '"#"' para o diretorio '"
													DisarmTransaction()
												EndIf
											EndIf
											
												lProcess	:=	.T.
										Else		
											lProcess	:=	.F.										
										EndIf
										End Transaction 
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
								Conout(STR0046 +" " +cValToChar( FError()))
								ConOut(STR0046 + cArqTxt + STR0047 + cValToChar( FError() )) //"Erro ao apagar arquivo '"# "Erro.       
							Else
								Conout(STR0046 +" " +cValToChar( FError()))
								ApMsgStop(STR0046 + cArqTxt + STR0047 + cValToChar( FError() )) //"Erro ao apagar arquivo '"# "Erro. 
							EndIf	
						EndIf
					Else
						If lJob
							Conout(STR0048 +" "+cValToChar( FError()))
							ConOut(STR0048 + cArqTxt + STR0049 + cDirProc + "'") //"Erro ao Copiar arquivo '"#"' para pasta de processamento '"							
						Else
							Conout(STR0048+" "+cValToChar( FError()))
							ApMsgStop(STR0048 + cArqTxt + STR0049+ cDirProc + "'") //"Erro ao Copiar arquivo '"# "' para pasta de processamento '"							
						EndIf
					EndIf		
				Else 
					If lJob
						Conout(STR0050 + " " +cValToChar( FError()))
						ConOut(STR0050 + cDirProc ) //"Erro na criação do diretório: "						 
					Else
						Conout(STR0050 + " " +cValToChar( FError()))
						ApMsgStop(STR0050+ cDirProc) //"Erro na criação do diretório: "						 
					EndIf
				EndIf
			Else
				If lJob
					Conout(STR0051 + " " +cValToChar( FError()))
					ConOut(STR0051 + cArqTxt + STR0052) //" não pode ser aberto em modo exclusivo"					         
				Else
					Conout(STR0051 + " " +cValToChar( FError()))
					ApMsgStop(STR0051 + cArqTxt + STR0052) //" não pode ser aberto em modo exclusivo"					 
				EndIf		
			EndIf		
		Else
			If lJob
				Conout(STR0053+ " " + cValToChar( FError()))
				Conout(STR0053) //"Arquivo Inexistente" 
			Else
				Conout(STR0053+ " " + cValToChar( FError()))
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
		
	If "|T001|" $ FT_FREADLN()   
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
	EndIf
	
	ft_fSkip()
enddo

ft_fGoTop()

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldFil
Função responsável por validar se todas as filiais do arquivo que está sendo importado
são válidas, conforme de/para no Complemento de Empresa. 

@author Luccas Curcio
@since  07/06/2016
@version 1.0

@Return  lRet	-> Arquivo válido .T. / Arquivo inválido .F.

/*///----------------------------------------------------------------
Static Function getFileArray(cText)

	Local aFiles := {}

	If (AT(" | " , cText) != 0)
		aFiles := StrTokArr2(cText, " | ")
	Else
		aFiles := {cText}
	Endif

Return aFiles
