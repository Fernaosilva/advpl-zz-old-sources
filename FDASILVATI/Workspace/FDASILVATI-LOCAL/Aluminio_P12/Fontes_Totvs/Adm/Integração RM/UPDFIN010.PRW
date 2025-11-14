#Include "PROTHEUS.ch"
#Include "APWIZARD.ch"
#Include "FILEIO.ch"
#Include "UpdFin010.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑณ     Integracao Protheus x Classis Net - Sincronizacao de Dados        ณฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun??o	 ณU_UpdF010   ณ Autor ณ Alberto Deviciente  ณ Data ณ 03/11/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri??o ณ Rotina de Sincronizacao da dados entre Protheus e Classis  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ U_UpdF010()                                  			  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ        													  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntSincro 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function UpdF010()
Local cMsg := ""  

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil

Private aArqUpd	 := {}
Private oMainWnd
Private aVerCache 	:= {}

//Variavls utilizadas para controle de conexao das base (Protheus e RM) atraves do TOP
Private nAmbCLASSIS
Private nAmbTOP
Private cTopDataBase:= ""
Private cBaseRM 	:= ""
Private cTopServer 	:= ""
Private lTopOk   	:= .T.
Private cAlias 		:= GetNextAlias()
Private cQuery 		:= ""
Private cIniFile 	:= GetAdv97()
Private cLastConn	:= ""
Private cProtect
Private nPort


Set Dele On

cMsg += STR0001 					//"Este programa tem como objetivo sincronizar dados "
cMsg += STR0002 +CHR(13)+CHR(10) 	//"referente a Integra็ใo Protheus x Classis Net."
cMsg += STR0003						//"Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0004 					//"Fa็a um backup dos dicionแrios e base de dados antes do processamento!" 

oMainWnd := MSDIALOG():Create()
oMainWnd:cName := "oMainWnd"
oMainWnd:cCaption := STR0005 //"Rotina de Sincroniza็ใo de Dados - Integra็ใo Protheus x Classis Net"
oMainWnd:nLeft := 0
oMainWnd:nTop := 0
oMainWnd:nWidth := 540
oMainWnd:nHeight := 250
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit := {|| if( Aviso( STR0006, cMsg, {STR0007, STR0008}, 2 ) == 2 , (PxCSinMain(), oMainWnd:End()), ( MsgAlert( STR0009), oMainWnd:End() ) ) }


oMainWnd:Activate()
                                
                                
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCSinMainบAutor  ณ Alberto Deviciente บ Data ณ  03/11/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina principal de Exportacao de dados para TXT           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Monta a tela de Wizard para selecionar quais dados serao   บฑฑ
ฑฑบ          ณ exportados.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntSinMain 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCSinMain()
Local lOpen     	:= .F.//Retorna se conseguiu acesso exclusivo a base de dados    
Local nPos 			:= 0
Local lConcluido 	:= .F.
Local lExistDir 	:= .T.

Private lMSSQL	  	:= .F.
Private lOracle		:= .F.
Private aEmpFilPR 	:= {} //Armazena a estrutura de empresa e filiais do SIGAMAT.emp do Protheus
Private aEmpSM0 	:= {} //Armazena somente as empresas do SIGAMAT.emp do Protheus
Private aCmbEmps	:= {}
Private aDetalhAux 	:= {}
Private cDiretorio  := ""
Private lSelProcProf:= .F. //Variavel de controle para indicar se o processo "Funcionarios/Profeessores" foi selecionado


If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	aAdd(aCmbEmps, STR0235) //"-- Todas"
	While !Eof()
		if SM0->M0_CODIGO == "99"
			dbSkip()
			loop
		endif
		
		nPos := Ascan(aEmpFilPR,{ |x| x[1] == SM0->M0_CODIGO})
		if nPos > 0
			aAdd(aEmpFilPR[nPos],{Recno(),SM0->M0_CODFIL})
		else
			aAdd(aEmpFilPR,{SM0->M0_CODIGO})
			aAdd(aEmpFilPR[len(aEmpFilPR)],{Recno(),SM0->M0_CODFIL})
		endif
  		If Ascan(aEmpSM0,{ |x| x[2] == SM0->M0_CODIGO}) == 0 //--So adiciona no aEmpSM0 se a empresa for diferente
			aAdd(aEmpSM0,{Recno(),SM0->M0_CODIGO})
			aAdd(aCmbEmps, SM0->M0_CODIGO+" - "+AllTrim(SM0->M0_NOME))
		EndIf
		dbSkip()
	EndDo			
	
	Asort(aEmpFilPR[1],2,, { |x,y| x[2] < y[2]  })
	
	SM0->(dbGoto(aEmpSM0[1,1]))
	RpcSetType(2) 
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	lMsFinalAuto := .F.
	
	//Cria a diretorio onde serao armazenados os arquivos de LOG
	cDiretorio  := __RelDir+ "Integracao_Protheus_X_Classis_Sincronizacao" //Diretorio que sera criado pra armazenar os arquivos de LOG
	
	//Verifica se o diretorio ainda nao existe
	if !lIsDir( cDiretorio )
		//Cria diretorio
		if MakeDir( cDiretorio ) <> 0 //Se ocorreu erro ao tentar criar o diretorio
			MsgStop(STR0010+cDiretorio) //"Ocorreu erro ao tentar criar o diret๓rio: "
			lExistDir := .F.
		endif
	endif
	
	if TCCanOpen("INT_ALIASBD") //Verifica se existe no banco de dados a tabela de integracao com os alias das bases
		//Seta as variaveis para identificar o Banco de Dados Utilizado
		lMSSQL	:= "MSSQL"$Upper(TCGetDB())
		lOracle	:= "ORACLE"$Upper(TCGetDB())
		
		//Busca conexao com as bases de dados (Protheus e RM)
		lTopOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		
		if lExistDir .and. lTopOk //Somente continua o processamento se conseguiu buscar as conexoes das bases com o TOP
			//Monta a tela do Wizard
			
			TCSetConn( nAmbTOP ) // confirma que esta no TOP
			
			lConcluido := PxCSinWiz()
			
			TCUNLINK(nAmbCLASSIS) // Finaliza a conexao do TOP com o ambiente CLASSIS NET [nAmbCLASSIS]
		endif
	else
		MsgStop(STR0011) //"A tabela INT_ALIASBD nใo foi encontrada na base de dados do Protheus. Nใo serแ possํvel prosseguir com o processamento."
	endif
	
    RpcClearEnv()
endif

if !lConcluido
	MsgAlert(STR0012) //'Processamento Cancelado.'
