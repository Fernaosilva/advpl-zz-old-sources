#Include "Protheus.ch"
#Include "APWizard.ch" 
#Include "HHWIZSFA.ch"   

#DEFINE KB_ENTER Chr(13)+Chr(10)

Function HHWIZSFA()

Local oWizard, oPanel
Local aAlias :=Array(2)
// *************************VARIAVEIS LOCAIS PARA:
// SISTEMA
Local i
Local cSysCod := ""
Local oSys
Local nSys    := 1
Local aBtn    := Array(18)

// TABELAS
Local oTbl
Local nTbl    := 1

//sistemas
Local nSrv :=1  
//
Local hObrig		:=	LoadBitmap( GetResources(), "DISABLE" )
Local hOk			:=	LoadBitmap( GetResources(), "LBTIK" )
Local hNo			:=	LoadBitmap( GetResources(), "LBNO" )
Local oLB_Serv
Local nPosTbl		:=	0
Local nPosSrv		:=	0
Local lFim 			:=	.F.
Local oLB_Param
Local aBtnS			:=	Array(5)		
Local oLegenda
Local oBmp
Local oGrpDefSrv	:=	{}
//Usuarios
Local nHH      := 1 

//Grupos
Local nGrp  := 1 

//Parametros 
Local aParamInfo	:=	Array(4) 
Local aGetParam		:=	Array(4)
Private aParam		:=	{}


// ************************************VARIAVEIS PRIVATE PARA:
// SISTEMA 
Private aSys    := {{},{}} 

//SISTEMA - CARGA INICIAL
Private aIniServ		:=	{}
Private aIniSys		:=	{}
Private aTblSrv		:=	{}
Private aIniTbl		:=	{}


//TABELAS                   
private cTblCod := ""
Private aTbl    := {{},{}} 
private oDlg

//Servicos
Private aSrv    := {{},{}}


//Usuarios
Private aHH    := {{},{}} 

//Grupo
Private aGrp    := {{},{}}

//*******************************************************************
PALMDIR := HHGetDir()

