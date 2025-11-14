#Include "Protheus.ch"
#Include "FILEIO.ch"
#Include "UpdFin020.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ     
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑณ    PROJETO DE INTEGRACAO - Protheus x RM Biblios (RM SIstemas) 		  ณฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑณ			                                                              ณฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณU_UpdF020   ณ Autor ณ Cesar A. Bianchi    ณ Data ณ 23/04/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Update para atualizacao de base referente a Integracao     ณฑฑ
ฑฑณ          ณ Protheus x RM Bilios (RM Sistemas).                   	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณU_UpdF020()   	                             			  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ 															  ณฑฑ
ฑฑณ          ณ        													  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ Integracao Protheus x Biblios (RM Sistemas)    		      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se UpdIntBB	      			  		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function UpdF020()
Local cMsg := ""         

cArqEmp := "SigaMAT.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd          
Private aVerCache := {}

Set Dele On

cMsg += STR0001 //"Este programa tem como objetivo criar as Tabelas "
cMsg += STR0002 //"relacionadas a Integra็ใo do Microsiga Protheus x RM Biblios. "
cMsg += STR0003 //"Esta rotina deve ser processada em modo exclusivo! "
cMsg += STR0004 //"Fa็a um backup dos dicionแrios e base de dados antes do processamento!" 

oMainWnd := MSDIALOG():Create()
oMainWnd:cName := "oMainWnd"
oMainWnd:cCaption := STR0005 //"Integra็ใo Microsiga Protheus x RM Biblios"
oMainWnd:nLeft := 0
oMainWnd:nTop := 0
oMainWnd:nWidth := 540
oMainWnd:nHeight := 250
oMainWnd:lShowHint := .F.
oMainWnd:lCentered := .T.
oMainWnd:bInit := {|| if( Aviso( STR0006, cMsg, {STR0007, STR0008}, 2 ) == 2 , (PxBUpdRun(), oMainWnd:End()), ( MsgAlert( STR0009 ), oMainWnd:End() ) ) }
 
//Controle das mensagens Aviso, MsgStop, MsgInfo e MsgAlert
If Type("lMsHelpAuto") <> Nil
	lMsHelpAuto := .F.
EndIf

oMainWnd:Activate()
                                
Return(.T.)      


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBUpdRun บAutor  ณDenis D. Almeida    บ Data ณ  18/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega as empresas existentes dentro do arquivo sigamat.empบฑฑ
ฑฑบ          ณe executa o Wizard para atualizacao da Base.       		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios     (RM Sistemas)         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se UpdIntRun 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Static Function PxBUpdRun()    
Local lOpen     	:= .F. 				//Retorna se conseguiu acesso exclusivo a base de dados    
Local nInd 			:= 0
Local nPos 			:= 0
Local lExecutou  	:= .F.

Private lMSSQL := "MSSQL"$Upper(TCGetDB())
Private aRecnoSM0 	:= {}
Private aEmpsFils 	:= {}
Private nI 			:= 0            //Contador para laco
Private cDBProtOld  := Space(50)   	//Variavel para armazenar o alias da base de dados do Protheus jah gravada na tabela INT_ALIASBD
Private cDBProtheus := Space(50)   	//Variavel para armazenar o alias da base de dados do Protheus
Private cDBRMOld	:= Space(50) 	//Variavel para armazenar o alias da base de dados do BIBLIOS jah gravada na tabela INT_ALIASBD
Private cDBRM		:= Space(50) 	//Variavel para armazenar o alias da base de dados do BIBLIOS

//Variaveis utilizadas para login e acesso as bases
Private cEndProt	:= Space(50)
Private cUsrProt	:= Space(50)
Private cSenProt	:= Space(50)
Private cEndCorp	:= Space(50)
Private cUsrCorp	:= Space(50)
Private cSenCorp	:= Space(50)