endif

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun??o    ณMyOpenSM0Exณ Autor ณ Alberto Deviciente   ณ Data ณ03/11/08  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri??o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function MyOpenSM0Ex() 

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20  
	dbUseArea( .T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop

If !lOpen
	Aviso(STR0013, STR0014, {STR0015}, 2 ) 
EndIf

Return(lOpen)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCSinWiz บAutor  ณ Alberto Deviciente บ Data ณ  03/11/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a Tela do Wizard                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntSinWiz 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCSinWiz()
Local cTxtPnl := STR0016 //"O assistente irแ auxiliแ-lo no processo sincroniza็ใo de dados referente a Integra็ใo Protheus x Classis Net"
Local oCmbEmp
Local lEmpsOk := .F.
Local lRetProcSin := .F.
Local oGrp1
local ccoligada := ''
local RMfilial := ''

Private oWizard
Private cCmbEmp
Private oListProc
Private oListEmps
Private	oListTabSin
Private aProcessos 	:= {}
Private aEmpsSel 	:= {""}
Private aTabsSinc 	:= {{"","","","",""}}
Private oMeter1
Private oMeter2
Private nMeter1	 	:= 0
Private nMeter2	 	:= 0
Private oSayRegua1
Private oSayRegua2
Private oSay1Pn3
Private oSay2Pn3
Private oSay3Pn3
Private oSay1Pn5
Private oSay2Pn5
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oFont 		:= TFont():New( "Arial Black"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .F./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFont1 		:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private cTxtMSin 	:= ""
Private cTextMmEmp 	:= ""
Private cMVACCATPR  := ""
Private cMVGPCFUPR  := ""

//Adiciona os Processos que podem ser selecionados
aAdd(aProcessos, {.F., STR0257 , {|a,b|PxCPais(a, b)}, ".T.", "GPAIS","SYA"} ) 					//"Paises"
aAdd(aProcessos, {.F., STR0017 , {|a,b|PxCBanco(a, b)}, ".T.", "FCXA", "SA6"} ) 					//"Bancos"
aAdd(aProcessos, {.F., STR0018 , {|a,b|PxCCCusto(a, b)}, ".T.", "GCCUSTO", "CTT"} ) 				//"Centro de Custos"
aAdd(aProcessos, {.F., STR0019 , {|a,b|PxCClient(a, b)}, ".T.", "FCFO", "SA1"} ) 					//"Clientes"
aAdd(aProcessos, {.F., STR0020 , {|a,b|PxCMoeda(a, b)}, ".T.", "GMOEDA", "CTO"} ) 				//"Moedas"
aAdd(aProcessos, {.F., STR0021 , {|a,b|PxCFunc(a, b)}, "PxCVlParam()", "SPROFESSOR", "SRA"} )		//"Funcionแrios/Professores"
aAdd(aProcessos, {.F., STR0022 , {|a,b|PxCTipDoc(a, b)}, ".T.", "FTDO", "SX5"} ) 					//"Tipos de Documentos"
aAdd(aProcessos, {.F., STR0023 , {|a,b|PxCTitPro(a, b)}, ".T.", "STITULACAO", "SX5"} ) 			//"Titula็ใo Docentes"
//aAdd(aProcessos, {.F.,STR0024 , {|a,b|PxCTitulo(a, b)}, ".T.", "FLAN", "SE1"} ) 		   			//"Tํtulos"
aAdd(aProcessos, {.F., STR0025 , {|a,b|PxCMovBco(a, b)}, "PxCMsgTitu()", "SE1", "SE5"} ) 			//"Movimenta็ใo Bancแria"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New( STR0026 , "", STR0027 , cTxtPnl/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0028 /*<chTitle>*/, STR0029 /*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| PxCVlPn2()}/*<bNext>*/, {|| .T.}/*<bFinish>*/, .T./*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ ) //"Passo 01 - Informe a empresa e os processos a serem considerados no processamento, e clique em <Avan็ar>."
	
	//"Empresa/Coligada:"
	TSay():New( 02/*<nRow>*/, 007/*<nCol>*/, {|| STR0030 }/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 150/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
	//Combo - "Empresa/Coligada"
	oCmbEmp:= TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCmbEmp:cName := "oCmbEmp"
	oCmbEmp:nLeft := 14
	oCmbEmp:nTop := 20
	oCmbEmp:nWidth := 250
	oCmbEmp:nHeight := 21
	oCmbEmp:lShowHint := .F.
	oCmbEmp:lReadOnly := .F.
	oCmbEmp:Align := 0
	oCmbEmp:cVariable := "cCmbEmp"
	oCmbEmp:bSetGet := {|u| If(PCount()>0,cCmbEmp:=u,cCmbEmp) }
	oCmbEmp:lVisibleControl := .T.
	oCmbEmp:aItems := aCmbEmps
		
	//------- Processos -------------------------------------
	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := STR0031 //" Processos "
	oGrp1:nLeft := 0
	oGrp1:nTop := 50
	oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp1:nHeight := 275
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.


	//"Selecione os processos a serem considerados:"
	TSay():New( 35/*<nRow>*/, 007/*<nCol>*/, {||  STR0032 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
    
    //ListBox - Processos
    oListProc := TWBrowse():New( 42, 7, oWizard:oMPanel[2]:nClientWidth/2.1, oWizard:oMPanel[2]:nClientHeight/3, {|| }, {"", STR0033}, {}, oWizard:oMPanel[2],,,,,,,,,,,,,,.T.,,,,,)
    oListProc:bHeaderClick := {|x,y| if(y==1, PxCSinMkAl(),nil) }
    
	oListProc:SetArray( aProcessos )
	oListProc:bLine := {||	{ if(aProcessos[oListProc:nAt,1], oMarked, oNoMarked),;		//Flag de marcacao
								aProcessos[oListProc:nAt,2]} }							//Descricao do Processso

    oListProc:blDblClick := { || PxCSinMark() }
    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0034 /*<chTitle>*/, STR0035 /*<chMsg>*/, { || .T.}/*<bBack>*/, {|| PxCVlPn3(lEmpsOk)}/*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| lEmpsOk:=PxCVEstEmp(), PxCCtrl1(lEmpsOk)}/*<bExecute>*/ )

	@ 05,05 GET oMemoEmp  VAR cTextMmEmp MEMO SIZE 290,110 OF oWizard:oMPanel[3] PIXEL
	oMemoEmp:bRClicked := {||AllwaysTrue()}
//	DEFINE FONT oFontMmEmp NAME "Mono AS" SIZE 5,12
//	oMemoEmp:oFont:=oFontMmEmp

	oSay1Pn3:=TSay():New( 134, 007, {|| STR0036 }, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Verificada a estrutura de empresas/filiais com sucesso. Clique em <Avan็ar> para prosseguir."
	oSay2Pn3:=TSay():New( 127, 007, {|| STR0037 }, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Foi detectada uma diverg๊ncia na estrutura de empresas/filiais entre os sistemas Protheus e Classis Net."
	oSay3Pn3:=TSay():New( 134, 007, {|| STR0038 }, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Corrija as diverg๊cias apontadas no log de processamento acima e depois volte a executar este assistente."


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuarto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0039 , STR0040 , { || .T.}/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| PxCDetalhes() }/*<bExecute>*/ )

	TSay():New( 00/*<nRow>*/, 007/*<nCol>*/, {||  STR0041 } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Abaixo estแ o detalhamento com as tabelas a serem sincronizadas e a filial"
	TSay():New( 08/*<nRow>*/, 007/*<nCol>*/, {||  STR0042 } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"do Protheus que serแ considerada."

	TSay():New( 07/*<nRow>*/, 230/*<nCol>*/, {||  STR0043 } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )  //"Empresa(s):"

	TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {||  STR0044 } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Antes de prosseguir, selecione cada empresa ao lado direito e verifique se"
	TSay():New( 33/*<nRow>*/, 007/*<nCol>*/, {||  STR0045 } /*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //" todas as informa็๕es abaixo no detalhamento do(s) processo(s) estใo corretas." 
	
	
    //ListBox - Empresas selecionadas
    oListEmps := TWBrowse():New( 15, 230, 50, oWizard:oMPanel[2]:nClientHeight/7, {|| }, { STR0046 }, {}, oWizard:oMPanel[4],,,,,,,,,,,,,,.T.,,,,,)
//  oListEmps:bHeaderClick := {|x,y| if(y==1, PxCSinMkAl(),nil) }
	oListEmps:BChange := {|| PxCAtuDeta()}
    
	oListEmps:SetArray( aEmpsSel )
  	oListEmps:bLine := {|| {aEmpsSel[oListEmps:nAt] }}
  	
  	
  	TSay():New( 55/*<nRow>*/, 007/*<nCol>*/, {||  STR0047 }	/*<{cText}>*/, oWizard:oMPanel[4]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 350/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
  	
    //ListBox - Tabelas a serem sincronizadas
    oListTabSin := TWBrowse():New( 63, 7, oWizard:oMPanel[2]:nClientWidth/2.1, oWizard:oMPanel[2]:nClientHeight/4, {|| }, { STR0048, STR0049, STR0050, STR0051 , STR0052 }, {}, oWizard:oMPanel[4],,,,,,,,,,,,,,.T.,,,,,)
	oListTabSin:SetArray( aTabsSinc )
  	oListTabSin:bLine := {|| { aTabsSinc[oListTabSin:nAt,1],aTabsSinc[oListTabSin:nAt,2],aTabsSinc[oListTabSin:nAt,3],;
  								aTabsSinc[oListTabSin:nAt,4],aTabsSinc[oListTabSin:nAt,5] }}	
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuinto painel  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel(STR0053, STR0054, { || .F.}/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| lRetProcSin:=PxCProcSin(), PxCCtrl2()}/*<bExecute>*/ )

	@ 05,05 GET oMemoSinc  VAR cTxtMSin MEMO SIZE 290,85 OF oWizard:oMPanel[5] PIXEL
	oMemoSinc:bRClicked := {||AllwaysTrue()}
//	DEFINE FONT oFontMmSin NAME "Mono AS" SIZE 5,12
//	oMemoSinc:oFont:=oFontMmSin


oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

Return lRetProcSin



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCVlParamบAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Solicita ao usuario, confirmar o conteudo dos parametros   บฑฑ
ฑฑบ          ณ MV_ACCATPR e MV_GPCFUPR                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinVlParam 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCVlParam()
Local oWnd,oCmpPar1,oCmpTpPar1,oDescPar1,oContPar1,oCmpPar2,oCmpTpPar2,oDescPar2,oContPar2,oBtnConf,oBtnCanc,oGrp1,oGrp2
Local lRet 		:= .F.
Local cCmpPar1 	:= "MV_ACCATPR"
Local cCmpPar2 	:= "MV_GPCFUPR"
Local cCmpTpPar1:= "Caractere"
Local cCmpTpPar2:= "Caractere"
Local cVPar1 	:= ""
Local cVPar2	:= ""
Local cVAntPar1	:= ""
Local cVAntPar2	:= ""
Local cDescPar1	:= ""
Local cDescPar2	:= ""
Local aEstrut 	:= {}
Local aSx6 		:= {}
Local nInd 		:= 0


//Busca conteudo do parametro MV_ACCATPR
dbSelectArea("SX6")
SX6->(DbSetOrder(1))
SX6->(dbGoTop())
if !empty(cMVACCATPR)
	cVPar1 := cMVACCATPR
	cVAntPar1 := cVPar1
elseif dbSeek(xFilial("SX6")+"MV_ACCATPR")
	cVPar1 := SX6->X6_CONTEUD
	cVAntPar1 := cVPar1
else
	//Cria o parametro

	/*********************************************************************************************
	Define estrutura do array
	*********************************************************************************************/
	aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
				"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
				"X6_PROPRI", "X6_PYME"}
	
	/*********************************************************************************************
	Define os dados do parametro
	*********************************************************************************************/
	aadd(aSx6,{"  ",;											 //Filial
			"MV_ACCATPR",;										 //Var
			"C",;                 								 //Tipo
			"Quais categorias de funcionarios devem ser usadas",;//Descric
			"Que categorias de empleados deben utilizarse para",;//DscSpa
			"Display which employess categories must be used",;  //DscEng
			"para filtrar professores.",;						 //Desc1
			"filtrar profesores.",;								 //DscSpa1
			"to filter teachers.",;								 //DscEng1
			"",; 												 //Desc2
			"",;												 //DscSpa2
			"",;												 //DscEng2
			"ACDEGHMPST",;										 //Conteud
			"ACDEGHMPST",;										 //ContSpa
			"ACDEGHMPST",;										 //ContEng
			"S",;												 //Propri		
			"S"})												 //Pyme"}


	RecLock("SX6",.T.)
	For nInd:=1 To Len(aSx6[1])
		If FieldPos(aEstrut[nInd])>0
			FieldPut(FieldPos(aEstrut[nInd]),aSx6[1,nInd])
		EndIf
	Next nInd
	dbCommit()        
	MsUnLock()
	cVPar1 := SX6->X6_CONTEUD
	cVAntPar1 := cVPar1
endif



//Busca conteudo do parametro MV_GPCFUPR
dbSelectArea("SX6")
SX6->(DbSetOrder(1))
SX6->(dbGoTop())
if !empty(cMVGPCFUPR)
	cVPar2 := cMVGPCFUPR
	cVAntPar2 := cVPar2
elseif dbSeek(xFilial("SX6")+"MV_GPCFUPR")
	cVPar2 := SX6->X6_CONTEUD
	cVAntPar2 := cVPar2
else
	//Cria o parametro

	/*********************************************************************************************
	Define estrutura do array
	*********************************************************************************************/
	aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
				"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
				"X6_PROPRI", "X6_PYME"}
	
	/*********************************************************************************************
	Define os dados do parametro
	*********************************************************************************************/
	aadd(aSx6,{"  ",;											 //Filial
			"MV_GPCFUPR",;										 //Var
			"C",;                 								 //Tipo
			"Quais categorias de funcionario podem ser  ",; 	 //Descric
			"ฟQu้ categorํas de empleados pueden ser    ",;		 //DscSpa
			"Which categories of employees can be	    ",;  	 //DscEng
			"considerados eventualmente como professor 	",;	 	 //Desc1
			"consider๓ finalmente como profesor		    ",;	 	 //DscSpa1
			"considered eventually as a teacher         ",;	 	 //DscEng1
			"",; 												 //Desc2
			"",;												 //DscSpa2
			"",;												 //DscEng2
			"",;										 		 //Conteud
			"",;										 		 //ContSpa
			"",;										 		 //ContEng
			"S",;												 //Propri		
			"S"})												 //Pyme"}


	RecLock("SX6",.T.)
	For nInd:=1 To Len(aSx6[1])
		If FieldPos(aEstrut[nInd])>0
			FieldPut(FieldPos(aEstrut[nInd]),aSx6[1,nInd])
		EndIf
	Next nInd
	dbCommit()        
	MsUnLock()
	cVPar2 := SX6->X6_CONTEUD
	cVAntPar2 := cVPar2
endif


//Descricao dos parametros MV_ACCATPR e MV_GPCFUPR
cDescPar1 := STR0055 //"Quais categorias de funcionแrios sใo considerados Professores."
cDescPar2 := STR0056 //"Quais categorias de funcionario eventualmente podem ser consideradas como professor."


//Cria a tela para mostrar o conteudo dos parametros
oWnd:= MSDIALOG():Create()
oWnd:cName := "oWnd"
oWnd:cCaption := STR0057 //"Configura็ใo dos parโmetros MV_ACCATPR e MV_GPCFUPR"
oWnd:nLeft := 0
oWnd:nTop := 0
oWnd:nWidth := 640
oWnd:nHeight := 600
oWnd:lShowHint := .F.
oWnd:lCentered := .T.

TSay():New( 002/*<nRow>*/, 007/*<nCol>*/, {|| STR0058 } /*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED /*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"O processo 'Funcionแrios/Professores' foi selecionado."
TSay():New( 010/*<nRow>*/, 007/*<nCol>*/, {|| STR0059 } /*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED /*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Serแ necessแrio configurar os parโmetros MV_ACCATPR e MV_GPCFUPR."
TSay():New( 028/*<nRow>*/, 007/*<nCol>*/, {|| STR0060 } /*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )//"Altere seus conte๚dos se necessแrio e confirme para prosseguir." 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametro MV_ACCATPRณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrp1 := TGROUP():Create(oWnd)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := ""
oGrp1:nLeft := 5
oGrp1:nTop := 85
oGrp1:nWidth := 600
oGrp1:nHeight := 150
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

TSay():New( 53/*<nRow>*/, 007/*<nCol>*/, {|| STR0061 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oCmpPar1:= TGET():Create(oWnd)
oCmpPar1:cName := "oCmpPar1"
oCmpPar1:nLeft := 80
oCmpPar1:nTop :=100
oCmpPar1:nWidth := 100
oCmpPar1:nHeight := 21
oCmpPar1:lShowHint := .F.
oCmpPar1:lReadOnly := .F.
oCmpPar1:Align := 0
oCmpPar1:cVariable := "cCmpPar1"
oCmpPar1:bSetGet := {|u| If(PCount()>0,cCmpPar1:=u,cCmpPar1) }
oCmpPar1:lVisibleControl := .T.
oCmpPar1:lPassword := .F.
oCmpPar1:lHasButton := .F.
oCmpPar1:PICTURE := "@!"
oCmpPar1:bWhen := {|| .F. }

TSay():New( 67/*<nRow>*/, 007/*<nCol>*/, {|| STR0062 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oCmpTpPar1:= TGET():Create(oWnd)
oCmpTpPar1:cName := "oCmpTpPar1"
oCmpTpPar1:nLeft := 80
oCmpTpPar1:nTop :=130
oCmpTpPar1:nWidth := 100
oCmpTpPar1:nHeight := 21
oCmpTpPar1:lShowHint := .F.
oCmpTpPar1:lReadOnly := .F.
oCmpTpPar1:Align := 0
oCmpTpPar1:cVariable := "cCmpTpPar1"
oCmpTpPar1:bSetGet := {|u| If(PCount()>0,cCmpTpPar1:=u,cCmpTpPar1) }
oCmpTpPar1:lVisibleControl := .T.
oCmpTpPar1:lPassword := .F.
oCmpTpPar1:lHasButton := .F.
oCmpTpPar1:bWhen := {|| .F. }


TSay():New( 080/*<nRow>*/, 007/*<nCol>*/, {|| STR0063+":" }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oDescPar1:= TGET():Create(oWnd)
oDescPar1:cName := "oDescPar1"
oDescPar1:nLeft := 80
oDescPar1:nTop :=158
oDescPar1:nWidth := 520
oDescPar1:nHeight := 21
oDescPar1:lShowHint := .F.
oDescPar1:lReadOnly := .F.
oDescPar1:Align := 0
oDescPar1:cVariable := "cDescPar1"
oDescPar1:bSetGet := {|u| If(PCount()>0,cDescPar1:=u,cDescPar1) }
oDescPar1:lVisibleControl := .T.
oDescPar1:lPassword := .F.
oDescPar1:lHasButton := .F.
oDescPar1:bWhen := {|| .F. }


TSay():New( 095/*<nRow>*/, 007/*<nCol>*/, {|| STR0064 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oContPar1:= TGET():Create(oWnd)
oContPar1:cName := "oContPar1"
oContPar1:nLeft := 80
oContPar1:nTop :=188
oContPar1:nWidth := 350
oContPar1:nHeight := 21
oContPar1:lShowHint := .F.
oContPar1:lReadOnly := .F.
oContPar1:Align := 0
oContPar1:cVariable := "cVPar1"
oContPar1:bSetGet := {|u| If(PCount()>0,cVPar1:=u,cVPar1) }
oContPar1:lVisibleControl := .T.
oContPar1:lPassword := .F.
oContPar1:lHasButton := .F.
oContPar1:PICTURE := "@!"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametro MV_GPCFUPRณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrp2 := TGROUP():Create(oWnd)
oGrp2:cName := "oGrp2"
oGrp2:cCaption := ""
oGrp2:nLeft := 5
oGrp2:nTop := 260
oGrp2:nWidth := 600
oGrp2:nHeight := 150
oGrp2:lShowHint := .F.
oGrp2:lReadOnly := .F.
oGrp2:Align := 0
oGrp2:lVisibleControl := .T.

TSay():New( 138/*<nRow>*/, 007/*<nCol>*/, {|| STR0061 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oCmpPar2:= TGET():Create(oWnd)
oCmpPar2:cName := "oCmpPar2"
oCmpPar2:nLeft := 80
oCmpPar2:nTop :=270
oCmpPar2:nWidth := 100
oCmpPar2:nHeight := 21
oCmpPar2:lShowHint := .F.
oCmpPar2:lReadOnly := .F.
oCmpPar2:Align := 0
oCmpPar2:cVariable := "cCmpPar2"
oCmpPar2:bSetGet := {|u| If(PCount()>0,cCmpPar2:=u,cCmpPar2) }
oCmpPar2:lVisibleControl := .T.
oCmpPar2:lPassword := .F.
oCmpPar2:lHasButton := .F.
oCmpPar2:PICTURE := "@!"
oCmpPar2:bWhen := {|| .F. }

TSay():New( 152/*<nRow>*/, 007/*<nCol>*/, {|| STR0062 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oCmpTpPar2:= TGET():Create(oWnd)
oCmpTpPar2:cName := "oCmpTpPar2"
oCmpTpPar2:nLeft := 80
oCmpTpPar2:nTop :=300
oCmpTpPar2:nWidth := 100
oCmpTpPar2:nHeight := 21
oCmpTpPar2:lShowHint := .F.
oCmpTpPar2:lReadOnly := .F.
oCmpTpPar2:Align := 0
oCmpTpPar2:cVariable := "cCmpTpPar2"
oCmpTpPar2:bSetGet := {|u| If(PCount()>0,cCmpTpPar2:=u,cCmpTpPar2) }
oCmpTpPar2:lVisibleControl := .T.
oCmpTpPar2:lPassword := .F.
oCmpTpPar2:lHasButton := .F.
oCmpTpPar2:bWhen := {|| .F. }


TSay():New( 165/*<nRow>*/, 007/*<nCol>*/, {|| STR0063+":" }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oDescPar2:= TGET():Create(oWnd)
oDescPar2:cName := "oDescPar2"
oDescPar2:nLeft := 80
oDescPar2:nTop :=328
oDescPar2:nWidth := 520
oDescPar2:nHeight := 21
oDescPar2:lShowHint := .F.
oDescPar2:lReadOnly := .F.
oDescPar2:Align := 0
oDescPar2:cVariable := "cDescPar2"
oDescPar2:bSetGet := {|u| If(PCount()>0,cDescPar2:=u,cDescPar2) }
oDescPar2:lVisibleControl := .T.
oDescPar2:lPassword := .F.
oDescPar2:lHasButton := .F.
oDescPar2:bWhen := {|| .F. }


TSay():New( 180/*<nRow>*/, 007/*<nCol>*/, {|| STR0064 }	/*<{cText}>*/, oWnd/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oContPar2:= TGET():Create(oWnd)
oContPar2:cName := "oContPar2"
oContPar2:nLeft := 80
oContPar2:nTop :=358
oContPar2:nWidth := 350
oContPar2:nHeight := 21
oContPar2:lShowHint := .F.
oContPar2:lReadOnly := .F.
oContPar2:Align := 0
oContPar2:cVariable := "cVPar2"
oContPar2:bSetGet := {|u| If(PCount()>0,cVPar2:=u,cVPar2) }
oContPar2:lVisibleControl := .T.
oContPar2:lPassword := .F.
oContPar2:lHasButton := .F.
oContPar2:PICTURE := "@!"


oBtnConf:= TButton():Create(oWnd)
oBtnConf:cName := "oBtnConf"
oBtnConf:cCaption := STR0065 //"Confirma"
oBtnConf:nLeft := 330
oBtnConf:nTop  := 420
oBtnConf:nHeight := 22
oBtnConf:nWidth := 70
oBtnConf:lShowHint := .F.
oBtnConf:lReadOnly := .F.
oBtnConf:Align := 0
oBtnConf:bAction := {|| lRet := PxCVlPar(cVAntPar1,cVPar1,cVAntPar2,cVPar2), oWnd:End() }

oBtnCanc:= TButton():Create(oWnd)
oBtnCanc:cName := "oBtnCanc"
oBtnCanc:cCaption := STR0066 //"Cancela"
oBtnCanc:nLeft := 420
oBtnCanc:nTop  := 420
oBtnCanc:nHeight := 22
oBtnCanc:nWidth := 70
oBtnCanc:lShowHint := .F.
oBtnCanc:lReadOnly := .F.
oBtnCanc:Align := 0
oBtnCanc:bAction := {|| oWnd:End() }

oWnd:Activate()

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCVlPar  บAutor  ณ Alberto Deviciente บ Data ณ 08/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava conteudo do informado no parametro MV_ACCATPR        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincVlPar 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCVlPar(cVOldPar1,cVNewPar1,cVOldPar2,cVNewPar2)
Local lRet 		:= .F.
Local lConfirma := .F.

if cVOldPar1 <> cVNewPar1 .or. cVOldPar2 <> cVNewPar2
	lConfirma := MsgYesNo(STR0067) //"Confirma as altera็๕es?"
endif

if lConfirma .or. (alltrim(cVOldPar1) == alltrim(cVNewPar1) .and. alltrim(cVOldPar2) == alltrim(cVNewPar2))
	lRet := .T.
	cMVACCATPR := cVNewPar1
	cMVGPCFUPR := cVNewPar2
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCVlPn2 บAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida informacao do painel 2 antes de proseguir.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincVlPn2 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCVlPn2()
Local lRet		:= .T.
Local nCount 	:= 0

aEval( aProcessos, { |x| nCount += iif( x[1] , 1, 0 ) } )

if nCount == 0 
	lRet := .F.
	MsgStop(STR0068) //"Ao menos um processo deve ser selecionado."
endif

Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCVlPn3 บAutor  ณ Alberto Deviciente บ Data ณ 09/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida informacao do painel 3 antes de proseguir.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincVlPn3 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCVlPn3(lEmpOk)
Local lRet		:= .T.
if !lEmpOk //Se a estrutura de empresas/filiais nao estiverem iguai no Protheus e no Classis, nao permite prosseguir
	MsgStop(STR0069) //"Nใo serแ possํvel prosseguir com o processamento enquanto a estrutura de empresas/filiais nใo estiverem id๊nticas entre o Protheus e o Classis Net."
	lRet := .F.
endif

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCVEstEmpบAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a estrutura de empresas/filiais entre os sistemas บฑฑ
ฑฑบ          ณ Protheus e Classis Net.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Verifica as tabelas do Protheus (compartilhada/exclusiva). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SiVeEstEmp 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCVEstEmp()
Local lRet 		:= .T.
Local cEmpsIN	:= ""
Local nInd  	:= 0
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()
Local cEmpNERM 	:= ""
Local nEmpNERM 	:= 0
Local cEmpNEPR 	:= ""
Local nEmpNEPR 	:= 0
Local aEmpsPR  	:= {} //Empresas Protheus
Local aEmpsRM  	:= {} //Empresas RM Classis
Local lEmpSinc	:= .T. //Empresas sincronizadas entre Protheus e RM Classis (.T.=Sim, .F.=Nao)
Local lFilSinc	:= .T. //Filiais sincronizadas entre Protheus e RM Classis (.T.=Sim, .F.=Nao)
Local nPos 		:= 0
Local nCount 	:= 0
Local lExitFilRM:= .F.
Local cTabExclus:= ""
Local lVerifFil := .F. //Variavel apenas de controle para setar se vai ou nao verificar se as filiais do Protheus e do Classis estao identicas
Local nX

cTextMmEmp := STR0070 +DToC(Date())+" - "+Time() +CHR(13)+CHR(10) //"Inํcio - Verifica็ใo da estrutura de empresas - " 
oMemoEmp:Refresh()

if !(FWSizeFilial() > 2) //no caso de uso de gestใo, este processo deve ser manualmente
	// Alterna o TOP para o ambiente do CLASSIS NET (RM)
	TCSetConn( nAmbCLASSIS )
	
	//1o. Verifica se a estrutura de empresas esta identica entre o Protheus e Classis Net
	if SubStr(cCmbEmp,1,2) == "--" //Se foi selecionado "Todas as empresas"
	
		//Adiciona no array, todas as empresas do Protheus
		for nInd:=1 to len(aCmbEmps)
			if SubStr(aCmbEmps[nInd],1,2) <> "--"
				aAdd( aEmpsPR,  alltrim(Str(Val(SubStr(aCmbEmps[nInd],1,2)))) )
			endif
		next nInd
		
		//Busca todas as empresas existentes no RM Classis Net, desconsiderando a empresa "0" (Global)
		cQuery := "SELECT CODCOLIGADA"
		cQuery += "  FROM GCOLIGADA"
		cQuery += " WHERE CODCOLIGADA <> 0"
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
		
		//Adiciona no array, todas as empresas do RM Classis
		while (cAlias)->( !EoF() )
			aAdd( aEmpsRM, alltrim(str((cAlias)->CODCOLIGADA)) )
			(cAlias)->( dbSkip() )
		end
		
		(cAlias)->( dbGoTop() )
		if (cAlias)->(EoF()) //Nao encontrou nenhuma empresa na Base de Dados do Classis
			cTextMmEmp += STR0071  +CHR(13)+CHR(10) //" Nใo foi encontrada nenhuma coligada na base de dados do RM Classis Net."
			oMemoEmp:Refresh()
			
			lEmpSinc := .F.
		elseif len(aEmpsRM) <> len(aEmpsPR) //Qtde. de empresas do Classis difere da qtde. de empresas do Protheus
			
			lEmpSinc := .F.
		
			//Verifica qual empresa do Protheus que nao existe na Base do RM Classis
			for nInd:=1 to len(aEmpsPR)
				if Ascan(aEmpsRM, aEmpsPR[nInd]) == 0
					cEmpNERM += aEmpsPR[nInd]+","
					nEmpNERM++
				endif
			next nInd
			//Tira a ultima virgula
			cEmpNERM := SubStr(cEmpNERM,1,len(cEmpNERM)-1)
			if nEmpNERM > 1
				cTextMmEmp += STR0072 +cEmpNERM + STR0073 +CHR(13)+CHR(10)
				oMemoEmp:Refresh()
			elseif nEmpNERM == 1
				cTextMmEmp += STR0072 +cEmpNERM+ STR0073 +CHR(13)+CHR(10)
				oMemoEmp:Refresh()
			endif
			
			//Verifica qual empresa do RM Classis Net que nao existe na Base do Protheus
			for nInd:=1 to len(aEmpsRM)
				if Ascan(aEmpsPR, aEmpsRM[nInd]) == 0
					cEmpNEPR += StrZero(val(aEmpsRM[nInd]),2)+","
					nEmpNEPR++
				endif
			next nInd
			//Tira a ultima virgula
			cEmpNEPR := SubStr(cEmpNEPR,1,len(cEmpNEPR)-1)
			if nEmpNEPR > 1
				cTextMmEmp += STR0074 +cEmpNEPR + STR0075 +CHR(13)+CHR(10)
				oMemoEmp:Refresh()
			else
				cTextMmEmp += STR0076 +cEmpNEPR+ STR0077 +CHR(13)+CHR(10)
				oMemoEmp:Refresh()
			endif
		endif
		
	else //Foi selecionado apenas uma empresa
		
		//Verifica se a empresa em questao existe na base de dados do RM Classis Net
		cQuery := "SELECT COUNT(CODCOLIGADA) AS QTD"
		cQuery += "  FROM GCOLIGADA"
		cQuery += " WHERE CODCOLIGADA = "+alltrim(Str(Val(SubStr(cCmbEmp,1,2))))
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
		
		if (cAlias)->( EoF() ) .or. (cAlias)->QTD == 0
			cTextMmEmp += STR0078 +alltrim(Str(Val(SubStr(cCmbEmp,1,2))))+ STR0079 +CHR(13)+CHR(10)
			oMemoEmp:Refresh()
			lEmpSinc := .F.
		endif
	
	endif
	
	if lEmpSinc //Se as empresas estao identicas nos dois sistemas
		cTextMmEmp += STR0080 + CHR(13)+CHR(10) //" Nenhuma inconsist๊ncia encontrada."
	endif
	
	cTextMmEmp += STR0081 +DToC(Date())+" - "+Time() +CHR(13)+CHR(10)+CHR(13)+CHR(10) //"Fim - Verifica็ใo da estrutura de empresas - "
	oMemoEmp:Refresh()
	
	(cAlias)->( dbCloseArea() )
	
	
	//2o. Verifica se a estrutura de filiais para a(s) empresa(s) selecionada(s) esta identica entre o Protheus e Classis Net
	if lEmpSinc //Empresas sincronizadas entre Protheus e RM Classis. Agora verifica as filiais
	
		cTextMmEmp += STR0082 + DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
		oMemoEmp:Refresh()
		
		if SubStr(cCmbEmp,1,2) == "--" //Se foi selecionado "Todas as empresas"
		
			//Verifica se existe apenas uma filial para cada empresa existente no Protheus
			for nInd:=1 to len(aCmbEmps)
				if SubStr(aCmbEmps[nInd],1,2) <> "--"
					
					cTabExclus := ""
					
					for nX:=1 to len(aProcessos)
						if aProcessos[nX,1]
							
							// Alterna o TOP para o ambiente padrao
					  		TCSetConn( nAmbTOP )
					  		
							//Somente verifica se a tabela esta em modo exclusivo se nao for a tabela SX5 e SRA, 
							//pois SX5 eh permitido ficar exclusiva com mais de uma filial, onde os dados serao 
							//replicados repetidamente para todas as filiais da Empresa em questao
							if aProcessos[nX,6] <> "SX5" .AND. aProcessos[nX,6] <> "SRA"
								//Verifica, dentre os processos selecionados, se a tabela do Protheus esta em modo "Exclusivo"
								if PxCTabModo(SubStr(aCmbEmps[nInd],1,2), aProcessos[nX,6]) == "E"
									cTabExclus := aProcessos[nX,6]
								endif
							endif
							
							
							//Verifica, dentre os processos selecionados, se existe algum registro na tabela do Classis com Coligada = "0" (Global)
							if AllTrim(aProcessos[nX,5]) $ "GCCUSTO|FCFO|SPROFESSOR|FTDO|FLAN"
								
								// Alterna o TOP para o ambiente do CLASSIS NET (RM)
								TCSetConn( nAmbCLASSIS )
								
								cQuery := "SELECT COUNT(*) QTD"
								cQuery += "  FROM "+aProcessos[nX,5]
								cQuery += " WHERE CODCOLIGADA = 0" //Coligada "0" (Global)
								dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
								
								if (cAlias)->QTD > 0
									cTextMmEmp += STR0083 + aProcessos[nX,5] + STR0084 + aProcessos[nX,5] + STR0085 +CHR(13)+CHR(10)
									oMemoEmp:Refresh()
									lRet := .F.
								endif
								(cAlias)->( dbCloseArea() )
							endif
							
						endif
					next nX
				
					nPos := Ascan(aEmpFilPR,{ |x| x[1] == SubStr(aCmbEmps[nInd],1,2)})
					
					//Verifica se existe mais de uma filial no Protheus para a empresa em questao
					if len(aEmpFilPR[nPos]) > 2 .and. !empty(cTabExclus)
						cTextMmEmp += STR0086 +aEmpFilPR[nPos,1] + STR0087 +aEmpFilPR[nPos,1] + STR0088 + cTabExclus+ STR0089 +CHR(13)+CHR(10) //" Foi encontrada mais de uma filial na empresa "###" do Protheus. Para prosseguir com a sincroniza็ใo, deverแ existir apenas uma filial para a empresa "###" devido a tabela "###" do Protheus estar em modo exclusivo."
						oMemoEmp:Refresh()
						lFilSinc := .F.
						lRet := .F.
					endif
					
					//Verifica se as filiais entre Protheus e RM Classis Net estao identicas para cada empresa em questao
					if lFilSinc .and. lVerifFil
						
						// Alterna o TOP para o ambiente do CLASSIS NET (RM)
						TCSetConn( nAmbCLASSIS )
						
						//Verifica se existe mais de uma filial no RM Classis para a empresa em questao
						cQuery := "SELECT DISTINCT CODFILIAL"
						cQuery += "  FROM GFILIAL"
						cQuery += " WHERE CODCOLIGADA = "+alltrim(Str(Val(SubStr(aCmbEmps[nInd],1,2))))
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
						
						(cAlias)->( dbEval( {|| nCount += CODFILIAL } ) )
						(cAlias)->( dbGoTop() )					
						
						if (cAlias)->( EoF() ) .or. nCount == 0
							cTextMmEmp += STR0090 +alltrim(Str(Val(aEmpFilPR[nPos][2][2]))) + STR0091 +alltrim(Str(Val(SubStr(aCmbEmps[nInd],1,2))))+STR0092 +CHR(13)+CHR(10) //" Nใo foi encontrada a filial "###" da coligada "###" do RM ClassisNet."
							oMemoEmp:Refresh()
							lRet := .F.
						elseif nCount > 0
							cTextMmEmp += STR0093 +alltrim(Str(Val(SubStr(aCmbEmps[nInd],1,2))))+ STR0094 +CHR(13)+CHR(10) //" Foi encontrada mais de uma filial na coligada "###" do RM Classis Net. Para prosseguir com a sincroniza็ใo, deverแ existir apenas uma filial para cada coligada."
							oMemoEmp:Refresh()
							lRet := .F.
						else
							lExitFilRM := .F.
							while (cAlias)->( EoF() )
								if (cAlias)->CODFILIAL == Val(aEmpFilPR[nPos][2][2])
									lExitFilRM := .T.
									exit
								endif
								(cAlias)->( dbSkip() )
							end
							if !lExitFilRM
								cTextMmEmp += STR0090 +alltrim(Str(Val(aEmpFilPR[nPos][2][2])))+STR0091+alltrim(Str(Val(SubStr(aCmbEmps[nInd],1,2))))+STR0092+CHR(13)+CHR(10)
								oMemoEmp:Refresh()
								lRet := .F.
							endif
						endif
						(cAlias)->( dbCloseArea() )
					endif
				endif
			next nInd
			
		else //Foi selecionado apenas uma empresa
	
			for nX:=1 to len(aProcessos)
				if aProcessos[nX,1]
					
					// Alterna o TOP para o ambiente padrao
					TCSetConn( nAmbTOP )
					
					//Somente verifica se a tabela esta em modo exclusivo se nao for a tabela SX5, 
					//pois SX5 eh permitido ficar exclusiva com mais de uma filial, onde os dados serao 
					//replicados repetidamente para todas as filiais da Empresa em questao
					if aProcessos[nX,6] <> "SX5" .AND. aProcessos[nX,6] <> "SRA"
						//Verifica, dentre os processos selecionados, se a tabela do Protheus esta em modo "Exclusivo"
						if PxCTabModo(SubStr(cCmbEmp,1,2), aProcessos[nX,6]) == "E"
							cTabExclus := aProcessos[nX,6]
						endif
					endif
					
					//Verifica, dentre os processos selecionados, se existe algum registro na tabela do Classis com Coligada = "0" (Global)
					if AllTrim(aProcessos[nX,5]) $ "GCCUSTO|FCFO|SPROFESSOR|FTDO|FLAN"
					
						// Alterna o TOP para o ambiente do CLASSIS NET (RM)
						TCSetConn( nAmbCLASSIS )
					
						cQuery := "SELECT COUNT(*) QTD"
						cQuery += "  FROM "+aProcessos[nX,5]
						cQuery += " WHERE CODCOLIGADA = 0" //Coligada "0" (Global)
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
						
						if (cAlias)->QTD > 0
							cTextMmEmp += STR0095 +aProcessos[nX,5]+ STR0096 +aProcessos[nX,5]+ STR0097 +CHR(13)+CHR(10)
							oMemoEmp:Refresh()
							lRet := .F.
						endif
						(cAlias)->( dbCloseArea() )
					endif
					
				endif
			next nX
	
			nPos := Ascan(aEmpFilPR,{ |x| x[1] == SubStr(cCmbEmp,1,2)})
			
			//Verifica se existe apenas uma filial para a empresa em questao
			if len(aEmpFilPR[nPos]) > 2 .and. !empty(cTabExclus)
				cTextMmEmp += STR0086 + SubStr(cCmbEmp,1,2) + STR0098 +cTabExclus+ STR0089 +CHR(13)+CHR(10)
				oMemoEmp:Refresh()
				lFilSinc := .F.
				lRet := .F.
			endif
			
			//Verifica se as filiais entre Protheus e RM Classis Net estao identicas para a empresa em questao
			if lFilSinc .and. lVerifFil
			
				// Alterna o TOP para o ambiente do CLASSIS NET (RM)
				TCSetConn( nAmbCLASSIS )
					
				//Verifica se existe mais de uma filial no RM Classis para a empresa em questao
				cQuery := "SELECT DISTINCT CODFILIAL "
				cQuery += "  FROM GFILIAL"
				cQuery += " WHERE CODCOLIGADA = "+alltrim(Str(Val(SubStr(cCmbEmp,1,2))))
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
	
				nCount := 0
				(cAlias)->( dbEval( {|| nCount += CODFILIAL } ) )
				(cAlias)->( dbGoTop() )					
				
				if (cAlias)->( EoF() ) .or. nCount == 0
					cTextMmEmp += STR0090 +alltrim(Str(Val(aEmpFilPR[nPos][2][2])))+ STR0091 +alltrim(Str(Val(SubStr(cCmbEmp,1,2))))+ STR0099 +CHR(13)+CHR(10)
					oMemoEmp:Refresh()
					lRet := .F.
				elseif nCount > 0
					cTextMmEmp += STR0100 +alltrim(Str(Val(SubStr(cCmbEmp,1,2)))) + STR0101 +CHR(13)+CHR(10)
					oMemoEmp:Refresh()
					lRet := .F.
				else
					lExitFilRM := .F.
					while (cAlias)->( EoF() )
						if (cAlias)->CODFILIAL == Val(aEmpFilPR[nPos][2][2])
							lExitFilRM := .T.
							exit
						endif
						(cAlias)->( dbSkip() )
					end
					if !lExitFilRM
						cTextMmEmp += STR0090 +alltrim(Str(Val(aEmpFilPR[nPos][2][2])))+ STR0091 +alltrim(Str(Val(SubStr(cCmbEmp,1,2))))+ STR0092 +CHR(13)+CHR(10)
						oMemoEmp:Refresh()
						lRet := .F.
					endif
				endif
				(cAlias)->( dbCloseArea() )
			endif
	
		endif
		
		if lRet //Se nao encontrou inconsistencia na estrutura de filiais dos sistemas Protheus e Classis
			cTextMmEmp += STR0102 +CHR(13)+CHR(10)
		endif
	
		cTextMmEmp += STR0103 +DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
		oMemoEmp:Refresh()
	
	else
		lRet := .F.
	endif
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
Else
	cTextMmEmp += " usando gestใo de empresasa" +CHR(13)+CHR(10)
	cTextMmEmp += STR0103 +DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
EndIf
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCDetalheบAutor  ณ Alberto Deviciente บ Data ณ 09/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza arrays com detalhamento dos processos a serem     บฑฑ
ฑฑบ          ณ executados                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinDetalhes 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCDetalhe()
Local nInd 		:= 0
Local nPos 		:= 0
Local nX 		:= 0
Local cTabProth := ""
Local cModoTbPr := ""
Local cFilProth := ""

aEmpsSel := {}
aDetalhAux 	:= {}

if SubStr(cCmbEmp,1,2) == "--" //Se foi selecionado "Todas as empresas"
	for nInd:=1 to len(aCmbEmps)
		if SubStr(aCmbEmps[nInd],1,2) == "--"
			loop
		endif
	
		aAdd( aEmpsSel, SubStr(aCmbEmps[nInd],1,2) )
		
		nPos := Ascan(aEmpFilPR,{ |x| x[1] == SubStr(aCmbEmps[nInd],1,2)})
		aAdd( aDetalhAux, {SubStr(aCmbEmps[nInd],1,2)} )

		for nX:=1 to len(aProcessos)
			if aProcessos[nX,1]
				
				//Tabela do Protheus
				cTabProth := aProcessos[nX,6]
			
				//Verifica se a tabela esta em modo exclusivo ou compartilhado
				if PxCTabModo(SubStr(aCmbEmps[nInd],1,2), cTabProth) == "E"
					cModoTbPr := STR0104 //Modo da Tabela (Exclusivo)
					cFilProth := aEmpFilPR[nPos][2][2] //Filial do Protheus para a tabela em questao
				else
					cModoTbPr := STR0105 //Modo da Tabela (Compartilhado)
					cFilProth := "  " //Filial do Protheus para a tabela em questao
				endif
				
				//Compoe o nome completo da Tabela do Protheus
				cTabProth := cTabProth+SubStr(aCmbEmps[nInd],1,2)+"0"
				
				aAdd(aDetalhAux[len(aDetalhAux)], {aProcessos[nX,2], aProcessos[nX,5], cTabProth, cModoTbPr, cFilProth} )
			endif
		next nX
	next nInd	
else
	aAdd( aEmpsSel, SubStr(cCmbEmp,1,2) )
	
	nPos := Ascan(aEmpFilPR,{ |x| x[1] == SubStr(cCmbEmp,1,2)})
	aAdd( aDetalhAux, {SubStr(cCmbEmp,1,2)} )

	for nX:=1 to len(aProcessos)
		if aProcessos[nX,1]

			//Tabela do Protheus
			cTabProth := aProcessos[nX,6]
			
			//Verifica se a tabela esta em modo exclusivo ou compartilhado
			if PxCTabModo(SubStr(cCmbEmp,1,2), cTabProth) == "E"
				cModoTbPr := STR0104 //Modo da Tabela (Exclusivo)
				cFilProth := aEmpFilPR[nPos][2][2] //Filial do Protheus para a tabela em questao
			else
				cModoTbPr := STR0105 //Modo da Tabela (Compartilhado)
				cFilProth := "  " //Filial do Protheus para a tabela em questao
			endif
			
			//Compoe o nome completo da Tabela do Protheus
			cTabProth := cTabProth+SubStr(cCmbEmp,1,2)+"0"
			
			aAdd(aDetalhAux[len(aDetalhAux)],{ aProcessos[nX,2], aProcessos[nX,5], cTabProth, cModoTbPr, cFilProth })
		endif
	next nX
endif

//Atualiza o array com as empresas selecionadas
oListEmps:AARRAY := aEmpsSel
oListEmps:Refresh()

//Atualiza o array com o detalhamento das tabelas/processos a serem sincronizadas
aTabsSinc := {}
for nInd:=2 to len(aDetalhAux[1])
	aAdd( aTabsSinc, aDetalhAux[1][nInd] )
next nInd
oListTabSin:AARRAY := aTabsSinc
oListTabSin:Refresh()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCAtuDetaบAutor  ณ Alberto Deviciente บ Data ณ 09/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza o detalhameno dos processos ao selecionar a empresaบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinAtuDeta 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCAtuDeta()
Local nLinha 	:= oListEmps:nAt //Linha selecionada
Local nInd 		:= 0
Local nPos  	:= 0

if len(oListEmps:AARRAY) > 0 .and. !empty(oListEmps:AARRAY[1])
	nPos := Ascan(aDetalhAux,{ |x| x[1] == oListEmps:AARRAY[nLinha]})
	

	//Atualiza o array com o detalhamento das tabelas/processos a serem sincronizadas
	aTabsSinc := {}
	for nInd:=2 to len(aDetalhAux[nPos])
		aAdd( aTabsSinc, aDetalhAux[nPos][nInd] )
	next nInd
	oListTabSin:AARRAY := aTabsSinc
	oListTabSin:Refresh()
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCProcSinบAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa o processamento da Sincronizacao.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntProcSin 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCProcSin()
Local nQtdEmp 	:= 0
Local nQtdProc 	:= 0
Local nCurrent1
Local nCurrent2
Local nPos 		:= 0
Local nX		:= 0
Local nY		:= 0
Local cTxtMSAnt:= ""
Local lSucess  	:= .F.
Local nProcess  := 0
local ccoligada := ''
local RMfilial := ''

//valida se esta usando Gestใo
if FWSizeFilial() > 2
	ccoligada	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
	RMfilial	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[2]
else
	ccoligada:= SM0->M0_CODIGO
	RMfilial := SM0->M0_CODFIL
EndIf

nQtdEmp := if(SubStr(cCmbEmp,1,2)=="--",(len(aCmbEmps)-1),1)
aEval( aProcessos, { |x| nQtdProc += iif( x[1] , 1, 0 ) } )

// cria as r้guas de processamento
oMeter1:= tMeter():New(100,005,{|u|if(Pcount()>0,nMeter1:=u,nMeter1)},nQtdProc,oWizard:oMPanel[5],290,10,   ,.T.)
oMeter2:= tMeter():New(127,005,{|u|if(Pcount()>0,nMeter2:=u,nMeter2)},nQtdEmp,oWizard:oMPanel[5],290,10,   ,.T.)

// inicia a r้gua 2
oMeter2:Set(0)

oSay1Pn5:= TSay():New( 92/*<nRow>*/, 005/*<nCol>*/, {|| STR0106 } /*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSayRegua1:= TSay():New( 92/*<nRow>*/, 115/*<nCol>*/, {|| "" } /*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, oFont/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSay2Pn5:= TSay():New( 120/*<nRow>*/, 005/*<nCol>*/, {|| STR0107 } /*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSayRegua2:= TSay():New( 120/*<nRow>*/, 115/*<nCol>*/, {|| "" } /*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, oFont/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

// pega valor corrente da r้gua
nCurrent1:= Eval(oMeter1:bSetGet)
nCurrent2:= Eval(oMeter2:bSetGet)

cTxtMSin := ""
oMemoSinc:Refresh()

for nX:=1 to nQtdEmp
	if SubStr(cCmbEmp,1,2) <> "--" //Apenas uma empresa foi selecionada
		nPos := Ascan(aEmpSM0,{ |x| x[2] == SubStr(cCmbEmp,1,2)})
	else
		nPos := Ascan(aEmpSM0,{ |x| x[2] == SubStr(aCmbEmps[nX+1],1,2)})
	endif
	TCUNLINK(nAmbCLASSIS) // Finaliza a conexao do TOP com o ambiente CLASSIS NET [nAmbCLASSIS]
	RpcClearEnv()
	If !( lOpen := MyOpenSm0Ex() )
		Exit
	EndIf
	SM0->(dbGoto(aEmpSM0[nPos,1]))
	RpcSetType(2) 
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	lMsFinalAuto := .F.
	
	//Busca conexao com as bases de dados (Protheus e RM)
	_IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	oSayRegua2:CCAPTION := STR0108 +Alltrim(str(nCurrent2+1))+ STR0109 +alltrim(str(oMeter2:nTotal))
	oSayRegua2:Refresh()
	
	cTxtMSin += STR0110 +SM0->M0_CODIGO+" - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
	oMemoSinc:Refresh()
	oMeter2:Refresh()
	
	//Atualiza o conteudo do parametro MV_ACCATPR
	if !empty(cMVACCATPR)
		dbSelectArea("SX6")
		SX6->(DbSetOrder(1))
		if dbSeek(xFilial("SX6")+"MV_ACCATPR")
			RecLock("SX6",.F.)
			SX6->X6_CONTEUD := AllTrim(cMVACCATPR)
			MsUnLock()
		endif
	endif
	
	//Atualiza o conteudo do parametro MV_GPCFUPR
	if !empty(cMVGPCFUPR)
		dbSelectArea("SX6")
		SX6->(DbSetOrder(1))
		if dbSeek(xFilial("SX6")+"MV_GPCFUPR")
			RecLock("SX6",.F.)
			SX6->X6_CONTEUD := AllTrim(cMVGPCFUPR)
			MsUnLock()
		endif
	endif
	
	// inicia a r้gua 1
	oMeter1:Set(0)
	nCurrent1 := 0
	
	nProcess := 0
	
	//Laco para execucao dos processos selecionados
	for nY:=1 to nQtdProc
		nProcess++
		while nProcess <= len(aProcessos) .and. !aProcessos[nProcess][1]
			nProcess++
		end
		
		cTxtMSAnt := cTxtMSin

		cTxtMSin += STR0111 +Alltrim(aProcessos[nProcess][2])+" - "+DToC(Date())+" - "+Time()+ STR0112
		oMemoSinc:Refresh()
		
		oSayRegua1:CCAPTION := STR0113 +Alltrim(aProcessos[nProcess][2])
		nCurrent1+=1
		oMeter1:Set(nCurrent1)
		oMeter1:Refresh()

		//Chama a funcao do processo selecionado
		//lSucess := &(aProcessos[nProcess][3])
		lSucess := Eval(aProcessos[nProcess][3],cColigada,RMfilial)
				
		cTxtMSin := cTxtMSAnt
		
		if lSucess
			cTxtMSin += STR0114 +Alltrim(aProcessos[nProcess][2])+STR0115+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
		else
			cTxtMSin += STR0114 +Alltrim(aProcessos[nProcess][2])+STR0116+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
		endif
		
		oMemoSinc:Refresh()

	next nY
    
	cTxtMSin += STR0117 +SM0->M0_CODIGO+" - "+DToC(Date())+" - "+Time() + CHR(13)+CHR(10)+CHR(13)+CHR(10)
	oMemoSinc:Refresh()
	
	nCurrent2+=1
	
	// atualiza r้gua
	oMeter2:Set(nCurrent2)
	
next nX

RpcClearEnv()
lOpen := MyOpenSm0Ex()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PxCCtrl1 บAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ativa ou desativa objetos na tela.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinCtrl1 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCCtrl1(lEmpsOk)

oSay1Pn3:LVISIBLECONTROL := lEmpsOk
oSay2Pn3:LVISIBLECONTROL := !lEmpsOk
oSay3Pn3:LVISIBLECONTROL := !lEmpsOk

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PxCCtrl2 บAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ativa ou desativa objetos na tela.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinCtrl2 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCCtrl2()
oSay1Pn5:LVISIBLECONTROL := .F.
oSay2Pn5:LVISIBLECONTROL := .F.
oSayRegua1:LVISIBLECONTROL := .F.
oSayRegua2:LVISIBLECONTROL := .F.
oMeter1:LVISIBLECONTROL:=.F.
oMeter2:LVISIBLECONTROL:=.F.
oWizard:OBACK:LVISIBLE:=.F.
oWizard:OCANCEL:LVISIBLECONTROL:=.F.

TSay():New( 095/*<nRow>*/, 007/*<nCol>*/, {|| STR0118 }	/*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Processamento da sincroniza็ใo concluํdo. Clique em <Finalizar>" 
TSay():New( 110/*<nRow>*/, 007/*<nCol>*/, {|| STR0119 }	/*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Para consultar detalhes do processamento, verifique o(s) arquivo(s) de LOG no diret๓rio: "
TSay():New( 118/*<nRow>*/, 007/*<nCol>*/, {|| cDiretorio }	/*<{cText}>*/, oWizard:oMPanel[5]/*[<oWnd>]*/, /*[<cPict>]*/, oFont1/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 300/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

if lSelProcProf //Se o processo "Funcionแrio/Professor" foi selecionado, entao exibe a mensagem solicitando acessar a rotina de Professores do Classis Net para completar a sincronizacao dos "Funcionarios/Professores"
	MsgAlert(Space(25)+ STR0120 +Space(25)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+ STR0121 +Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0122 )
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCSinMarkบAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao do Processo selecionado.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntSinMark 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCSinMark()
Local lOk := .T.

if !aProcessos[oListProc:nAt,1]
	//Executa o procedimento do Processo selecionado, nos casos de alguma validacao colocada ao selecionar o processo
	lOk := &(aProcessos[oListProc:nAt][4])
endif

if lOk
	aProcessos[oListProc:nAt,1] := !aProcessos[oListProc:nAt,1]
	oListProc:Refresh()
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCSinMkAlบAutor  ณ Alberto Deviciente บ Data ณ 03/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao de todos os processsos.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se IntSinMkAl 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCSinMkAl()
Local nCont := 0
Local nInd 	:= 0
Local lOk 	:= .T.

aEval( aProcessos, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == len(aProcessos)
	aEval( aProcessos, {|x| x[1] := .F.} )
else
	for nInd:=1 to len(aProcessos)
		if !aProcessos[nInd][1]
			lOk := &(aProcessos[nInd][4])
			if lOk
				aProcessos[nInd][1] := .T.
			endif
		endif
	next nInd
endif

oListProc:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCLogArq บAutor  ณAlberto Deviciente  บ Data ณ 07/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera arquivo de Log para informar se alguma coisa nao       บฑฑ
ฑฑบ          ณfuncionou corretamente no processamento.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณPxCLogArq ( ExpC1, ExpC2 )                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Path e nome do arquivo para gerar o log             บฑฑ
ฑฑบ          ณExpC2 - Texto a ser gravado no arquivo de log.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinLogArq 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCLogArq( cArquivo, cTexto )
Local nHdl 		:= 0

If !File(cArquivo)
	nHdl := FCreate(cArquivo)
Else
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
cTexto += Chr(13)+Chr(10)
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCCCusto บAutor  ณ Alberto Deviciente บ Data ณ 24/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Centro de Custos.                 บฑฑ
ฑฑบ          ณProtheus (CTT) x Classis Net (GCCUSTO)                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegra     ณTodos os Centros de Custos do Protheus serao migrados para  บฑฑ
ฑฑบDefinida: ณo RM Classis Net.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincCCusto 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCCCusto(cEmp, cFil)
Local lRet 		:= .T.
Local lError	:= .F.
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cPermitelanc := ""
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Centro_Custo.LOG"

//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0123 +cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

dbSelectArea("CTT")

//Seleciona todos os registros da tabela CTT (Centro de Custos) da empresa em questao
cQRY := "SELECT CTT_CUSTO CCUSTO, CTT_DESC01 DESCR, CTT_BLOQ BLOQ "
cQRY += "  FROM "+RetSQLName("CTT")
cQRY += " WHERE CTT_FILIAL = '"+xFilial("CTT")+"'"
cQRY += "   AND D_E_L_E_T_ = ' '"

dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)

// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )

while (cAlias1)->( !EoF() )

	//Antes de inserir, verifica se o registro ja existe
	cQRY := "SELECT COUNT(CODCCUSTO) QTD"
	cQRY += "  FROM GCCUSTO"
	cQRY += " WHERE CODCOLIGADA = "+cEmp
	cQRY += "   AND CODCCUSTO = '"+alltrim((cAlias1)->CCUSTO)+"'"
	
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias2,.F.,.T.)
	
	if (cAlias2)->QTD > 0
		//Se o registro jah existe, Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0124 +alltrim((cAlias1)->CCUSTO) + STR0125 )
	else
		//Insere o registro
		cPermitelanc := if((cAlias1)->BLOQ == "1","F","T")
		
		cQRY := "insert into GCCUSTO "
		cQRY += " (CODCOLIGADA, CODCCUSTO, NOME, PERMITELANC, ATIVO, CODREDUZIDO) "
		cQRY += " values ("+cEmp+", '"+alltrim((cAlias1)->CCUSTO)+"', '"+alltrim(SubStr((cAlias1)->DESCR,1,60))+"', '"+cPermitelanc+"', '"+cPermitelanc+"', '"+alltrim((cAlias1)->CCUSTO)+"')"
		if TcSqlExec(cQRY) < 0
			conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop( STR0126 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //"Erro ao tentar incluir registro na tabela GCCUSTO: "
			lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0127 +TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
		else
			TcSqlExec("COMMIT") 
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0128 +alltrim((cAlias1)->CCUSTO)+STR0129)
		endif
	endif
	
	(cAlias2)->( dbCloseArea() )

	if lError
		lRet := .F.
		Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
	endif
	
	(cAlias1)->( dbSkip() )
end

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0130 +cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )
(cAlias1)->( dbCloseArea() )

Return lRet
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCClient บAutor  ณ Alberto Deviciente บ Data ณ 04/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Clientes.                         บฑฑ
ฑฑบ          ณProtheus (SA1) x Classis Net (FCFO)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegra     ณTodos os Clientes do Classis Net serao migrados para o      บฑฑ
ฑฑบDefinida: ณProtheus.                                                   บฑฑ
ฑฑบ          ณSera alimentada a tabela INT_CLIENTE para que a trigger sejaบฑฑ
ฑฑบ          ณdisparada a e alimente a tabela SA1 do Protheus.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincClient 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCClient(cEmp, cFil)
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cAlias3 	:= GetNextAlias()
Local cQry 		:= ""
Local lError	:= .F.
Local cCep 		:= ""
Local cTelefone	:= ""
Local cTelex	:= ""
Local cFax		:= ""
Local cCGC		:= ""
Local cCepPGTO	:= ""
Local cCepENTREGA:= ""
Local cNome 	:= ""
Local cNomeFantas:= ""
Local cEndereco := ""
Local cBairro	:= ""
Local cCidade	:= ""
Local cEndCobr	:= ""
Local cBairCob	:= ""
Local cCidCobr	:= ""
Local cEndEntreg:= ""
Local cBairEnt	:= ""
Local cCidEntr	:= ""
Local cContato	:= ""
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Clientes.LOG"
Local cCodMun := ""
Local nTamCodCli
Local nTamNome
Local nTamNmFan
Local nTamCEP
Local nTamCEPCob
Local nTamCEPEnt
Local nTamTelefo
Local nTamTelex
Local nTamFAX
Local nTamCGC
Local nTamEnder
Local nTamCid
Local nTamBairro
Local nTamEndCob
Local nTamDPais
Local nTamEndEnt
Local nTamContat
Local nTamInsEst
Local nTamInsMun
Local nTamRG
Local nTamBarCob
Local nTamCidCob
Local nTamBarEnt
Local nTamCidEnt
Local nTamEmail
Local nTamCdMun


// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

//Antes de executar o Processo, Verifica se a tabela INT_CLIENTE existe
if !TCCanOpen("INT_CLIENTE")
	MsgSTop(STR0131) //"Nใo serแ possํvel sincronizar os Clientes, pois nใo foi encontrada a tabela INT_CLIENTE na base de dados do Protheus."
	//Se nao existir a tabela, aborta a execucao do Processo
	Return .F.
endif


//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time() + STR0132 + cEmp+" *****")

//Busca o tamanho correto dos campos
nTamCodCli 	:= PxCTamCmp("CLI_CODIGO", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamNome 	:= PxCTamCmp("CLI_NOME", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamNmFan 	:= PxCTamCmp("CLI_NOMEFANTASIA", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCEP 	:= PxCTamCmp("CLI_CEP", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCEPCob 	:= PxCTamCmp("CLI_CEPCOB", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCEPEnt 	:= PxCTamCmp("CLI_CEPENTR", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamTelefo 	:= PxCTamCmp("CLI_TEL", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamTelex 	:= PxCTamCmp("CLI_TELEX", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamFAX 	:= PxCTamCmp("CLI_FAX", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCGC 	:= PxCTamCmp("CLI_CGC", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamEnder 	:= PxCTamCmp("CLI_ENDERECO", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCid 	:= PxCTamCmp("CLI_CIDADE", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamBairro 	:= PxCTamCmp("CLI_BAIRRO", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamEndCob 	:= PxCTamCmp("CLI_ENDCOB", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamDPais 	:= PxCTamCmp("CLI_DESCPAIS", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamEndEnt 	:= PxCTamCmp("CLI_ENDENTREGA", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamContat 	:= PxCTamCmp("CLI_CONTATO", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamInsEst 	:= PxCTamCmp("CLI_INSCESTADUAL", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamInsMun 	:= PxCTamCmp("CLI_INSCMUNICIPAL", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamRG 		:= PxCTamCmp("CLI_RG", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamBarCob 	:= PxCTamCmp("CLI_BAIRROCOB", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCidCob 	:= PxCTamCmp("CLI_CIDADECOB", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamBarEnt 	:= PxCTamCmp("CLI_BAIRROENTR", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamCidEnt 	:= PxCTamCmp("CLI_CIDADEENTR", "INT_CLIENTE") //Busca o tamanho correto do campo
nTamEmail 	:= PxCTamCmp("CLI_EMAIL", "INT_CLIENTE") //Busca o tamanho correto do campo
If ClsVersion("CLI_CODMUN")
	nTamCdMun 	:= PxCTamCmp("CLI_CODMUN", "INT_CLIENTE") //Busca o tamanho correto do campo
EndIf

//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )

//Verifica se existe algum registro na tabela FCFO do Classis com codigo diferente de 6 posicoes
cQuery := "SELECT COUNT(CODCFO) QTD"
cQuery += "  FROM FCFO"
cQuery += " WHERE "
if lMSSQL //SQL
	cQuery += "   LEN(RTRIM(CODCFO)) <> 6"
else //Oracle
	cQuery += "   LENGTH(RTRIM(CODCFO)) <> 6"
endif
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias1, .F., .T.)

if (cAlias1)->( !EoF() ) .and. (cAlias1)->QTD > 0
	//Se encontrou algum registro na tabela FCFO com codigo diferente de 6 posicoes, aborta a execucao do Processo
	//Grava o LOG
	PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0133 +cEmp+" *****")
	PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0134)
	PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0135 +cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))
	(cAlias1)->( dbCloseArea() )
	Return .F.
endif
(cAlias1)->( dbCloseArea() )


//--Seleciona todos os clientes do Classis Net da empresa em questao
cQuery := "SELECT "
cQuery += "CODCOLIGADA,CODCFO,NOME,PESSOAFISOUJUR,NOMEFANTASIA,RUA,NUMERO,COMPLEMENTO,CIDADE,CODETD,BAIRRO,CEP,"
cQuery += "TELEFONE,TELEX,FAX,RUAPGTO,NUMEROPGTO,COMPLEMENTOPGTO,PAIS,IDPAIS,RUAENTREGA,NUMEROENTREGA,COMPLEMENTREGA,"
cQuery += "CONTATO,CGCCFO,INSCRESTADUAL,INSCRMUNICIPAL,CIDENTIDADE,BAIRROPGTO,CEPPGTO,CIDADEPGTO,CODETDPGTO,"
cQuery += "BAIRROENTREGA,CEPENTREGA,CIDADEENTREGA,CODETDENTREGA,EMAIL,ATIVO"
If ClsVersion("CLI_CODMUN")
	cQuery += ",CODMUNICIPIO"
EndIf
//Converte o campo do tipo data para Caractere no formato utilizado pelo Protheus
if lMSSQL //SQL
	cQuery += ",Convert(varchar(8),DTNASCIMENTO,112) DTNASCIMENTO"
else //Oracle
	cQuery += ",TO_CHAR(DTNASCIMENTO,'YYYYMMDD') DTNASCIMENTO"
endif
cQuery += " FROM FCFO"
cQuery += " WHERE CODCOLIGADA = "+alltrim(str(val(cEmp)))
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias1, .F., .T.)

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

if (cAlias1)->( !EoF() ) //Verifica se foi encontrado algum cliente

	while (cAlias1)->( !EoF() )
		
		//Antes de inserir verifica se jแ existe o cliente na base de dados do Protheus
		cQuery := "SELECT COUNT(A1_COD) QTD"
		cQuery += "  FROM "+RetSQLName("SA1")
		cQuery += " WHERE A1_FILIAL = '"+xFilial("SA1")+"'"
		cQuery += "   AND A1_COD = '"+alltrim((cAlias1)->CODCFO)+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0 //Verifica se ja encontrou o cliente no Protheus
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0136 +alltrim((cAlias1)->CODCFO)+STR0137+RetSQLName("SA1")+STR0138)
		else
			//Se ainda nao encontrou o registro, insere na tabela INT_CLIENTE
			//Antes de inserir o registro, verifica se jah existe na INT_CLIENTE
			cQuery := "SELECT COUNT(CLI_CODIGO) QTD"
			cQuery += "  FROM INT_CLIENTE"
			cQuery += " WHERE CLI_COLIGADA = "+alltrim(str(val(cEmp)))
			cQuery += "   AND CLI_FILIAL = '"+cFil+"'"
			cQuery += "   AND CLI_CODIGO = '"+alltrim((cAlias1)->CODCFO)+"'"
			cQuery += "   AND CLI_PROCIMPORT = 'I'" //I=Insert
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias3, .F., .T.)
			
			if (cAlias3)->( !EoF() ) .and. (cAlias3)->QTD > 0
				//Se o registro jah existe, Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0136+alltrim((cAlias1)->CODCFO)+STR0139)
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณElimina caracteres que fazem parte da Mascaraณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cCep 		:= SubStr(PxCExcSimb((cAlias1)->CEP, {" ","-"}),1,nTamCEP)
				cCepPGTO 	:= SubStr(PxCExcSimb((cAlias1)->CEPPGTO, {" ","-"}),1,nTamCEPCob)
				cCepENTREGA := SubStr(PxCExcSimb((cAlias1)->CEPENTREGA, {" ","-"}),1,nTamCEPEnt)
				cTelefone 	:= SubStr(PxCExcSimb((cAlias1)->TELEFONE, {" ","(",")","-"}),1,nTamTelefo)
				cTelex 		:= SubStr(PxCExcSimb((cAlias1)->TELEX, {" ","(",")","-"}),1,nTamTelex)
				cFax 		:= SubStr(PxCExcSimb((cAlias1)->FAX, {" ","(",")","-"}),1,nTamFAX)
				cCGC 		:= SubStr(PxCExcSimb((cAlias1)->CGCCFO, {" ",".","/","-"}),1,nTamCGC)
				
				//------------------------------- // ----------------------------------------
				
				
				cNome 		:= SubStr((cAlias1)->NOME,1,nTamNome)
				cNomeFantas := SubStr((cAlias1)->NOMEFANTASIA,1,nTamNmFan)
				cEndereco 	:= SubStr(alltrim((cAlias1)->RUA)+", "+alltrim((cAlias1)->NUMERO)+" - "+alltrim((cAlias1)->COMPLEMENTO),1,nTamEnder)
				cBairro 	:= SubStr((cAlias1)->BAIRRO,1,nTamBairro)
				cCidade 	:= SubStr((cAlias1)->CIDADE,1,nTamCid)
				cEndCobr 	:= SubStr(alltrim((cAlias1)->RUAPGTO)+", "+alltrim((cAlias1)->NUMEROPGTO)+" - "+alltrim((cAlias1)->COMPLEMENTOPGTO),1,nTamEndCob)
				cBairCob 	:= SubStr((cAlias1)->BAIRROPGTO,1,nTamBarCob)
				cCidCobr 	:= SubStr((cAlias1)->CIDADEPGTO,1,nTamCidCob)
				cEndEntreg 	:= SubStr(alltrim((cAlias1)->RUAENTREGA)+", "+alltrim((cAlias1)->NUMEROENTREGA)+" - "+alltrim((cAlias1)->COMPLEMENTREGA),1,nTamEndEnt)
				cBairEnt 	:= SubStr((cAlias1)->BAIRROENTREGA,1,nTamBarEnt)
				cCidEntr 	:= SubSTr((cAlias1)->CIDADEENTREGA,1,nTamCidEnt)
				cContato 	:= SubStr((cAlias1)->CONTATO,1,nTamContat)
				If ClsVersion("CLI_CODMUN")
					cCodMun 	:= SubStr((cAlias1)->CODMUNICIPIO,1,nTamCdMun)					
				EndIf
				
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se existe apostrofo nos campos abaixo e faz o tratamento necessario para    ณ
				//ณnao dar erro na insercao do registro com apostrofo no banco de dados                 ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cNome 		:= PxCApostro(cNome,nTamNome)
				cNomeFantas := PxCApostro(cNomeFantas,nTamNmFan)
				cEndereco 	:= PxCApostro(cEndereco,nTamEnder)
				cBairro		:= PxCApostro(cBairro,nTamBairro)
				cCidade		:= PxCApostro(cCidade,nTamCid)
				cEndCobr	:= PxCApostro(cEndCobr,nTamEndCob)
				cBairCob	:= PxCApostro(cBairCob,nTamBarCob)
				cCidCobr	:= PxCApostro(cCidCobr,nTamCidCob)
				cEndEntreg	:= PxCApostro(cEndEntreg,nTamEndEnt)
				cBairEnt	:= PxCApostro(cBairEnt,nTamBarEnt)
				cCidEntr	:= PxCApostro(cCidEntr,nTamCidEnt)
				cContato	:= PxCApostro(cContato,nTamContat)
				
				cNome 		:= if(empty(cNome), " ", cNome)
				cNomeFantas := if(empty(cNomeFantas), " ", cNomeFantas)
				cEndereco 	:= if(empty(cEndereco), " ", cEndereco)
				cBairro 	:= if(empty(cBairro), " ", cBairro)
				cCidade 	:= if(empty(cCidade), " ", cCidade)
				cEndCobr 	:= if(empty(cEndCobr), " ", cEndCobr)
				cBairCob 	:= if(empty(cBairCob), " ", cBairCob)
				cCidCobr 	:= if(empty(cCidCobr), " ", cCidCobr)
				cEndEntreg 	:= if(empty(cEndEntreg), " ", cEndEntreg)
				cBairEnt 	:= if(empty(cBairEnt), " ", cBairEnt)
				cCidEntr 	:= if(empty(cCidEntr), " ", cCidEntr)
				cContato 	:= if(empty(cContato), " ", cContato)
				
				//Migra cliente
				//Insere registro na tabela INT_CLIENTE (Tabela de integracao de clientes)
				//Apos inserir o registro nesta tabela, sera disparada uma trigger desta tabela para inserir o cliente no Protheus
				cQry := "INSERT INTO INT_CLIENTE "
				cQry +=	"	(CLI_COLIGADA,CLI_FILIAL,CLI_CODIGO,CLI_NOME,CLI_PESSOA,CLI_NOMEFANTASIA,CLI_ENDERECO,"
				cQry +=	"	CLI_CIDADE,CLI_ESTADO,CLI_BAIRRO,CLI_CEP,CLI_TEL,CLI_TELEX,CLI_FAX,CLI_ENDCOB,CLI_DESCPAIS,"
				cQry +=	"	CLI_IDPAIS,CLI_ENDENTREGA,CLI_CONTATO,CLI_CGC,CLI_INSCESTADUAL,CLI_INSCMUNICIPAL,CLI_RG,"
				cQry +=	"	CLI_DTNASC,CLI_BAIRROCOB,CLI_CEPCOB,CLI_CIDADECOB,CLI_ESTCOB,CLI_BAIRROENTR,CLI_CEPENTR,"
				cQry +=	"	CLI_CIDADEENTR,CLI_ESTENTR,CLI_EMAIL,CLI_ATIVO,CLI_DATAGRAVA,CLI_HORAGRAVA,CLI_USUGRAVA,"
				cQry +=	"	CLI_OBSIMPORT,CLI_STATUSIMPORT,CLI_ROTIMPORT,CLI_ROTGRAVA,CLI_PROCIMPORT"
				If ClsVersion("CLI_CODMUN")
					cQry +=	"	,CLI_CODMUN"
				EndIf
				cQry +=	",CLI_GRUPO,CLI_PRFILIAL) "
				cQry +=	"VALUES "
				if lOracle //Se for Banco de Dados Oracle, trata os campos tipo DATA diferentemente
					cQry +=	"  ("+alltrim(str((cAlias1)->CODCOLIGADA))+",'"+cFil+"','"+SubStr((cAlias1)->CODCFO,1,nTamCodCli)+"','"+cNome+"'"
					cQry +=	"	,'"+(cAlias1)->PESSOAFISOUJUR+"','"+cNomeFantas+"','"+cEndereco+"'"
					cQry +=	"	,'"+cCidade+"','"+(cAlias1)->CODETD+"','"+cBairro+"','"+cCep+"'"
					cQry +=	"	,'"+cTelefone+"','"+cTelex+"','"+cFax+"','"+cEndCobr+"'"
					cQry +=	"	,'"+SubStr((cAlias1)->PAIS,1,nTamDPais)+"','"+alltrim(str((cAlias1)->IDPAIS))+"','"+cEndEntreg+"'"
					cQry +=	"	,'"+cContato+"','"+cCGC+"','"+SubStr((cAlias1)->INSCRESTADUAL,1,nTamInsEst)+"','"+SubStr((cAlias1)->INSCRMUNICIPAL,1,nTamInsMun)+"'"
					cQry +=	"	,'"+SubStr((cAlias1)->CIDENTIDADE,1,nTamRG)+"'"
					cQry +=	"	,to_date('"+(cAlias1)->DTNASCIMENTO+"','YYYYMMDD')"
					cQry +=	"	,'"+cBairCob+"','"+cCepPGTO+"'"
					cQry +=	"	,'"+cCidCobr+"','"+(cAlias1)->CODETDPGTO+"','"+cBairEnt+"'"
					cQry +=	"	,'"+cCepENTREGA+"','"+cCidEntr+"','"+(cAlias1)->CODETDENTREGA+"','"+SubStr((cAlias1)->EMAIL,1,nTamEmail)+"'"
					cQry +=	"	,'"+alltrim(str((cAlias1)->ATIVO))+"'"
					cQry +=	"	,to_date('"+dToS(Date())+"','YYYYMMDD')"
					cQry +=	"	,'"+Time()+"','SINCRONIZACAO',' ','1',' ','SINCRO','I'"
					If ClsVersion("CLI_CODMUN")
						cQry +=	",'" + cCodMun + "'"
					EndIf
					if FWSizeFilial() > 2 // caso esteja usando gestใo corporativa 
						cQry +=	",'" + SM0->M0_CODIGO + "','" +  SM0->M0_CODFIL + "') "
					else
						cQry +=	",,)"
					endIf
				else
					cQry +=	"  ("+alltrim(str((cAlias1)->CODCOLIGADA))+",'"+cFil+"','"+SubStr((cAlias1)->CODCFO,1,nTamCodCli)+"','"+cNome+"'"
					cQry +=	"	,'"+(cAlias1)->PESSOAFISOUJUR+"','"+cNomeFantas+"','"+cEndereco+"'"
					cQry +=	"	,'"+cCidade+"','"+(cAlias1)->CODETD+"','"+cBairro+"','"+cCep+"'"
					cQry +=	"	,'"+cTelefone+"','"+cTelex+"','"+cFax+"','"+cEndCobr+"'"
					cQry +=	"	,'"+SubStr((cAlias1)->PAIS,1,nTamDPais)+"','"+alltrim(str((cAlias1)->IDPAIS))+"','"+cEndEntreg+"'"
					cQry +=	"	,'"+cContato+"','"+cCGC+"','"+SubStr((cAlias1)->INSCRESTADUAL,1,nTamInsEst)+"','"+SubStr((cAlias1)->INSCRMUNICIPAL,1,nTamInsMun)+"'"
					cQry +=	"	,'"+SubStr((cAlias1)->CIDENTIDADE,1,nTamRG)+"'"
					cQry +=	"	,'"+(cAlias1)->DTNASCIMENTO+"'"
					cQry +=	"	,'"+cBairCob+"','"+cCepPGTO+"'"
					cQry +=	"	,'"+cCidCobr+"','"+(cAlias1)->CODETDPGTO+"','"+cBairEnt+"'"
					cQry +=	"	,'"+cCepENTREGA+"','"+cCidEntr+"','"+(cAlias1)->CODETDENTREGA+"','"+SubStr((cAlias1)->EMAIL,1,nTamEmail)+"'"
					cQry +=	"	,'"+alltrim(str((cAlias1)->ATIVO))+"'"
					cQry +=	"	,'"+dToS(Date())+"'"
					cQry +=	"	,'"+Time()+"','SINCRONIZACAO',' ','1',' ','SINCRO','I'"
					If ClsVersion("CLI_CODMUN")
						cQry +=	",'" + cCodMun + "'"
					EndIf
					if FWSizeFilial() > 2 // caso esteja usando gestใo corporativa
						cQry +=	",'" + SM0->M0_CODIGO + "','" + SM0->M0_CODFIL + "')"
					else
						cQry +=	",,)"
					endIf
				endif
	  			
	  			Begin Transaction
		  			if TCSQLExec(cQry) < 0
			  			conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
						MsgStop( STR0140 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
						lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
					else
						TcSqlExec("COMMIT") 
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0136+alltrim((cAlias1)->CODCFO)+STR0142)
					endif
				End Transaction
			endif
			
			(cAlias3)->( dbCloseArea() )
		endif
		
		(cAlias2)->( dbCloseArea() )
		
		if lError
			lRet := .F.
			Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
		endif
		
		(cAlias1)->( dbSkip() )
	end
else
	//Grava o LOG
	PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0143)
endif

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0144+cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))

(cAlias1)->( dbCloseArea() )
dbSelectArea("SA1")


// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCMoeda  บAutor  ณ Alberto Deviciente บ Data ณ 27/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Moedas Contabeis.                 บฑฑ
ฑฑบ          ณProtheus (CT0) x Classis Net (GMOEDA)                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegras    ณ- Migra para o Classis, as moedas do Protheus que ainda nao บฑฑ
ฑฑบDefinidas:ณ existem no Classis.                                        บฑฑ
ฑฑบ          ณ- Migra para o Protheus, as moedas do Classis que ainda nao บฑฑ
ฑฑบ          ณ existem no Protheus.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincMoeda 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCMoeda(cEmp, cFil)
Local lRet 		:= .T.
Local lError	:= .F.
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cQuery 	:= ""
Local cQRY 		:= ""
Local cTipo  	:= "M" //Para referenciar que estah sendo gravado um tipo MOEDA e nใo um INDICE na tabela GMOEDA
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Moedas.LOG"
Local cNextCod 	:= ""

//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0145+cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

dbSelectArea("CTO")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1a. Parte: Migracao das moedas do Protheus que ainda nao existem no Classis Net     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0146 + " ----------" +Chr(13)+Chr(10))

//Seleciona todos os registros da tabela CTO (Moedas Contabeis) da empresa em questao
cQRY := "SELECT CTO_SIMB SIMB, CTO_DESC DESCR, CTO_DECIM DECIM "
cQRY += "  FROM "+RetSQLName("CTO")
cQRY += " WHERE CTO_FILIAL = '"+xFilial("CTO")+"'"
cQRY += "   AND D_E_L_E_T_ = ' '"
cQRY := ChangeQuery(cQRY)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)


// Alterna o TOP para o ambiente do CLASSIS.NET (RM?)
TCSetConn( nAmbCLASSIS )

while (cAlias1)->( !EoF() )
	
	//Antes de Incluir verifica se ja existe a Moeda no Classis
	cQuery := "SELECT COUNT(SIMBOLO) QTD"
	cQuery += "  FROM GMOEDA"
	cQuery += " WHERE SIMBOLO = '"+alltrim((cAlias1)->SIMB)+"'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
	
	if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0147+alltrim((cAlias1)->SIMB)+STR0148)
	else
		//Insere o registro na tabela GMOEDA
		cQRY := "insert into GMOEDA "
		cQRY += " (SIMBOLO, DESCRICAO, NUMCASASDECIMAIS, TIPO) "
		cQRY += " values ('"+alltrim((cAlias1)->SIMB)+"', '"+alltrim((cAlias1)->DESCR)+"', "+alltrim(Str((cAlias1)->DECIM))+", '"+cTipo+"')"
		if TcSqlExec(cQRY) < 0
			conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop(STR0149 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
			lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
		else
			TcSqlExec("COMMIT") 
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0150+alltrim((cAlias1)->SIMB)+STR0151)
		endif
	endif
	
	(cAlias2)->( dbCloseArea() )
	
	if lError
		lRet := .F.
		Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
	endif
	
	(cAlias1)->( dbSkip() )
end

(cAlias1)->( dbCloseArea() )

if !lError
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ2a. Parte: Migracao das moedas do Classis Net que ainda nao existem no Protheus     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0152 + " ----------" +Chr(13)+Chr(10))
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o Protheus ja possui a Moeda REAL R$ cadastrada.          				 ณ
	//ณSe nใo possuir, cadastra primeiro antes de iniciar a importacao do RM Classis para CTOณ
	//ณManter desta forma, pois em casos de base inicial do protheus em branco, o REAL deve  ณ 
	//ณpreferencialmente ser a primeira MOEDA. - SIGA3286									 ณ	 
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	TCSetConn(nAmbTOP)
	cQuery := " SELECT COUNT(*) TOTAL FROM " + retSqlName('CTO') + " CTO "
	cQuery += " WHERE CTO.CTO_FILIAL = '" + xFilial('CTO') + "'"
	cQuery += " 	AND CTO.CTO_SIMB LIKE 'R$'"
	cQuery += " 	AND CTO.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	if TCQ->TOTAL <= 0
		dbSelectArea('CTO')
		CTO->(dbSetOrder(1))
		RecLock('CTO',.T.)
		CTO->CTO_FILIAL	:= xFilial("CTO")
		CTO->CTO_MOEDA	:= GetSx8Num("CTO","CTO_MOEDA")
		CTO->CTO_DESC	:= "REAL"
		CTO->CTO_SIMB	:= "R$"
		CTO->CTO_BLOQ	:= "2" //2=Nao
		CTO->CTO_METPRJ := "1" //1=Regressao Linear
		CTO->CTO_DECIM	:= 2
		CTO->(MsUnLock())
	endif
	TCQ->(dbCloseArea())
	
		
	// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
	TCSetConn( nAmbCLASSIS )
	
	//Seleciona todos os registros da tabela GMOEDA (Moedas) do Classis Net
	cQuery := "SELECT SIMBOLO, DESCRICAO, NUMCASASDECIMAIS DECIMAIS"
	cQuery += "  FROM GMOEDA"
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)
	
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while (cAlias1)->( !EoF() )
		
		//Antes de Incluir verifica se ja existe a Moeda no Protheus
		cQuery := "SELECT COUNT(CTO_SIMB) QTD"
		cQuery += "  FROM "+RetSqlName("CTO")
		cQuery += " WHERE CTO_FILIAL = '"+xFilial("CTO")+"'"
		cQuery += "   AND CTO_SIMB = '"+alltrim((cAlias1)->SIMBOLO)+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0147+alltrim((cAlias1)->SIMBOLO)+STR0153+RetSqlName("CTO")+STR0154)
		else
			//Pega o proximo codigo de Moeda
			cNextCod := GetSx8Num("CTO","CTO_MOEDA")
			
			//Inclui o registro na tabela CTO do Protheus
			RecLock("CTO", .T.)
			CTO->CTO_FILIAL	:= xFilial("CTO")
			CTO->CTO_MOEDA	:= cNextCod
			CTO->CTO_DESC	:= alltrim((cAlias1)->DESCRICAO)
			CTO->CTO_SIMB	:= alltrim((cAlias1)->SIMBOLO)
			CTO->CTO_BLOQ	:= "2" //2=Nao
			CTO->CTO_METPRJ := "1" //1=Regressao Linear
			CTO->CTO_DECIM	:= if(empty((cAlias1)->DECIMAIS),2,(cAlias1)->DECIMAIS) //Casas decimais
			CTO->(MsUnLock())
			
			ConfirmSx8()
			
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0147+alltrim((cAlias1)->SIMBOLO)+STR0155)
		endif
		
		(cAlias2)->( dbCloseArea() )
		
		(cAlias1)->( dbSkip() )
	end
	
	//Verifica se o SXE existe fisicamente
	If FILE('SXE'+GetDbExtension())
		//Limpa SXE e SXF pra atualizar a numeracao sequencial quando acessar a rotina padrao do Protheus
		if Select("SXE") > 0
			SXE->( dbCloseArea() )
		endif
		dbUseArea(.T.,,"SXE","SXE",.F.)
		SXE->( dbGoTop() )
		While SXE->( !eof() )
			if SXE->XE_ALIAS == "CTO"
				RecLock( "SXE", .F. )
				SXE->( dbDelete() )
				SXE->( msUnlock() )
			endif
			SXE->( dbSkip() )
		end
		SXE->( dbCloseArea() ) // fecha a area aberta acima
	EndIf
	
	//Verifica se o SXF existe fisicamente
	If FILE('SXF'+GetDbExtension())	
		if Select("SXF") > 0
			SXF->( dbCloseArea() )
		endif
		dbUseArea(.T.,,"SXF","SXF",.F.)
		SXF->( dbGoTop() )
		While SXF->( !eof() )
			if SXF->XF_ALIAS == "CTO"
				RecLock( "SXF", .F. )
				SXF->( dbDelete() )
				SXF->( msUnlock() )
			endif
			SXF->( dbSkip() )
		end
		SXF->( dbCloseArea() ) // fecha a area aberta acima
	EndIf
endif

(cAlias1)->( dbCloseArea() )

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time() + STR0156 +cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PxCFunc  บAutor  ณ Alberto Deviciente บ Data ณ 12/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Funcionarios.                     บฑฑ
ฑฑบ          ณProtheus (SRA) x Classis Net (SPROFESSOR)                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegra     ณFuncionarios do Protheus serao migrados para o Classis Net  บฑฑ
ฑฑบDefinida: ณse a categoria deste funcionario estiver dentro do especifi-บฑฑ
ฑฑบ          ณcado no parametro "MV_ACCATPR".                             บฑฑ
ฑฑบ          ณSera alimentada a tabela INT_FUNC.                          บฑฑ
ฑฑบ          ณAo Final do processamento esta rotina orientara o usuario   บฑฑ
ฑฑบ          ณa acessar a rotina de cadastro de professores do Classis Netบฑฑ
ฑฑบ          ณpara que a sincronizacao dos professores seja totalmente    บฑฑ
ฑฑบ          ณconcluida.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincFunc 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCFunc(cEmp, cFil)
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cAlias3 	:= GetNextAlias()
Local cQry 		:= ""
Local lError	:= .F.
Local cCatFuncIN:= ""
Local nX		:= 0
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Funcionario_Professor.LOG"
Local cTelefone := ""
Local cNome 	:= ""
Local cPriNom	:= ""
Local cSegNom	:= ""
Local cPriSob	:= ""
Local cSegSob	:= ""
Local cApelido 	:= ""
Local cEndereco := ""
Local cComplem 	:= ""
Local cBairro 	:= ""
Local cMunicip 	:= ""
Local cRG 		:= ""
Local cTitEleit := ""
Local cZonaSec 	:= ""
Local cNumCp 	:= ""
Local cEmail 	:= ""
Local cMatFuncs	:= ""
Local aInsere	:= {}
Local aEstCivil:={}
Local aGrauInst:={}
Local cEstCivil:=""
Local cGrauInst:=""

Local nTamTelef		:= 0
Local nTamNome      := 0              	
Local nTamPriNom	:= 0
Local nTamSegNom	:= 0
Local nTamPriSob	:= 0
Local nTamSegSob	:= 0
Local nTamApeli		:= 0
Local nTamEnder		:= 0
Local nTamCompl		:= 0
Local nTamBairr		:= 0
Local nTamMunic		:= 0
Local nTamRG		:= 0
Local nTamTitu		:= 0
Local nTamZona		:= 0
Local nTamNumCP		:= 0
Local nTamEmail		:= 0

//Efetua a inclusao do funcionario/professor na tabela INT_FUNC para que depois, ao acessar 
//a rotina de Professores do Classis Net, os professores sejam importados para o Classis Net

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

//Antes de executar o processo, verifica se a tabela INT_FUNC existe
if !TCCanOpen("INT_FUNC")
	MsgSTop(STR0157) //"Nใo serแ possํvel sincronizar os funcionแrios/professores, pois nใo foi encontrada a tabela INT_FUNC na base de dados do Protheus."
	//Se nao existir, aborta a execucao do Processo
	Return .F.
endif

//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0158+cEmp+" *****")

//Busca o tamanho correto dos campos
nTamTelef 	:= PxCTamCmp("FUN_TELEFONE"		,"INT_FUNC") //Busca o tamanho correto do campo
nTamNome  	:= PxCTamCmp("FUN_NOME"			,"INT_FUNC") //Busca o tamanho correto do campo
nTamApeli 	:= PxCTamCmp("FUN_APELIDO"		,"INT_FUNC") //Busca o tamanho correto do campo
nTamEnder 	:= PxCTamCmp("FUN_ENDERECO"		,"INT_FUNC") //Busca o tamanho correto do campo
nTamCompl 	:= PxCTamCmp("FUN_COMPLEMENTO"	,"INT_FUNC") //Busca o tamanho correto do campo
nTamBairr 	:= PxCTamCmp("FUN_BAIRRO"		,"INT_FUNC") //Busca o tamanho correto do campo
nTamMunic 	:= PxCTamCmp("FUN_CIDADE"		,"INT_FUNC") //Busca o tamanho correto do campo
nTamRG 		:= PxCTamCmp("FUN_RG"			,"INT_FUNC") //Busca o tamanho correto do campo
nTamTitu 	:= PxCTamCmp("FUN_TITULOELEITOR","INT_FUNC") //Busca o tamanho correto do campo
nTamZona 	:= PxCTamCmp("FUN_ZONASECAO"	,"INT_FUNC") //Busca o tamanho correto do campo
nTamNumCP 	:= PxCTamCmp("FUN_CARTEIRATRAB"	,"INT_FUNC") //Busca o tamanho correto do campo
nTamEmail 	:= PxCTamCmp("FUN_EMAIL"		,"INT_FUNC") //Busca o tamanho correto do campo
if cPaisLoc == "MEX"
	nTamPriNom	:= PxCTamCmp("FUN_PRINOM"	,"INT_FUNC") //Busca o tamanho correto do campo
	nTamSegNom	:= PxCTamCmp("FUN_SEGNOM"	,"INT_FUNC") //Busca o tamanho correto do campo
	nTamPriSob	:= PxCTamCmp("FUN_PRISOBR"	,"INT_FUNC") //Busca o tamanho correto do campo
	nTamSegSob	:= PxCTamCmp("FUN_SEGSOBR"	,"INT_FUNC") //Busca o tamanho correto do campo
endif

//Primeiro, filtra somente os Funcionarios cuja categoria estejam dentro das categorias informadas no parametro MV_GPCFUPR
//Nesse parametro (MV_GPCFUPR) devem ser informadas as categorias de funcionarios que eventualmente exercem a funcao de professor tambem
cMatFuncs := PxCFilFuPr()


//Adiciona as categorias de funcionarios considerados como professores para filtrar na query somente os professores 
for nX:=1 to len(alltrim(cMVACCATPR))
	cCatFuncIN += "'"+SubStr(cMVACCATPR,nX,1)+"',"
next nX
//Tira a ultima virgula
cCatFuncIN := SubStr(cCatFuncIN,1,len(cCatFuncIN)-1)

//--Seleciona os funcionarios do Protheus da empresa e filial em questao que estao dentro das categorias informadas no parametro MV_ACCATPR
cQuery := "SELECT RA_MAT, RA_NOME, RA_APELIDO, RA_NASC, RA_ESTCIVI, RA_SEXO, RA_NACIONA, RA_ENDEREC, RA_COMPLEM, "
cQuery += " RA_CEP, RA_BAIRRO, RA_ESTADO, RA_MUNICIP, RA_REGISTR, RA_CIC, RA_TELEFON, RA_RG, RA_RGORG, "
cQuery += " RA_TITULOE, RA_ZONASEC, RA_NUMCP, RA_SERCP, RA_UFCP, RA_HABILIT, RA_RESERVI, "
cQuery += " RA_NATURAL, RA_EMAIL, RA_RACACOR, RA_DEFIFIS, RA_CARGO, RA_CODIGO,RA_ADMISSA, RA_CODTIT, "
cQuery += " RA_SITFOLH, RA_CODFUNC, RA_ESTADO, RA_FILIAL, RA_GRINRAI "
if cPaisLoc == "MEX"
	cQuery += ", RA_PRINOME, RA_SECNOME, RA_PRISOBR, RA_SECSOBR "
else // "BRA", "PTG", "COL"
	cQuery += ", RA_DTRGEXP "
endif
cQuery += "  FROM "+RetSQLName("SRA")
//cQuery += " WHERE RA_FILIAL = '"+xFilial("SRA")+"'"
//cQuery += "   AND RA_CATFUNC IN ("+cCatFuncIN+")" //Somente seleciona os funcionario considerados como professor, conforme configurado no parametro MV_ACCATPR
cQuery += "   WHERE RA_CATFUNC IN ("+cCatFuncIN+")" //Somente seleciona os funcionario considerados como professor, conforme configurado no parametro MV_ACCATPR
cQuery += "   AND D_E_L_E_T_ = ' '"
if !empty(cMatFuncs)
	 //Seleciona os funcionario selecionados na tela de acordo com o parametro MV_GPCFUPR
	cQuery += " UNION "
	cQuery += "SELECT RA_MAT, RA_NOME, RA_APELIDO, RA_NASC, RA_ESTCIVI, RA_SEXO, RA_NACIONA, RA_ENDEREC, RA_COMPLEM, "
	cQuery += " RA_CEP, RA_BAIRRO, RA_ESTADO, RA_MUNICIP, RA_REGISTR, RA_CIC, RA_TELEFON, RA_RG, RA_RGORG, "
	cQuery += " RA_TITULOE, RA_ZONASEC, RA_NUMCP, RA_SERCP, RA_UFCP, RA_HABILIT, RA_RESERVI, "
	cQuery += " RA_NATURAL, RA_EMAIL, RA_RACACOR, RA_DEFIFIS, RA_CARGO, RA_CODIGO,RA_ADMISSA, RA_CODTIT, "
	cQuery += " RA_SITFOLH, RA_CODFUNC, RA_ESTADO, RA_FILIAL, RA_GRINRAI "
	if cPaisLoc == "MEX"
		cQuery += ", RA_PRINOME, RA_SECNOME, RA_PRISOBR, RA_SECSOBR "
	else // "BRA", "PTG", "COL"
		cQuery += ", RA_DTRGEXP "
	endif	
	cQuery += "  FROM "+RetSQLName("SRA")
	//cQuery += " WHERE RA_FILIAL = '"+xFilial("SRA")+"'"
	//cQuery += "   AND RA_MAT IN ("+cMatFuncs+")" //Apenas as matriculas dos funcionarios selecionados na tela
	cQuery += " WHERE RA_MAT IN ("+cMatFuncs+")" //Apenas as matriculas dos funcionarios selecionados na tela
	cQuery += "   AND D_E_L_E_T_ = ' '"
endif
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias1, .F., .T.)

if (cAlias1)->( !EoF() )
	lSelProcProf := .T. //Seta a variavel para .T. para indicar que o processo "Funcionaio/Professor" foi selecionado
	while (cAlias1)->( !EoF() )
		//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
		TCSetConn( nAmbCLASSIS )
		
		//Antes de inserir o registro na tabela INT_FUNC, verifica se o Professor jah existe na tabela SPROFESSOR do Classis
		cQuery := "SELECT COUNT(CODPROF) QTD"
		cQuery += "  FROM SPROFESSOR"
		cQuery += " WHERE CODCOLIGADA = "+alltrim(str(val(cEmp)))
		cQuery += "   AND CODPROF = '"+(cAlias1)->RA_MAT+"'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
				
		//Monta o De-Para de legendas do Estado-Civil
		//[x,1] - Codigo Microsiga 
		//[x,2] - Codigo CorporeRM
		aAdd(aEstCivil,{"C","C" }) //Casado
		aAdd(aEstCivil,{"D","I" }) //Divorciado
		aAdd(aEstCivil,{"M","O" }) //Marital
		aAdd(aEstCivil,{"Q","D" }) //Desquitado
		aAdd(aEstCivil,{"S","S" }) //Solteiro
		aAdd(aEstCivil,{"V","V" }) //Viuvo
		
		//Monta o De-Para de legendas do Grau de instrucao
		//[x,1] - Codigo Microsiga 
		//[x,2] - Codigo CorporeRM
		aAdd(aGrauInst,{"10","1" }) //ANALFABETO
		aAdd(aGrauInst,{"20","2" }) //ATE 4ฆ SERIE INCOMPLETA (PRIMARIO INCOMPLETO)
		aAdd(aGrauInst,{"25","3" }) //COM 4ฆ SERIE COMPLETA DO 1ง GRAU (PRIMARIO COMPLETO) 
		aAdd(aGrauInst,{"30","4" }) //PRIMEIRO GRAU (GINASIO) INCOMPLETO
		aAdd(aGrauInst,{"35","5" }) //PRIMEIRO GRAU (GINASIO) COMPLETO
		aAdd(aGrauInst,{"40","6" }) //SEGUNDO GRAU (COLEGIAL) INCOMPLETO
		aAdd(aGrauInst,{"45","7" }) //SEGUNDO GRAU (COLEGIAL) COMPLETO
		aAdd(aGrauInst,{"50","8" }) //SUPERIOR INCOMPLETO
		aAdd(aGrauInst,{"55","9" }) //SUPERIOR COMPLETO
		aAdd(aGrauInst,{"85","B" }) //POS-GRADUACAO/ESPECIALIZACAO
		aAdd(aGrauInst,{"65","D" }) //MESTRADO COMPLETO
		aAdd(aGrauInst,{"75","F" }) //DOUTORADO COMPLETO
		aAdd(aGrauInst,{"95","H" }) //POS-DOUTORADO
		
		//Define o Estado Civil
		If !Empty((cAlias1)->RA_ESTCIVI)
			cEstCivil := aEstCivil[aScan(aEstCivil,{|x| x[1] == alltrim((cAlias1)->RA_ESTCIVI)}),2]
		EndIf
		
		//Define o Grau de Instrucao
		If !Empty((cAlias1)->RA_GRINRAI)
			cGrauInst := aGrauInst[aScan(aGrauInst,{|x| x[1] == alltrim((cAlias1)->RA_GRINRAI)}),2]
		EndIf

		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			//Se jah encontrou o registro, Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0159+(cAlias1)->RA_MAT+STR0160)
		else
			// Alterna o TOP para o ambiente padrao
			TCSetConn( nAmbTOP )

			//Se ainda nao encontrou o registro, insere na tabela INT_FUNC
			//Antes de inserir o registro, verifica se jah existe na INT_FUNC
			cQuery := "SELECT COUNT(FUN_MAT) QTD"
			cQuery += "  FROM INT_FUNC"
			cQuery += " WHERE FUN_COLIGADA = "+alltrim(str(val(cEmp)))
			//cQuery += "   AND FUN_FILIAL = '"+cFil+"'"
			cQuery += "   AND FUN_MAT = '"+(cAlias1)->RA_MAT+"'"
			cQuery += "   AND FUN_PROCIMPORT = 'I'" //I=Insert
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias3, .F., .T.)
			
			if (cAlias3)->( !EoF() ) .and. (cAlias3)->QTD > 0
				//Se o registro jah existe, Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0159+(cAlias1)->RA_MAT+STR0161)
			else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณElimina caracteres que fazem parte da Mascaraณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cTelefone 	:= SubStr(PxCExcSimb(alltrim((cAlias1)->RA_TELEFON), {" ","(",")","-"}),1,nTamTelef)
				
				cNome 		:= SubStr(alltrim((cAlias1)->RA_NOME),1,nTamNome)
				cApelido 	:= SubStr(alltrim((cAlias1)->RA_APELIDO),1,nTamApeli)
				cEndereco 	:= SubStr(alltrim((cAlias1)->RA_ENDEREC),1,nTamEnder)
				cComplem 	:= SubStr(alltrim((cAlias1)->RA_COMPLEM),1,nTamCompl)
				cBairro 	:= SubStr(alltrim((cAlias1)->RA_BAIRRO),1,nTamBairr)
				cMunicip 	:= SubStr(alltrim((cAlias1)->RA_MUNICIP),1,nTamMunic)
				cRG			:= SubStr((cAlias1)->RA_RG,1,nTamRG)
				cTitEleit 	:= SubStr((cAlias1)->RA_TITULOE,1,nTamTitu)
				cZonaSec 	:= SubStr((cAlias1)->RA_ZONASEC,1,nTamZona)
				cNumCp 		:= SubStr((cAlias1)->RA_NUMCP,1,nTamNumCP)
				cEmail 		:= SubStr(alltrim((cAlias1)->RA_EMAIL),1,nTamEmail)
								
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se existe apostrofo nos campos abaixo e faz o tratamento necessario para    ณ
				//ณnao dar erro na insercao do registro com apostrofo no banco de dados                 ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cNome 		:= PxCApostro(cNome,nTamNome)
				cApelido 	:= PxCApostro(cApelido,nTamApeli)
				cEndereco	:= PxCApostro(cEndereco,nTamEnder)
				cComplem 	:= PxCApostro(cComplem,nTamCompl)
				cBairro 	:= PxCApostro(cBairro,nTamBairr)
				cMunicip	:= PxCApostro(cMunicip,nTamMunic)
				
				
				cApelido 	:= if(empty(cApelido), 	" ", cApelido)
				cEndereco	:= if(empty(cEndereco), " ", cEndereco)
				cComplem 	:= if(empty(cComplem), 	" ", cComplem)
				cBairro 	:= if(empty(cBairro), 	" ", cBairro)
				cMunicip	:= if(empty(cMunicip), 	" ", cMunicip)
				cRG 		:= if(empty(cRG), 		" ", cRG)
				cTitEleit 	:= if(empty(cTitEleit), " ", cTitEleit)
				cZonaSec   	:= if(empty(cZonaSec), 	" ", cZonaSec)
				cNumCp 		:= if(empty(cNumCp), 	" ", cNumCp)
				cEmail 		:= if(empty(cEmail), 	" ", cEmail)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCampos especificos do Mexicoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if cPaisLoc == "MEX" 
					//Ajuste de tamanho
					cPriNom		:= SubStr(alltrim((cAlias1)->RA_PRINOME)   ,1,nTamPriNom)
					cSegNom		:= SubStr(alltrim((cAlias1)->RA_SECNOME)   ,1,nTamSegNom)
					cPriSob		:= SubStr(alltrim((cAlias1)->RA_PRISOBR),1,nTamPriSob)
					cSegSob		:= SubStr(alltrim((cAlias1)->RA_SECSOBR),1,nTamSegSob)
					//Remocao de Apostrofos
					cPriNom		:= PxCApostro(cPriNom ,nTamPriNom)
					cSegNom		:= PxCApostro(cSegNom ,nTamSegNom)
					cPriSob		:= PxCApostro(cPriSob ,nTamPriSob)
					cSegSob		:= PxCApostro(cSegSob ,nTamSegSob)
				    //Adicao de espaco em branco se conteudo for vazio
					cPriNom		:= if(empty(cPriNom),  		" ", cPriNom) 
					cSegNom		:= if(empty(cSegNom),  		" ", cSegNom) 
					cPriSob		:= if(empty(cPriSob), 		" ", cPriSob) 
					cSegSob		:= if(empty(cSegSob),	 	" ", cSegSob) 
	            endif
	            
				
				// Alterna o TOP para o ambiente padrao
				TCSetConn( nAmbTOP )
 			
				//O registro ainda nao existe, entao efetua a inclusao na tabela INT_FUNC
	 			aInsere := {}
	 			aAdd(aInsere,{"FUN_COLIGADA"			,alltrim(str(val(cEmp)))	   				})
	 			aAdd(aInsere,{"FUN_FILIAL"				,"'" + (cAlias1)->RA_FILIAL + "'"			})
	 			aAdd(aInsere,{"FUN_MAT"					,"'" + (cAlias1)->RA_MAT + "'"				})
	 			aAdd(aInsere,{"FUN_NOME"				,"'" + cNome + "'"							})
	 			if cPaisLoc == "MEX"
					aAdd(aInsere,{"FUN_PRINOM"   		,"'"+cPriNom+"'"					  		})
					aAdd(aInsere,{"FUN_SEGNOM"   		,"'"+cSegNom+"'"					  		})
					aAdd(aInsere,{"FUN_PRISOBR"  		,"'"+cPriSob+"'"				  	   		})
					aAdd(aInsere,{"FUN_SEGSOBR"  		,"'"+cSegSob+"'"				   	   		})
					aAdd(aInsere,{"FUN_PROCESS"         ,"'"+SRA->RA_PROCES+"'"	 	 			})
				endif
	 			aAdd(aInsere,{"FUN_APELIDO"				,"'" + cApelido + "'"						})
	 			aAdd(aInsere,{"FUN_DTNASCIMENTO"		,ClsQryDat(stod((cAlias1)->RA_NASC),.F.)	})
	 			aAdd(aInsere,{"FUN_ESTADOCIVIL"			,"'" + cEstCivil + "'"			})
	 			aAdd(aInsere,{"FUN_SEXO"				,"'" + (cAlias1)->RA_SEXO + "'" 			})
	 			aAdd(aInsere,{"FUN_NACIONAL"			,"'" + (cAlias1)->RA_NACIONA + "'"			})
	 			aAdd(aInsere,{"FUN_ENDERECO"			,"'" + cEndereco + "'"						})
	 			aAdd(aInsere,{"FUN_COMPLEMENTO"			,"'" + cComplem + "'"						})
	 			aAdd(aInsere,{"FUN_CEP"					,"'" + (cAlias1)->RA_CEP + "'"				})
	 			aAdd(aInsere,{"FUN_BAIRRO"				,"'" + cBairro + "'"						})
	 			aAdd(aInsere,{"FUN_ESTADO"				,"'" + (cAlias1)->RA_ESTADO + "'"			})
	 			aAdd(aInsere,{"FUN_CIDADE"				,"'" + cMunicip + "'"						})
	 			aAdd(aInsere,{"FUN_REGISTROPROF"		,"'" + (cAlias1)->RA_REGISTR + "'"			})
	 			aAdd(aInsere,{"FUN_CPF"					,"'" + (cAlias1)->RA_CIC + "'"				})	
	 			aAdd(aInsere,{"FUN_TELEFONE"			,"'" + cTelefone + "'"						})
	 			aAdd(aInsere,{"FUN_RG"					,"'" + cRG + "'"							})
	 			aAdd(aInsere,{"FUN_RGORG"				,"'" + (cAlias1)->RA_RGORG + "'"			})
	 			aAdd(aInsere,{"FUN_TITULOELEITOR"		,"'" + cTitEleit + "'"						})
	 			aAdd(aInsere,{"FUN_ZONASECAO"			,"'" + cZonaSec + "'" 						})
	 			aAdd(aInsere,{"FUN_CARTEIRATRAB"		,"'" + cNumCp + "'"							})
	 			aAdd(aInsere,{"FUN_SERIECARTTRAB"		,"'" + (cAlias1)->RA_SERCP + "'"			})
	 			aAdd(aInsere,{"FUN_UFCARTTRAB"			,"'" + (cAlias1)->RA_UFCP + "'"			})
	 			aAdd(aInsere,{"FUN_HABILIT"				,"'" + (cAlias1)->RA_HABILIT + "'" 		})
	 			aAdd(aInsere,{"FUN_RESERVISTA"			,"'" + (cAlias1)->RA_RESERVI + "'"			})
	 			aAdd(aInsere,{"FUN_NATURAL"				,"'" + (cAlias1)->RA_NATURAL + "'"			})
	 			aAdd(aInsere,{"FUN_EMAIL"				,"'" + cEmail + "'"							})
	 			aAdd(aInsere,{"FUN_RACACOR"				,"'" + (cAlias1)->RA_RACACOR + "'"	  		})
	 			aAdd(aInsere,{"FUN_DEFISICA"			,"'" + (cAlias1)->RA_DEFIFIS + "'"   		})
	 			aAdd(aInsere,{"FUN_CARGO"				,"'" + (cAlias1)->RA_CARGO + "'"	  		})
	 			aAdd(aInsere,{"FUN_PROFISSAO"			,"'" + (cAlias1)->RA_CODIGO + "'" 	  		})
	 			aAdd(aInsere,{"FUN_ADMISSAO"			,ClsQryDat(stod((cAlias1)->RA_ADMISSA),.F.)})
	 			aAdd(aInsere,{"FUN_CODTITULACAO"		,"'" + (cAlias1)->RA_CODTIT + "'"	   		})
	 			aAdd(aInsere,{"FUN_CODSITUACAO"			,"'" + (cAlias1)->RA_SITFOLH + "'"    		})
	 			aAdd(aInsere,{"FUN_FUNCAO"				,"'" + (cAlias1)->RA_CODFUNC + "'"	  		})
	 			aAdd(aInsere,{"FUN_DATAGRAVA"			,ClsQryDat(Date(),.F.)				  		})
	 			aAdd(aInsere,{"FUN_HORAGRAVA"			,"'" + Time() + "'"					  		})
	 			aAdd(aInsere,{"FUN_STATUSIMPORT"		,"'1'"								  		})
	 			aAdd(aInsere,{"FUN_OBSIMPORT"			,"' '"								   		})
	 			aAdd(aInsere,{"FUN_USUGRAVA"			,"'SINCRONIZACAO'"					  		})
	 			aAdd(aInsere,{"FUN_ROTIMPORT"			,"'S'"								  		})
	 			aAdd(aInsere,{"FUN_ROTGRAVA"			,"'SINCRO'"							 		})
	 			aAdd(aInsere,{"FUN_PROCIMPORT"			,"'I'"								 		})
	 			aAdd(aInsere,{"FUN_CODPESSOA"			,"0"								 		})
				aAdd(aInsere,{"FUN_ESTADONATAL"			,"'" + (cAlias1)->RA_ESTADO + "'"	 		}) 			
				If cPaisLoc == "MEX"
					//Data de emissao do RG recebe a data do IMSS (se houver baixa sera data da baixa) - SIGA3286
					If !Empty(SRA->RA_FECREI)
						aAdd(aInsere,{"FUN_DTEMISSAORG" ,ClsQryDat(SRA->RA_FECREI,.F.)	 	 		})
					else
						aAdd(aInsere,{"FUN_DTEMISSAORG" ,ClsQryDat(SRA->RA_ADMISSA,.F.) 	 		})	
					endif
				Else // "BRA", "PTG", "COL"
					aAdd(aInsere,{"FUN_DTEMISSAORG"		,ClsQryDat(stod((cAlias1)->RA_DTRGEXP),.F.)})
				endif
				If ClsVersion("FUN_GRAUINSTRUCAO")
					aAdd(aInsere,{"FUN_GRAUINSTRUCAO"		,"'" + cGrauInst + "'"	 		})
				Endif

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณMonta a query de insert atraves da funcao genericaณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cQry := ClsQryIns(aInsere,"INT_FUNC")

				Begin Transaction
					if TCSQLExec(cQry) < 0
						conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
						MsgStop( STR0162 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //"Erro ao tentar incluir registro na tabela INT_FUNC: "
						lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
					else
						TcSqlExec("COMMIT") 
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0159+alltrim((cAlias1)->RA_MAT)+STR0163)
					endif
				End Transaction			
				
			endif
			
			(cAlias3)->( dbCloseArea() )
			
		endif
		
		(cAlias2)->( dbCloseArea() )
		
		if lError
			lRet := .F.
			Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
		endif
		
		(cAlias1)->( dbSkip() )
	end
else
	//Grava o LOG
	PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0164+RetSQLName("SRA")+STR0165)
endif

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0166+cEmp+" *****")

(cAlias1)->( dbCloseArea() )
dbSelectArea("SA1")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCTipDoc บAutor  ณ Alberto Deviciente บ Data ณ 27/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Tipos de Documentos.              บฑฑ
ฑฑบ          ณProtheus (SX5 - Tabela 05) x Classis Net (FTDO)             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegras    ณ- Migra para o Classis, os Tipos de Documentos do Protheus  บฑฑ
ฑฑบDefinidas:ณ que ainda nao existem no Classis.                          บฑฑ
ฑฑบ          ณ- Migra para o Protheus, os Tipos de Documentos do Classis  บฑฑ
ฑฑบ          ณ que ainda nao existem no Protheus.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincTipDoc 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCTipDoc(cEmp, cFil)
Local lRet 		:= .T.
Local lError	:= .F.
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cQuery 	:= ""
Local nPAGREC 	:= 1
Local nEDEVOLUCAO := 0
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Tipos_de_Documentos.LOG"
Local lAtuSX5 	:= .F.
Local aDadosSX5 := {}
Local nPosEmp   := 0
Local cFilSX5   := ""
Local cModoSX5  := ""
Local nX  		:= 0
Local nY  		:= 0
Local aMsgs 	:= {}

//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, +Chr(13)+Chr(10)+"***** "+DToC(Date())+" - "+Time()+STR0167+cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

dbSelectArea("SX5")

//Verifica se a tabela esta em modo exclusivo ou compartilhado
cModoSX5 := PxCTabModo(cEmp, "SX5")

if cModoSX5 == "E"
	nPosEmp := Ascan(aEmpFilPR,{ |x| x[1] == cEmp})
	cFilSX5 := aEmpFilPR[nPosEmp][2][2] //Considera como base, apenas os registros da primeira filial da empresa em questao
	
	aAdd( aMsgs, STR0237+RetSQLName("SX5")+STR0238 ) //"A tabela "+RetSQLName("SX5")+" estแ configurada em modo Exclusivo, desta forma, para sincroniza็ใo dos"
	aAdd( aMsgs, STR0239+cFilSX5+"." ) //"Tipos de Documentos, serแ considerado como base apenas os registros da filial "###
	aAdd( aMsgs, STR0240+RetSQLName("SX5")+"," ) //"Antes do Prosseguir, confira abaixo os Tipos de Documentos existentes na tabela "###","
	aAdd( aMsgs, STR0241+cEmp+"." ) //"pois esses dados serใo replicados para todas as filiais da empresa "###"."
else
	cFilSX5 := "  "
endif

PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0168 + " ----------" +Chr(13)+Chr(10))

//Seleciona todos os registros da tabela SX5 (Tabela 05 - Tipos de Documentos) da empresa em questao, e filial se for o caso tambem
cQuery := "SELECT X5_CHAVE, X5_DESCRI, X5_DESCSPA, X5_DESCENG "
cQuery += "  FROM " + RetSQLName("SX5")
cQuery += " WHERE X5_FILIAL = '"+cFilSX5+"'"
cQuery += "   AND X5_TABELA = '05'" //05=TIPOS DE DOCUMENTOS
cQuery += "   AND D_E_L_E_T_ = ' '"
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)

while (cAlias1)->( !EoF() )
	aAdd( aDadosSX5, { RTrim((cAlias1)->X5_CHAVE), RTrim(Tabela("05",(cAlias1)->X5_CHAVE,.F.)), RTrim((cAlias1)->X5_DESCRI), RTrim((cAlias1)->X5_DESCSPA), RTrim((cAlias1)->X5_DESCENG) } )
	(cAlias1)->( dbSkip() )
end
(cAlias1)->( dbCloseArea() )

if cModoSX5 == "E" //Exclusivo
	//Monta a tela para o usuario confirmar os dados existentes na tabela SX5
	lSX5OK := PxCOdlgSX5(STR0242, aMsgs, aDadosSX5) //"Tipos de Documentos - SX5 (Tabela 05)"
	
	if !lSX5OK
		MsgAlert(STR0243) //"Sincroniza็ใo de Tipos de Documentos CANCELADA pelo Operador!"
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+" - "+STR0243+Chr(13)+Chr(10)) //"Sincroniza็ใo de Tipos de Documentos CANCELADA pelo Operador!"
		PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0177+cEmp+" *****")
		Return .F.
	endif
endif

// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1a. Parte: Migracao dos Tipos de Documentos do Protheus que ainda nao existem no Classis Net     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nX:=1 to len(aDadosSX5)

	//Antes de inserir, verifica se o registro ja existe na tabela FTDO do Classis
	cQuery := "SELECT COUNT(CODTDO) QTD"
	cQuery += "  FROM FTDO"
	cQuery += " WHERE CODCOLIGADA = "+cEmp
	cQuery += "   AND CODTDO = '"+aDadosSX5[nX,1]+"'"
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias2,.F.,.T.)
	
	if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0169 +aDadosSX5[nX,1]+STR0170)	
	else
		//Insere o registro na tabela FTDO do Classis
		cQuery := "insert into FTDO"
		cQuery += " (CODCOLIGADA, CODTDO, DESCRICAO, PAGREC, EDEVOLUCAO,geranumdoc)"
		cQuery += " values ("+cEmp+",'"+aDadosSX5[nX,1]+"', '"+ substr(aDadosSX5[nX,2],1,40) +"', "+AllTrim(Str(nPAGREC))+", "+AllTrim(Str(nEDEVOLUCAO))+",0)"

		if TcSqlExec(cQuery) < 0
			conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop( STR0171 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
			lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
		else
			TcSqlExec("COMMIT") 
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+aDadosSX5[nX,1]+STR0163)
		endif
	endif
	
	(cAlias2)->( dbCloseArea() )
	
	if lError
		lRet := .F.
		Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
	endif
	
next nX

if !lError
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ2a. Parte: Migracao dos Tipos de Documentos do Classis Net que ainda nao existem no Protheus   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0172 + " ----------" +Chr(13)+Chr(10))
	
	// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
	TCSetConn( nAmbCLASSIS )
	
	//Seleciona todos os registros da tabela FTDO (Tipos de Documentos) do Classis Net
	cQuery := "SELECT CODTDO, DESCRICAO"
	cQuery += "  FROM FTDO"
	cQuery += " WHERE CODCOLIGADA = "+cEmp
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)
	
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while (cAlias1)->( !EoF() )
		
		//Antes de Incluir verifica se ja existe o Tipo de Documento na tabela SX5 do Protheus
		cQuery := "SELECT COUNT(X5_CHAVE) QTD"
		cQuery += "  FROM SX5" + alltrim(cEmp) + "0 "
		cQuery += " WHERE X5_FILIAL = '"+cFilSX5+"'"
		cQuery += "   AND X5_TABELA = '05'" //05=TIPOS DE DOCUMENTOS
		cQuery += "   AND X5_CHAVE  = '"+alltrim((cAlias1)->CODTDO)+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+alltrim((cAlias1)->CODTDO)+STR0137+RetSqlName("SX5")+STR0173)
		else
			if len(alltrim((cAlias1)->CODTDO)) > 6 //Verifica se o codigo do Tipos de Documento do Classis eh maior que 6 posicoes, pois daria estouro no campo X5_CHAVE 
				lRet := .F. //Seta a variavel, indicando que algum problema ocorreu
				//Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+alltrim((cAlias1)->CODTDO)+STR0174)
			else
				//Inclui o registro na tabela SX5 (Tabela 05 - Tipos e Documentos) do Protheus
				RecLock("SX5", .T.)
				SX5->X5_FILIAL	:= cFilSX5
				SX5->X5_TABELA	:= "05" //Tipos e Documentos
				SX5->X5_CHAVE	:= alltrim((cAlias1)->CODTDO)
				SX5->X5_DESCRI	:= alltrim((cAlias1)->DESCRICAO)
				SX5->X5_DESCSPA	:= alltrim((cAlias1)->DESCRICAO)
				SX5->X5_DESCENG	:= alltrim((cAlias1)->DESCRICAO)
				SX5->(MsUnLock())
				
				aAdd( aDadosSX5, { RTrim(SX5->X5_CHAVE), RTrim(Tabela("05",SX5->X5_CHAVE,.F.)), RTrim(SX5->X5_DESCRI), RTrim(SX5->X5_DESCSPA), RTrim(SX5->X5_DESCENG) } )
				
				lAtuSX5 := .T. //Para indicar que a tabela SX5 foi atualizada
				
				//Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+alltrim((cAlias1)->CODTDO)+STR0175)
			endif
		endif
		
		(cAlias2)->( dbCloseArea() )
		
		(cAlias1)->( dbSkip() )
	end
	
endif

Iif(Select(cAlias1)>0,(cAlias1)->( dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ3a. Parte: Replica็ใo dos dados do SX5 (Tabela = 05) da primeira filial para as demais filiais desta empresa. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lError
	if cModoSX5 == "E" //Somente executa este PASSO se a tabela SX5 estiver em modo Exclusivo
	
		PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0244+cFilSX5+STR0245+cEmp+"." + " ----------" +Chr(13)+Chr(10)) //"3a. Parte: Replica็ใo dos dados do SX5 (Tabela = 05) da filial "###" para as demais filiais da empresa "###
	
		//Percorre todas as filiais da empresa em questao
		for nX:=2 to len(aEmpFilPR[nPosEmp])
			for nY:=1 to len(aDadosSX5)
				if cFilSX5 <> aEmpFilPR[nPosEmp][nX][2]
					
					//Antes de Incluir verifica se ja existe o Tipo de Documento na tabela SX5 para a filial em questao
					cQuery := "SELECT COUNT(X5_CHAVE) QTD"
					cQuery += "  FROM SX5" + alltrim(cEmp) + "0 "
					cQuery += " WHERE X5_FILIAL = '"+aEmpFilPR[nPosEmp][nX][2]+"'"
					cQuery += "   AND X5_TABELA = '05'" //05=TIPOS DE DOCUMENTOS
					cQuery += "   AND X5_CHAVE  = '"+aDadosSX5[nY][1]+"'"
					cQuery += "   AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
					
					if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+aDadosSX5[nY][1]+STR0246+RetSQLName("SX5")+STR0247+aEmpFilPR[nPosEmp][nX][2]+". "+STR0248) //" - O Tipo de Documento "###" jแ foi encontrado na tabela "###", na filial "###"Portanto, nใo serแ migrado."
					else
						//Inclui o registro na tabela SX5 (Tabela 05 - Tipos e Documentos) do Protheus
						RecLock("SX5", .T.)
						SX5->X5_FILIAL	:= aEmpFilPR[nPosEmp][nX][2]
						SX5->X5_TABELA	:= "05" //Tipos e Documentos
						SX5->X5_CHAVE	:= aDadosSX5[nY][1]
						SX5->X5_DESCRI	:= aDadosSX5[nY][3]
						SX5->X5_DESCSPA	:= aDadosSX5[nY][4]
						SX5->X5_DESCENG	:= aDadosSX5[nY][5]
						SX5->(MsUnLock())
						
						lAtuSX5 := .T. //Para indicar que a tabela SX5 foi atualizada
						
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0169+aDadosSX5[nY][1]+STR0249+RetSQLName("SX5")+STR0247+aEmpFilPR[nPosEmp][nX][2]) //" - O Tipo de Documento "###" foi replicado para a tabela "###", na filial "###
					endif
					
					(cAlias2)->( dbCloseArea() )
					
				endif
			next nY
		next nX
	endif
	
	//Caso tenha incluido algum registro na tabela SX5, entao limpa a tabela INT_TIPODOCLOG, pois
	//a trigger da tabela SX5 foi disparada incluindo indevidamente registro de LOG
	//Outro motivo eh que os Tipos de Documentos estao sincronizadas nesse caso, entao limpa todo log de insconsistencia gravado na tabela INT_TIPODOCLOG 
	if lAtuSX5 .and. TCCanOpen("INT_TIPODOCLOG")
		cQuery := "DELETE FROM INT_TIPODOCLOG"
		if TcSqlExec(cQuery) < 0
			conout( STR0176 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop( STR0176 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
		else
			TcSqlExec("COMMIT") 
		endif
	endif
endif

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0177+cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCTitPro บAutor  ณ Alberto Deviciente บ Data ณ 27/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Titulacao de Professor            บฑฑ
ฑฑบ          ณProtheus (SX5 - Tabela FF) x Classis Net (STITULACAO)       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegras    ณ- Migra para o Classis, as Titulacoes do Protheus que ainda บฑฑ
ฑฑบDefinidas:ณ  nao existem no Classis.                                   บฑฑ
ฑฑบ          ณ- Migra para o Protheus, as Titulacoes do Classis que ainda บฑฑ
ฑฑบ          ณ nao existem no Protheus.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincTitPro 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCTitPro(cEmp, cFil)
Local lRet 		:= .T.
Local lError	:= .F.
Local cAlias1 	:= GetNextAlias()
Local cAlias2 	:= GetNextAlias()
Local cQuery 	:= ""
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Titulacoes.LOG"
Local lAtuSX5 	:= .F.
Local aDadosSX5 := {}
Local nPosEmp   := 0
Local cFilSX5   := ""
Local cModoSX5  := ""
Local nX  		:= 0
Local nY  		:= 0
Local aMsgs 	:= {}

//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, Chr(13)+Chr(10)+"***** "+DToC(Date())+" - "+Time()+STR0178+cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

dbSelectArea("SX5")

//Verifica se a tabela esta em modo exclusivo ou compartilhado
cModoSX5 := PxCTabModo(cEmp, "SX5")

if cModoSX5 == "E"
	nPosEmp := Ascan(aEmpFilPR,{ |x| x[1] == cEmp})
	cFilSX5 := aEmpFilPR[nPosEmp][2][2] //Considera como base, apenas os registros da primeira filial da empresa em questao
	
	aAdd( aMsgs, STR0237+RetSQLName("SX5")+STR0250 ) //"A tabela "###" estแ configurada em modo Exclusivo, desta forma, para sincroniza็ใo das"
	aAdd( aMsgs, STR0251+cFilSX5+"." ) //"Titula็๕es Docente, serแ considerado como base apenas os registros da filial "###"."
	aAdd( aMsgs, STR0252+RetSQLName("SX5")+"," ) //"Antes do Prosseguir, confira abaixo as Titula็๕es existentes na tabela "###","
	aAdd( aMsgs, STR0241+cEmp+"." ) //"pois esses dados serใo replicados para todas as filiais da empresa "###"."
else
	cFilSX5 := "  "
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1a. Parte: Migracao das Titulacoes do Protheus que ainda nao existem no Classis Net     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0179 + " ----------" +Chr(13)+Chr(10))

//Seleciona todos os registros da tabela SX5 (Tabela 05 - Tipos de Documentos) da empresa em questao, e filial se for o caso tambem
cQuery := "SELECT X5_CHAVE, X5_DESCRI, X5_DESCSPA, X5_DESCENG "
cQuery += "  FROM " + RetSQLName("SX5")
cQuery += " WHERE X5_FILIAL = '"+cFilSX5+"'"
cQuery += "   AND X5_TABELA = 'FF'" //FF=TITULACAO
cQuery += "   AND D_E_L_E_T_ = ' '"
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)

while (cAlias1)->( !EoF() )
	aAdd( aDadosSX5, { RTrim((cAlias1)->X5_CHAVE), RTrim(Tabela("FF",(cAlias1)->X5_CHAVE,.F.)), RTrim((cAlias1)->X5_DESCRI), RTrim((cAlias1)->X5_DESCSPA), RTrim((cAlias1)->X5_DESCENG) } )
	(cAlias1)->( dbSkip() )
end
(cAlias1)->( dbCloseArea() )

if cModoSX5 == "E" //Exclusivo
	//Monta a tela para o usuario confirmar os dados existentes na tabela SX5
	lSX5OK := PxCOdlgSX5(STR0253, aMsgs, aDadosSX5) //"Titula็๕es - SX5 (Tabela FF)"
	
	if !lSX5OK
		MsgAlert(STR0254) //"Sincroniza็ใo de Titula็๕es CANCELADA pelo Operador!"
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+" - "+STR0254+Chr(13)+Chr(10)) //"Sincroniza็ใo de Titula็๕es CANCELADA pelo Operador!"
		PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0187 +cEmp+" *****")
		Return .F.
	endif
endif

// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )

for nX:=1 to len(aDadosSX5)
	
	//Antes de inserir, verifica se o registro ja existe na tabela STITULACAO do Classis
	cQuery := "SELECT COUNT(CODTITULACAO) QTD"
	cQuery += "  FROM STITULACAO"
	cQuery += " WHERE CODTITULACAO = "+aDadosSX5[nX,1]
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias2,.F.,.T.)
	
	if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0180 +aDadosSX5[nX,1]+STR0181)	
	else
		//Insere o registro na tabela STITULACAO do Classis
		cQuery := "insert into STITULACAO"
		cQuery += " (CODTITULACAO, NOME)"
		cQuery += " values ("+aDadosSX5[nX,1]+", '"+SubStr(Rtrim(aDadosSX5[nX,2]),1,15)+"')"
		
		if TcSqlExec(cQuery) < 0
			conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop( STR0182 + Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
			lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0141 +TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
		else
			TcSqlExec("COMMIT") 
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0180 +aDadosSX5[nX,1]+STR0129)
		endif
	endif
	
	(cAlias2)->( dbCloseArea() )
	
	if lError
		lRet := .F.
		Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
	endif
	
next nX

if !lError
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ2a. Parte: Migracao das Titulacoes do Classis Net que ainda nao existem no Protheus   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0183 + " ----------" +Chr(13)+Chr(10))
	
	// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
	TCSetConn( nAmbCLASSIS )
	
	//Seleciona todos os registros da tabela STITULACAO (Titulacoes) do Classis Net
	cQuery := "SELECT CODTITULACAO, NOME"
	cQuery += "  FROM STITULACAO"
	
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)
	
	
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	while (cAlias1)->( !EoF() )
		
		//Antes de Incluir verifica se ja existe a Titulacao na tabela SX5 do Protheus
		cQuery := "SELECT COUNT(X5_CHAVE) QTD"
		cQuery += "  FROM " + RetSQLName("SX5")
		cQuery += " WHERE X5_FILIAL = '"+cFilSX5+"'"
		cQuery += "   AND X5_TABELA = 'FF'" //FF=Titulacao
		cQuery += "   AND X5_CHAVE  = '"+StrZero((cAlias1)->CODTITULACAO,2)+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0180+alltrim(str((cAlias1)->CODTITULACAO))+STR0184 +RetSqlName("SX5")+ STR0185)
		else
			//Inclui o registro na tabela SX5 (Tabela FF - Titulacao) do Protheus
			RecLock("SX5", .T.)
			SX5->X5_FILIAL	:= cFilSX5
			SX5->X5_TABELA	:= "FF" //Titulacao
			SX5->X5_CHAVE	:= StrZero((cAlias1)->CODTITULACAO,2)
			SX5->X5_DESCRI	:= SubStr(alltrim((cAlias1)->NOME),1,15)
			SX5->X5_DESCSPA	:= SubStr(alltrim((cAlias1)->NOME),1,15)
			SX5->X5_DESCENG	:= SubStr(alltrim((cAlias1)->NOME),1,15)
			SX5->(MsUnLock())
			
			aAdd( aDadosSX5, { RTrim(SX5->X5_CHAVE), RTrim(Tabela("FF",SX5->X5_CHAVE,.F.)), RTrim(SX5->X5_DESCRI), RTrim(SX5->X5_DESCSPA), RTrim(SX5->X5_DESCENG) } )
			
			lAtuSX5 := .T. //Para indicar que a tabela SX5 foi atualizada
			
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0180+alltrim(str((cAlias1)->CODTITULACAO)) + STR0155)
		endif
		
		(cAlias2)->( dbCloseArea() )
		
		(cAlias1)->( dbSkip() )
	end
	