//cria diretorio do palm
MakeDir(PALMDIR)
MakeDir(PALMDIR+ "\Logs\")

// Grava Sistemas e Servicos iniciais
MsgRun(STR0001,,{ || PInitHH()}) // //"Verificando Sistemas e Serviços padrão."

// Cria Tabela HHTIME
MsgRun(STR0002,,{ || HHOpenTime()}) // //"Criando tabela de controle de tempo."
PALMTIME->(dbCloseArea())

// Verifica Status do PalmJob()
MsgRun(STR0003,,{ || cJobStatus := CheckPalmJob()}) // //"Verificando status do JOB."

//Reinicia array de controle de geracao de tabelas genericas
HHRstMobExp()

//***************************************Executa Funçoes para carregamento inicial de Arrays
     
MontaSYS() 
MontaTBL()
MontaSrv()  
MontaUsr()  
MontaGrp() 

MntArPar()
aAlias:=WizSFASERV2() 


DEFINE WIZARD oWizard TITLE "Wizard SFA - CRM" ;
       HEADER  STR0269;
       MESSAGE "" ;
       TEXT STR0270 ;
       NEXT {|| EnableBtnS(aBtnS,.T.), .T.} ;
	   FINISH {|| .T. } ;
       PANEL ;      	
     
     	CREATE PANEL oWizard ;
     	HEADER STR0271;  //"Configuração Inicial dos Serviços"
   		MESSAGE  STR0042+CRLF+STR0043	; 
   		BACK {|| EnableBtnS(aBtnS,.F.),.T.} ;
   		NEXT {|| EnableBtnS(aBtnS,.F.),aBtn[16]:lVisibleControl := .T.,.T.} ;
   		PANEL
   		oPanel := oWizard:GetPanel(2) 
   		@ 000, 000 LISTBOX oLB_Serv VAR "" FIELDS HEADER "",STR0046 SIZE 140,137 OF oWizard:GetPanel(2) PIXEL; //"Serviços"
  		ON DBLCLICK (Iif(aIniServ[oLB_Serv:nAt,2],aIniServ[oLB_Serv:nAt,1] := !aIniServ[oLB_Serv:nAt,1],Help(" ",1,"HHWIZSFA01")),oLB_Serv:Refresh())
  		oLB_Serv:SetArray(aIniServ)
   		oLB_Serv:bLine:= { || { Iif( aIniServ[oLB_Serv:nAt,1],Iif( aIniServ[oLB_Serv:nAt,2], hOk , hObrig ), hNo ),aIniServ[oLB_Serv:nAt,4]}} 
   		@ 185,024  BUTTON aBtnS[01] PROMPT STR0272	SIZE 45,13 PIXEL ACTION(MarcaTodos(@aIniServ),oLB_Serv:Refresh()) //"Marca Todos"
  		@ 185,074  BUTTON aBtnS[02] PROMPT STR0273	SIZE 45,13  PIXEL ACTION(Inv_Selecao(@aIniServ),oLB_Serv:Refresh()) //"Inverter Seleção"
  	    EnableBtnS(aBtnS,.F.)
  	    @ 000, 147 GROUP oLegenda TO 60, 285 PROMPT STR0049 OF oWizard:GetPanel(2) PIXEL //"Legenda"
        @ 010, 160 BITMAP oBmp RESNAME "DISABLE" OF oWizard:GetPanel(2) SIZE 010, 010 NOBORDER WHEN .F. PIXEL 
	    @ 010, 175 SAY STR0274	OF oWizard:GetPanel(2) PIXEL //"Serviços Obrigatórios"
	    @ 025, 160 BITMAP oBmp RESNAME "LBTIK"   OF oWizard:GetPanel(2) SIZE 010, 010 NOBORDER WHEN .F. PIXEL 
		@ 025, 175 SAY STR0275 OF oWizard:GetPanel(2) PIXEL //"Serviços Opcionais selecionados"
   	 	@ 040, 160 BITMAP oBmp RESNAME "LBNO"   OF oWizard:GetPanel(2) SIZE 010, 010 NOBORDER WHEN .F. PIXEL 
		@ 040, 175 SAY STR0275 OF oWizard:GetPanel(2) PIXEL //"Serviços Opcionais não selecionados"
		@ 070, 147 GROUP oGrpDefSrv TO 130, 285 PROMPT STR0277 OF oWizard:GetPanel(2) PIXEL //"Definicão de Serviço"
		@ 076, 151 SAY STR0278	OF oWizard:GetPanel(2) PIXEL //"Serviço - Processo de atualização (importação ou "  
		@ 083, 151 SAY STR0279 	OF oWizard:GetPanel(2) PIXEL //"exportação) das informações das Tabelas do SFA e"
   		@ 090, 151 SAY STR0280	OF oWizard:GetPanel(2) PIXEL //"suas respectivas tabelas equivalentes no Protheus."
		@ 097, 151 SAY STR0281	OF oWizard:GetPanel(2) PIXEL //	'Ex.: O serviço "Pedido de Venda" atualiza as'
		@ 104, 151 SAY STR0282	OF oWizard:GetPanel(2) PIXEL // "tabelas de cabeçalhos de Pedidos de Venda e"
		@ 111, 151 SAY STR0283 	OF oWizard:GetPanel(2) PIXEL //"Itens de Pedidos de Venda com as informações"
		@ 118, 151 SAY STR0284 	OF oWizard:GetPanel(2) PIXEL //"da suas tabelas equivalentes no Protheus."   
		
		// Parametros
   		CREATE PANEL oWizard ;
          HEADER STR0285 ;//"Configuração Inicial dos Parâmetros
          MESSAGE STR0286 ;//"Configure os parâmetros do Sistema que são utilizados pelo SFA."
          BACK {||  EnableBtnS(aBtnS,.T.), aBtn[16]:lVisibleControl := .F., .T. } ;
          NEXT {||  aBtn[16]:lVisibleControl := .F.,GrvDadosSFA(), .T. } ;
          FINISH {|| .T. } ;
          PANEL
   		oPanel := oWizard:GetPanel(3)    
    

   	 	@ 005,150 SAY STR0059  PIXEL OF oPanel//"Parâmetro"
  	  	@ 012,150 GET aGetParam[1] VAR aParamInfo[1] PIXEL SIZE 40,10  OF oPanel WHEN .F.  
 		//   aGetParam[001]:lVisibleControl := .F.
    	@ 030,150 SAY STR0060 	OF oPanel PIXEL //"Tipo"
    	@ 037,150 GET aGetParam[2] VAR aParamInfo[2] PIXEL SIZE 10,10 OF oPanel WHEN .F.
   		//   aGetParam[002]:lVisibleControl := .F.	    
    	@ 055,150 SAY STR0061 PIXEL OF oPanel//"Conteúdo"
    	@ 062,150 GET aGetParam[3] VAR aParamInfo[3] PIXEL SIZE 130,10 OF oPanel When .F.
 		//   aGetParam[003]:lVisibleControl := .F.
    	@ 080,150 SAY STR0131 	OF oPanel PIXEL //"Descrição"
    	@ 087,150 GET aGetParam[4] VAR aParamInfo[4] PIXEL SIZE 130,028 MULTILINE TEXT When .F. OF oPanel
 		//   aGetParam[004]:lVisibleControl := .F.

		@ 000,000 LISTBOX oLB_Param FIELDS HEADER STR0287 PIXEL SIZE 140,137 OF oPanel; //"Parâmetros"
		ON DBLCLICK ()
		oLB_Param:SetArray(aParam)
		oLB_Param:bChange := {|| View_SX6(aParam[oLB_Param:nAT][1],@aGetParam,@aParamInfo),aBtn[17]:lVisibleControl := .F.,aBtn[18]:lVisibleControl := .F.,aGetParam[3]:bWhen:={||.F.},aGetParam[3]:SetFocus(),oLB_Param:Refresh()}
    	oLB_Param:bLine   := {|| {aParam[oLB_Param:nAT][1]}}
    	@ 185,074  BUTTON aBtn[16] PROMPT STR0288 SIZE 45,13 PIXEL ACTION( aGetParam[3]:bWhen:={||.T.},aBtn[17]:lVisibleControl := .T.,aBtn[18]:lVisibleControl:=.T.) //"Editar"
    	aBtn[16]:lVisibleControl := .F.
    	@ 120,170  BUTTON aBtn[17] PROMPT STR0289 SIZE 45,13  PIXEL ACTION(Altera_SX6(aParam[oLB_Param:nAT][1],aParamInfo[3]),aBtn[17]:lVisibleControl := .F.,aBtn[18]:lVisibleControl := .F.,aGetParam[3]:bWhen:={||.F.},aGetParam[3]:SetFocus()) OF oPanel//"Confirmar"
    	aBtn[17]:lVisibleControl := .F.
    	@ 120,220  BUTTON aBtn[18] PROMPT STR0028 SIZE 45,13  PIXEL ACTION(View_SX6(aParam[oLB_Param:nAT][1],@aGetParam,@aParamInfo),aBtn[17]:lVisibleControl := .F.,aBtn[18]:lVisibleControl := .F.,aGetParam[3]:bWhen:={||.F.},aGetParam[3]:SetFocus()) OF oPanel//"Cancelar"
    	aBtn[18]:lVisibleControl := .F.  
   
   // Sistemas
   CREATE PANEL oWizard ;
          HEADER STR0005 ; //Sistemas
          MESSAGE STR0290 ;   //"O cadastro de sistemas é utilizado para  identificar os sistemas que podem ser utilizados em integração com o Protheus."
          BACK {|| aBtn[16]:lVisibleControl := .T., .T. } ;
          NEXT {|| .T. } ;
          FINISH {|| .F. } ;
          PANEL
   oPanel := oWizard:GetPanel(4) 

   	@01,05 SAY STR0017 PIXEL OF oPanel// //"Sistemas:"
	@10,05 LISTBOX oSys VAR nSys ITEMS aSys[2] PIXEL SIZE 220,125 OF oPanel
	oSys:bChange := {|| oSys:Refresh()}

	@10,240 BUTTON aBtn[1] PROMPT STR0018 SIZE 35,11 PIXEL OF oPanel ; // //"&Incluir"
	ACTION (PCadSys(3,),PUpdUObj(oSys,aSys,2),nSys := 1)

	@23,240 BUTTON aBtn[2] PROMPT STR0019 SIZE 35,11 PIXEL WHEN Len(aSys[1])>0 OF oPanel ; // //"&Alterar"
	ACTION (PCadSys(4, nSys),PUpdUObj(oSys,aSys,2),nSys := 1)

	@36,240 BUTTON aBtn[3] PROMPT STR0020 SIZE 35,11 PIXEL WHEN Len(aSys[1])>0 OF oPanel ; // //"&Excluir"
	ACTION (PCadSys(5,nSys),PUpdUObj(oSys,aSys,2),nSys := 1)

   // Tabelas
   CREATE PANEL oWizard ;
          HEADER STR0059 ;  //Tabelas
          MESSAGE STR0291 ; //"O  cadastro  de  tabelas  guarda  todas  as  tabelas  utilizadas  no  mobile, contendo informações sobre seu funcionamento."
          BACK {|| .T. } ;
          NEXT {|| .T. } ;
          FINISH {|| .F. } ;
          PANEL    
   oPanel := oWizard:GetPanel(5)
   	@01,05 SAY STR0034 PIXEL OF oPanel// //"Tabelas:"
  	@10,05 LISTBOX oTbl VAR nTbl ITEMS aTbl[2] PIXEL SIZE 220,125 OF oPanel
   	oTbl:bChange := {|| oTbl:Refresh()}

  	@10,240 BUTTON aBtn[4] PROMPT STR0018 SIZE 35,11 PIXEL OF oPanel; // //"&Incluir"
  	ACTION (PCadTbl2(3,),PUpdUObj(oTbl,aTbl,2),nTbl := 1)

  	@23,240 BUTTON aBtn[5] PROMPT STR0019 SIZE 35,11 PIXEL WHEN Len(aTbl[1])>0 OF oPanel; // //"&Alterar"
  	ACTION (PCadTbl2(4, nTbl),PUpdUObj(oTbl,aTbl,2),nTbl := 1)

 	@36,240 BUTTON aBtn[6] PROMPT STR0020 SIZE 35,11 PIXEL WHEN Len(aTbl[1])>0 OF oPanel; // //"&Excluir"
  	ACTION (PCadTbl2(5,nTbl),PUpdUObj(oTbl,aTbl,2),nTbl := 1)
    

   
   // Serviços
   CREATE PANEL oWizard ;
          HEADER STR0007 ;//Serviços
          MESSAGE STR0292; //Os serviços são as  funções  responsáveis pelo espelhamento da  tabela,  tanto do padrão para o espelho como para o  inverso.
          BACK {|| .T. } ;
          NEXT {|| .T. } ;
          FINISH {|| .F. } ;
          PANEL
   oPanel := oWizard:GetPanel(6)
   	@01,05 SAY STR0053 PIXEL OF oPanel// //"Servicos:"
	@10,05 LISTBOX oSrv VAR nSrv ITEMS aSrv[2] PIXEL SIZE 220,125 OF oPanel
	oSrv:bChange := {|| oSrv:Refresh()}

	@10,240 BUTTON aBtn[7] PROMPT STR0018 SIZE 35,11 PIXEL OF oPanel; // //"&Incluir"
	ACTION (PCadSrv2(3,),PUpdUObj(oSrv,aSrv,2),nSrv := 1)

	@23,240 BUTTON aBtn[8] PROMPT STR0019 SIZE 35,11 PIXEL WHEN Len(aSrv[1])>0 OF oPanel; // //"&Alterar"
	ACTION (PCadSrv2(4, nSrv),PUpdUObj(oSrv,aSrv,2),nSrv := 1)

	@36,240 BUTTON aBtn[9] PROMPT STR0020 SIZE 35,11 PIXEL WHEN Len(aSrv[1])>0 OF oPanel; // //"&Excluir"
	ACTION (PCadSrv2(5,nSrv),PUpdUObj(oSrv,aSrv,2),nSrv := 1)
    
   // Usuarios
   CREATE PANEL oWizard ;
          HEADER STR0008 ;//Usuários
          MESSAGE STR0293 ; //O  cadastro  de  usuários  guarda  as  informações  de  cada  Hand-Held  cadastrado,  cuja chave principal é o numero de série do equipamento.
          BACK {|| .T. } ;
          NEXT {|| .T. } ;
          FINISH {|| .F. } ;
          PANEL
   oPanel := oWizard:GetPanel(7) 
   	@01,05 SAY STR0071 PIXEL OF oPanel// //"Usuarios:"
	@10,05 LISTBOX oHH VAR nHH ITEMS aHH[2] PIXEL SIZE 220,125 OF oPanel
	oHH:bChange := {|| oHH:Refresh()}

	@10,240 BUTTON aBtn[10] PROMPT STR0018 SIZE 35,11 PIXEL OF oPanel; // //"&Incluir"
	ACTION (PCadHH(3,),PUpdUObj(oHH,aHH,2),nHH := 1)

	@23,240 BUTTON aBtn[11] PROMPT STR0019 SIZE 35,11 PIXEL WHEN Len(aHH[1])>0 OF oPanel; // //"&Alterar"
	ACTION (PCadHH(4, nHH),PUpdUObj(oHH,aHH,2),nHH := 1)

	@36,240 BUTTON aBtn[12] PROMPT STR0020 SIZE 35,11 PIXEL WHEN Len(aHH[1])>0 OF oPanel; // //"&Excluir"
	ACTION (PCadHH(5,nHH),PUpdUObj(oHH,aHH,2),nHH := 1)
    
   // Grupo
   CREATE PANEL oWizard ;
          HEADER STR0245 ;//Grupos
          MESSAGE STR0294 ;//Neste  cadastro  é  possível  criar  grupos  de  vendedores  separados  e  diferentes  entre  si. Aqui  também é  feito o  relacionamento dos grupos com os serviços que serão utilizados.
          BACK {|| .T. } ;
          NEXT {|| .T. } ;
          FINISH {|| .T. } ;
          PANEL
   oPanel := oWizard:GetPanel(8)
    @01,05 SAY STR0085 PIXEL  OF oPanel// //"Grupos:"
	@10,05 LISTBOX oGrp VAR nGrp ITEMS aGrp[2] PIXEL SIZE 220,125 OF oPanel
	oGrp:bChange := {|| oGrp:Refresh()}

	@10,240 BUTTON aBtn[13] PROMPT STR0018 SIZE 35,11 PIXEL  OF oPanel; // //"&Incluir"
	ACTION (PCadGrp(3,),PUpdUObj(oGrp,aGrp,2))

	@23,240 BUTTON aBtn[14] PROMPT STR0019 SIZE 35,11 PIXEL WHEN Len(aGrp[1])>0  OF oPanel; // //"&Alterar"
	ACTION (PCadGrp(4, nGrp),PUpdUObj(oGrp,aGrp,2))

	@36,240 BUTTON aBtn[15] PROMPT STR0020 SIZE 35,11 PIXEL WHEN Len(aGrp[1])>0  OF oPanel; // //"&Excluir"
	ACTION (PCadGrp(5,nGrp),PUpdUObj(oGrp,aGrp,2))
    
      	
   	oDlg:=oWizard
   	
ACTIVATE WIZARD oWizard CENTERED

Return 


//**********METODOS ESTATICOS PARA MONTAGEM DE ARRAYS***********************************************/*
/*/
*************************************************
* PUpdUObj()									*
* atualiza objetos da tela principal			*
*************************************************
/*/
Static Function PUpdUObj(o1,aArray,nPos)
If ( o1 <> NIL )
	o1:SetItems(aArray[nPos])
	o1:nAt := aScan(aArray, aArray[nPos])
	o1:Refresh()
EndIf

Return .T.
  
/*/
*************************************************
* MOntaSYS()									*
* Monta Sistemas			*
*************************************************
/*/
Static Function MontaSYS()

POpenSys()

//carrega Sistemas na memoria
DbSelectArea("HHS")
DbSetOrder(1)
DbGoTop()
While !Eof()
	//Aadd(aSys, {HHS->HHS_COD, HHS->HHS_DESCR})
	Aadd(aSys[1],HHS->HHS_COD)
	Aadd(aSys[2],HHS->HHS_DESCR)
	DbSkip()
End

Return

/*/
*************************************************
* MontaTBL()									*
* Monta Tabelas 			*
*************************************************
/*/
Static Function MontaTBL()
POpenTbl()

//carrega Tabelas na memoria
DbSelectArea("HHT")
DbSetOrder(1)
DbGoTop()
While !Eof()
	Aadd(aTbl[1],HHT->HHT_COD)
	Aadd(aTbl[2],HHT->HHT_DESCR)
	DbSkip()
End           

Return(nil) 

/*
Funcoes para o Cadastro de Servicos
***********************************
* MontaSrv()						  *
* tela p/ cadastro de Servicos	  *
***********************************
*/
Static Function MontaSrv()

//Cria e Abre Servicos
POpenSrv()
POpenTbl()
//carrega Sistemas na memoria
DbSelectArea("HHR")
DbSetOrder(1)
DbGoTop()
While !Eof()
	Aadd(aSrv[1],HHR->HHR_COD)
	Aadd(aSrv[2],HHR->HHR_DESCR)
	DbSkip()
End       

Return(Nil)


/*
Funcoes para o Cadastro de usuarios
***********************************
* MontaUsr()						  *
* tela p/ cadastro de handhelds	  *
***********************************
*/
Static Function MontaUsr()

POpenHH()
POpenGrp()
POpenTbl()
//Carrega Usuarios na memoria
DbSelectArea("HHU")
DbSetOrder(1)
DbGoTop()
While !Eof()
	Aadd(aHH[1],HHU->HHU_SERIE)
	Aadd(aHH[2],HHU->HHU_NOMUSR)
	DbSkip()
End

Return(Nil)

/*
Funcoes para o Cadastro de Grupos
***********************************
* MontaGrp()						  *
* tela p/ cadastro de Grupos	  *
***********************************
*/
Static Function MontaGrp()

POpenGrp()
POpenHH()
POpenSrv()
POpenSys()
POpenTbl()

//carrega Sistemas na memoria
DbSelectArea("HHG")
DbSetOrder(1)
DbGoTop()
While !Eof()
	Aadd(aGrp[1],HHG->HHG_COD)
	Aadd(aGrp[2],HHG->HHG_DESCR)
	DbSkip()
End

Return(Nil)

Static Function MntArPar()  

//Preenchimento do array com os parâmetros do SFA 
MsgRun("MntArPar",,{ || SFAllPar(0,@aParam)}) //"Carregando parametros do sistema"

Return(Nil) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³View_SX6  ºAutor  ³Rodrigo A. Godinho  º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza conteudo dos TextBOx's do painel de configuracao   º±±
±±º          ³de parametros do Wizard do SFA.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Wizard do SFA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function View_SX6(cParam,aGet,aInfo)
Local aAliasSX6	:=	SX6->(GetArea())
Local ni		:=	0	
dbSelectArea("SX6")
dbSetOrder(1)
If SX6->(dbSeek(xFilial("SX6")+cParam))
	aInfo[001] := SX6->X6_VAR
	aInfo[002] := SX6->X6_TIPO
	aInfo[003] := SX6->X6_CONTEUD
	aInfo[004] := Iif(!Empty(SX6->X6_DESCRIC),SX6->X6_DESCRIC,"")
	aInfo[004] += Iif(!Empty(SX6->X6_DESC1),SX6->X6_DESC1,"")
	aInfo[004] += Iif(!Empty(SX6->X6_DESC2),SX6->X6_DESC2,"")
Else
	aInfo[001] := ""
	aInfo[002] := ""
	aInfo[003] := ""
	aInfo[004] := ""
EndIf
For ni := 1 to Len(aGet)
 //	aGet[ni]:lVisibleControl := .T.
	aGet[ni]:Refresh()
next
SX6->(RestArea(aAliasSX6))
Return 
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Altera_SX6ºAutor  ³Rodrigo A. Godinho  º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera o conteudo do paramentro de acordo com o valor       º±±
±±º          ³digitado no painel de configuracoes de parametros           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Wizard do SFA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Altera_SX6(cParam,cConteudo)
Local aAliasSX6	:=	SX6->(GetArea())
dbSelectArea("SX6")
dbSetOrder(1)
If SX6->(dbSeek(xFilial("SX6")+cParam))
	RecLock("SX6",.F.)
	SX6->X6_CONTEUD := cConteudo
	dbCommit()
	MsUnLock()		
EndIf
SX6->(RestArea(aAliasSX6))
Return  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HHWIZSFA  ºAutor  ³Rodrigo A. Godinho  º Data ³  01/23/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Wizard de configuracao inicial do SFA.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SFA                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WizSFASERV2()  

Local __PSALIAS		:=	""
Local __PTBLALIAS	:=	""
Local nRec			:=	0
Local ni			:=	1
Local aParam		:=	{}
//Local aGetParam		:=	Array(4)
//Local aParamInfo	:=	Array(4)   


//Local oGrpDefSrv	:=	{}
Local PALMDIR 		:=	HHGetDir()
Local PTALIAS		:=	""

//Cria diretorio do palm
MakeDir(PALMDIR)
MakeDir(PALMDIR+ "\Logs\")

//Cria a Tabela HHTIME
PTALIAS   := HHOpenTime()
// Reabre a Tabela HHTIME
(PTALIAS)->(dbCloseArea())
HHOpenTime()

//Cria/Abre as tabelas de servicos e tabelas
__PSALIAS	:=	POpenSrv()
__PTBLALIAS	:=	POpenTbl()

//Ajusta arquivo de Help de acordo com os helps criados para o fonte
AjustaHelp()
//Cria os parametros necessarios ao SFA caso os mesmos nao estejam criado 
FISAtuSX6()
//Abre/Cria o arquivo de relacionamento GRUPO/SERVICO
POpenGrp()
aGRPSRV := HGS->(GetArea())
// Cria e Abre arquivos HHS
POpenSys()



// Grava Sistemas Iniciais
dbSelectArea("HHS")
dbSetOrder(1)
nRec :=HHS->(RecCount())
If nRec = 0
	aAdd(aIniSys, {"000001", "Sales Force Automation - SFA", "SA3"})
EndIf

// Grava Servicoes Iniciais
// Status de sel. para geracao# Permite alteracao do status de sel.#  HHR_COD (Codigo) # HHR_DESCR (Descricao) # HHR_FUNCAO (Funcao) # HHR_ALIAS (ALIAS) # HHR_ARQ (Arquivos) # HHR_TIPO (Tipo) # HHR_EXEC (Execucao)
aAdd(aIniServ, {.T.,.F.,"000000",STR0001, "HHEXPSM0", "SM0", "HM0", "2", "1"}) //"Empresa"
	aAdd(aTblSrv , {"000000","000000"})

aAdd(aIniServ, {.T.,.F.,"000001",STR0002, "HHEXPSA3", "SA3", "HA3", "2", "1"}) //"Vendedor"
	aAdd(aTblSrv , {"000001","000001"})	
	aAdd(aTblSrv , {"000001","000002"})
	
aAdd(aIniServ, {.F.,.T.,"000002",STR0003, "U_HHEXPAD7", "AD7,SA1", "HRT,HD7", "2", "1"}) //"Rotas"
	aAdd(aTblSrv , {"000002","000003"})
	aAdd(aTblSrv , {"000002","000004"})

aAdd(aIniServ, {.T.,.F.,"000003",STR0004, "HHEXPSA1", "SA1", "HA1", "2", "1"}) //"Clientes"
	aAdd(aTblSrv , {"000003","000005"})
	aAdd(aTblSrv , {"000003","000006"})
	aAdd(aTblSrv , {"000003","000007"})
	aAdd(aTblSrv , {"000003","000008"})
	aAdd(aTblSrv , {"000003","000009"})
	aAdd(aTblSrv , {"000003","000010"})	

aAdd(aIniServ, {.T.,.F.,"000004",STR0005, "HHEXPSB1", "SB1", "HB1", "2", "1"}) //"Produtos"
	aAdd(aTblSrv , {"000004","000011"})
	aAdd(aTblSrv , {"000004","000012"})
	aAdd(aTblSrv , {"000004","000013"})
	aAdd(aTblSrv , {"000004","000014"})
	aAdd(aTblSrv , {"000004","000015"})

aAdd(aIniServ, {.F.,.T.,"000005",STR0006, "HHEXPSA4", "SA4", "HA4", "2", "1"}) //"Transportadoras"
	aAdd(aTblSrv , {"000005","000016"})

aAdd(aIniServ, {.T.,.F.,"000006",STR0007, "HHEXPSE4", "SE4", "HE4", "2", "1"}) //"Condições de Pagamento"
	aAdd(aTblSrv , {"000006","000017"})
	aAdd(aTblSrv , {"000006","000018"})
	aAdd(aTblSrv , {"000006","000019"})

aAdd(aIniServ, {.T.,.F.,"000007",STR0008, "HHEXPSC5", "SC5,SC6", "HC5,HC6", "2", "1"}) //"Pedidos de Venda"
	aAdd(aTblSrv , {"000007","000020"})
	aAdd(aTblSrv , {"000007","000021"})
	aAdd(aTblSrv , {"000007","000022"})
	
aAdd(aIniServ, {.T.,.F.,"000008",STR0010, "U_HHEXPHCF", "", "HCF,HX5", "2", "1",}) //"Configurações"
	aAdd(aTblSrv , {"000008","000030"})
	aAdd(aTblSrv , {"000008","000031"})

aAdd(aIniServ, {.F.,.T.,"000009",STR0011, "U_HHEXPHMV", GetMv("MV_TBLMSG",,""), "HMV", "2", "1"}) //"Mensagens"
	aAdd(aTblSrv , {"000009","000032"})

aAdd(aIniServ, {.T.,.F.,"000010",STR0012, "HHIMPHA1", "SA1,SU5,AC8","", "1", "1"}) //"Importação de Clientes"
	aAdd(aTblSrv , {"000010","000005"})

aAdd(aIniServ, {.T.,.F.,"000011",STR0013, "HHIMPHC5", "SA1,SC5,SC6,SC9,SB1,SF2,AD5" ,"", "1", "1"}) //"Importação de Pedidos de Venda"
	aAdd(aTblSrv , {"000011","000020"})
	aAdd(aTblSrv , {"000011","000021"})

aAdd(aIniServ, {.T.,.F.,"000012",STR0014, "U_HHIMPHU5", "SA1,SU5,AC8" , "", "1", "1"}) //"Importação de Contatos"
	aAdd(aTblSrv , {"000012","000006"})

aAdd(aIniServ, {.F.,.T.,"000013",STR0015, "U_HHIMPHMV", GetMv("MV_TBLMSG",,""),"", "1", "1"}) //"Importação de Mensagens"
	aAdd(aTblSrv , {"000013","000032"})	

aAdd(aIniServ, {.T.,.F.,"000014",STR0016, "HHEXPSF4", "SF4" , "HF4", "2", "1"}) //"TES"
	aAdd(aTblSrv , {"000014","000018"}) 

aAdd(aIniServ, {.T.,.F.,"000015",STR0017, "HHEXPSBM", "SBM" , "HBM", "2", "1"}) //"Grupo de Produtos"
	aAdd(aTblSrv , {"000015","000011"}) 

aAdd(aIniServ, {.T.,.F.,"000016","Estoque de Produtos", "HHEXPSB2", "SB1,SB2" , "HB1,HB2", "2", "1"}) //"Estoque de Produtos"
	aAdd(aTblSrv , {"000016","000012"}) 
	aAdd(aTblSrv , {"000016","000015"})
	
aAdd(aIniServ, {.T.,.F.,"000017",STR0132, "HHEXPDA0", "DA0,DA1" , "HTC,HPR", "2", "1"}) //"Tabela de preços"
	aAdd(aTblSrv , {"000017","000013"}) 
	aAdd(aTblSrv , {"000017","000014"})
	
aAdd(aIniServ, {.T.,.F.,"000018","Duplicatas", "HHEXPSE1", "SE1" , "HE1", "2", "1"}) //"Duplicatas"
	aAdd(aTblSrv , {"000018","000007"})
	
aAdd(aIniServ, {.T.,.F.,"000019","Tipos de Pagamento", "HHEXPSX5", "SX5" , "HTP", "2", "1"}) //"Tipos de Pagamento"
	aAdd(aTblSrv , {"000019","000019"}) 
		 		
aAdd(aIniServ, {.T.,.F.,"000020","Regras de Descontos", "HHEXPACO", "ACO,ACP" , "HCO,HCP", "2", "1"}) //"Regras de Descontos"
	aAdd(aTblSrv , {"000020","000024"})
	aAdd(aTblSrv , {"000020","000025"})	
	
aAdd(aIniServ, {.T.,.F.,"000021","Regras de Bonifocacoes", "HHEXPACQ", "ACQ,ACR" , "HCQ,HCR", "2", "1"}) //"Regras de Bonifocacoes"
	aAdd(aTblSrv , {"000021","000026"})
	aAdd(aTblSrv , {"000021","000027"}) 
	
aAdd(aIniServ, {.T.,.F.,"000022","Regras de Negocios", "HHEXPACS", "ACS,ACT" , "HCS,HCT", "2", "1"}) //"Regras de Negocios"
	aAdd(aTblSrv , {"000022","000028"}) 
	aAdd(aTblSrv , {"000022","000029"})	
	
aAdd(aIniServ, {.F.,.T.,"000023","Forn x Prod", "HHEXPSA5", "SA5" , "HA5", "2", "1"}) //"Forn x Prod"
	aAdd(aTblSrv , {"000023","000036"}) 
	
aAdd(aIniServ, {.F.,.T.,"000024","Categorias", "HHEXPACU", "ACU,ACV" , "HCU,HCV", "2", "1"}) //"Categorias"
	aAdd(aTblSrv , {"000024","000037"}) 
	aAdd(aTblSrv , {"000024","000038"})	
				 	

For ni := 1 to Len(aIniServ)
	If aIniServ[ni, 2]
		aIniServ[ni, 1] := (__PSALIAS)->(dbSeek(aIniServ[ni, 3]))
	EndIf
Next

dbSelectArea(__PTBLALIAS)
dbSetOrder(1)
nRecTbl := (__PTBLALIAS)->(RecCount())
If nRecTbl = 0
	Iif(AliasIndic("HM0"),aAdd(aIniTbl, {"000000",STR0001, "HM0", "2", "F", "", 0, "T"}),) //"Empresa"
	Iif(AliasIndic("HA3"),aAdd(aIniTbl, {"000001",STR0002, "HA3", "2", "F", "A3_COD", 0, "F"}),) //"Vendedor"
	Iif(AliasIndic("HMT"),aAdd(aIniTbl, {"000002",STR0018, "HMT", "2",  "F", "CT_VEND", 0, "F"}),) //"Metas"
	Iif(AliasIndic("HRT"),aAdd(aIniTbl, {"000003",STR0003, "HRT", "2",  "F", "AD7_VEND", 0, "F"}),) //"Rotas"
	Iif(AliasIndic("HD7"),aAdd(aIniTbl, {"000004",STR0019, "HD7", "2",  "F", "AD7_VEND", 0, "F"}),) //"Roteiro"
	Iif(AliasIndic("HA1"),aAdd(aIniTbl, {"000005",STR0004, "HA1", "2", "T", "A1_VEND", 0, "F"}),) //"Clientes"
	Iif(AliasIndic("HU5"),aAdd(aIniTbl, {"000006",STR0020, "HU5", "2",  "T", "A1_VEND", 0, "F"}),) //"Contatos"
	Iif(AliasIndic("HE1"),aAdd(aIniTbl, {"000007",STR0021, "HE1", "2",  "F", "E1_VEND1", 0, "F"}),) //"Titulos"
	Iif(AliasIndic("HCN"),aAdd(aIniTbl, {"000008",STR0022, "HCN", "2",  "F","A1_VEND", 0, "F"}),) //"Consumo"
	Iif(AliasIndic("HIN"),aAdd(aIniTbl, {"000009",STR0023, "HIN", "2",  "F", "", 0, "F"}),) //"Inventario"
	Iif(AliasIndic("HAT"),aAdd(aIniTbl, {"000010",STR0024, "HAT", "2",  "F", "", 0, "F"}),) //"Atendimento"
	Iif(AliasIndic("HBM"),aAdd(aIniTbl, {"000011",STR0025, "HBM", "1",  "F", "", 0, "F"}),) //"Grupos"
	Iif(AliasIndic("HB1"),aAdd(aIniTbl, {"000012",STR0005, "HB1", "1",  "F", "", 0, "F"}),) //"Produtos"
	Iif(AliasIndic("HTC"),aAdd(aIniTbl, {"000013",STR0026, "HTC", "1",  "F", "", 0, "F"}),) //"Cab. Tabela de Preco"
	Iif(AliasIndic("HPR"),aAdd(aIniTbl, {"000014",STR0027, "HPR", "1",  "F", "", 0, "F"}),) //"It. Tabela de Preco"
	Iif(AliasIndic("HB2"),aAdd(aIniTbl, {"000015",STR0028, "HB2", "1",  "F", "", 0, "F"}),) //"Estoque de Produtos"
	Iif(AliasIndic("HA4"),aAdd(aIniTbl, {"000016",STR0006, "HA4", "1",  "F", "", 0, "F"}),) //"Transportadoras"
	Iif(AliasIndic("HE4"),aAdd(aIniTbl, {"000017",STR0029, "HE4","1",  "F", "", 0, "F"}),) //"Condicoes de Pagamento"
	Iif(AliasIndic("HF4"),aAdd(aIniTbl, {"000018","TES", "HF4","1",  "F", "", 0, "F"}),)
	Iif(AliasIndic("HTP"),aAdd(aIniTbl, {"000019",STR0030, "HTP","1",  "F", "", 0, "F"}),) //"Tabelas Genericas"
	Iif(AliasIndic("HC5"),aAdd(aIniTbl, {"000020",STR0031, "HC5", "2",  "T", "C5_VEND1", 0, "F"}),) //"Cab. Pedidos de Venda"
	Iif(AliasIndic("HC6"),aAdd(aIniTbl, {"000021",STR0032, "HC6", "2",  "T", "C5_VEND1", 0, "F"}),) //"It. Pedidos de Venda"
	Iif(AliasIndic("HD5"),aAdd(aIniTbl, {"000022",STR0033, "HD5", "2",  "T", "", 0, "F"}),) //"Apontamentos"
	Iif(AliasIndic("IND"),aAdd(aIniTbl, {"000023","Ind", "IND", "2",  "F", "", 0, "F"}),)
	Iif(AliasIndic("HCO"),aAdd(aIniTbl, {"000024",STR0034, "HCO", "2",  "F", "", 0, "F"}),) //"Cab. Regra de Descontos"
	Iif(AliasIndic("HCP"),aAdd(aIniTbl, {"000025",STR0035, "HCP", "2",  "F", "", 0, "F"}),) //"It. Regra de Descontos"
	Iif(AliasIndic("HCQ"),aAdd(aIniTbl, {"000026",STR0036, "HCQ", "2",  "F", "", 0, "F"}),) //"Cab. Regra de Bonificacao"
	Iif(AliasIndic("HCR"),aAdd(aIniTbl, {"000027",STR0037, "HCR", "2",  "F", "", 0, "F"}),) //"It. Regra de Bonificacao"
	Iif(AliasIndic("HCS"),aAdd(aIniTbl, {"000028",STR0038, "HCS", "2",  "F", "", 0, "F"}),) //"Cab. Regra de Negocios"
	Iif(AliasIndic("HCT"),aAdd(aIniTbl, {"000029",STR0039, "HCT", "2",  "F", "", 0, "F"}),) //"It. Regra de Negocio"
	Iif(AliasIndic("HCF"),aAdd(aIniTbl, {"000030",STR0010, "HCF", "1",  "F", "", 0, "F"}),) //"Configurações"
	Iif(AliasIndic("HX5"),aAdd(aIniTbl, {"000031",STR0040, "HX5", "1",  "F", "", 0, "F"}),) //"Tabelas"
	Iif(AliasIndic("HMV"),aAdd(aIniTbl, {"000032",STR0011, "HMV", "2",  "F", "", 0, "F"}),) //"Mensagens"
	aAdd(aIniTbl, {"000033","ADV_TBL", "ADVTBL", "1",  "F", "", 0, "T"})
	aAdd(aIniTbl, {"000034","ADV_IND", "ADVIND", "1",  "F", "", 0, "T"})
	aAdd(aIniTbl, {"000035","ADV_COLS", "ADVCOL", "1",  "F", "", 0, "T"})
	Iif(AliasIndic("HA5"),aAdd(aIniTbl, {"000036","Forn x Prod", "HA5", "1",  "F", "", 0, "F"}),) //"Forn x Prod"
	Iif(AliasIndic("HCU"),aAdd(aIniTbl, {"000037","Categorias", "HCU", "1",  "F", "", 0, "F"}),) //"Categorias"
	Iif(AliasIndic("HCV"),aAdd(aIniTbl, {"000038","Categ x Prod", "HCV", "2",  "F", "", 0, "F"}),) //"Categ x Prod"	
EndIf
//Preenchimento do array com os parâmetros do SFA
aAdd(aParam,"MV_PLMPRC ")
aAdd(aParam,"MV_HHCONS ")
aAdd(aParam,"MV_PLVEST ")
aAdd(aParam,"MV_PLLCEST")
aAdd(aParam,"MV_PLPRECO")
aAdd(aParam,"MV_QTPEDPM")
aAdd(aParam,"MV_PLMDEC ")
aAdd(aParam,"MV_BONUSTS")
aAdd(aParam,"MV_PRODUPL")
aAdd(aParam,"MV_SFAVIEW")
aAdd(aParam,"MV_SFAMTES")
aAdd(aParam,"MV_SFAPLC ")
aAdd(aParam,"MV_SFABLOQ")
aAdd(aParam,"MV_SFAASS ")
aAdd(aParam,"MV_SFATPRO")
aAdd(aParam,"MV_SFATPED")
aAdd(aParam,"MV_DTSYNC ")
aAdd(aParam,"MV_DTSYNC ")
aAdd(aParam,"MV_SFAIND ")
aAdd(aParam,"MV_BLOQPRC")
aAdd(aParam,"MV_SFCONDI")
aAdd(aParam,"MV_SFAFPG ")
aAdd(aParam,"MV_SFAFRE ")
aAdd(aParam,"MV_SFCADCL")
aAdd(aParam,"MV_SFPROPR")
aAdd(aParam,"MV_PRINTER")
aAdd(aParam,"MV_TBLMSG ")
aAdd(aParam,"MV_SFADEB ")
aAdd(aParam,"MV_RISCOB ")
aAdd(aParam,"MV_RISCOC ")
aAdd(aParam,"MV_RISCOD ")
aAdd(aParam,"MV_SFPAGIN")
aAdd(aParam,"MV_SFTPTIT")
aAdd(aParam,"MV_SFAPESO")
aAdd(aParam,"MV_PLMPRC ")
aAdd(aParam,"MV_PLMCNS ")
aAdd(aParam,"MV_PLVLEST ")
aAdd(aParam,"MV_SFNREDU")



Return {__PSALIAS, __PTBLALIAS}                               
                              
 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³AjustaHelpºAutor  ³Rodrigo A. Godinho  º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta arquivo de help de acordo com novos helps do Wizard  º±±
±±º          ³de configuracao do SFA.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Wizard do SFA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()
Local aHelpPor	:=	{} 
Local aHelpEng	:=	{}
Local aHelpEsp	:=	{}
Local aSoluPor	:=	{} 
Local aSoluEng	:=	{}
Local aSoluEsp	:=	{}

//Problemas
aHelpPor := {STR0062,STR0063} //"Este é um serviço obrigatório e não pode "###"ser excluido."
aHelpEng := {STR0062,STR0063} //"Este é um serviço obrigatório e não pode "###"ser excluido."
aHelpEsp := {STR0062,STR0063} //"Este é um serviço obrigatório e não pode "###"ser excluido."

//Soluções
aSoluPor := {STR0064,STR0065,STR0066} //"Só é possível excluir os serviços "###"opcionais.  Tente desmarcar  um "###"serviço que seja opcional."
aSoluEng := {STR0064,STR0065,STR0066} //"Só é possível excluir os serviços "###"opcionais.  Tente desmarcar  um "###"serviço que seja opcional."
aSoluEsp := {STR0064,STR0065,STR0066} //"Só é possível excluir os serviços "###"opcionais.  Tente desmarcar  um "###"serviço que seja opcional."

PutHelp("PHHWIZSFA01",aHelpPor,aHelpEng,aHelpEsp,.F.)
PutHelp("SHHWIZSFA01",aSoluPor,aSoluEng,aSoluEsp,.T.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSX6 ³ Autor ³Rodrigo A Godinho      ³ Data ³22/01/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao dos parametros do SFA no SX6                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FISAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

aAdd(aSx6,{xFilial("SX6"),"MV_PLMPRC","N",STR0067,; //"Tipo de Consulta para o cliente(A1_CONPROD)"
			STR0067,STR0067,; //"Tipo de Consulta para o cliente(A1_CONPROD)"###"Tipo de Consulta para o cliente(A1_CONPROD)"
			"","","","","","","1","1","1","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_HHCONS","C",STR0068,; //"Calculo do consumo(T=Ativa;F=Desativa)"
			STR0068,STR0068,; //"Calculo do consumo(T=Ativa;F=Desativa)"###"Calculo do consumo(T=Ativa;F=Desativa)"
			"","","","","","","T","T","T","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_PLMTPPR","C",STR0069,; //"Tipo de Produto a ser Exportado"
			STR0069,STR0069,; //"Tipo de Produto a ser Exportado"###"Tipo de Produto a ser Exportado"
			"","","","","","","PA","PA","PA","S"})			
aAdd(aSx6,{xFilial("SX6"),"MV_PLVEST","C",STR0070,; //"Indica se grava o valor do estoque ou "
			STR0070,STR0070,; //"Indica se grava o valor do estoque ou "###"Indica se grava o valor do estoque ou "
			STR0071,STR0071,STR0071,"","","","T","T","T","S"})			 //"Posicao(T=Valor;P=Posicao)"###"Posicao(T=Valor;P=Posicao)"###"Posicao(T=Valor;P=Posicao)"
aAdd(aSx6,{xFilial("SX6"),"MV_PLLCEST","C",STR0072,; //"Indica saldo do local padrao ou todos os "
			STR0072,STR0072,; //"Indica saldo do local padrao ou todos os "###"Indica saldo do local padrao ou todos os "
			STR0073,STR0073,STR0073,"","","","T","T","T","S"})			 //"locais(T=Todos;P=Local Padrao)"###"locais(T=Todos;P=Local Padrao)"###"locais(T=Todos;P=Local Padrao)"
aAdd(aSx6,{xFilial("SX6"),"MV_PLPRECO","C",STR0074,; //"Indica se gera tabela de Precos(T=Sim;F=Nao)"
			STR0074,STR0074,; //"Indica se gera tabela de Precos(T=Sim;F=Nao)"###"Indica se gera tabela de Precos(T=Sim;F=Nao)"
			"","","","","","","F","F","F","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_QTPEDPM","N",STR0075,; //"Qtde de ultimos pedidos(Historico) que retornam "
			STR0075,STR0075,; //"Qtde de ultimos pedidos(Historico) que retornam "###"Qtde de ultimos pedidos(Historico) que retornam "
			STR0076,STR0076,STR0076,"","","","1","1","1","S"})				  //"para o HandHeld"###"para o HandHeld"###"para o HandHeld"
aAdd(aSx6,{xFilial("SX6"),"MV_PLMDEC","C",STR0077,; //"No de Casas decimais a serem usadas no SFA"
			STR0077,STR0077,; //"No de Casas decimais a serem usadas no SFA"###"No de Casas decimais a serem usadas no SFA"
			"","","","","","","","","","S"})			
aAdd(aSx6,{xFilial("SX6"),"MV_BONUSTS","C",STR0078,; //"Indica TES do item de bonificacao(Mod.Faturamento)"
			STR0078,STR0078,; //"Indica TES do item de bonificacao(Mod.Faturamento)"###"Indica TES do item de bonificacao(Mod.Faturamento)"
			"","","","","","","502","502","502","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_PRODUPL","C",STR0079,; //"Indica a possibilidade de repeticao de um mesmo "
			STR0079,STR0079,; //"Indica a possibilidade de repeticao de um mesmo "###"Indica a possibilidade de repeticao de um mesmo "
			STR0080,STR0080,STR0080,"","","","F","F","F","S"}) //"produto em um pedido"###"produto em um pedido"###"produto em um pedido"
aAdd(aSx6,{xFilial("SX6"),"MV_SFAVIEW","C",STR0081,; //"Indica a tela a ser apresentada(Cliente ou "
			STR0081,STR0081,; //"Indica a tela a ser apresentada(Cliente ou "###"Indica a tela a ser apresentada(Cliente ou "
			STR0082,STR0082,STR0082,; //"Roteiro) na visita de negocios. Permissoes de"###"Roteiro) na visita de negocios. Permissoes de"###"Roteiro) na visita de negocios. Permissoes de"
			STR0083,STR0083,STR0083,; //"visualizacao da visita de neg.(0,1 ou 2) "###"visualizacao da visita de neg.(0,1 ou 2) "###"visualizacao da visita de neg.(0,1 ou 2) "
			"C","C","C","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFAMTES","C",STR0084,; //"Indica se o vendedor manipula o campo TES"
			STR0084,STR0084,; //"Indica se o vendedor manipula o campo TES"###"Indica se o vendedor manipula o campo TES"
			"","","","","","","N","N","N","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFAPLC","C",STR0085,; //"Define um pre-limite de credito p/ os clientes "
			STR0085,STR0085,; //"Define um pre-limite de credito p/ os clientes "###"Define um pre-limite de credito p/ os clientes "
			STR0086,STR0086,"cadastrados no SFA","","","","9999","9999","9999","S"}) //"cadastrados no SFA"###"cadastrados no SFA"
aAdd(aSx6,{xFilial("SX6"),"MV_SFABLOQ","C",STR0087,; //"Indica o uso de verificacao/bloqueio por limite "
			STR0087,STR0087,; //"Indica o uso de verificacao/bloqueio por limite "###"Indica o uso de verificacao/bloqueio por limite "
			STR0088,STR0088,STR0088,"","","","T","T","T","S"})			 //"de credito"###"de credito"###"de credito"
aAdd(aSx6,{xFilial("SX6"),"MV_SFAASS","C",STR0089,; //"Indica o uso de assinatura digital no SFA"
			STR0089,STR0089,; //"Indica o uso de assinatura digital no SFA"###"Indica o uso de assinatura digital no SFA"
			"","","","","","","F","F","F","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFATPRO","C",STR0090,; //"Tela de Produto:1=Padrao;2=Versao 2;3=Customizada"
			STR0090,STR0090,; //"Tela de Produto:1=Padrao;2=Versao 2;3=Customizada"###"Tela de Produto:1=Padrao;2=Versao 2;3=Customizada"
			"","","","","","","1","1","1","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFATPED","C",STR0091,; //"Tela de Pedido:1=Padrao;2=Versao 2;3=Customizada"
			STR0091,STR0091,; //"Tela de Pedido:1=Padrao;2=Versao 2;3=Customizada"###"Tela de Pedido:1=Padrao;2=Versao 2;3=Customizada"
			"","","","","","","1","1","1","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_DTSYNC","C",STR0092,; //"Define a qtde de dias que o Handheld podera"
			STR0092,STR0092,; //"Define a qtde de dias que o Handheld podera"###"Define a qtde de dias que o Handheld podera"
			STR0093,STR0093,STR0093,"","","","7","7","7","S"}) //"ficar sem sincronismo"###"ficar sem sincronismo"###"ficar sem sincronismo"
aAdd(aSx6,{xFilial("SX6"),"MV_SFAIND","C",STR0094,; //"Indica se utiliza o campo opcinal de indenizacao"
			STR0094,STR0094,; //"Indica se utiliza o campo opcinal de indenizacao"###"Indica se utiliza o campo opcinal de indenizacao"
			"","","","","","","F","F","F","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_BLOQPRC","C",STR0095,; //"Indica se o campo preco de venda podera ser "
			STR0095,STR0095,; //"Indica se o campo preco de venda podera ser "###"Indica se o campo preco de venda podera ser "
			STR0096,STR0096,STR0096,"","","","S","S","S","S"}) //"alterado pelo vendedor"###"alterado pelo vendedor"###"alterado pelo vendedor"
aAdd(aSx6,{xFilial("SX6"),"MV_SFCONDI","C",STR0097,; //"Indica o uso da cond.de pgto Inteligente atraves "
			STR0097,STR0097,; //"Indica o uso da cond.de pgto Inteligente atraves "###"Indica o uso da cond.de pgto Inteligente atraves "
			STR0098,STR0098,STR0098,"","","","F","F","F","S"}) //"das regras de negocio"###"das regras de negocio"###"das regras de negocio"
aAdd(aSx6,{xFilial("SX6"),"MV_SFAFPG","C",STR0099,; //"Indica se utiliza o campo opcional de forma pgto"
			STR0099,STR0099,; //"Indica se utiliza o campo opcional de forma pgto"###"Indica se utiliza o campo opcional de forma pgto"
			"","","","","","","F","F","F","S"})			
aAdd(aSx6,{xFilial("SX6"),"MV_SFAFRE","C",STR0100,; //"Indica o uso do campo Frete(CIF/FOB)"
			STR0100,STR0100,; //"Indica o uso do campo Frete(CIF/FOB)"###"Indica o uso do campo Frete(CIF/FOB)"
			"","","","","","","F","F","F","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFCADCL","C",STR0101,; //"Restricoes no Cad. de Clientes do SFA(1=Completo;"
			STR0101,STR0101,; //"Restricoes no Cad. de Clientes do SFA(1=Completo;"###"Restricoes no Cad. de Clientes do SFA(1=Completo;"
			STR0102,STR0102,STR0102,"","","","1","1","1","S"})						 //"2=Alteracao;3=Apenas Consulta)"###"2=Alteracao;3=Apenas Consulta)"###"2=Alteracao;3=Apenas Consulta)"
aAdd(aSx6,{xFilial("SX6"),"MV_SFPROPR","C",STR0103,; //"Prefixo p/pesquisa do produto(Prefixo,vezes,"
			STR0103,STR0103,; //"Prefixo p/pesquisa do produto(Prefixo,vezes,"###"Prefixo p/pesquisa do produto(Prefixo,vezes,"
			STR0104,STR0104,STR0104,"","","","","","","S"})			 //"tamanho)"###"tamanho)"###"tamanho)"
aAdd(aSx6,{xFilial("SX6"),"MV_PRINTER","C",STR0105,; //"Define a impressora a ser utilizada(1=Sipix;"
			STR0105,STR0105,; //"Define a impressora a ser utilizada(1=Sipix;"###"Define a impressora a ser utilizada(1=Sipix;"
			STR0106,STR0106,STR0106,"","","","1","1","1","S"}) //"2=Monarch;Nenhuma)"###"2=Monarch;Nenhuma)"###"2=Monarch;Nenhuma)"
aAdd(aSx6,{xFilial("SX6"),"MV_TBLMSG","C",STR0107,; //"Indica o Alias da tabela de mensagens criada."
			STR0107,STR0107,; //"Indica o Alias da tabela de mensagens criada."###"Indica o Alias da tabela de mensagens criada."
			"","","","","","","","","","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFADEB","C",STR0108,; //"Indica o uso de bloqueio por duplicatas em atraso"
			STR0108,STR0108,; //"Indica o uso de bloqueio por duplicatas em atraso"###"Indica o uso de bloqueio por duplicatas em atraso"
			"","","","","","","1","1","1","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_RISCOB","C",STR0109,; //"No de dias p/ atraso de uma duplicata p/ "
			STR0109,STR0109,; //"No de dias p/ atraso de uma duplicata p/ "###"No de dias p/ atraso de uma duplicata p/ "
			STR0110,STR0110,STR0110,"","","","","","","S"})	 //"clientes Risco B"###"clientes Risco B"###"clientes Risco B"
aAdd(aSx6,{xFilial("SX6"),"MV_RISCOC","C",STR0109,; //"No de dias p/ atraso de uma duplicata p/ "
			STR0109,STR0109,; //"No de dias p/ atraso de uma duplicata p/ "###"No de dias p/ atraso de uma duplicata p/ "
			STR0111,STR0111,STR0111,"","","","","","","S"})								 //"clientes Risco C"###"clientes Risco C"###"clientes Risco C"
aAdd(aSx6,{xFilial("SX6"),"MV_RISCOD","C",STR0109,; //"No de dias p/ atraso de uma duplicata p/ "
			STR0109,STR0109,; //"No de dias p/ atraso de uma duplicata p/ "###"No de dias p/ atraso de uma duplicata p/ "
			STR0112,STR0112,STR0112,"","","","","","","S"})			 //"clientes Risco D"###"clientes Risco D"###"clientes Risco D"
aAdd(aSx6,{xFilial("SX6"),"MV_SFPAGIN","C",STR0113,; //"Define No de itens/prod. por paginacao da tela "
			STR0113,STR0113,; //"Define No de itens/prod. por paginacao da tela "###"Define No de itens/prod. por paginacao da tela "
			STR0114,STR0114,STR0114,"","","","50","50","50","S"}) //"de pedido Versao 2"###"de pedido Versao 2"###"de pedido Versao 2"
aAdd(aSx6,{xFilial("SX6"),"MV_SFTPTIT","C",STR0115,; //"Define os tipos de titulos desconsiderados na "
			STR0115,STR0115,; //"Define os tipos de titulos desconsiderados na "###"Define os tipos de titulos desconsiderados na "
			STR0116,STR0116,STR0116,"","","","","","","S"}) //"verificacao dos debitos"###"verificacao dos debitos"###"verificacao dos debitos"
aAdd(aSx6,{xFilial("SX6"),"MV_SFAPESO","C",STR0117,; //"Indica o uso opcional do campo Peso no cabecalho "
			STR0117,STR0117,; //"Indica o uso opcional do campo Peso no cabecalho "###"Indica o uso opcional do campo Peso no cabecalho "
			STR0118,STR0118,STR0118,"","","","F","F","F","S"}) //"do pedido "###"do pedido "###"do pedido "
aAdd(aSx6,{xFilial("SX6"),"MV_PLMPRC","N",STR0119,; //"Tipo da consulta de produto para o cliente "
			STR0119,STR0119,; //"Tipo da consulta de produto para o cliente "###"Tipo da consulta de produto para o cliente "
			STR0120,STR0120,STR0120,"","","","1","1","1","S"}) //"(A1_CONPROD)"###"(A1_CONPROD)"###"(A1_CONPROD)"
aAdd(aSx6,{xFilial("SX6"),"MV_PLMCNS","C",STR0121,; //"Indica se exporta ou nao consumo"
			STR0121,STR0121,; //"Indica se exporta ou nao consumo"###"Indica se exporta ou nao consumo"
			"","","","","","","S","S","S","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_PLVLEST","C",STR0133,; //"Indica se mostra a quantidade de produto em estoque ou se o produto não está disponível."
			STR0133,STR0133,; //"Indica se mostra a quantidade de produto em estoque ou se o produto não está disponível."
			"","","","","","","T","T","T","S"})
aAdd(aSx6,{xFilial("SX6"),"MV_SFNREDU","C",STR0134,; //Indica se deve exibir o nome do cliente
			STR0134,STR0134,; //Por nome fantasia ou razão social.
			"","","","","","","F","F","F","S"})

			
			
//Estrutura da tabela SX6			
aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0122) // //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

Return     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³MarcaTodosºAutor  ³Rodrigo A. Godinho  º Data ³  10/24/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca todas as linhas de um listbox.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Wizard do SFA                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MarcaTodos(aTabelas)
Local nX	:=	0
	for nX:=1 to Len(aTabelas)
		If aTabelas[nX][2]
			aTabelas[nX][1] := .T.
		EndIf
	Next
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Inv_SelecaoºAutor ³Rodrigo A. Godinho  º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inverter a selecao das linhas de um listbox.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Wizard do SFA                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Inv_Selecao(aTabelas)
Local nX	:=	0
	for nX:=1 to Len(aTabelas)
		If aTabelas[nX][2]
			aTabelas[nX][1] := !aTabelas[nX][1]
		EndIf
	Next		                             
Return

Static Function EnableBtnS(oBotoes,lHabilita)
    oBotoes[01]:lVisibleControl := lHabilita
  	oBotoes[02]:lVisibleControl := lHabilita
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravação das configurações selecionadas no Wizard.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GrvDadosSFA()
Local aGRPSRV := HGS->(GetArea())
Local ni:=0
Local __PSALIAS	:=	POpenSrv()
Local __PTBLALIAS	:=	POpenTbl() 


	//Verifica e corrige o compartilhamento das tabelas "espelho" do SFA com sua respectiva tabela do SIGA
	AjustCompTBL()
	//Grava informacoes sobre o Sistema SFA
	If Len(aIniSys) > 0
		RecLock("HHS", .T.)
		HHS->HHS_COD   := aIniSys[1, 1]
		HHS->HHS_DESCR := aIniSys[1, 2]
		HHS->HHS_TAB   := aIniSys[1, 3]
		HHS->(MsUnLock())
	EndIf
	//Grava e remove os servicos conforme os mesmos foram selecionados(ou nao) atraves do wizard
	If Len(aIniServ) > 0
		dbSelectArea(__PSALIAS)
		dbSetOrder(1)
		dbSelectArea("HST")
		dbSetOrder(1)
		dbSelectArea("HGS")
		HGS->(dbSetOrder(2)) 
		For ni := 1 To Len(aIniServ)
			If aIniServ[ni, 1] .And. !(__PSALIAS)->(dbSeek(aIniServ[ni, 3]))
				RecLock(__PSALIAS, .T.)	
				(__PSALIAS)->HHR_COD    := aIniServ[ni, 3]
				(__PSALIAS)->HHR_DESCR  := aIniServ[ni, 4]
				(__PSALIAS)->HHR_FUNCAO := aIniServ[ni, 5]
				(__PSALIAS)->HHR_ALIAS  := aIniServ[ni, 6]
				(__PSALIAS)->HHR_ARQ    := aIniServ[ni, 7]
				(__PSALIAS)->HHR_TIPO   := aIniServ[ni, 8]
				(__PSALIAS)->HHR_EXEC   := aIniServ[ni, 9]
				(__PSALIAS)->(MsUnLock()) 
			ElseIf !aIniServ[ni, 1] .And. (__PSALIAS)->(dbSeek(aIniServ[ni, 3]))
			  	Begin Transaction
					//Apaga os registros de relacionamento com os grupos
					If HGS->(dbSeek(aIniServ[ni,3]))
						While !HGS->(EOF()) .aND. HGS->HGS_SRV == aIniServ[ni,3]
							RecLock("HGS", .F.)
							HGS->(dbDelete()) 
							HGS->(MsUnLock())
							HGS->(dbSkip())
						End
					EndIf
					//Apaga os registros de relacionamento com as tabelas
					If HST->(dbSeek(aIniServ[ni,3]))
						While !HST->(EOF()) .aND. HST->HST_CODSRV == aIniServ[ni,3]
							RecLock("HST", .F.)
							HST->(dbDelete()) 
							HST->(MsUnLock())
							HST->(dbSkip())
						End
					EndIf
					//Apaga o registro do servico
					RecLock(__PSALIAS, .F.)
						(__PSALIAS)->(dbDelete()) 
					(__PSALIAS)->(MsUnLock()) 		
				End Transaction
			EndIf
		Next
	EndIf
	//Grava as tabelas no arquivo de Tabelas do SFA
	If Len(aIniTbl) > 0
		For ni := 1 To Len(aIniTbl)
			RecLock(__PTBLALIAS, .T.)
			(__PTBLALIAS)->HHT_COD    := aIniTbl[ni,1]
			(__PTBLALIAS)->HHT_DESCR  := aIniTbl[ni,2]
			(__PTBLALIAS)->HHT_ALIAS  := aIniTbl[ni,3]
			(__PTBLALIAS)->HHT_GEN    := aIniTbl[ni,4]
			(__PTBLALIAS)->HHT_TOHOST := aIniTbl[ni,5]
			(__PTBLALIAS)->HHT_FLDFIL := aIniTbl[ni,6]
			(__PTBLALIAS)->HHT_SHARE  := ""
			(__PTBLALIAS)->HHT_VER    := aIniTbl[ni,7]
			(__PTBLALIAS)->HHT_FILEMP := aIniTbl[ni,8]
			(__PTBLALIAS)->(MsUnLock()) 
		Next
	EndIf
	//Grava os registros de relacionamentos Tabelas/Servicos 
	If Len(aTblSrv) > 0
		dbSelectArea("HST")
		dbSetOrder(1)
		For ni := 1 To Len(aTblSrv)
			If (__PSALIAS)->(dbSeek(aTblSrv[ni,1])) .And. (__PTBLALIAS)->(dbSeek(aTblSrv[ni,2]))
				If !(HST->(dbSeek(aTblSrv[ni,1]+aTblSrv[ni,2])))
					RecLock("HST", .T.)
					HST->HST_CODSRV := aTblSrv[ni,1]
					HST->HST_CODTBL := aTblSrv[ni,2]
					HST->(MsUnLock())
				EndIf
			EndIf 
		Next
	EndIf


HGS->(RestArea(aGRPSRV))
(__PSALIAS)->(dbCloseArea())
(__PTBLALIAS)->(dbCloseArea())
HST->(dbCloseArea()) 

Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao ³AjustaCompTBLºAutor  ³Rodrigo A. Godinho  º Data ³  01/23/06   º±±
±±ÌÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.  ³Ajusta o compartilhamento das tabelas do SFA de acordo com as  º±±
±±º       ³suas tabelas equivalentes do SIGA                              º±±
±±ÌÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso    ³ SFA                                                           º±±
±±ÈÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustCompTBL()
Local aIniTbl	:=	{}
Local aAreaSX2	:=	SX2->(GetArea())
Local ni		:=	0
Local cModoSG	:=	""

dbSelectArea("SX2")
SX2->(dbSetOrder(1))	
//Array com as tabelas do SIGA e seus respectivos espelhos do SFA	
	Iif(AliasIndic("HM0") .And. AliasIndic("SM0"),aAdd(aIniTbl, {"HM0", "SMO"}),) //"Empresa"
	Iif(AliasIndic("HA3") .And. AliasIndic("SA3"),aAdd(aIniTbl, {"HA3", "SA3"}),) //"Vendedor"
	Iif(AliasIndic("HMT") .And. AliasIndic("SCT"),aAdd(aIniTbl, {"HMT", "SCT"}),) //"Metas"
	Iif(AliasIndic("HRT") .And. AliasIndic("AD7"),aAdd(aIniTbl, {"HRT", "AD7"}),) //"Rotas"
	Iif(AliasIndic("HD7") .And. AliasIndic("AD7"),aAdd(aIniTbl, {"HD7", "AD7"}),) //"Roteiro"
	Iif(AliasIndic("HA1") .And. AliasIndic("SA1"),aAdd(aIniTbl, {"HA1", "SA1"}),) //"Clientes"
	Iif(AliasIndic("HU5") .And. AliasIndic("SU5"),aAdd(aIniTbl, {"HU5", "SU5"}),) //"Contatos"
	Iif(AliasIndic("HE1") .And. AliasIndic("SE1"),aAdd(aIniTbl, {"HE1", "SE1"}),) //"Titulos"
	Iif(AliasIndic("HCN") .And. AliasIndic("SF2"),aAdd(aIniTbl, {"HCN", "SF2"}),) //"Consumo"
	Iif(AliasIndic("HIN") .And. AliasIndic("   "),aAdd(aIniTbl, {"HIN", "   "}),) //"Inventario"
	Iif(AliasIndic("HAT") .And. AliasIndic("   "),aAdd(aIniTbl, {"HAT", "   "}),) //"Atendimento"
	Iif(AliasIndic("HBM") .And. AliasIndic("SBM"),aAdd(aIniTbl, {"HBM", "SBM"}),) //"Grupos"
	Iif(AliasIndic("HB1") .And. AliasIndic("SB1"),aAdd(aIniTbl, {"HB1", "SB1"}),) //"Produtos"
	Iif(AliasIndic("HTC") .And. AliasIndic("DA0"),aAdd(aIniTbl, {"HTC", "DA0"}),) //"Cab. Tabela de Preco"
	Iif(AliasIndic("HPR") .And. AliasIndic("DA1"),aAdd(aIniTbl, {"HPR", "DA1"}),) //"It. Tabela de Preco"
	Iif(AliasIndic("HB2") .And. AliasIndic("SB2"),aAdd(aIniTbl, {"HB2", "SB2"}),) //"Estoque de Produtos"
	Iif(AliasIndic("HA4") .And. AliasIndic("SA4"),aAdd(aIniTbl, {"HA4", "SA4"}),) //"Transportadoras"
	Iif(AliasIndic("HE4") .And. AliasIndic("SE4"),aAdd(aIniTbl, {"HE4", "SE4"}),) //"Condicoes de Pagamento"
	Iif(AliasIndic("HF4") .And. AliasIndic("SF4"),aAdd(aIniTbl, {"HF4", "SF4"}),)
	Iif(AliasIndic("HTP") .And. AliasIndic("SX5"),aAdd(aIniTbl, {"HTP", "SX5"}),) //"Tabelas Genericas"
	Iif(AliasIndic("HC5") .And. AliasIndic("SC5"),aAdd(aIniTbl, {"HC5", "SC5"}),) //"Cab. Pedidos de Venda"
	Iif(AliasIndic("HC6") .And. AliasIndic("SC6"),aAdd(aIniTbl, {"HC6", "SC6"}),) //"It. Pedidos de Venda"
	Iif(AliasIndic("HD5") .And. AliasIndic("SD5"),aAdd(aIniTbl, {"HD5", "SD5"}),) //"Apontamentos"
	//Iif(AliasIndic("IND"),aAdd(aIniTbl, {"IND", ""}),)
	Iif(AliasIndic("HCO") .And. AliasIndic("ACO"),aAdd(aIniTbl, {"HCO", "ACO"}),) //"Cab. Regra de Descontos"
	Iif(AliasIndic("HCP") .And. AliasIndic("ACP"),aAdd(aIniTbl, {"HCP", "ACP"}),) //"It. Regra de Descontos"
	Iif(AliasIndic("HCQ") .And. AliasIndic("ACQ"),aAdd(aIniTbl, {"HCQ", "ACQ"}),) //"Cab. Regra de Bonificacao"
	Iif(AliasIndic("HCR") .And. AliasIndic("ACR"),aAdd(aIniTbl, {"HCR", "ACR"}),) //"It. Regra de Bonificacao"
	Iif(AliasIndic("HCS") .And. AliasIndic("ACS"),aAdd(aIniTbl, {"HCS", "ACS"}),) //"Cab. Regra de Negocios"
	Iif(AliasIndic("HCT") .And. AliasIndic("ACT"),aAdd(aIniTbl, {"HCT", "ACT"}),) //"It. Regra de Negocio"
	Iif(AliasIndic("HCF") .And. AliasIndic("SX6"),aAdd(aIniTbl, {"HCF", "SX6"}),) //"Configurações"
	Iif(AliasIndic("HX5") .And. AliasIndic("SX5"),aAdd(aIniTbl, {"HX5", "SX5"}),) //"Tabelas"
	Iif(AliasIndic("HMV") .And. AliasIndic(GetMv("MV_TBLMSG",,"")),aAdd(aIniTbl, {"HMV", GetMv("MV_TBLMSG",,"")}),) //"Mensagens"
	//aAdd(aIniTbl, {"ADVTBL", })
	//aAdd(aIniTbl, {"ADVIND", })
	//aAdd(aIniTbl, {"ADVCOL", }) 
	For ni := 1 to len(aIniTbl)
    	If !Empty(aINiTbl[ni,1]) .And. !Empty(aINiTbl[ni,2])    	
			dbSelectArea(aINiTbl[ni,1])
			(aINiTbl[ni,1])->(dbGoTop())
			If (aINiTbl[ni,1])->(EOF())
				If SX2->(dbSeek(aINiTbl[ni,2]))//Posiciona na tabela do SIGA
					cModoSG := SX2->X2_MODO//Guarda o modo de compartilhamento da tabela do SIGA
					If SX2->(dbSeek(aINiTbl[ni,1]))//Posiciona na tabela espelho do SFA
						If SX2->X2_MODO!=cModoSG
							RecLock("SX2",.F.)
								SX2->X2_MODO := cModoSG
							MSUnlock()
						EndIf
					EndIf
				EndIf
	        EndIf
		EndIf
	Next
SX2->(RestArea(aAreaSX2))

Return		



/*
*************************************************
* PCadTbl2(nOper, cCod)							*
* tela p/ cadastro de Sistema					*
*************************************************
*/
Static Function PCadTbl2(nOper, nTbl)
Local oDlgTbl
Local aInfo    := {}
Local nPos     := 0
Local lRet     := .F.
Local cCod     := If(nOper != 3, aTbl[1,nTbl], "")
Local aGen     := {STR0035, STR0036} //### //"1-Sim"###"2-Não"
Local cGen     := STR0036 // //"2-Não"
Local lFilEmp  := .F.
Local lRetorna := .F.
Local lShare   := .F.  
POpenTbl()
// Posiciona Sistema
If nOper <> 3
	dbSelectArea("HHT")
	dbSetOrder(1)
	If HHT->(dbSeek(cCod))
		aAdd(aInfo,{HHT->HHT_COD,HHT->HHT_DESCR,HHT->HHT_ALIAS,HHT->HHT_GEN,HHT->HHT_VER, HHT->HHT_TOHOST, HHT->HHT_FLDFIL, HHT->HHT_FILEMP, HHT->HHT_SHARE})
		lRetorna := If(HHT->HHT_TOHOST== "T", .T., .F.)
		lFilEmp  := If(HHT->HHT_FILEMP== "T", .T., .F.)
		lShare   := If(HHT->HHT_SHARE == "T", .T., .F.)
	EndIf
	cGen := aGen[Val(HHT->HHT_GEN)]
Else
	dbSelectArea("HHT")
	dbSetOrder(1)
	dbGoBottom()
	cTblCod := StrZero(Val(HHT->HHT_COD) + 1, 6)
	aAdd(aInfo,{cTblCod,Space(40),Space(3),"2",0,"F", Replicate(" ",10), "F", "F"})
EndIf                                                   

// Apaga registro do Sistema
If nOper == 5
	If MsgYesNo(STR0037 + AllTrim(HHT->HHT_DESCR) + " ?", STR0038) //### //"Deseja excluir a tabela "###"Tabela Handheld"
		RecLock("HHT", .F.)
		dbDelete()
		HHT->(MsUnlock())
		nPos := aScan(aTbl[1],{|x| x == cCod})
		If nPos > 0
			aDel(aTbl[1],nPos)
			aDel(aTbl[2],nPos)
			aSize(aTbl[1], Len(aTbl[1])-1)
			aSize(aTbl[2], Len(aTbl[2])-1)
		EndIf
		HHSaveLog("",  "HHT" + HHT->HHT_COD, 2040, .T., STR0039 + Str(nOper,1,0) + ") " + HHT->HHT_COD ) // //"Manutencao Tabela("
	EndIf
	Return .T.
EndIf

DEFINE MSDIALOG oDlgTbl TITLE STR0040 FROM 0,0 TO 190,470 PIXEL OF oDlg // //"Cadastro de Tabelas Handheld"

@07,05 SAY STR0024 PIXEL // //"Código:"
@07,50 GET aInfo[1,1] PIXEL SIZE 40,10 WHEN nOper == 3;
VALID (!Empty(aInfo[1,1]))

@22,05 SAY STR0025 PIXEL // //"Descricao:"
@22,50 GET aInfo[1,2] PIXEL SIZE 120,10

@37,05 SAY STR0041 PIXEL // //"Alias:"
@37,50 GET aInfo[1,3] PIXEL SIZE 25,10

@37,130 CHECKBOX lRetorna PROMPT STR0042 PIXEL SIZE 80,09; //"&Retorna // //"Retorna"
ON CHANGE aInfo[1,6] := If(lRetorna, "T", "F")

@52,05 SAY STR0043 PIXEL // //"Generico:"
@52,50 COMBOBOX oCboTipo VAR cGen ITEMS aGen PIXEL SIZE 55,10;
ON CHANGE (aInfo[1,4] := Str(oCboTipo:nAt,1,0),aInfo[1,7] := If(aInfo[1,4]="1", "", aInfo[1,7]),oDlgTbl:Refresh())
     
@52,130 CHECKBOX lFilEmp PROMPT STR0044 PIXEL SIZE 80,09; //"&Filtrar Empresa // //"Filtrar Empresa"
ON CHANGE aInfo[1,8] := If(lFilEmp, "T", "F")

@67,05 SAY STR0045 PIXEL  // //"Versão:"
@67,50 GET aInfo[1,5] PIXEL SIZE 55,10 WHEN .F.

@82,05 SAY STR0046 PIXEL // //"Campo ID:"
@82,50 GET aInfo[1,7] PIXEL SIZE 55,10 VALID ValidFldId(aInfo) WHEN aInfo[1,4] = "2"

@67,130 CHECKBOX lShare PROMPT STR0047 PIXEL SIZE 80,09; // //"Compartilhada entre empresas" //"Compartilhada entre empresas"
ON CHANGE aInfo[1,9] := If(lShare, "T", "F")

@05,180 BUTTON STR0027 SIZE 28,11 PIXEL ; // //"&OK"
ACTION If(PAddTbl(nOper,aInfo),oDlgTbl:End(),)

@18,180 BUTTON STR0028 SIZE 28,11 PIXEL ACTION oDlgTbl:End() // //"&Cancelar"

ACTIVATE DIALOG oDlgTbl CENTERED

Return lRet    


/*
*****************************************
* PCadSrv2(nOper, nSrv)					*
* tela p/ cadastro de Servicos			*
*****************************************
/*/
Static Function PCadSrv2(nOper, nSrv)
Local oDlgSrv
Local aInfo   := {}
Local aTbl    := {}
Local aTitles := {}
Local nPos    := 0
Local lRet    := .F.
Local cSrvCod := ""
Local cCod    := If(nOper != 3, aSrv[1,nSrv], "")
Local aTipo   := {STR0054, STR0055} //### //"1 - Handheld->Protheus"###"2 - Protheus->Handheld"
Local aExec   := {STR0056, STR0057} //### //"1 - Individual"###"2 - Generico"
Local cTipo   := ""
Local cExec   := ""
Local oOk     := LoadBitmap( GetResources(), "LBOK" )
Local oNo     := LoadBitmap( GetResources(), "LBNO" )
Local oCboTipo
Local oCboExec
Local oCboRetD  

POpenSrv()
POpenTbl()

// Carrega Serviços
If !PLoadServTbl(nOper, cCod, @aTbl)
	Return Nil
EndIf

// Posiciona Sistema
If nOper <> 3
	dbSelectArea("HHR")
	dbSetOrder(1)
	If HHR->(dbSeek(cCod))
		aAdd(aInfo,{HHR->HHR_COD,HHR->HHR_DESCR,HHR->HHR_FUNCAO,HHR->HHR_ALIAS, HHR->HHR_ARQ, HHR->HHR_TIPO,HHR->HHR_EXEC})

		//Atualiza os Combos
		cTipo := aTipo[Val(HHR->HHR_TIPO)]
		cExec := aExec[Val(HHR->HHR_EXEC)]
	EndIf
Else
	dbSelectArea("HHR")
	dbSetOrder(1)
	dbGoBottom()
	cSrvCod := StrZero(Val(HHR->HHR_COD) + 1, 6)
	aAdd(aInfo,{cSrvCod,Space(40),Space(15),Space(100),"","1", "1"})
EndIf

// Apaga registro de Servico
If nOper == 5
	If MsgYesNo(STR0058 + AllTrim(HHR->HHR_DESCR) + " ?",STR0052) //### //"Deseja excluir o servico "###"Servicos Handheld"
		RecLock("HHR", .F.)
		dbDelete()
		HHR->(MsUnlock())
		nPos := aScan(aSrv[1],{|x| x == cCod})
		If nPos > 0
			aDel(aSrv[1],nPos)
			aDel(aSrv[2],nPos)
			aSize(aSrv[1], Len(aSrv[1])-1)
			aSize(aSrv[2], Len(aSrv[2])-1)
		EndIf
	EndIf
	Return .T.
EndIf

aAdd(aTitles, STR0059) // //"Tabelas"
nTables := 1

DEFINE MSDIALOG oDlgSrv TITLE STR0060 FROM 0,0 TO 390,470 PIXEL OF oDlg // //"Cadastro de Serviços Handheld"

@07,05 SAY STR0024 PIXEL // //"Código:"
@07,50 GET aInfo[1,1] PIXEL SIZE 40,10 WHEN nOper == 3;
VALID (!Empty(aInfo[1,1]))

@22,05 SAY STR0025 PIXEL // //"Descricao:"
@22,50 GET aInfo[1,2] PIXEL SIZE 139,10

@37,05 SAY STR0061 PIXEL // //"Funcao:"
@37,50 GET aInfo[1,3] PIXEL SIZE 139,10

@52,05 SAY STR0041 PIXEL // //"Alias:"
@52,50 GET aInfo[1,4] PIXEL SIZE 139,10

@67,05 SAY STR0062 PIXEL // //"Tipo:"
@67,50 COMBOBOX oCboTipo VAR cTipo ITEMS aTipo PIXEL SIZE 55,10;
ON CHANGE aInfo[1,6] := Str(oCboTipo:nAt,1,0)

@ 82,05 FOLDER oFolder SIZE 225,110 OF oDlgSrv PROMPTS aTitles[1] PIXEL

@ .2,.2 LISTBOX oLbTbl FIELDS HEADER "", STR0063, STR0064,STR0065; //###### //"Codigo"###"Tabela"###"Alias"
COLSIZES 10,30,30,30;
SIZE 219,95 OF oFolder:aDialogs[nTables] ;
ON DBLCLICK (TblClick(@aTbl, oLbTbl:nAt), oLbTbl:Refresh())

oLbTbl:SetArray(aTbl)
oLbTbl:bLine   := { || {If(aTbl[oLbTbl:nAt,1],oOk,oNo), aTbl[oLbTbl:nAt,2], aTbl[oLbTbl:nAt,3], aTbl[oLbTbl:nAt,4]}}

@05,202 BUTTON STR0027 SIZE 28,11 PIXEL ; // //"&OK"
ACTION If(PAddSrv(nOper,aInfo,aTbl),oDlgSrv:End(),)

@18,202 BUTTON STR0028 SIZE 28,11 PIXEL ACTION oDlgSrv:End() // //"&Cancelar"

ACTIVATE DIALOG oDlgSrv CENTERED

Return lRet
          
 //************ValidFldId(aInfo)
Static Function ValidFldId(aInfo)
Local lRet := .T.
Local aSX3Area := SX3->(GetArea())
If aInfo[1,4] = "2"
	If !Empty(aInfo[1,7])
		SX3->(dbSetOrder(2))
		If !SX3->(dbSeek(aInfo[1,7]))
			MsgAlert(STR0048) // //"O campo ID indicado não está cadastrado no dicionário de dados."
			lRet := .F.
		EndIf
	Else
		MsgAlert(STR0049) // //"O campo ID deve ser preenchido para tabelas não genéricas"
		lRet := .F.
	EndIf
EndIf
RestArea(aSX3Area)
Return lRet