//Variavls utilizadas para controle de conexao das base (Protheus e RM) atraves do TOP
Private nAmbCLASSIS
Private nAmbTOP
Private cTopDataBase:= ""
Private cBaseRM 	:= ""
Private cTopServer 	:= ""
Private lTopOk   		:= .T.
Private cAlias 		:= GetNextAlias()
Private cQuery 		:= ""
Private cIniFile 	:= GetAdv97()
Private cLastConn	:= ""
Private cProtect
Private nPort
Private cSQLVersao  := ""

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		if SM0->M0_CODIGO == "99" //Desconsidera a empresa 99=Teste
			dbSkip()
			loop
		endif
  		If Ascan(aRecnoSM0,{ |x| x[2] == SM0->M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			aAdd(aRecnoSM0,{Recno(),SM0->M0_CODIGO})
		EndIf
		aAdd(aEmpsFils,{.F.,SM0->M0_CODIGO,AllTrim(SM0->M0_NOME),SM0->M0_CODFIL,alltrim(SM0->M0_FILIAL),Recno()})
		dbSkip()
	EndDo
	
	ASort(aRecnoSM0,,,{|x,y| x[2] < y[2] })
	
	If lOpen
		SM0->(dbGoto(aRecnoSM0[1,1]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		lMsFinalAuto := .F.

		//Seta a variavel para identificar o Banco de Dados Utilizado
		lMSSQL := "MSSQL"$Upper(TCGetDB())
		
		if lMSSQL //SQL Server
			//Busca a Versao do Banco de Dados SQL Server Utilizado
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,"SELECT @@version as VERSAO"), "INFOSQL", .F., .T.)
			cSQLVersao := INFOSQL->VERSAO
			INFOSQL->( dbCloseArea() )
			
			for nInd:=1 to 3
				cSQLVersao := AllTrim(SubStr(cSQLVersao,At(" ",cSQLVersao)))
			next nInd
			cSQLVersao := AllTrim(SubStr(cSQLVersao,1,At(" ",cSQLVersao)))
		endif
		
		//Monta a tela do Wizard
		lExecutou := PxBTblWiz()
		
	    RpcClearEnv()
	endif 
	
endif  

if lTopOk .and. lExecutou
	MsgAlert(STR0010) //'Processamento Concluํdo.'
else
	MsgAlert(STR0011) //'Processamento Cancelado.'
endif

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBTblWiz บAutor  ณ Alberto Deviciente บ Data ณ 06/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta a Tela do Wizard                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM BIBLIOS (RM Sistemas)         	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdTblWiz 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBTblWiz()
Local cTxtPnl 	:= STR0012 //"O assistente irแ auxiliแ-lo no processo de instala็ใo da Integra็ใo Microsiga Protheus x RM Biblios."
Local cProcess	:= "CANCEL" //Processamento Cancelado
Local lRet 		:= .T.

Private oWizard
Private oListSM0
Private nMeter3	 	:= 0
Private oReguaTot
Private oReguaProc
Private nReguaTot	 := 0
Private oSay1
Private oSay2
Private oMemo
Private oMMProcess
Private oMMProcTot
Private oNoMarked  	:= LoadBitmap( GetResources(),'LBNO')
Private oMarked	  	:= LoadBitmap( GetResources(),'LBOK')
Private oFont 		:= TFont():New( "Arial Black"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .F./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFont1 		:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private oFontRed	:= TFont():New( "Tahoma"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Private cCxText 	:= ""
Private cMMProcess 	:= ""
Private cMMProcTot 	:= ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrimeiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard := APWizard():New(STR0013/*<chTitle>*/, ""/*<chMsg>*/, STR0014/*<cTitle>*/, cTxtPnl/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSegundo painel ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0015 /*<chTitle>*/, STR0016 /*<chMsg>*/,{ ||.T.}/*<bBack>*/, {|| PxBVlPn1()}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )
	
	//"Selecione as empresas a serem consideradas:"
	TSay():New( 02/*<nRow>*/, 007/*<nCol>*/, {|| STR0017 }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
	
    //ListBox - Empresas/Filiais
    oListSM0 := TWBrowse():New( 15, 7, oWizard:oMPanel[2]:nClientHeight, oWizard:oMPanel[2]:nClientWidth-480, {|| }, {"", STR0018, STR0019, STR0020, STR0021}, {}, oWizard:oMPanel[2],,,,,,,,,,,,,,.T.,,,,,)
    oListSM0:bHeaderClick := {|x,y| if(y==1, PxBMkAll(),nil) }
    
	Asort(aEmpsFils,,, { |x,y| x[2]+x[4] < y[2]+y[4] } )
    
	oListSM0:SetArray( aEmpsFils )
	oListSM0:bLine := {||	{ if(aEmpsFils[oListSM0:nAt,1], oMarked, oNoMarked),;	//Flag de marcacao
								 aEmpsFils[oListSM0:nAt,2],;						//Codigo da Empresa
								 aEmpsFils[oListSM0:nAt,3],;						//Nome da Empresa
								 aEmpsFils[oListSM0:nAt,4],;						//Codigo da Filial
								 aEmpsFils[oListSM0:nAt,5]} }						//Nome da Filial
								 
    oListSM0:blDblClick := { || PxBMark() }
    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTerceiro painelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oWizard:NewPanel( STR0022/*<chTitle>*/, STR0023/*<chMsg>*/, { || .F.}/*<bBack>*/, /*<bNext>*/, /*<bFinish>*/, /*<.lPanel.>*/, {|| cProcess:=PxBTbProc(), PxBCtrl(cProcess)}/*<bExecute>*/ )
				
	@ 05,05 GET oMemo  VAR cCxText MEMO SIZE 290,80 OF oWizard:oMPanel[3] PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:LREADONLY := .T.
//	oMemo:oFont:=oFont

	@ 89,65 GET oMMProcess  VAR cMMProcess MEMO SIZE 230,10 OF oWizard:oMPanel[3] PIXEL
	oMMProcess:LREADONLY := .T.
	
	@ 116,65 GET oMMProcTot  VAR cMMProcTot MEMO SIZE 230,10 OF oWizard:oMPanel[3] PIXEL
	oMMProcess:LREADONLY := .T.

oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

if cProcess == "CANCEL" //Processamento Cancelado
	lRet := .F.
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBTbProc บAutor  ณ Cesar A. Bianchi   บ Data ณ 06/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa o processamento de atualizacao da base.            บฑฑ
ฑฑบ          ณ Baseado no update da integracao Protheus x Biblios. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios (RM Sistemas)	          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdTbProc 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBTbProc()
Local cRet 		:= "OK" 			//Processamento Concluido com Sucesso
Local nI 		:= 1
Local nX 		:= 0
Local nInd 		:= 0
Local lCriaTab 	:= .T. 				//Variavel de controle para executar apenas uma vez a funcao para criacao de tabelas apenas uma vez
Local lGetDB   	:= .F.
Local lProsseg 	:= .F.
Local cTxtLOG	:= ""  				//Grava o log do processo
Local aFiliais 	:= {}
Local lCountFil := 0
Local lAllFils 	:= .F.
Local cEmpAnt 	:= ""
Local nQtdEmp 	:= 0
Local nContador := 0
Local lExecuta 	:= .T.
Local aSucess 	:= {}
Local cNomeArq	:= __RelDir+"UpdIntPB.##R"
Local nCurrTot  := 0				//Controle do nivel da regua de processamento parcial
Private aArqUpd	 := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta a quantidade de empresas marcadasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd:=1 to len(aEmpsFils)
	if aEmpsFils[nInd][2] <> cEmpAnt
		cEmpAnt := aEmpsFils[nInd][2]
		nQtdEmp++
	endif
next nInd
cEmpAnt := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a regua do Processamento Totalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReguaTot:= tMeter():New(127,005,{|u|if(Pcount()>0,nReguaTot:=u,nReguaTot)},nQtdEmp,oWizard:oMPanel[3],290,10,   ,.T.)
oReguaTot:Set(0)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a regua de Processamento Parcialณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReguaProc:= tMeter():New(100,005,{|u|if(Pcount()>0,nMeter3:=u,nMeter3)},1,oWizard:oMPanel[3],290,10,   ,.T.)
oReguaProc:NTOTAL := 9
oReguaProc:Set(0)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta as Legendas "Processando" e "Processamento Total"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSay1:= TSay():New( 92/*<nRow>*/, 005/*<nCol>*/, {|| STR0024 } /*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
oSay2:= TSay():New( 120/*<nRow>*/, 005/*<nCol>*/, {|| STR0025 } /*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, ((oWizard:ODLG:NCLIENTWIDTH/2)-30)/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
cCxText := ""
oMemo:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava LOG do Processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cTxtLOG := Replicate("=",100)+CHR(13)+CHR(10)+CHR(13)+CHR(10)
cTxtLOG += STR0026 +DToC(Date())+" - "+Time()+CHR(13)+CHR(10)
PxBArqLog(cNomeArq, cTxtLOG)
conout(cTxtLOG)
cCxText += cTxtLOG
oMemo:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta os updates para cada empresa marcadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While nI <= Len(aEmpsFils)
	if !aEmpsFils[nI,1] .or. aEmpsFils[nI,2] == cEmpAnt
		nI++
		loop
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza as tabelas da empresa corrente no banco de dadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cEmpAnt := aEmpsFils[nI,2]
	SM0->(dbGoto(aEmpsFils[nI,6]))
	RpcSetType(2) 
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	lMsFinalAuto := .F.
	
	aadd(aArqUpd,"SA1")
	aadd(aArqUpd,"SE1")
	aadd(aArqUpd,"SE5")
	aadd(aArqUpd,"SX5")
	aadd(aArqUpd,"SA6")
	dbSelecTArea("SA1")
	dbSelecTArea("SE1")
	dbSelecTArea("SE5")
	dbSelecTArea("SX5")
	dbSelecTArea("SA5")
	
	__SetX31Mode(.F.)

	For nX := 1 To Len(aArqUpd)
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])				
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0027,STR0028+ aArqUpd[nx] + STR0029 ,{STR0030},2)  //"Ocorreu um erro desconhecido durante a atualizacao da tabela : " 
		EndIf
	Next nX	
	
	aFiliais := {}
	lCountFil := 0
	lAllFils := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se foram selecionadas todas as filiais da empresa em questaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	for nInd:=1 to len(aEmpsFils)
		if aEmpsFils[nInd][2] == SM0->M0_CODIGO
			lCountFil++
			if aEmpsFils[nInd][1]
				aAdd(aFiliais, SM0->M0_CODFIL)
			endif
		endif
	next nInd
	
	lAllFils := len(aFiliais) == lCountFil
	
	cMMProcTot := STR0031 + SM0->M0_CODIGO
	oMMProcTot:Refresh()
	cCxTextAnt := cCxText
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta Dialog para que o usuario informe o nome das bases de dados (Protheus e Biblios)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if !lGetDB
		lGetDB := .T. //Seta a variavel para chamar a funcao apenas uma vez
		lProsseg := PxCGetDB()
	endif
	
	if lProsseg 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava LOG do Processamentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cTxtLOG := CHR(13)+CHR(10)+CHR(13)+CHR(10)+space(10)+ STR0032 +SM0->M0_CODIGO+" - "+DToC(Date())+" - "+Time()		
		PxBArqLog(cNomeArq, cTxtLOG)
		conout(cTxtLOG)
		cCxText += cTxtLOG
		oMemo:Refresh()
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca conexao com as bases de dados (Protheus e RM)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lTopOk 	:= _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		
		if lTopOk 		
			// Alterna o TOP para o ambiente padrao
			TCSetConn( nAmbTOP )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ--> 1o.) Verifica se o ambiente possui a integracao com o CLASSIS INSTALADA. ณ
			//ณ		   Em caso negativo, instala, pois existem tabelas da integracao CLASSISณ
			//ณ		   que sao necessarias para a integracao BIBLIOS.						ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nContador := 1
			oReguaProc:Set(nContador)
			cMMProcess:= STR0033 //"Instalando Procedures, Trigers e Functions..."
			oMMProcess:Refresh()
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCria as tabelasณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
			if lMSSQL 
				PxCTblSQL()
				//PRXBBT_SQL()
			else
				PxCTblORA()
				//PRXBBT_ORA()
			endif

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualizacao de camposณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
			if lMSSQL
				PxCNewCmp()
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCria as procedures, functions e trigers UNICASณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
			if lMSSQL
				PxCFnUnSQL() //::Functions
				PxCSPUnSQL() //::Procedures
				PxCTrUnSQL() //::Trigers
			else
				PxCFnUnORA() //::Functions
				PxCPkUnORA() //::Packages
				PxCSPUnORA() //::Procedures
				PxCTrUnORA() //::Trigers
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCria as trigers por EMPRESA							   ณ
			//ณOBS: Nao exisem mais procedures e functions por empresa ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lMSSQL	
				PxCTrSQL(SM0->M0_CODIGO, SM0->M0_CODFIL)   //::Trigers
			else
				PxCTrORA(SM0->M0_CODIGO, SM0->M0_CODFIL)   //::Trigers
			endif										

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRegistra em logณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
			cTxtLOG := CHR(13)+CHR(10)+CHR(13)+CHR(10)+space(10)+ STR0034 //"***Instala็ใo de Procedures, trigers e funcions OK"
			PxBArqLog(cNomeArq, cTxtLOG)
			conout(cTxtLOG)
			cCxText += cTxtLOG
			oMemo:Refresh()


			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ--> 2o.) Efetua Atualizacao de Dicionarios                                   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nContador := 2
			oReguaProc:Set(nContador)
			cMMProcess := STR0035 //"Atualizando Dicionแrios de Dados..."
			oMMProcess:Refresh()
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o parametro SX6ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			PxBSx6(SM0->M0_CODIGO, SM0->M0_CODFIL)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza Consultas SXB ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			PxCAtuSxB()
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณInclui Registro na tabela SX5 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			PxCAtuSx5()
			
			cTxtLOG := CHR(13)+CHR(10)+CHR(13)+CHR(10)+space(15)+ STR0036 +DToC(Date())+" - "+Time() //" Atualiza็ใo de Dicionแrio e Dados - [Executado com Sucesso] - "
			
			//Grava LOG do Processamento
			PxBArqLog(cNomeArq, cTxtLOG)
			conout(cTxtLOG)
			cCxText += cTxtLOG
			oMemo:Refresh()

			
			//Atualiza as tabelas no Banco de Dados
			For nX := 1 To Len(aArqUpd)
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])				
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0037,STR0028+ aArqUpd[nx] + STR0029 ,{STR0030},2)
				EndIf
			Next nX

			//Efetua a carga inicial na tabela SA6 (BANCOS) do campo novo do Protheus.  
			//Efetua a cria็ao dos novos motivos de baixa do sigafin no arquivo SIGAADV.MOT 
			PxCAtuBase()
			
			nCurrTot+=1
			oReguaTot:Set(nCurrTot)
			
			cTxtLOG := CHR(13)+CHR(10)+CHR(13)+CHR(10)+space(10)+STR0038+SM0->M0_CODIGO+" - "+DToC(Date())+" - "+Time() +CHR(13)+CHR(10)
			
			//Grava LOG do Processamento
			PxBArqLog(cNomeArq, cTxtLOG)
			conout(cTxtLOG)
			cCxText += cTxtLOG
			oMemo:Refresh()	
    	else
    		exit
    	endif
	else
    	cRet := "CANCEL" //Processamento Cancelado
    	
		cTxtLOG := CHR(13)+CHR(10)+CHR(13)+CHR(10)+space(10)+ STR0038 +DToC(Date())+" - "+Time()+CHR(13)+CHR(10)+CHR(13)+CHR(10)
		
		//Grava LOG do Processamento
		PxBArqLog(cNomeArq, cTxtLOG)
		conout(cTxtLOG)
		cCxText += cTxtLOG
		oMemo:Refresh()
		
    	exit
    endif
         
    if lTopOk
		TCUNLINK(nAmbCLASSIS) // Finaliza a conexao do TOP com o ambiente Biblios [nAmbCLASSIS]
		TCSetConn(nAmbTOP)
	endif
    
    RpcClearEnv()
	If !( lOpen := MyOpenSm0Ex() )
		Exit 
	EndIf 
	nI++
    
EndDo

cTxtLOG := CHR(13)+CHR(10)+ STR0040 +DToC(Date())+" - "+Time()  //"Fim - Instala็ใo da Integra็ใo - "
cTxtLOG += CHR(13)+CHR(10)+CHR(13)+CHR(10)+Replicate("=",100)+CHR(13)+CHR(10)+CHR(13)+CHR(10)

//Grava LOG do Processamento
PxBArqLog(cNomeArq, cTxtLOG)
conout(cTxtLOG)
cCxText += cTxtLOG
oMemo:Refresh()

if lTopOk
	TCUNLINK(nAmbCLASSIS) // Finaliza a conexao do TOP com o ambiente Biblios [nAmbCLASSIS]
	TCSetConn(nAmbTOP)
endif

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PxBMark  บAutor  ณ Alberto Deviciente บ Data ณ 06/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a marcacao da Empresa/Filial selecionada.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios (RM Sistemas)		      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdMark 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBMark()

if !empty(aEmpsFils[oListSM0:nAt,2])

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se nao eh uma empresa que esta utilizando o conceito de "Gestao de Empresas - Somente Vesrsao 11")ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If len(alltrim(aEmpsFils[oListSM0:nAt,4])) <= 2	
		aEmpsFils[oListSM0:nAt,1] := !aEmpsFils[oListSM0:nAt,1]
		oListSM0:Refresh()
	Else
		Aviso(STR0037,STR0065,{STR0046}) //"A empresa/filial selecionada possui o conceito de Gestใo de Empresas e nใo pode ser utilizada na funcionalidade de integra็ใo Microsiga Protheus x RM Biblios"
	EndIf
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBVlPn1  บAutor  ณ Alberto Deviciente บ Data ณ 06/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se pelo menos uma empresa foi selecionada.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios  (RM Sistemas)            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdVlPn1 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBVlPn1()
Local lRet := .T.
Local nCount 	:= 0

aEval( aEmpsFils, { |x| nCount += iif( x[1], 1, 0 ) } )

if nCount == 0 
	lRet := .F.
	MsgStop(STR0041) //"Ao menos uma Empresa/Filial deve ser selecionada."
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PxBCtrl  บAutor  ณ Alberto Deviciente บ Data ณ 06/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ativa ou desativa objetos na tela.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios (RM Sistemas)     		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdCtrl 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBCtrl(cProcess)
oSay1:LVISIBLECONTROL := .F.
oSay2:LVISIBLECONTROL := .F.
oReguaTot:LVISIBLECONTROL:=.F.
oReguaProc:LVISIBLECONTROL:=.F.
oMMProcess:LVISIBLECONTROL := .F.
oMMProcTot:LVISIBLECONTROL := .F.
oWizard:OBACK:LVISIBLE:=.F.
oWizard:OCANCEL:LVISIBLECONTROL:=.F.
oMemo:nHeight := 250
oMemo:Refresh()

if cProcess == "OK" //Processamento Concluํdo com Sucesso
	TSay():New( 134/*<nRow>*/, 007/*<nCol>*/, {|| STR0042 }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HBLUE/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
elseif cProcess == "ERRO" //Processamento Concluํdo com ERRO
	TSay():New( 134/*<nRow>*/, 007/*<nCol>*/, {|| STR0043 }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
else //Processamento Cancelado
	TSay():New( 134/*<nRow>*/, 007/*<nCol>*/, {|| STR0044 }	/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_HRED/*<nClrText>*/, /*<nClrBack>*/, 200/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBMkAll  บAutor  ณ Alberto Deviciente บ Data ณ 07/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua a marcacao de todas as Empresas/Filiais.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios (RM Sistemas)    	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdMkAll 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBMkAll()
Local nCont := 0

aEval( aEmpsFils, { |x| nCont += iif( x[1] , 1, 0 ) } )

if nCont == len(aEmpsFils)
	aEval( aEmpsFils, {|x| x[1] := .F.} )
else
	aEval( aEmpsFils, {|x| x[1] := .T.} )
endif

oListSM0:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPxBArqLog บAutor  ณ Alberto Deviciente บ Data ณ 08/Abr/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o arquivo de LOG do processamento.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios (RM Sistemas)         	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdArqLog 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBArqLog(cArquivo, cTexto)
Local nHdl 		:= 0

If !File(cArquivo)
	//Se nao encontrou o arquivo, cria
	nHdl := FCreate(cArquivo)
Else
	//Encontrou o arquivo
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
//cTexto += Chr(13)+Chr(10)
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณCesar A. Bianchi      ณ Data ณ05/05/08  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Biblios 					      บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MyOpenSM0Ex() 

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20  
	dbUseArea(.T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty(Select("SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	Sleep(500) 
Next nLoop

If !lOpen
	Aviso(STR0037, STR0045, { STR0046 }, 2 ) 
EndIf

Return(lOpen)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPxBSx6	ณ Autor ณCesar A. Bianchi       ณ Data ณ23/Abr/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para criacao/atualizacao de parametros.             ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบUso       ณ Integracao Protheus x Biblios (RM Sistemas)                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบOBS:	  	 ณFuncao antiga chamava-se _UpdSx6 							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PxBSx6(cEmp, cFil)
Local cTexto    := ''						//String para msg ao fim do processo
Local lSx6      := .F.                      //Verifica se houve atualizacao
Local aSx6      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SX6
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local lInclui 	:= .F.

/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			"X6_PROPRI", "X6_PYME"}

/*********************************************************************************************
Define os dados do parametro
*********************************************************************************************/
aadd(aSx6,{"  ",;											//Filial
		"MV_RMBIBLI",;										//Var
		"L",;                 								//Tipo
		"Parametro de integracao Protheus x Biblios",; 		//Descric
		"Parแmetro del integracion Protheus x Biblios",; 	//DscSpa
		"Integration parameter Protheus x Biblios",; 		//DscEng
		"",;												//Desc1
		"",;												//DscSpa1
		"",;												//DscEng1
		"",; 												//Desc2
		"",;												//DscSpa2
		"",;												//DscEng2
		".T.",;												//Conteud
		".T.",;												//ContSpa
		".T.",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme


/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSx6))

dbSelectArea("SX6")
SX6->(DbSetOrder(1))	

For i:= 1 To Len(aSx6)
	If DbSeek("  "+aSx6[i,2]) .or. DbSeek(cFil+aSx6[i,2])
		RecLock("SX6",.F.)
		lInclui := .F.
	Else
		RecLock("SX6",.T.)
		lInclui := .T.
	EndIf
	
	aAdd(aArqUpd,aSx6[i,1])
	lSx6 := .T.
	For j:=1 To Len(aSx6[i])
		if lInclui .or. !(aEstrut[j] $ "X6_FILIAL|X6_CONTEUD|X6_CONTSPA|X6_CONTENG") //Nao altera os campos jah configurados pelo usuario
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
			EndIf
		endif
	Next j
	dbCommit()        
	MsUnLock()
	cTexto  += " "+aSx6[i][2]+" /"
Next i

If lSx6
	cTexto := SubStr(cTexto,1,len(cTexto)-1)
	cTexto := CHR(13)+CHR(10)+STR0064 +CHR(13)+CHR(10)+"  -"+cTexto+CHR(13)+CHR(10)
EndIf

Return cTexto