endif

(cAlias1)->( dbCloseArea() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ3a. Parte: Replica็ใo dos dados do SX5 (Tabela = FF) da primeira filial para as demais filiais desta empresa.   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lError
	if cModoSX5 == "E" //Somente executa este PASSO se a tabela SX5 estiver em modo Exclusivo
	
		PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0255+cFilSX5+STR0245+cEmp+"." + " ----------" +Chr(13)+Chr(10)) //"3a. Parte: Replica็ใo dos dados do SX5 (Tabela = FF) da filial "###" para as demais filiais da empresa "###
	
		//Percorre todas as filiais da empresa em questao
		for nX:=2 to len(aEmpFilPR[nPosEmp])
			for nY:=1 to len(aDadosSX5)
				if cFilSX5 <> aEmpFilPR[nPosEmp][nX][2]
					
					//Antes de Incluir verifica se ja existe a Titulacao na tabela SX5 para a filial em questao
					cQuery := "SELECT COUNT(X5_CHAVE) QTD"
					cQuery += "  FROM SX5" + alltrim(cEmp) + "0 "
					cQuery += " WHERE X5_FILIAL = '"+aEmpFilPR[nPosEmp][nX][2]+"'"
					cQuery += "   AND X5_TABELA = 'FF'" //FF=TITULACAO
					cQuery += "   AND X5_CHAVE  = '"+aDadosSX5[nY][1]+"'"
					cQuery += "   AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
					
					if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0180+aDadosSX5[nY][1]+STR0246+RetSQLName("SX5")+STR0247+aEmpFilPR[nPosEmp][nX][2]+". "+STR0248) //" - A Titula็ใo "###" jแ foi encontrado na tabela "###", na filial "###"Portanto, nใo serแ migrado."
					else
						//Inclui o registro na tabela SX5 (Tabela FF - Titulacao) do Protheus
						RecLock("SX5", .T.)
						SX5->X5_FILIAL	:= aEmpFilPR[nPosEmp][nX][2]
						SX5->X5_TABELA	:= "FF" //Titulacao
						SX5->X5_CHAVE	:= aDadosSX5[nY][1]
						SX5->X5_DESCRI	:= aDadosSX5[nY][3]
						SX5->X5_DESCSPA	:= aDadosSX5[nY][4]
						SX5->X5_DESCENG	:= aDadosSX5[nY][5]
						SX5->(MsUnLock())
						
						lAtuSX5 := .T. //Para indicar que a tabela SX5 foi atualizada
						
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0180+aDadosSX5[nY][1]+STR0256+RetSQLName("SX5")+STR0247+aEmpFilPR[nPosEmp][nX][2]) //" - A Titula็ใo "###" foi replicada para a tabela "###", na filial "###
					endif
					
					(cAlias2)->( dbCloseArea() )
					
				endif
			next nY
		next nX
	endif
	
	//Caso tenha incluido algum registro na tabela SX5, entao limpa a tabela INT_TITULACAOLOG, pois
	//a trigger da tabela SX5 foi disparada incluindo indevidamente registro de LOG
	//Outro motivo eh que as titulacoes estao sincronizadas nesse caso, entao limpa todo log de insconsistencia gravado na tabela INT_TITULACAOLOG 
	if lAtuSX5 .and. TCCanOpen("INT_TITULACAOLOG")
		cQuery := "DELETE FROM INT_TITULACAOLOG"
		if TcSqlExec(cQuery) < 0
			conout( STR0186 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Exibe o erro ocorrido no console do server
			MsgStop( STR0186 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
		else
			TcSqlExec("COMMIT") 
		endif
	endif
endif


//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0187 +cEmp+" *****")

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCTitulo บAutor  ณ Alberto D. / Cesar บ Data ณ 27/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Titulos                           บฑฑ
ฑฑบ          ณProtheus (SE1) x Classis Net (FLAN)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegra     ณ Migra para o Protheus, os Titulos do Classis que ainda     บฑฑ
ฑฑบDefinida: ณ  nao existem no Protheus.                                  บฑฑ
ฑฑบ          ณ Somente seram migrados os titulos que tiverem os campos    บฑฑ
ฑฑบ          ณ(IDPROTHEUS, IDNATUREZA, RA) da tabela FLANCOMPL preenchido.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณFuncao nao esta sendo utilizada atualmente pois a RM desen- บฑฑ
ฑฑบ          ณvolveu uma ferramenta semelhante. Portanto, alguns itens desบฑฑ
ฑฑบ          ณta funcao nao foi testada integralmente.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincTitulo						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCTitulo(cEmp, cFil)
Local lRet 		:= .T.
Local cQuery 	:= ""
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Titulos.LOG"
Local cContaCx  := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava data e hora do inicio do processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0188 +cEmp+" *****")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterna o TOP para o ambiente do CLASSIS.NET (RM)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TCSetConn( nAmbCLASSIS )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona todos os Titulos do Classis Net da empresa em questao, que estejam com os campos (IDPROTHEUS, IDNATUREZA, RA) da tabela FLANCOMPL preenchidoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := " SELECT FLAN.CODCOLIGADA , FLAN.IDLAN , FLAN.CODFILIAL , FLAN.NUMERODOCUMENTO, "
cQuery += " FLAN.PARCELA, FLAN.CODTDO, FLAN.CODCOLCFO, FLAN.CODCFO, FLAN.CODCXA "
cQuery += " FLAN.DATAEMISSAO, FLAN.DATAVENCIMENTO, FLAN.VALORORIGINAL, FLAN.DATABAIXA, FLAN.HISTORICO, "
cQuery += " FLAN.TIPOCONTABILLAN, FLAN.VALORDESCONTO, FLAN.VALORMULTA, FLAN.VALORJUROS, FLAN.VALORBAIXADO, "
cQuery += " FLAN.JUROSDIA, FLAN.MULTADIA, FLAN.CODMOEVALORORIGINAL, FLAN.STATUSLAN, FLAN.CODCCUSTO, FLAN.CODAPLICACAO, FLAN.PAGREC, "
cQuery += " FLAN.NFOUDUP, FLAN.TAXASVENDOR, FLAN.JUROSVENDOR, FLAN.CODCOLCXA, FLAN.STATUSEXPORTACAO, FLAN.NUMLOTECONTABIL, FLAN.STATUSEXTRATO, FLAN.CNABSTATUS, "
cQuery += " FLAN.REEMBOLSAVEL, FLAN.BAIXAAUTORIZADA, FLAN.TEMCHEQUEPARCIAL, FLAN.JAIMPRIMIU, FLAN.NUMBLOQUEIOS, FLAN.ALTERACAOBLOQUEADA, FLAN.DESCONTADO,
cQuery += " FLAN.INSSEMOUTRAEMPRESA, FLAN.PERCENTBASEINSS, FLAN.PERCBASEINSSEMPREGADO, FLAN.IMPOSTOEDITADO, FLAN.REUTILIZACAO, "
cQuery += " FLANC.IDNATUREZA, FLANC.IDPREFIXO, FLANC.IDPROTHEUS, FLANC.RA, FLANC.NOME, "
//Converte o campo do tipo data para Caractere no formato utilizado pelo Protheus
if lMSSQL //SQL
	cQuery += ",Convert(varchar(8),DTNASCIMENTO,112) DTNASCIMENTO"
else //Oracle
	cQuery += ",TO_CHAR(DTNASCIMENTO,'YYYYMMDD') DTNASCIMENTO"
endif
cQuery += " FROM FLAN FLAN, FLANCOMPL FLANC "
cQuery += " WHERE FLAN.CODCOLIGADA = "+alltrim(str(val(cEmp)))
cQuery += " 	AND FLANC.CODCOLIGADA = FLAN.CODCOLIGADA "
cQuery += " 	AND FLAN.IDLAN = FLANC.IDLAN "
cQuery += " 	AND FLANC.IDPROTHEUS IS NOT NULL "
cQuery += " 	AND FLANC.IDPREFIXO  IS NOT NULL "
cQuery += " 	AND FLANC.IDNATUREZA IS NOT NULL "
cQuery += " 	AND FLANC.RA <> IS NOT NULL "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterna o TOP para o ambiente padraoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TCSetConn(nAmbTOP)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se os titulos existem na SE1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
	cQuery := " SELECT COUNT(*) EXISTE FROM " + retsqlname('SE1') + " SE1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE1.E1_IDLAN = '" + TCQ->IDLAN + "'"
	cQuery += " 	AND SE1.E1_D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TOT')>0,TOT->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TOT", .F., .T.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o titulo nao existe na SE1ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if TOT->EXISTE <= 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca a Conta Correta cadastrada na SA6ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		cQuery := " SELECT SA6.A6_NUMCON CONTACX FROM " + retsqlname('SA6') + " SA6 "
		cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
		cQuery += " 	AND SA6.A6_CODCXA = '" + TCQ->CODCXA + "'"
		cQuery += " 	AND SA6.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRY", .F., .T.)
		cContaCx := QRY->CONTACX
		QRY->(dbCloseArea())
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava registro na SE1ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		RecLock('SE1',.T.)
		SE1->E1_FILIAL		:= xFilial('SE1')
		SE1->E1_PREFIXO		:= TCQ->IDNATUREZA
		SE1->E1_NUM			:= TCQ->IDPROTHEUS
		SE1->E1_PARCELA    	:= TCQ->PARCELA
		SE1->E1_TIPO		:= TCQ->CODTDO
		SE1->E1_NRDOC		:= TCQ->NUMERODOCUMENTO
		SE1->E1_IDLAN		:= TCQ->IDLAN
		SE1->E1_NATUREZ		:= TCQ->IDNATUREZA
		SE1->E1_CLIENTE		:= TCQ->CODCFO
		SE1->E1_LOJA		:= '01'
		SE1->E1_NOMCLI		:= TCQ->NOME
		SE1->E1_EMISSAO		:= TCQ->DATAEMISSAO
		SE1->E1_VENCTO		:= TCQ->DATAVENCIMENTO
		SE1->E1_VENCREA		:= DataValida(SE1->E1_VENCTO,.T.)
		SE1->E1_VENCORI		:= TCQ->DATAVENCIMENTO
		SE1->E1_VALOR		:= TCQ->VALORORIGINAL
		SE1->E1_BAIXA		:= TCQ->DATABAIXA
		SE1->E1_HIST		:= TCQ->HISTORICO
		SE1->E1_CCD			:= TCQ->CODCCUSTO
		SE1->E1_SITUACA 	:= '1'
		SE1->E1_SALDO		:= TCQ->VALORORIGINAL
		SE1->E1_DESCONT		:= TCQ->VALORDESCONTO
		SE1->E1_MULTA		:= TCQ->VALORMULTA
		SE1->E1_MULTDIA		:= TCQ->MULTADIA
		SE1->E1_JUROS		:= TCQ->VALORJUROS
		SE1->E1_VALLIQ		:= TCQ->VALORBAIXADO
		SE1->E1_VALJUR		:= TCQ->VALORJUROS
		SE1->E1_PORCJUR		:= TCQ->JUROSDIA
		SE1->E1_MOEDA		:= TCQ->CODMOEVALORORIGINAL
		SE1->E1_VLCRUZ		:= TCQ->VALORORIGINAL
		SE1->E1_STATUS		:= 'A'
		SE1->E1_ORIGEM		:= 'S'
		SE1->E1_NUMRA		:= TCQ->RA
		SE1->E1_VLBOLSA		:= xxxxxxxx
		SE1->E1_IDAPLIC		:= 'S'
		SE1->E1_VLMULTA		:= TCQ->VALORMULTA
		//SE1->E1_ITEMD			:= 
		//SE1->E1_CLVLDB		:= 
		//SE1->E1_VLBOLP		:= XXXXXXX
		//SE1->E1_PORTADO		:= 
		//SE1->E1_AGEDEP		:= 
		//SE1->E1_CONTA			:= 
		//SE1->E1_NUMBCO		:= 
		//SE1->E1_SERVICO		:= 
		//SE1->E1_IDBOLET		:= 
		//SE1->E1_NUMINSC		:= 
		//SE1->E1_PROCEL		:= 
		SE1->(msUnlock())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณRegistra em logณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0189 + TCQ->IDLAN )
	endif
	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha Areasณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0190 +cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCExcSimbบAutor  ณ Alberto Deviciente บ Data ณ 13/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณElimina caracteres de Mascara.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinExcSimb						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCExcSimb(cString, aSimbs)
Local nX 	:= 0
Local nPos 	:= 0
Local lExit := .F.

for nX:= 1 to len(aSimbs)
	lExit := .F.
	while !lExit
		nPos := At(aSimbs[nX], cString)
		if nPos == 0
			lExit := .T.
		else
			if nPos == 1
				cString := SubStr(cString,2)
			else
				cString := SubStr(cString,1,nPos-1)+SubStr(cString,nPos+1)
			endif
		endif
	end
next nX

if len(alltrim(cString)) == 0
	cString := " "
endif

Return cString


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCApostroบAutor  ณ Alberto Deviciente บ Data ณ 26/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe apostrofo na string passada e faz o      บฑฑ
ฑฑบ          ณ tratamento necessario para permitir inserir no banco de    บฑฑ
ฑฑบ          ณ dados com apostrofo.                                       บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบParametrosณExpC1 - String a ser analisada                              บฑฑ
ฑฑบ          ณExpN2 - Tamanho total da String                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinApostro						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCApostro(cString, nTamStr)
Local nPos := 1
Local cRet := ""

while nPos > 0
	nPos := At("'",cString)
	if nPos > 0
		cRet := cRet+SubStr(cString,1,nPos)+"'"
		cString := SubStr(cString,nPos+1,nTamStr)
	else
		cRet := cRet+SubStr(cString,1,nTamStr)
	endif
end
				
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCTamCmp บAutor  ณ Alberto Deviciente บ Data ณ 26/Nov/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca o tamanho correto do campo no banco de dados.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบParametrosณExpC1 - Campo que deseja saber o tamanho                    บฑฑ
ฑฑบ          ณExpC2 - Tabela cujo o campo pertence.                       บฑฑ
ฑฑบ          ณ       Exemplos: SA1010, INT_CLIENTE, INT_FUNC              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinTamCmp						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCTamCmp(cCampo, cTabela)
Local cQuery 	:= ""
Local nRet 		:= 0
Local aArea 	:= GetArea()

if lOracle //Banco ORACLE
	cQuery := "select COLUMN_NAME CAMPO, DATA_LENGTH TAMANHO"
	cQuery += "  from ALL_TAB_COLUMNS"
	cQuery += " where COLUMN_NAME = '"+cCampo+"'"
	cQuery += "   and TABLE_NAME = '"+cTabela+"'"
else //Banco SQL SERVER
	cQuery := "select name CAMPO,length TAMANHO"
	cQuery += "  from syscolumns"
	cQuery += " where name = '"+cCampo+"'"
	cQuery += "   and id = object_id('"+cTabela+"')"
endif

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYTAMCMP", .F., .T.)

if QRYTAMCMP->( !EoF() )
	nRet := QRYTAMCMP->TAMANHO
endif

QRYTAMCMP->( dbCloseArea() )

RestArea(aArea)

Return nRet      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCBanco  บAutor  ณ Karen Honda        บ Data ณ 19/Jan/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a sincronizacao de Bancos.                           บฑฑ
ฑฑบ          ณProtheus (SA6) x Fluxus (FCONTA)                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRegras    ณ- Migra para o Fluxus, os bancos/conta cadastradas no Pro-  บฑฑ
ฑฑบDefinidas:ณ theus que ainda nใo existem no Fluxus                      บฑฑ
ฑฑบ          ณ- Migra para o Protheus, os bancos/conta do Fluxus que aindaบฑฑ
ฑฑบ          ณ nao existem no Protheus.                                   บฑฑ
ฑฑบ          ณ- Sincroniza o numero da conta/digito entre a base do Pro-  บฑฑ
ฑฑบ          ณ theus e Fluxus                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincBanco						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCBanco(cEmp, cFil)
Local lRet 			:= .T.
Local lError		:= .F.
Local cAlias1 		:= GetNextAlias()
Local cAlias2 		:= GetNextAlias()
Local cAlias3 		:= GetNextAlias()
Local cAlias4 		:= GetNextAlias()
Local cQuery 		:= ""
Local cQRY 			:= ""
Local cArquivo 		:= cDiretorio+"\Sincronizacao_Bancos.LOG"
Local cConta		:= ""
Local cBloq			:= ""
Local cBcoNomReduz 	:= ""
Local cAgencNome 	:= ""
Local cAgencEnd 	:= ""
Local cAgencBairr 	:= ""
Local cAgencMunic 	:= ""
Local cAgencCEP 	:= ""
Local cAgencPais 	:= ""
Local cAgencTel 	:= ""
Local cCmpos 		:= ""
Local cIDCONVENIO	:= ""
Local aAreaTMP	:= {}


//Grava data e hora do inicio do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+ STR0191 +cEmp+" *****")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1a. Parte: Migracao da conta caixa do Fluxus que ainda nao existem no Protheus(SA6) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0192 + " ----------" +Chr(13)+Chr(10))
	
// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )
	
//Seleciona todos os registros da tabela GMOEDA (Moedas) do Classis Net
cQuery := " SELECT FCXA.NUMBANCO, FCXA.NUMAGENCIA, FCXA.CODCXA , "
cQuery += " FCXA.CODCOLIGADA,FCXA.DESCRICAO,FCXA.SALDODATABASE,FCXA.ATIVA,"
cQuery += " FC.NROCONTA,FC.DIGCONTA, FC.CARTEIRA,FC.TIPOCARTEIRA, FC.CODCEDENTE, "
cQuery += " GBANCO.NOME NOMEBANCO,GBANCO.NOMEREDUZIDO, GAGE.NOME NOMEAGE, GAGE.RUA,GAGE.NUMERO,"
cQuery += " GAGE.COMPLEMENTO,GAGE.BAIRRO,GAGE.ESTADO,GAGE.CIDADE,GAGE.CEP,GAGE.TELEFONE, GAGE.PAIS"
cQuery += " FROM  FCXA FCXA INNER JOIN FCONTA FC ON "
cQuery += " (FCXA.NUMBANCO = FC.NUMBANCO "
cQuery += " AND FCXA.NUMAGENCIA = FC.NUMAGENCIA "
cQuery += " AND FCXA.NROCONTA = FC.NROCONTA) "
cQuery += " INNER JOIN GBANCO GBANCO ON (FCXA.NUMBANCO = GBANCO.NUMBANCO) "
cQuery += " INNER JOIN GAGENCIA GAGE ON (FCXA.NUMBANCO = GAGE.NUMBANCO AND FCXA.NUMAGENCIA = GAGE.NUMAGENCIA )"

cQuery := changeQuery(cQuery)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias1,.F.,.T.)

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

while (cAlias1)->( !EoF() )
	
	//Antes de Incluir verifica se ja existe o banco no Protheus
	cQuery := "SELECT A6_COD, A6_AGENCIA,A6_NUMCON,A6_CODCXA, A6_CARTEIR, A6_TIPOCAR, R_E_C_N_O_"
	cQuery += "  FROM "+RetSqlName("SA6")
	cQuery += " WHERE "
	cQuery += " A6_COD = '" + Alltrim( (cAlias1)->NUMBANCO ) + "' "
	cQuery += " AND A6_AGENCIA = '" + substr( (cAlias1)->NUMAGENCIA,1,TAMSX3("A6_AGENCIA")[1]) + "' "
	cQuery += " AND A6_NUMCON LIKE '" + Alltrim( (cAlias1)->NROCONTA ) + "%' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
	
	if (cAlias2)->( !EoF() )         
		If Alltrim( (cAlias1)->CODCXA ) <> Alltrim( (cAlias2)->A6_CODCXA )
			//Atualiza o codigo da carteira
			SA6->( DBGoto( (cAlias2)->R_E_C_N_O_ ) )
			Reclock("SA6", .F. )
			SA6->A6_CODCXA 	:= (cAlias1)->CODCXA 
			SA6->A6_CARTEIR	:= (cAlias1)->CARTEIRA 
			SA6->A6_TIPOCAR := (cAlias1)->TIPOCARTEIRA
			SA6->A6_CODCED  := (cAlias1)->CODCEDENTE
			SA6->( MsUnlock() )
		Else	
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0193 +alltrim((cAlias1)->CODCXA)+ STR0184 +RetSqlName("SA6")+ STR0185)
		EndIf	
	else
		
		//Inclui o registro na tabela SA6 do Protheus
		RecLock("SA6", .T.)
		SA6->A6_FILIAL	:= xFilial("SA6")
		SA6->A6_COD		:= substr( (cAlias1)->NUMBANCO,1,TAMSX3("A6_COD")[1])
		SA6->A6_NOME	:= substr( (cAlias1)->NOMEBANCO,1,TAMSX3("A6_NOME")[1])
		SA6->A6_NREDUZ  := substr( (cAlias1)->NOMEREDUZIDO,1,TAMSX3("A6_NREDUZ")[1])
		SA6->A6_AGENCIA := substr( (cAlias1)->NUMAGENCIA,1,TAMSX3("A6_AGENCIA")[1])
		SA6->A6_NOMEAGE := substr( (cAlias1)->NOMEAGE,1,TAMSX3("A6_NOMEAGE")[1])
		SA6->A6_END 	:= substr( Alltrim( (cAlias1)->RUA ) + " " + Alltrim( (cAlias1)->NUMERO),1,TAMSX3("A6_END")[1])
		SA6->A6_BAIRRO	:= substr( (cAlias1)->BAIRRO,1,TAMSX3("A6_BAIRRO")[1])
   		SA6->A6_EST		:= substr( (cAlias1)->ESTADO,1,TAMSX3("A6_EST")[1])
   		SA6->A6_MUN		:= substr( (cAlias1)->CIDADE,1,TAMSX3("A6_MUN")[1])
   		SA6->A6_CEP		:= substr( (cAlias1)->CEP,1,TAMSX3("A6_CEP")[1])
		SA6->A6_TEL 	:= substr( (cAlias1)->TELEFONE,1,TAMSX3("A6_TEL")[1])
		SA6->A6_PAISBCO := substr( (cAlias1)->PAIS,1,TAMSX3("A6_PAISBCO")[1])
		SA6->A6_NUMCON 	:= Alltrim( (cAlias1)->NROCONTA )
		SA6->A6_CODCED	:= substr( (cAlias1)->CODCEDENTE,1,TAMSX3("A6_CODCED")[1])
		SA6->A6_TIPOCAR	:= (cAlias1)->TIPOCARTEIRA
		SA6->A6_CARTEIR := substr( (cAlias1)->CARTEIRA,1,TAMSX3("A6_CARTEIR")[1])
		SA6->A6_CODCXA	:= substr( (cAlias1)->CODCXA,1,TAMSX3("A6_CODCXA")[1])
		SA6->A6_SALATU  := (cAlias1)->SALDODATABASE
		SA6->A6_BLOCKED := IIf( Alltrim( Str((cAlias1)->ATIVA) ) == "1","2","1")
		SA6->(MsUnLock())
		
		//Grava o LOG
		PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0193+alltrim((cAlias1)->CODCXA)+STR0155)
	endif
	
	(cAlias2)->( dbCloseArea() )
	
	(cAlias1)->( dbSkip() )
end
(cAlias1)->( dbCloseArea() )

// Alterna o TOP para o ambiente do CLASSIS.NET (RM)
TCSetConn( nAmbCLASSIS )

cQuery := " SELECT IDCONVENIO,NUMBANCO,NUMAGENCIA,NROCONTA,CONVENIO,CARTEIRA,TIPOCARTEIRA,CODCEDENTE,TIPOCOB,CODCXA"
cQuery += " FROM FCONVENIO"	

cQuery := changeQuery(cQuery)
dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias4,.F.,.T.)

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )


while (cAlias4)->( !EoF())
	
	aAreaTMP:=GetArea()
	dbselectarea("SEE")
	
	
	if FieldPos("EE_NUMCTR") > 0 .and. FieldPos("EE_TIPCART") > 0 .and. FieldPos("EE_TPCOBRA") > 0
		
		//Antes de Incluir verifica se ja existe o Contrato no Protheus
		cQuery := "SELECT EE_CODIGO, EE_AGENCIA,EE_CONTA,EE_SUBCTA, R_E_C_N_O_"
		cQuery += "  FROM "+RetSqlName("SEE")
		cQuery += " WHERE "
		cQuery += " EE_CODIGO = '" + Alltrim( (cAlias4)->NUMBANCO ) + "' "
		cQuery += " AND EE_AGENCIA = '" + substr( (cAlias4)->NUMAGENCIA,1,TAMSX3("EE_AGENCIA")[1]) + "' "
		cQuery += " AND EE_CONTA LIKE '" + Alltrim( (cAlias4)->NROCONTA ) + "%' "
		cQuery += " AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias3, .F., .T.)
		
		if (cAlias3)->( !EoF() )         
			If (Alltrim((cAlias4)->CODCXA) <> Alltrim((cAlias3)->EE_CONTA )) .and. (Alltrim((cAlias4)->NUMBANCO)<> Alltrim((cAlias3)->EE_CODIGO ))
				//Atualiza o codigo da carteira
				SEE->( DBGoto( (cAlias3)->R_E_C_N_O_ ) )
				Reclock("SEE", .F. )
				
				//@@ verificar os campos necessario para atualiza็ใo
				//NOMECARTEIRA
				//CODCEDENTE
				SEE->EE_CODCXA 	:= (cAlias4)->CODCXA 
				SEE->EE_CARTEIR	:= (cAlias4)->CARTEIRA 
				SEE->EE_TIPOCAR	:= (cAlias4)->TIPOCARTEIRA
				SEE->EE_CODCED	:= (cAlias4)->CODCEDENTE
				SEE->EE_NUMCTR	:= (cAlias4)->CONVENIO
				SEE->EE_TIPCART	:= (cAlias4)->TIPOCARTEIRA
				SEE->EE_TPCOBRA	:= (cAlias4)->TIPOCOB
				SEE->( MsUnlock() )
			Else	
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0193 +alltrim((cAlias4)->CODCXA)+ STR0184 +RetSqlName("SA6")+ STR0185)//@@ cadastrar str
			EndIf	
		else
			
			//Inclui o registro na tabela SEE do Protheus
			
			//@@ verificar as informa็๕es que devem ser preenchidas no SEE
			RecLock("SEE", .T.)
			SEE->EE_FILIAL	:= xFilial("SEE")
			//IDCONVENIO
			SEE->EE_CODIGO	:= substr( (cAlias4)->NUMBANCO,1,TAMSX3("EE_CODIGO")[1])
			SEE->EE_AGENCIA 	:= substr( (cAlias4)->NUMAGENCIA,1,TAMSX3("EE_AGENCIA")[1])
			SEE->EE_CONTA		:= substr( (cAlias4)->NROCONTA,1,TAMSX3("EE_CONTA")[1])
			SEE->EE_NUMCTR	:= substr( (cAlias4)->CONVENIO,1,TAMSX3("EE_NUMCTR")[1])
			//NOMECARTEIRA
			SEE->EE_TIPCART	:= substr( str((cAlias4)->TIPOCARTEIRA),1,TAMSX3("EE_TIPCART")[1])
			//CODCEDENTE
			SEE->EE_TPCOBRA	:= substr( str((cAlias4)->TIPOCOB),1,TAMSX3("EE_TPCOBRA")[1])
			SEE->EE_SUBCTA	:= substr( (cAlias4)->CODCXA,1,TAMSX3("EE_SUBCTA")[1])
			SEE->EE_EXTEN		:= "TXT"
			
			SEE->(MsUnLock())
	
			//Grava o LOG
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0193+alltrim((cAlias4)->CODCXA)+STR0155)//@@ cadastrar str
		endif
		(cAlias3)->( dbCloseArea())
		
	EndIf
	RestArea(aAreaTMP)
	(cAlias4)->( dbSkip())
end

if !lError
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ2a. Parte: Migracao do banco do Protheus que ainda nao existem no FLUXUS            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// Alterna o TOP para o ambiente padrao
	TCSetConn( nAmbTOP )
	
	dbSelectArea("SA6")
	
	PxCLogArq( cArquivo, Chr(13)+Chr(10)+ DToC(Date())+" - "+Time()+" ---------- " + STR0194 + " ----------" +Chr(13)+Chr(10))
	
	//Seleciona todos os registros da tabela SA6 (Bancos) da empresa em questao
	cQry := " SELECT A6_COD ,A6_AGENCIA,A6_NUMCON, A6_CODCXA, A6_CARTEIR, A6_TIPOCAR, A6_NOME,A6_NREDUZ, A6_NOMEAGE,"
	cQry += " A6_END, A6_BAIRRO, A6_EST, A6_MUN, A6_CEP, A6_TEL, A6_PAISBCO,A6_SALATU,A6_BLOCKED,A6_CODCED,R_E_C_N_O_ "
	cQry += " FROM " + RetSqlName("SA6")
	cQry += " WHERE D_E_L_E_T_ = ' '"
	cQRY := ChangeQuery(cQRY)
	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)
	
	
	//Primeiro, Percorre todos os registros para verificar se os campos obrigatorios estao preenchidos
	while (cAlias1)->( !EoF() )
	
		TCSetConn( nAmbCLASSIS )	
		
		//Antes de Incluir verifica se ja existe o registro na tabela FCXA do RM Classis Net
   		cQuery := "SELECT COUNT(CODCXA) QTD"
  		cQuery += "  FROM FCXA "
  		cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->A6_COD)+"'"
  		cQuery += " AND NUMAGENCIA = '"+alltrim((cAlias1)->A6_AGENCIA)+"'"
  		cQuery += " AND NROCONTA = '"+cConta+"'"
  		cQuery += " AND CODCXA = '"+alltrim((cAlias1)->A6_CODCXA)+"'"
  		cQuery := ChangeQuery(cQuery)
  		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			cCmpos := ""
			if empty((cAlias1)->A6_CODCXA)
				cCmpos += "A6_CODCXA,"
			endif
			if empty((cAlias1)->A6_CARTEIR)
				cCmpos += "A6_CARTEIR,"
			endif
			if empty((cAlias1)->A6_CODCED)
				cCmpos += "A6_CODCED,"
			endif
			if empty((cAlias1)->A6_EST)
				cCmpos += "A6_EST,"
			endif
			
			if !Empty(cCmpos)
				//Elimina a ultima virgula
				cCmpos := SubStr(cCmpos,1,len(cCmpos)-1)
				
				//Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0195 +alltrim((cAlias1)->A6_COD)+STR0196+alltrim((cAlias1)->A6_AGENCIA)+STR0197+alltrim((cAlias1)->A6_NUMCON)+STR0198+cCmpos+STR0199)
				lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
				lRet := .F.
			endif
		EndIf
		(cAlias2)->( dbCloseArea() )		
		(cAlias1)->( dbSkip() )
	end
	
	// Alterna o TOP para o ambiente do RM Classis Net (RM)
	TCSetConn( nAmbCLASSIS )	
	
	if !lError
		(cAlias1)->( dbGoTop() ) //Posiciona na primeira linha para percorrer o laco novamente
		
		while (cAlias1)->( !EoF() )
			cConta := alltrim((cAlias1)->A6_NUMCON)
			cBloq  := IIf((cAlias1)->A6_BLOCKED == "2",'1','2')
			//Antes de Incluir verifica se ja existe a BANCO no FLUXUS
			cQuery := "SELECT COUNT(NUMBANCO) QTD"
			cQuery += "  FROM GBANCO"
			cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->A6_COD)+"'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
			
			if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
				//Grava o LOG
				PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0200 +alltrim((cAlias1)->A6_COD)+STR0201)
			else
				cBcoNomReduz := if(empty((cAlias1)->A6_NREDUZ)," ",alltrim((cAlias1)->A6_NREDUZ))
				
				//Insere o registro na tabela GBANCO
				cQRY := "insert into GBANCO "
				cQRY += " (NUMBANCO, NOME, NOMEREDUZIDO, NUMEROOFICIAL) "
				cQRY += " values ('"+alltrim((cAlias1)->A6_COD)+"', '"+alltrim((cAlias1)->A6_NOME)+"', '"+cBcoNomReduz+"', '"+alltrim((cAlias1)->A6_COD)+"')"
				if TcSqlExec(cQRY) < 0
					conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
					MsgStop( STR0202 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
					lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
					//Grava o LOG
					PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
				else
					TcSqlExec("COMMIT") 
					//Grava o LOG
					PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0200+alltrim((cAlias1)->A6_COD)+STR0129)
				endif
			endif
			
			(cAlias2)->( dbCloseArea() )
			
			if lError
				lRet := .F.
				Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
			Else
				cAgencNome 	:= if(empty((cAlias1)->A6_NOMEAGE)," ",alltrim(SubStr((cAlias1)->A6_NOMEAGE,1,20)))
				cAgencEnd 	:= if(empty((cAlias1)->A6_END)," ",alltrim((cAlias1)->A6_END))
				cAgencBairr := if(empty((cAlias1)->A6_BAIRRO)," ",alltrim((cAlias1)->A6_BAIRRO))
				cAgencMunic := if(empty((cAlias1)->A6_MUN)," ",alltrim((cAlias1)->A6_MUN))
				cAgencCEP 	:= if(empty((cAlias1)->A6_CEP)," ",alltrim((cAlias1)->A6_CEP))
				cAgencPais 	:= if(empty((cAlias1)->A6_PAISBCO)," ",alltrim((cAlias1)->A6_PAISBCO))
				cAgencTel  	:= if(empty((cAlias1)->A6_TEL)," ",alltrim((cAlias1)->A6_TEL))
				
				//Antes de Incluir verifica se ja existe a AGENCIA no FLUXUS
				cQuery := "SELECT COUNT(NUMAGENCIA) QTD"
				cQuery += "  FROM GAGENCIA "
				cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->A6_COD)+"'"
				cQuery += " AND NUMAGENCIA = '"+alltrim((cAlias1)->A6_AGENCIA)+"'"
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
				
				if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
					//Grava o LOG
					PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0203 +alltrim((cAlias1)->A6_COD)+ "/" + alltrim((cAlias1)->A6_AGENCIA) + STR0204)
				else
					//Insere o registro na tabela GAGENCIA
					cQRY := "insert into GAGENCIA "
					cQRY += " (NUMBANCO,NUMAGENCIA, NOME, RUA, BAIRRO, ESTADO, CIDADE, CEP, PAIS, TELEFONE) "
					cQRY += " values ('"+alltrim((cAlias1)->A6_COD)+ "','" + alltrim((cAlias1)->A6_AGENCIA)+ "', '"+cAgencNome+"', "
					cQRY += "'" + cAgencEnd+"', '"+cAgencBairr+"', '"+alltrim((cAlias1)->A6_EST)+"', '"+cAgencMunic+"',"
					cQRY += "'" + cAgencCEP+"', '"+ cAgencPais+"', '"+ cAgencTel + "')"
					if TcSqlExec(cQRY) < 0
						conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
						MsgStop(STR0205 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
						lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0206 +TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
					else
						TcSqlExec("COMMIT") 
						//Grava o LOG
						PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0203 +alltrim((cAlias1)->A6_COD)+ "/" + alltrim((cAlias1)->A6_AGENCIA)+STR0151)
					endif
				endif
				
				(cAlias2)->( dbCloseArea() )
				
				if lError
					lRet := .F.
					Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
				Else
					//Antes de Incluir verifica se ja existe a FCONTA no FLUXUS
			   		cQuery := "SELECT COUNT(NROCONTA) QTD"
			  		cQuery += "  FROM FCONTA "
			  		cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->A6_COD)+"'"
			  		cQuery += " AND NUMAGENCIA = '"+alltrim((cAlias1)->A6_AGENCIA)+"'"
			  		cQuery += " AND NROCONTA = '"+cConta+"'"
			  		cQuery := ChangeQuery(cQuery)
			  		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
				
			   		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
			   			//Grava o LOG
			  			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0207 + cConta + STR0208)
			  		else
						//Insere o registro na tabela FCONTA
						cQRY := "insert into FCONTA "
						cQRY += " (CODCOLIGADA,NUMBANCO,NUMAGENCIA,NROCONTA,CARTEIRA,CEDENTE,TIPOCARTEIRA,CODCEDENTE) "
						cQRY += " values ("+ cEmp + ",'"+alltrim((cAlias1)->A6_COD)+ "','" + alltrim((cAlias1)->A6_AGENCIA)+ "', '"+cConta+"', "
						cQRY += "'" + alltrim((cAlias1)->A6_CARTEIR)+"', '"+alltrim(SM0->M0_NOME)+"', "+STR((cAlias1)->A6_TIPOCAR)+","
						cQRY += "'" + alltrim((cAlias1)->A6_CODCED)+"')"
						if TcSqlExec(cQRY) < 0
							conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
							MsgStop( STR0209 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
							lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
							//Grava o LOG
							PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0141 +TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
						else
							TcSqlExec("COMMIT") 
							//Grava o LOG
							PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0207+cConta+STR0151)
						endif
					endif
					
					(cAlias2)->( dbCloseArea() )
					 
					if lError
						lRet := .F.
						Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
					Else
	
						//Antes de Incluir verifica se ja existe o registro na tabela FCXA do RM Classis Net
				   		cQuery := "SELECT COUNT(CODCXA) QTD"
				  		cQuery += "  FROM FCXA "
				  		cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->A6_COD)+"'"
				  		cQuery += " AND NUMAGENCIA = '"+alltrim((cAlias1)->A6_AGENCIA)+"'"
				  		cQuery += " AND NROCONTA = '"+cConta+"'"
				  		cQuery += " AND CODCXA = '"+alltrim((cAlias1)->A6_CODCXA)+"'"
				  		cQuery := ChangeQuery(cQuery)
				  		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
					
				   		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
				   			//Grava o LOG
				  			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0210 +alltrim((cAlias1)->A6_CODCXA)+STR0211)
				  		else
							//Insere o registro na tabela FCXA
							cQRY := "insert into FCXA "
							cQRY += " (CODCOLIGADA,CODCXA,DESCRICAO,SALDODATABASE,DATABASECXA,NUMBANCO,NUMAGENCIA,NROCONTA,CODMOEDA,CODCOLCONTA,ATIVA,SALDOINSTANTANEO, SALDONAOCOMPENSADO) "
							cQRY += " values ("+ cEmp + ",'"+alltrim((cAlias1)->A6_CODCXA)+ "','" + alltrim((cAlias1)->A6_NOME)+ "', "+str((cAlias1)->A6_SALATU)+", "
							if lOracle //Se for Banco de Dados Oracle, trata os campos tipo DATA diferentemente
								cQRY += "to_date('"+dtos(date())+"','YYYYMMDD'), "
							else
								cQRY += "'" + dtos(date())+"', "
							endif
							cQRY += "'"+alltrim((cAlias1)->A6_COD)+"', '"+alltrim((cAlias1)->A6_AGENCIA)+"', '"+cConta+"','R$',"
							cQRY += "" + cEmp + "," + alltrim(cBloq)+",0,0)"
							if TcSqlExec(cQRY) < 0
								conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
								MsgStop( STR0212 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
								lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
								//Grava o LOG
								PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))
							else
								TcSqlExec("COMMIT") 
								//Grava o LOG
								PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0210 +alltrim((cAlias1)->A6_CODCXA)+STR0151)
							endif
						endif
		
						(cAlias2)->( dbCloseArea() )
						
						if lError
							lRet := .F.
							Exit //Aborta a execucao do Processo caso algum erro tenha ocorrido
	            		EndIf
					
					EndIf
						
				EndIf		
			endif
			
			(cAlias1)->( dbSkip() )
		end
	endif
	
	(cAlias1)->( dbCloseArea() )
	
	
	if !lError
		// Alterna o TOP para o ambiente padrao
		TCSetConn( nAmbTOP )
		
		cQry := " SELECT EE_FILIAL ,EE_CODIGO,EE_AGENCIA, EE_CONTA, EE_SUBCTA, EE_EXTEN, EE_NUMCTR,EE_TIPCART, EE_TPCOBRA,R_E_C_N_O_"
		cQry += " FROM " + RetSqlName("SEE")
		cQry += " WHERE D_E_L_E_T_ = ' '"
		cQRY := ChangeQuery(cQRY)
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),cAlias1,.F.,.T.)
		
		// Alterna o TOP para o ambiente do RM Classis Net (RM)
		
		//Primeiro, Percorre todos os registros para verificar se os campos obrigatorios estao preenchidos
		while (cAlias1)->( !EoF())
	
			TCSetConn( nAmbTOP )	
			
			aBanco := ClsSa6par((cAlias1)->EE_CODIGO,(cAlias1)->EE_AGENCIA,(cAlias1)->EE_CONTA)
			
			TCSetConn( nAmbCLASSIS )	
			
			//Antes de Incluir verifica se ja existe o registro na tabela FCONVENIO do RM Classis Net
	   		cQuery := "SELECT COUNT(IDCONVENIO) QTD"
	  		cQuery += "  FROM FCONVENIO "
	  		cQuery += " WHERE NUMBANCO = '"+alltrim((cAlias1)->EE_CODIGO)+"'"
	  		cQuery += " AND NUMAGENCIA = '"+alltrim((cAlias1)->EE_AGENCIA)+"'"
	  		cQuery += " AND NROCONTA = '"+alltrim((cAlias1)->EE_CONTA)+"'"
	  		cQuery += " AND CODCXA = '"+alltrim(aBanco[3])+"'"
	  		cQuery := ChangeQuery(cQuery)
	  		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias2, .F., .T.)
		
	   		if (cAlias2)->( !EoF() ) .and. (cAlias2)->QTD > 0
	   			//Grava o LOG
	  			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0210 +alltrim(abanco[3])+STR0211)//@@ arrumar escritos no LOG
	  		else
	  		
	  			//busca o proximo ID do convenio
	  			cIDCONVENIO	:= ClsNxtGaut(nAmbTop,nAmbCLASSIS,"F","IDCONVENIO")
	  		
				//Insere o registro na tabela FCONVENIO
				cQRY := "insert into FCONVENIO "
				cQRY += " (CODCOLIGADA,IDCONVENIO,NUMBANCO,NUMAGENCIA,CODCOLCONTA,NROCONTA,CONVENIO,
				cQRY += " CARTEIRA,TIPOCARTEIRA,CODCEDENTE,TIPOCOB,CODCOLCXA,CODCXA,TIPONOSSONUMERO) "
				cQRY += " values ("+cEmp+",'"+str(cIDCONVENIO)+"','"+ alltrim((cAlias1)->EE_CODIGO)+"',"+alltrim((cAlias1)->EE_AGENCIA)+","+cEmp+","+alltrim((cAlias1)->EE_CONTA)+","+alltrim((cAlias1)->EE_NUMCTR)
				cQRY += ","+alltrim(aBanco[1])+","+alltrim((cAlias1)->EE_TIPCART)+","+alltrim(aBanco[2])+ ","+alltrim((cAlias1)->EE_TPCOBRA)+","+cEmp+",'"+alltrim(aBanco[3])+"',2)"
				if TcSqlExec(cQRY) < 0
					conout( TcSqlError() ) //Exibe o erro ocorrido no console do server
					MsgStop( STR0212 +Chr(13)+Chr(10)+Chr(13)+Chr(10) + TcSqlError() ) //Retornando erro se ocorrer
					lError := .T. //Seta a variavel, indicando que algum erro ocorreu e aborta o processo
					//Grava o LOG
					PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+STR0141+TcSqlError()+Chr(13)+Chr(10)+Chr(13)+Chr(10))//@@ cadastrar str
				else
					TcSqlExec("COMMIT") 
					//Grava o LOG
					PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ STR0210 +alltrim(aBanco[3])+STR0151) //@@ cadastrar str
				endif
			endif
			
			(cAlias1)->( dbskip() )
			
			(cAlias2)->( dbCloseArea() )
		End
		(cAlias1)->( dbCloseArea() )
	EndIf
EndIf
//Grava data e hora do fim do processamento
PxCLogArq( cArquivo, "***** "+DToC(Date())+" - "+Time()+STR0213+cEmp+" *****"+Chr(13)+Chr(10)+Chr(13)+Chr(10))

// Alterna o TOP para o ambiente padrao
TCSetConn( nAmbTOP )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCMovBco บAutor  ณCesar A. Bianchi    บ Data ณ  30/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a sincronizacao entre SE1 e SE5 para clientes que   บฑฑ
ฑฑบ          ณutilizam a integra็ใo Protheus x Classis NET. 			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus GE x Classis Net                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincMovBco						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCMovBco(cCodEmp, cCodFil)
Local cQuery := ""
Local lRet 	 := .T.
Local cArquivo 	:= cDiretorio+"\Sincronizacao_MovBancaria.LOG"
			  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os registros da SE1 que possuem origem no Classis NET e nao tenha SE5 associadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT DISTINCT SE1.E1_FILIAL, SE1.E1_NUM, SE1.E1_PREFIXO, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA, "
cQuery += " SE1.E1_MOEDA, SE1.E1_DESCONT, SE1.E1_JUROS, SE1.E1_MULTA, SE1.E1_CORREC, SE1.E1_VALLIQ, SE1.E1_BAIXA, "
cQuery += " SE1.E1_NATUREZ, SE1.E1_PORTADO, SE1.E1_AGEDEP, SE1.E1_CONTA, SE1.E1_NOMCLI, SE1.E1_SITUACA, "
if lOracle
    cQuery += " SE1.E1_PREFIXO || SE1.E1_NUM || SE1.E1_PARCELA || SE1.E1_TIPO KEYSE1 "
else
	cQuery += " SE1.E1_PREFIXO+SE1.E1_NUM+SE1.E1_PARCELA+SE1.E1_TIPO KEYSE1 "
endif
cQuery += " FROM " + retsqlname('SE1') + " SE1, " + retsqlname('SE5') + " SE5 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND SE5.E5_FILIAL = '" + xFilial('SE5') + "'"
cQuery += "		AND SE1.E1_ORIGEM = 'S' "
cQuery += " 	AND SE1.E1_STATUS = 'B' "
if lOracle
	cQuery += " AND SE1.E1_PREFIXO || SE1.E1_NUM || SE1.E1_PARCELA || SE1.E1_TIPO <> SE5.E5_PREFIXO || SE5.E5_NUMERO || SE5.E5_PARCELA || SE5.E5_TIPO "
else
	cQuery += " AND SE1.E1_PREFIXO+SE1.E1_NUM+SE1.E1_PARCELA+SE1.E1_TIPO <> SE5.E5_PREFIXO+SE5.E5_NUMERO+SE5.E5_PARCELA+SE5.E5_TIPO "
endif
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SE5.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada registro encontrado, cria a SE5ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
   	Reclock("SE5",.T.)
	SE5->E5_FILIAL := TCQ->E1_FILIAL
	SE5->E5_NUMERO := TCQ->E1_NUM
	SE5->E5_PREFIXO:= TCQ->E1_PREFIXO
	SE5->E5_PARCELA:= TCQ->E1_PARCELA
	SE5->E5_TIPO   := TCQ->E1_TIPO
	SE5->E5_CLIFOR := TCQ->E1_CLIENTE
	SE5->E5_LOJA   := TCQ->E1_LOJA
	SE5->E5_RECPAG := "R"
	SE5->E5_VALOR  := TCQ->E1_VALLIQ
	SE5->E5_VLMOED2:= xMoeda(SE5->E5_VALOR,1,TCQ->E1_MOEDA,TCQ->E1_BAIXA)
	SE5->E5_DATA   := STOD(TCQ->E1_BAIXA)
	SE5->E5_DTDIGIT:= STOD(TCQ->E1_BAIXA)
	SE5->E5_NATUREZ:= TCQ->E1_NATUREZ
	SE5->E5_BANCO  := TCQ->E1_PORTADO
	SE5->E5_AGENCIA:= TCQ->E1_AGEDEP
	SE5->E5_CONTA  := TCQ->E1_CONTA
	SE5->E5_BENEF  := TCQ->E1_NOMCLI
	SE5->E5_HISTOR := STR0214
	SE5->E5_TIPODOC:= iif(TCQ->E1_SITUACA $ "27","V2","VL")
	SE5->E5_MOTBX  := "NOR"
	SE5->E5_DTDISPO	:= SE5->E5_DATA
	SE5->E5_VLJUROS	:= TCQ->E1_JUROS
	SE5->E5_VLMULTA	:= TCQ->E1_MULTA
	SE5->E5_VLCORRE	:= TCQ->E1_CORREC
	SE5->E5_VLDESCO	:= TCQ->E1_DESCONT
	SE5->(MsUnlock())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistra em logณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	PxCLogArq( cArquivo, "***** "+ dtoc(Date())+" - "+Time()+ STR0215 +TCQ->KEYSE1 )
	
	TCQ->(dbSkip())
EndDo
TCQ->(dbCloseArea())

Return lRet

//-------------------------------------------------------------------------------------
/*{Protheus.doc} PxCPais
Realiza a sincronizacao do cadastro de Paises entre o TOTVS Educacional e o Microsiga Protheus

@param cEmpAt Codigo da empresa a sincronizar
	   cFilAt Filial da empresa a sincronizar

@author  Cesar A. Bianchi
@version P10
@since 	 11/02/2011
@return  Nil
*/
//-------------------------------------------------------------------------------------
Function PxCPais(cEmp,cFil)
Local cArquivo 	:= cDiretorio+"\Sincronizacao_Paises.LOG"
Local lTrocaCod := .F.
Local cSigla	:= ""
Local nI		:= 0
Local nX		:= 0
Local cAlias	:= getNextAlias()
Local aIdRm		:= {}
Local aTblUpd	:= {}
Local aConstr	:= {}
Local lRet		:= .T.
Default cEmp 	:= ""
Default cFil 	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime mensagem no log e define o tamanho da reguaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PxCLogArq( cArquivo, "***** " + DToC(Date()) + " - " + Time() + STR0258 + cEmp + " *****")
TcSetConn(nAmbTop)
dbSelectArea('SYA')
oMeter1:nTotal := SYA->(RecCount())
oMeter1:Set(0)
oMeter1:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCorrige os codigos dos paises que existem no CoporeRM         ณ
//ณCaso o pais do Protheus nao exista no Corpore, entao cadastra ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT  YA_CODGI, YA_DESCR, YA_SIGLA, R_E_C_N_O_ RECN FROM " 
cQuery += RetSqlName('SYA') + " SYA "
cQuery += " WHERE SYA.YA_FILIAL = '" + xFilial('SYA') + "' "
cQuery += " 	AND SYA.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select("TCQ")>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ",.F.,.T.)
While TCQ->(!Eof())
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Preenche o campo YA_SIGLA para um codigo valido, pois este campoณ
	//ณ eh obrigatorio no corpore  										ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nI := 3
	nX := 1
	lTrocaCod := alltrim(TCQ->YA_SIGLA) == '*' .or. empty(TCQ->YA_SIGLA)
	While lTrocaCod
		cSigla := substr(TCQ->YA_DESCR,nX,2) + substr(TCQ->YA_DESCR,nI,1)		
		//Verifica se este codigo ja esta em uso, se sim, entao parte para novo codigo.
		cQuery := "SELECT COUNT(*) TOTAL FROM " + RetSqlName("SYA") + " SYA "
		cQuery += " WHERE SYA.YA_FILIAL = '" + xFilial('SYA') + "' "
		cQuery += " 	AND SYA.YA_SIGLA = '" + cSigla + "'"
		cQuery += " 	AND SYA.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias,.F.,.T.)
		If (cAlias)->TOTAL > 0
			//Tenta uma nova combinacao de codigo
			lTrocaCod := .T.
			nI++
			If nI > len(alltrim(TCQ->YA_DESCR))
				nX++
				nI := nX			
			EndIf
			loop
		Else
			//Codigo nao existe. Entao atualiza o campo
			lTrocaCod := .F.
			SYA->(dbGoTo(TCQ->RECN))
			RecLock("SYA",.F.)
			SYA->YA_SIGLA := cSigla
			SYA->(msUnlock())
		EndIf	
	EndDo

	//Obtem a ID do pais passado como parametro no CorporeRM.
	aIdRm := ClsPaisRM(alltrim(TCQ->YA_DESCR))	
    
   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe o pais nao existe no CorporeRM, entao cadastra-o.ณ
	//ณSe ja existe, entao atualiza-o                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aIdRM[1] <= 0
		lRet := ClsIncPais(TCQ->RECN)
		If lRet
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ "Item: " + alltrim(TCQ->YA_CODGI) + " (" + alltrim(TCQ->YA_DESCR) + ") incluso com sucesso na base do CorporeRM " )
		Else
			PxCLogArq( cArquivo, DToC(Date())+" - "+Time()+ "Item: " + alltrim(TCQ->YA_CODGI) + " (" + alltrim(TCQ->YA_DESCR) + ") falhou ao ser replicado para a base do CorporeRM")					
		EndIf
	ElseIf !(upper(alltrim(str(aIdRM[1]))) == upper(alltrim(str(val(TCQ->YA_CODGI))))) .and. !Empty(aIdRM[1])
		TcSetConn(nAmbClassis)
		
		//1* - Desabilita Constraints
		aAdd(aConstr,"FCFO")
		aAdd(aConstr,"FCFOCEI")
		aAdd(aConstr,"FCFOHISTORICO")
		aAdd(aConstr,"GETD")
		aAdd(aConstr,"GFILIAL")
		aAdd(aConstr,"SPSPREDIO")
		aAdd(aConstr,"HPROSPECT")
		aAdd(aConstr,"HPROSPECTCONTATO")
		aAdd(aConstr,"DPAIS")
		aAdd(aConstr,"DUNDNEGOCIO")
		PxCConstr(.F.,aConstr,nAmbCLASSIS,nAmbTop)

		//2* - Atualiza os tabelas necessarias		
		aAdd(aTblUpd,{"FCFO","IDPAIS"		 		})
		aAdd(aTblUpd,{"FCFO","IDPAISENTREGA" 		})
		aAdd(aTblUpd,{"FCFO","IDPAISPGTO"	  		})
		aAdd(aTblUpd,{"FCFOCEI","IDPAIS"	  		})
		aAdd(aTblUpd,{"FCFOHISTORICO","IDPAIS"		})	
		aAdd(aTblUpd,{"GETD","IDPAIS"				})
		aAdd(aTblUpd,{"GFILIAL","IDPAIS" 			})
		aAdd(aTblUpd,{"SPSPREDIO","IDPAIS" 			})
		aAdd(aTblUpd,{"HPROSPECT","IDPAIS"			})
		aAdd(aTblUpd,{"HPROSPECTCONTATO","IDPAIS"	})
		aAdd(aTblUpd,{"DPAIS","IDPAIS"				})
		aAdd(aTblUpd,{"DUNDNEGOCIO","IDPAIS"		}) 
		aAdd(aTblUpd,{"GPAIS","IDPAIS"				}) 		
		For nI := 1 to len(aTblUpd)
			//Antes de atualizar, verifica se a tabela + field existe
			If ClsFieldPos(aTblUpd[nI,1],aTblUpd[nI,2])
				cQuery := "UPDATE " + aTblUpd[nI,1]
				cQuery += " SET " + aTblUpd[nI,2]
				cQuery += " = " + alltrim(str(val(TCQ->YA_CODGI)))
				cQuery += " WHERE " + aTblUpd[nI,2]
				cQuery += " = " + alltrim(str(aIdRM[1]))
				If TcSqlExec(cQuery)<0
					Conout(TcSqlError())
				    lRet := .F.
				Else
					TcSqlExec("COMMIT")
					lRet := .T.
				EndIf
			EndIf
		Next nI
		
		//3- Reabilita Constraints
		PxCConstr(.T.,aConstr,nAmbCLASSIS,nAmbTop)
		TcSetConn(nAmbTop)
	EndIf
	
	//Pula para proximo registro e incrementa a regua de processamento
	TCQ->(dbSkip())
	oMeter1:Set(nX++)
EndDo

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCMsgTituบAutor  ณ Alberto Deviciente บ Data ณ 24/Mar/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Emite mensagem informativa ao usuario.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinMsgTitu						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PxCMsgTitu()
Local lRet := .T.
Local cMsg := ""

cMsg := STR0216 + Chr(13)+Chr(10)+Chr(13)+Chr(10) 	//"O processo 'Movimenta็ใo Bancแria' foi selecionado."
cMsg += STR0217 + Chr(13)+Chr(10) 						//"Este processo complementa a importa็ใo de lan็amentos do RM Classis Net para o Protheus."
cMsg += STR0218 + Chr(13)+Chr(10)+Chr(13)+Chr(10) 	//"Serใo criados registros na tabela SE5 do Protheus para os lan็amento que jแ estใo com situa็ใo: [BAIXADO]"
cMsg += STR0219 										//"Deseja mesmo selecionar este processo?"
lRet := MsgYesNo(cMsg)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCFilFuPrบAutor  ณ Alberto Deviciente บ Data ณ 13/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Filtra Funcionarios cuja categoria esteja dentro do        บฑฑ
ฑฑบ          ณparametro MV_GPCFUPR.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinFilFuPr						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCFilFuPr()
Local cCatFuPrIN 	:= ""
Local nX 			:= 0
Local oWndFuncs
Local aFuncs 		:= {}
Local cCatFunc 		:= ""
Local oListFunc, oBtnConf, oBtnCanc, oCmbFunc
Local lOk 			:= .F.
Local lCancel 		:= .F.
Local cRet 			:= ""
Local cCmbFunc 		:= "1" //1=Matricula (Ordena por matricula)

//Adiciona as categorias de funcionarios informada no parametro MV_GPCFUPR para filtrar na query
for nX:=1 to len(alltrim(cMVGPCFUPR))
	cCatFuPrIN += "'"+SubStr(cMVGPCFUPR,nX,1)+"',"
next nX

if !empty(cCatFuPrIN)
	//Tira a ultima virgula
	cCatFuPrIN := SubStr(cCatFuPrIN,1,len(cCatFuPrIN)-1)
	
	//--Seleciona os funcionarios do Protheus da empresa e filial em questao que estao dentro das categorias informadas no parametro MV_ACCATPR
	cQuery := "SELECT RA_MAT, RA_NOME, RA_CATFUNC"
	cQuery += "  FROM "+RetSQLName("SRA")
	//cQuery += " WHERE RA_FILIAL = '"+xFilial("SRA")+"'"
	//cQuery += "   AND RA_CATFUNC IN ("+cCatFuPrIN+")" //Somente seleciona os funcionario considerados como professor, conforme configurado no parametro MV_ACCATPR
	cQuery += "   WHERE RA_CATFUNC IN ("+cCatFuPrIN+")" //Somente seleciona os funcionario considerados como professor, conforme configurado no parametro MV_ACCATPR	
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += "   ORDER BY RA_MAT"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYFUPR", .F., .T.)
	
	while QRYFUPR->( !EoF() )
		cCatFunc := QRYFUPR->RA_CATFUNC+" - "+Tabela("28",QRYFUPR->RA_CATFUNC,.F.)
		aAdd( aFuncs, { .F., QRYFUPR->RA_MAT, QRYFUPR->RA_NOME, cCatFunc } )
		QRYFUPR->( dbSkip() )
	end
	
	QRYFUPR->( dbCloseArea() )
	
	
	if len(aFuncs) > 0 //Se encontrou funcionarios com categorias do parametro MV_GPCFUPR, exibe a tela para que o usuario possa selecionar
		oWndFuncs:= MSDIALOG():Create()
		oWndFuncs:cName := "oWndFuncs"
		oWndFuncs:cCaption := STR0220 //"Sele็ใo parcial de Funcionแrios"
		oWndFuncs:nLeft := 0
		oWndFuncs:nTop := 0
		oWndFuncs:nWidth := 640
		oWndFuncs:nHeight := 600
		oWndFuncs:lShowHint := .F.
		oWndFuncs:lCentered := .T.
		
		TSay():New( 002/*<nRow>*/, 007/*<nCol>*/, {|| STR0221 }	/*<{cText}>*/, oWndFuncs/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
		TSay():New( 015/*<nRow>*/, 007/*<nCol>*/, {|| STR0222 }	/*<{cText}>*/, oWndFuncs/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
		TSay():New( 030/*<nRow>*/, 007/*<nCol>*/, {|| STR0223 }	/*<{cText}>*/, oWndFuncs/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
		
	    //ListBox - Professores
	    oListFunc := TWBrowse():New( 42, 7, 300, 200, {|| }, {"", STR0224, STR0225, STR0226}, {}, oWndFuncs,,,,,,,,,,,,,,.T.,,,,,)
	    oListFunc:bHeaderClick := {|x,y| if(y==1, PxCFuMkAll(@aFuncs,@oListFunc),nil) }
	    
		oListFunc:SetArray( aFuncs )
		oListFunc:bLine := {||	{ if(aFuncs[oListFunc:nAt,1], oMarked, oNoMarked),;		//Flag de marcacao
									aFuncs[oListFunc:nAt,2],;							//Matricula do Funcionario
									aFuncs[oListFunc:nAt,3],;							//Nome do Funcionario
									aFuncs[oListFunc:nAt,4]} }							//Categoria do Funcionario
	
	    oListFunc:blDblClick := { || aFuncs[oListFunc:nAt,1]:=!aFuncs[oListFunc:nAt,1] }
		
		TSay():New( 252/*<nRow>*/, 007/*<nCol>*/, {|| STR0227}	/*<{cText}>*/, oWndFuncs/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 500/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
		
		//Combo - "Ordenar por"
		oCmbFunc:= TCOMBOBOX():Create(oWndFuncs)
		oCmbFunc:cName := "oCmbFunc"
		oCmbFunc:nLeft := 100
		oCmbFunc:nTop := 500
		oCmbFunc:nWidth := 100
		oCmbFunc:nHeight := 21
		oCmbFunc:lShowHint := .F.
		oCmbFunc:lReadOnly := .F.
		oCmbFunc:Align := 0
		oCmbFunc:cVariable := "cCmbFunc"
		oCmbFunc:bSetGet := {|u| If(PCount()>0,cCmbFunc:=u,cCmbFunc) }
		oCmbFunc:lVisibleControl := .T.
		oCmbFunc:aItems := {STR0228, STR0229}
		oCmbFunc:bChange := {|| PxCFunOrd(Subs(cCmbFunc,1,1),@aFuncs,@oListFunc) }
	    

		oBtnConf:= TButton():Create(oWndFuncs)
		oBtnConf:cName := "oBtnConf"
		oBtnConf:cCaption := STR0230 //"Confirma"
		oBtnConf:nLeft := 330
		oBtnConf:nTop  := 500
		oBtnConf:nHeight := 22
		oBtnConf:nWidth := 70
		oBtnConf:lShowHint := .F.
		oBtnConf:lReadOnly := .F.
		oBtnConf:Align := 0
		oBtnConf:bAction := {|| lOk := .T., oWndFuncs:End() }
		
		oBtnCanc:= TButton():Create(oWndFuncs)
		oBtnCanc:cName := "oBtnCanc"
		oBtnCanc:cCaption := STR0231 //"Cancela"
		oBtnCanc:nLeft := 420
		oBtnCanc:nTop  := 500
		oBtnCanc:nHeight := 22
		oBtnCanc:nWidth := 70
		oBtnCanc:lShowHint := .F.
		oBtnCanc:lReadOnly := .F.
		oBtnCanc:Align := 0
		oBtnCanc:bAction := {|| lCancel:=MsgYesNo(STR0232 +Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0233), if(lCancel,oWndFuncs:End(),Nil) }
		
		oWndFuncs:Activate()
		
		
		if lOk //Se confirmou a tela
			aEval( aFuncs, { |x| cRet += iif( x[1] , "'"+x[2]+"',", "" ) } )
			
			//Tira a ultima virgula
			cRet := SubStr(cRet,1,len(cRet)-1)
		endif
		
		if !lOk .and. !lCancel //Se a tela for fechada
			MsgAlert(STR0234)   //"Todos os funcionแrio da lista serใo desconsiderados."
		endif
		
	endif
	
endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCFuMkAllบAutor  ณ Alberto Deviciente บ Data ณ 13/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a marcacao de todos os professores.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SinFuMkAll						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCFuMkAll(aFuncs,oListFunc)
Local nCont := 0

aEval( aFuncs, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == len(aFuncs)
	aEval( aFuncs, {|x| x[1] := .F.} )
else
	aEval( aFuncs, {|x| x[1] := .T.} )
endif

oListFunc:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCFunOrd บAutor  ณ Alberto Deviciente บ Data ณ 13/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.    ณOrdena lista de professores de acordo com a ordem selecionadaบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se SincFunOrd						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCFunOrd(cOrd,aFuncs,oListFunc)
Local nOrd := 1

if cOrd == "1" //Ordena por Matricula
	nOrd := 2
else //Ordena por Nome
	nOrd := 3
endif

Asort(aFuncs,,, { |x,y| x[nOrd] < y[nOrd]  })
oListFunc:nAt:=1
oListFunc:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCOdlgSX5บAutor  ณ Alberto Deviciente บ Data ณ 01/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para apresentar os dados existentes no SX5.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCOdlgSX5(cTitTela, aMsgTela, aDados)
Local lRet := .F.
Local oDlgSX5, oGrp, oBtnOK, oBtnCanc, oListSX5

//Monta a tela para que o usuario confirme os dados do SX5 a serem considerados
oDlgSX5 := MSDIALOG():Create()
oDlgSX5:cName := "oDlgSX5"
oDlgSX5:cCaption := cTitTela
oDlgSX5:nLeft := 0
oDlgSX5:nTop := 0
oDlgSX5:nWidth := 500
oDlgSX5:nHeight := 480
oDlgSX5:lShowHint := .F.
oDlgSX5:lCentered := .T.

TSay():New( 05/*<nRow>*/, 007/*<nCol>*/, {||  STR0006 }	/*<{cText}>*/, oDlgSX5/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, .T./*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 230/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Aten็ใo"

oGrp := TGROUP():Create(oDlgSX5)
oGrp:cName := "oGrp"
oGrp:cCaption := ""
oGrp:nLeft := 5
oGrp:nTop := 27
oGrp:nWidth := 480
oGrp:nHeight := 95
oGrp:lShowHint := .F.
oGrp:lReadOnly := .F.
oGrp:Align := 0
oGrp:lVisibleControl := .T.

TSay():New( 15/*<nRow>*/, 007/*<nCol>*/, {||  aMsgTela[1] }	/*<{cText}>*/, oDlgSX5/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 230/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 25/*<nRow>*/, 007/*<nCol>*/, {||  aMsgTela[2] }	/*<{cText}>*/, oDlgSX5/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 230/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 40/*<nRow>*/, 007/*<nCol>*/, {||  aMsgTela[3] }	/*<{cText}>*/, oDlgSX5/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 230/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
TSay():New( 50/*<nRow>*/, 007/*<nCol>*/, {||  aMsgTela[4] }	/*<{cText}>*/, oDlgSX5/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 230/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

oListSX5 := TWBrowse():New( 65, 3, 240, 130, {|| }, {STR0236, STR0063}, {}, oDlgSX5,,,,,,,,,,,,,,.T.,,,,,) //Chave###Descri็ใo
oListSX5:SetArray( aDados )
oListSX5:bLine := {|| { aDados[oListSX5:nAt,1], aDados[oListSX5:nAt,2] } }

oBtnOK:= TButton():Create(oDlgSX5)
oBtnOK:cName := "oBtnOK"
oBtnOK:cCaption := STR0065 //"Confirma"
oBtnOK:nLeft := 330
oBtnOK:nTop  := 420
oBtnOK:nHeight := 22
oBtnOK:nWidth := 70
oBtnOK:lShowHint := .F.
oBtnOK:lReadOnly := .F.
oBtnOK:Align := 0
oBtnOK:bAction := {|| lRet := .T., oDlgSX5:End() }

oBtnCanc:= TButton():Create(oDlgSX5)
oBtnCanc:cName := "oBtnCanc"
oBtnCanc:cCaption := STR0066 //"Cancela"
oBtnCanc:nLeft := 420
oBtnCanc:nTop  := 420
oBtnCanc:nHeight := 22
oBtnCanc:nWidth := 70
oBtnCanc:lShowHint := .F.
oBtnCanc:lReadOnly := .F.
oBtnCanc:Align := 0
oBtnCanc:bAction := {|| lRet := .F., oDlgSX5:End() }

oDlgSX5:Activate()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxCTabModoบAutor  ณ Alberto Deviciente บ Data ณ 01/Dez/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se a tabela esta em modo Compartilhado ou Exclusivoบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Integracao Protheus x Classis Net - Sincronizacao de Dados ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxCTabModo(cEmp, cTabl)
Local cRet 		:= ""
Local cQuery 	:= ""
Local cAlias	:= GetNextAlias()

cQuery := "SELECT COUNT(*) QTD "
cQuery += "  FROM SX2"+SM0->M0_CODIGO+"0"
cQuery += " WHERE X2_CHAVE = '"+cTabl+"'"
cQuery += " 	AND X2_MODO = 'E'" 
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)

if (cAlias)->QTD > 0 //Modo Exclusivo
	cRet := "E" //Exclusivo
else
	cRet := "C" //Compartilhado
endif

(cAlias)->( dbCloseArea() )

Return cRet
