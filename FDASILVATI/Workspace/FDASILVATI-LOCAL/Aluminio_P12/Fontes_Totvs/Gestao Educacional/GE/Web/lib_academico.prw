#INCLUDE "PROTHEUS.CH"   
#INCLUDE "APWEBEX.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Ap5Mail.CH"
#INCLUDE "LIB_ACAD.CH"

//***********************************************
//* Função: Mensagem de alerta na tela.         *
//* Autor.: Wilker Valladares                   *
//* Data..: 09/04/2002                          *
//***********************************************
WEB Function Alerta(cMensagem,aBotao,cTopo, cUrlBack, cMetod, aParam, cAct, lVesInsc )
Local   cRetorno        := ""
Local   cRetPadrao      := ""
Private cMostra         := ""
Private cMsg            := cMensagem
Private aBtn            := {}
Private cUrl            := ""
Private aParms          := {}
Private cMetodo         := ""
Private cAction         := ""

Default cTopo           := ""
Default cUrlBack        := ""
Default cMetodo         := ""
Default aParam          := {}
Default lVesInsc        := .F.

Default cAction         := ""

// essas variaveis foram declaradas pois o aph nao encherga os parametros da funcao :-P
aParms := aParam
cMetodo := cMetod
cAction := cAct

// trocar caracteres acentuados pela tag em html
cMsg := CONVCHR_HTM(cMsg)

//testar o array para verificar se esta dentro do padrao
// [1][1] - nome
// [1][2] - acAo

if !Empty(aBotao)
	if len(aBotao) > 0
		if len(aBotao[1]) < 2
			aBtn := {}
		else
			aBtn := aBotao
		endif
	endif
endif

if Empty(cTopo)
	cMostra := ""
else
	cMostra := cTopo // mostra a include especificada
endif

if HttpSession->acesso == "A" .OR. HttpSession->acesso == "P"
   cRetPadrao := "w_wmenu.apw"
else   
	if lVesInsc
		cRetPadrao :="javascript:history.go(-2);"
	else
   cRetPadrao :="javascript:history.go(-1);"
	endif
endif

cUrl := iif(Empty(cUrlBack), cRetPadrao, cUrlBack)
cRetorno := h_inc_alerta()
Return cRetorno



// Funcao que exibe mensagem na tela "postando" o conteudo do formulario devolta para a URLBACK
WEB Function AlertVes(cMensagem, cUrl,cTopo)
Local   cRetorno := ""
Local	aParms   := {}
Local	i
Private cMostra  := ""
Private cMsg     := cMensagem
Private cUrlBack := cUrl
Private aOpcoes  := {}

Default cTopo    := ""

// trocar caracteres acentuados pela tag em html
cMsg := CONVCHR_HTM(cMsg)

if Empty(cTopo)
	cMostra := ""
else
	cMostra := cTopo // mostra a include especificada
endif

// a linha abaixo monta um array com os parametros recebidos via post
// no mesmo formato da lib anterior ( [1] = nome / [2] conteudo )
aeval( HttpPost->aPost 	, {|x| aadd(aParms,{ x , &("HttpPost->"+x)} ) })

// pesquisar somente o array com dados e montagem do array para o erp
for i := 1 to len(aParms)
	if UPPER(substr(aParms[i][1],1,5)) == "COMBO"
		if aParms[i][2] != "-2" // -2 eh o código do combo para nenhum curso selecionado
			AADD(aOpcoes,{aParms[i][1],aParms[i][2]})
		endif
	endif
next i

cRetorno := ExecInPage("ves_alerta")
Return cRetorno

//***********************************************
//* Função: Envio de senha por e-mail do aluno. *
//* Autor.: Vanderlei Piasse                    *
//* Data..: 09/04/2002                          *
//***********************************************

Web Function Envmail(cSmtp,cConta,cSenha,cEmailFrom,cEmailTo,cTitulo,cCorpo,cCC,cBCC)
Local 	cErrorLog 	:= ""
Local 	cErro 		:= '0'
Local 	lOk
Local 	cUser
Local	nAt            
Local   cFromGe  := GetNewPar( "MV_ACEMAIL", "" )
Local 	cMens    := ""

Default cCC  		:= ""
Default cBCC 		:= ""

//Alteração no Remetente do modulo GE
If !Empty( cFromGe )
	If Alltrim( cEmailFrom ) == Alltrim(GetMV( "MV_RELACNT" )) .or.  Alltrim( cEmailFrom ) == Alltrim(GetMV( "MV_RELFROM" )) //verifica se remetente é o mesmo configurado no parametro global
		cEmailFrom := cFromGe
	EndIf
EndIf


// manutencao na funcao de envio de email - 26/06/2003
// retirar o envio do protheus e ativar o envio por uma pagina em asp
//cErro := WSENDMAIL( cEmailFrom, cEmailTo, cBCC, cCC, cTitulo, cCorpo )

cTitulo += STR0001 //" ( MENSAGEM AUTOMÁTICA - NÃO RESPONDER A ESTA MENSAGEM - UTILIZE O PORTAL ) "

CONNECT SMTP SERVER cSmtp ACCOUNT cConta PASSWORD cSenha RESULT lOk

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o Servidor de EMAIL necessita de Autenticacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lOk .and. GetMv("MV_RELAUTH")
	//Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
	lOk := MailAuth(cConta, cSenha)
	//Se nao conseguiu fazer a Autenticacao usando o E-mail completo, tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
	if !lOk
		nAt 	:= At("@",cConta)
		cUser 	:= If(nAt>0,Subs(cConta,1,nAt-1),cConta)
		lOk 	:= MailAuth(cUser, cSenha)
	endif
endif
  
cMens := STRTRAN(cCorpo, CRLF," ") 
If ExistBlock("AcaMail")
	cMens := ExecBlock("AcaMail",.F.,.F.,{FunName(),cEmailFrom,cEmailTo,cTitulo,cMens})
EndIf


If lOk
	
	SEND MAIL FROM cEmailFROM ;
	TO cEmailTO ;
	CC cCC ;
	BCC cBCC ;
	SUBJECT cTitulo  ;
	BODY cMens ;
	RESULT lOK
	
	If !lOk
		
		GET MAIL ERROR cErro
		DEFAULT cErro := '(unknow)'
		cErro += ' (send)'
		
	Endif
	
Else
	
	GET MAIL ERROR cErro
	DEFAULT cErro := '(unknow)'
	cErro += ' (connect)'
	
Endif

DISCONNECT SMTP SERVER


cErro := "0"

IF !lOk
	
	cErrorLog := STR0002 +" ( "+ cEmailFrom +" )->"+cErro+CHR(13)+CHR(10) //" ERRO NO ENVIO DO EMAIL
	cErrorLog +=  "- to  ->"+cEmailTO+CHR(13)+CHR(10)
	cErrorLog +=  "- cc  ->"+cCC+CHR(13)+CHR(10)
	cErrorLog +=  "- bcc ->"+cBCC+CHR(13)+CHR(10)
	cErrorLog +=  "- tit ->"+cTitulo+CHR(13)+CHR(10)
	
	AddErrorLog(cErrorLog)
	
	cErro := "-1"
Endif
Return cErro


//************************************************************
//* Função: Retorna os dis do mes da data informada          *
//* Autor.: Vanderlei Piasse                                 *
//* Data..: 17/04/2002                                       *
//************************************************************

Web Function wCalendar( dData )

Local nMes     := 0
Local nAno     := 0
Local aRetData := {}
Local nI

nMes    := Month( dData )
nAno    := Year( dData )
dData   := Stod( Str( nAno, 4, 0 ) + Str( nMes, 2, 0) + '01' )
nDiaSem := Dow( dData)

For nI := 1 To nDiaSem-1
	aadd(aRetData,"  ")
Next

For nI := nDiaSem to 42
	
	If Month(dData) == nMes
		aadd(aRetData,Rtrim(str(nI-nDiaSem+1,2,0)))
	Else
		aadd(aRetData,'')
	EndIf
	
	dData++
	
Next

Return aRetData


//************************************************************
//* Função: Retorno de código de barras para boleto bancário *
//* Autor.: Wilker Waladares(Roberto Carlos)                 *
//* Data..: 09/04/2002                                       *
//************************************************************

WEB FUNCTION add_to_bar(code,num)
Local cBarCode := ""
DO CASE
	case code == '00'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '01'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '02'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '03'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '04'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '05'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '06'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '07'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '08'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '09'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '10'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '11'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '12'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '13'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '14'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '15'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '16'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '17'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '18'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '19'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '20'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '21'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '22'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '23'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '24'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '25'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '26'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '27'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '28'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '29'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '30'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '31'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '32'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '33'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '34'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '35'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '36'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '37'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '38'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '39'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '40'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '41'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '42'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '43'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '44'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '45'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '46'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '47'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '48'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '49'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '50'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '51'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '52'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '53'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '54'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '55'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '56'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '57'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '58'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '59'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '60'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '61'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '62'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '63'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '64'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '65'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '66'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '67'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '68'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '69'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '70'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '71'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '72'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '73'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '74'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '75'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '76'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '77'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
	case code == '78'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '79'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
	case code == '80'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '81'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '82'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '83'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '84'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '85'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '86'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '87'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '88'
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '89'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '90'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '91'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '92'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '93'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '94'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '95'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '96'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '97'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wl()
	case code == '98'
		cBarCode += add_bt()
		cBarCode += add_wl()
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '99'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bl()
		cBarCode += add_wl()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '100'
		cBarCode += add_bt()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wt()
	case code == '101'
		cBarCode += add_bl()
		cBarCode += add_wt()
		cBarCode += add_bt()
		cBarCode += add_wl()
endcase
Return cBarCode

/* funcoes utilizadas para o codigo de barra */

/* Barra branca fina */
/* autor. wilker */
function add_wt
local cRetorno := ""      
local cFolder  := ""

// SETAR PASTA PADRAO DE IMAGENS - OUTROS IDIOMAS...
#IFDEF SPANISH
	cFolder := "-esp"
#ELSE
	#IFDEF ENGLISH
		cFolder := "-ing"
	#ELSE
		cFolder := "-por"
	#ENDIF
#ENDIF

cRetorno := "<img SRC='imagens"+cFolder+"/boleto/w.gif' width='1' height='65'>"
Return cRetorno

/* Barra branca larga */
/* autor. wilker */
function add_wl
local cRetorno := ""
local cFolder  := "" 

// SETAR PASTA PADRAO DE IMAGENS - OUTROS IDIOMAS...
#IFDEF SPANISH
	cFolder := "-esp"
#ELSE
	#IFDEF ENGLISH
		cFolder := "-ing"
	#ELSE
		cFolder := "-por"
	#ENDIF
#ENDIF

cRetorno := "<img SRC='/imagens"+cFolder+"/boleto/w.gif' width='3' height='65'>"
Return cRetorno

/* Barra preta fina  */
/* autor. wilker */
function  add_bt
local cRetorno := ""
local cFolder  := ""

// SETAR PASTA PADRAO DE IMAGENS - OUTROS IDIOMAS...
#IFDEF SPANISH
	cFolder := "-esp"
#ELSE
	#IFDEF ENGLISH
		cFolder := "-ing"
	#ELSE
		cFolder := "-por"
	#ENDIF
#ENDIF

cRetorno := "<img SRC='/imagens"+cFolder+"/boleto/b.gif' width='1' height='65'>"
Return cRetorno

/* Barra preta larga  */
/* autor. wilker */
function  add_bl
local cRetorno := ""               
local cFolder  := ""

// SETAR PASTA PADRAO DE IMAGENS - OUTROS IDIOMAS...
#IFDEF SPANISH
	cFolder := "-esp"
#ELSE
	#IFDEF ENGLISH
		cFolder := "-ing"
	#ELSE
		cFolder := "-por"
	#ENDIF
#ENDIF

cRetorno := "<img SRC='/imagens"+cFolder+"/boleto/b.gif' width='3' height='65'>"
Return cRetorno


/* funcao q retorna array de um parametro passado com | */
/* autor. wilker */
function split(cString)
Local nPos
Local cChar
Local cCampo
Local aRet := {}

nPos 	:= 1
cChar   := ""
cCampo	:= ""
aRet    := {}

Do While nPos <= Len(cString)
	Do While cChar # "|"
		cChar  := SubStr(cString, nPos,1)
		If cChar # "|"
			cCampo += cChar
		EndIf
		nPos++
	EndDo
	AAdd( aRet, cCampo )
	cChar  := ""
	cCampo := ""
EndDo


Return( aRet )


//*********************************************************
//* Função: Tela de envio de email de confirmacao de nota *
//* Autor.: Wilker Alessandro Valladares                  *
//* Data..: 21/05/2002                                    *
//*********************************************************

Web Function prof_emnota(aParms,cOpcao,cAtiv,lLocal,lSendMail)
Local     cSmtp		  := ""
Local     cConta	  := ""
Local     cCorpo      := ""
Local     cSenha	  := ""
Local     cEmailFrom  := ""
Local     cEmailTo	  := ""
Local     cRet        := ""
Local cWebFilial  := alltrim(GetJobProfString('WebFilial'  , '-1'))
Local cWebEmpresa := alltrim(GetJobProfString('WebEmpresa' , '-1'))

Private   cTitulo	  := ""
Private   aParametros := aClone(aParms)
Private   bAtiv       := .F.
Private   cDescGQ     := ""


Default cAtiv := "N"
Default lLocal := .F. // define se a mascara eh por local ou por curso ( aph )
Default lSendMail      := .T.

if cAtiv == "S" .AND. ! lLocal
	bAtiv    := .T. // possui atividade
	cDescGQ  := 	ALLTRIM(Posicione("JBQ",3,xFilial("JBQ")+HttpSession->profcur+HttpSession->profper+HttpSession->profhab+HttpSession->profGQ,"JBQ_DESC"))
endif

// configuracao do email
// :::::::::::::::::::::::::::::::::::::::::::::::::::::::::
cSmtp      := GetMv("MV_RELSERV")
cConta     := GetMv("MV_RELACNT")
cSenha     := GetMv("MV_RELPSW")
cEmailfrom := GetMv("MV_RELACNT")

if cOpcao == "sub"
	cTitulo    := STR0003 //"CONFIRMAÇÃO DAS NOTAS - PROFESSOR (SUBSTITUTIVA)"
elseif cOpcao == "rev"
	cTitulo    := STR0004 //"REENVIO DO LOTE - PROFESSOR"
elseif cOpcao == "alt"
	cTitulo    := STR0005 //"ALTERAÇÃO DE NOTA - PROFESSOR"
else
	cTitulo    := STR0006 //"CONFIRMAÇÃO DAS NOTAS - PROFESSOR"
endif

// enviar email
// verifica se o professor tem email
dbselectarea("SRA")
dbsetorder(1)
if dbseek(xFilial("SRA")+Httpsession->prof_mat)
	cEmailTo := ALLTRIM(SRA->RA_EMAIL)
endif

if LEN(cEmailto) == 0
	cRet := "-10"
	Return cRet
endif


//*********************************************
//*	Corpo do E-mail                           *
//*********************************************

HTTPSetPart(.F.)

if ! lLocal 
   cCorpo := ExecInPage("prof_emnota")
else
   cCorpo := ExecInPage("acaw052")
endif

HTTPSetPart(.T.)
if lSendMail
	StartJob( "ACJobMail", GetEnvServer(), .f., {cWebEmpresa, cWebFilial, cSmtp, cConta, cSenha, cEmailFrom, cEmailTo, cTitulo, cCorpo} )
	cRet := "0"
else
	cRet := cCorpo
endif
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACJobMail ºAutor  ³Rafel Rodrigues     º Data ³ 23/Out/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envia o e-mail de confirmacao de notas em thread separada.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Portal do Professor                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACJobMail( aDados )
Local cEmp		:= aDados[1]
Local cFil		:= aDados[2]
Local cSmtp		:= aDados[3]
Local cConta	:= aDados[4]
Local cSenha	:= aDados[5]
Local cEmailFr	:= aDados[6]
Local cEmailTo	:= aDados[7]
Local cTitulo	:= aDados[8]
Local cCorpo	:= aDados[9]

RPCSetType( 3 )
RpcSetEnv ( cEmp, cFil,,,,, {"JA2"} )

w_Envmail(cSmtp,cConta,cSenha,cEmailFr,cEmailTo,cTitulo,cCorpo)

RPCClearEnv()

Return

//**********************************************************
//* Função: Tela de envio de email de confirmacao de falta *
//* Autor.: Wilker Alessandro Valladares                   *
//* Data..: 05/06/2002                                     *
//**********************************************************

Web Function prof_emfta(aParms,cOpcao,cTipo,lLocal,lSendMail,lJCGItem)
Local     cSmtp		  := ""
Local     cConta	  := ""
Local     cCorpo      := ""
Local     cSenha	  := ""
Local     cEmailFrom  := ""
Local     cEmailTo	  := ""
Local     cTitulo	  := ""
Local cWebFilial  := alltrim(GetJobProfString('WebFilial'  , '-1'))
Local cWebEmpresa := alltrim(GetJobProfString('WebEmpresa' , '-1'))
Default   lJCGItem 	  := .F. 	

// utilizado no include
Private   aParametros := aParms
Private   bDiario     := .F.    
Private	  lItem       := lJCGItem
Default   cTipo       := ""                       
Default   lLocal      := .F. // utiliza skin por local no email ( aph )
Default   lSendMail   := .T. // default envia email



// configuracao do email
// :::::::::::::::::::::::::::::::::::::::::::::::::::::::::
cSmtp      := GetMv("MV_RELSERV")
cConta     := GetMv("MV_RELACNT")
cSenha     := GetMv("MV_RELPSW")
cEmailfrom := GetMv("MV_RELACNT")


if cTipo == "D" // -=-=-=- MODO DIARIO -=-=-=-=
	bDiario := .T.
endif

if cOpcao == "rev"
	cTitulo    := STR0007 //"CONFIRMAÇÃO DE FALTAS - PROFESSOR ( REENVIO )"
elseif cOpcao == "rea"
	cTitulo    := STR0008 //"CONFIRMAÇÃO DE FALTAS - PROFESSOR ( REENVIO AUTOMÁTICO)"
else
	cTitulo    := STR0009 //"CONFIRMAÇÃO DE FALTAS - PROFESSOR"
endif

// enviar email
// verifica se o professor tem email
// verifica se o professor tem email
dbselectarea("SRA")
dbsetorder(1)
if dbseek(xFilial("SRA")+Httpsession->prof_mat)
	cEmailTo := ALLTRIM(SRA->RA_EMAIL)
endif

if LEN(cEmailTo) == 0
	cRet := "-10"
	Return cRet
endif

//*********************************************
//*	Corpo do E-mail                           *
//*********************************************
HTTPSetPart(.F.)
if ! lLocal
    cCorpo := ExecInPage("prof_emfta")
else
    cCorpo := ExecInPage("acaw045")
endif    
    
HTTPSetPart(.T.)
if lSendMail
	StartJob( "ACJobMail", GetEnvServer(), .f., {cWebEmpresa, cWebFilial, cSmtp, cConta, cSenha, cEmailFrom, cEmailTo, cTitulo, cCorpo} )
	cRet := "0"
else
	cRet := cCorpo
endif
Return cRet

//******************************************************
//* Função: MONTAGEM DO CALENDARIO
//* Autor.: WILKER A VALLADARES
//* Data..: 29/05/2002
//******************************************************

Web Function print_cal(dData)
Local   cHtml       := ""
Local   aMeses[12]
/* variaveis privates utilizadas em outros includes */
Private nDia      := 0
Private cMes      := ""
Private cAno      := ""
Private cMesNum   := ""
Private aCalendar := {}

aMeses[01] := STR0010 //"JANEIRO"
aMeses[02] := STR0011 //"FEVEREIRO"
aMeses[03] := STR0012 //"MARÇO"
aMeses[04] := STR0013 //"ABRIL"
aMeses[05] := STR0014 //"MAIO"
aMeses[06] := STR0015 //"JUNHO"
aMeses[07] := STR0016 //"JULHO"
aMeses[08] := STR0017 //"AGOSTO"
aMeses[09] := STR0018 //"SETEMBRO"
aMeses[10] := STR0019 //"OUTUBRO"
aMeses[11] := STR0020 //"NOVEMBRO"
aMeses[12] := STR0021 //"DEZEMBRO"

nDia    := Day(dDATA)
cMes    := aMeses[Month(dData)]
cMesNum := StrZero(Month(dData),2)
cAno    := Year(dData)

aCalendar := w_wCalendar(dData)

//chama design do calendario
HTTPSetPart(.F.)
// calendario padrao do carga horaria
cHtml := ExecInPage("inc_calch")
HTTPSetPart(.T.)
Return cHtml


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ excarq   ºAutor  ³Wilker              º Data ³  05/31/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao do header e itens de arquivo de apoio             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WEB Function Excarq(cCodArq)
Local aAreaAnt := GetArea()

dbSelectArea("JCP")
dbsetorder(1)

// matar filhos

dbSelectArea("JCQ")
dbsetorder(1)
If JCQ->( dbSeek(xFilial("JCQ")+Padr(cCodArq,6)) )
	While JCQ->(!Eof()) .and. xFilial("JCQ") == JCQ->JCQ_FILIAL .and. JCQ->JCQ_CODARQ == Padr(cCodArq,6)
		RecLock("JCQ",.F.)
		JCQ->(DBDELETE())
		JCQ->(MSUNLOCK())
		JCQ->(dbSkip())
	EndDo
endif

// matar pai

If JCP->( dbSeek(xFilial("JCP")+Padr(cCodArq,6)) )
	JCP->(RecLock("JCP",.F.))
	JCP->(DBDelete())
	JCP->(MsUnlock())
endif


RestArea(aAreaAnt)
Return

Function ACAWRegime(cOpcao)
Local cRetorno
do case
	case cOpcao == "001"
		cRetorno := STR0022 //"ADAPTAÇÃO"
	case cOpcao == "002"
		cRetorno := STR0023 //"DEPENDENCIA"
	case cOpcao == "003"
		cRetorno := STR0024 //"DISPENSADO"
	case cOpcao == "004"
		cRetorno := STR0025 //"TRANCADO"
	case cOpcao == "005"
		cRetorno := STR0026 //"ISOLADA"
	case cOpcao == "006"
		cRetorno := STR0027 //"TUTORIA"
	case cOpcao == "007"
		cRetorno := STR0028 //"MATRICULADO"
	case cOpcao == "008"
		cRetorno := STR0029 //"TRANSFERIDO"
	case cOpcao == "009"
		cRetorno := STR0030 //"CANCELADO"
	case cOpcao == "010"
		cRetorno := STR0031 //"REGULAR"
	otherwise
		cRetorno := STR0032 //"N/C"
endcase
Return cRetorno

/*
funcao DSemana
Retorna a Descrição do Dia da Semana

Autor. Wilker
*/

Function DSemana(cOpcao)
Local cRetorno
do case
	case cOpcao == "1"
		cRetorno := STR0033 //"DOMINGO"
	case cOpcao == "2"
		cRetorno := STR0034 //"SEGUNDA"
	case cOpcao == "3"
		cRetorno := STR0035 //"TERÇA"
	case cOpcao == "4"
		cRetorno := STR0036 //"QUARTA"
	case cOpcao == "5"
		cRetorno := STR0037 //"QUINTA"
	case cOpcao == "6"
		cRetorno := STR0038 //"SEXTA"
	case cOpcao == "7"
		cRetorno := STR0039 //"SÁBADO"
	otherwise
		cRetorno := STR0040 //"--"
endcase
Return cRetorno


/*
funcao CONVCHR_HTM
Troca caracteres especiais do protheus por caracteres em html
--- visualizar em fonte courier new ---
Autor. Wilker
*/

Function CONVCHR_HTM(cCaracter)
Local cRetorno := ""

cRetorno := STRTRAN(cCaracter,CHR(224), "&agrave;")
cRetorno := STRTRAN(cRetorno,CHR(192), "&Agrave;")

// ::: ACENTO CIRCUNFLEXO
// aA (acento circunflexo)
cRetorno := STRTRAN(cRetorno,CHR(226), "&acirc;")
cRetorno := STRTRAN(cRetorno,CHR(194), "&Acirc;")
// eE (acento circunflexo)
cRetorno := STRTRAN(cRetorno,CHR(234), "&ecirc;")
cRetorno := STRTRAN(cRetorno,CHR(202), "&Ecirc;")
// oO (acento circunflexo)
cRetorno := STRTRAN(cRetorno,CHR(244), "&ocirc;")
cRetorno := STRTRAN(cRetorno,CHR(212), "&Ocirc;")

// TIL
cRetorno := STRTRAN(cRetorno,CHR(227), "&atilde;")
cRetorno := STRTRAN(cRetorno,CHR(195), "&atilde;")

// CEDILHA
cRetorno := STRTRAN(cRetorno,CHR(231), "&ccedil;")
cRetorno := STRTRAN(cRetorno,CHR(199), "&Ccedil;")

// ::: ACENTO AGUDO
// aA (acento agudo)
cRetorno := STRTRAN(cRetorno,CHR(225), "&aacute;")
cRetorno := STRTRAN(cRetorno,CHR(193), "&Aacute;")

// eE (acento agudo)
cRetorno := STRTRAN(cRetorno,CHR(233), "&eacute;")
cRetorno := STRTRAN(cRetorno,CHR(201), "&Eacute;")

// iI (acento agudo)
cRetorno := STRTRAN(cRetorno,CHR(237), "&iacute;")
cRetorno := STRTRAN(cRetorno,CHR(205), "&Iacute;")

// oO (acento agudo)
cRetorno := STRTRAN(cRetorno,CHR(243), "&oacute;")
cRetorno := STRTRAN(cRetorno,CHR(211), "&Oacute;")

// uU (acento agudo)
cRetorno := STRTRAN(cRetorno,CHR(250), "&uacute;")
cRetorno := STRTRAN(cRetorno,CHR(218), "&Uacute;")
Return cRetorno

/* -------------------------------------------------------------------------
funcao		UniSx3Combo
Autor		Julio Wittwer
Data 		15/08/2002
Parametros	Nome do campo no sx3
Retorno 	Array multi-dimensional , no formato [1] Identif [2] Conteudo
para montagem de combo ( select )no Html

ALTERADO  EM :

15/08 WILKER
-------------------------------------------------------------------------*/

Function UniSx3Combo(cCampo,cTabela, lSort)
Local aArea
Local aAreaSx3
Local cVerEmp
Local aRetCombo 						:= {}
Local cRelacao  						:= ""
Local aTmpCombo , nTmp
Local cAlias:=Alltrim(SXB->XB_WCONTEM)
Local cIndice:=Alltrim(SXB->XB_COLUNA)
Local aSXB  							:= {}
Local aSXBRet 							:= {}
Local cFiltro							:= ""
Local i 								:= 0
Local cConteudo 						:=  ""
Local nCont 							:= 0

if cTabela == "SX3"
	
	Dbselectarea("SX3")
	DbSetOrder(2)  // ordem de campo
	
	aArea := GetArea()				// Salva area de trabalho atual
	aAreaSx3 := SX3->(GetArea())   // Salva area de trabalho do sx3
	
	If DbSeek(cCampo)
		// caso ache o campo , separa o combo e monta array de retorno
		aTmpCombo := separa( SX3->X3_CBOX,';',.f.)
		cRelacao  := ALLTRIM(SX3->X3_RELACAO)
		aeval( aTmpCombo , { |x|  aadd(aRetCombo , separa(x,'=',.T.) )    }  )
	Endif
	
	// REstaura areas de traBALHO
	RestArea(aAreaSx3)
	RestArea(aArea)
	
elseif len(alltrim(cTabela)) == 2 // modo SX5
	
	cTableEmpresa := RetSqlName('JA1') // verifica padrao empresa e filial
	cTableEmpresa := "SX5"+Substr(cTableEmpresa,4,3)+" X5 "
	
	// montar a query
	cQuery := " SELECT X5_CHAVE, X5_DESCRI  "
	cQuery += " FROM " + RetSqlTab('SX5')
	cQuery += " WHERE " + RetSqlFil("SX5")
	cQuery += " AND SX5.X5_TABELA = "+valtosql(cTabela)
	cQuery += " AND " + RetSqlDel('SX5')
	
	OPEN QUERY cQuery ALIAS "SX5VIEW"
	DBSelectArea("SX5VIEW")
	
	While SX5VIEW->(!Eof())
		AADD(aRetCombo,{	ALLTRIM(SX5VIEW->X5_CHAVE),;
		ALLTRIM(SX5VIEW->X5_DESCRI)})
		SX5VIEW->(dbskip())
	Enddo
	
	CLOSE QUERY "SX5VIEW"
	
	// carregar o x3_relacao em referencia
	Dbselectarea("SX3")
	DbSetOrder(2)  // ordem de campo
	
	aArea := GetArea()				// Salva area de trabalho atual
	aAreaSx3 := SX3->(GetArea())   // Salva area de trabalho do sx3
	
	If DbSeek(cCampo)
		cRelacao  := ALLTRIM(SX3->X3_RELACAO)
	Endif
	
	RestArea(aAreaSx3)
	RestArea(aArea)
else // pesquisar na pesquisa SXB
	
	aArea := GetArea()				// Salva area de trabalho atual
	aAreaSx3 := SX3->(GetArea())   // Salva area de trabalho do sx3
	
	// posiciona na pesquisa
	SXB->(dbSetOrder(1))
	SXB->(dbSeek(cTabela))
	
	// se nao achar, retornar vazio
	If SXB->(Eof())
		Return  aRetCombo
	EndIf
	
	While !SXB->(Eof()) .and. AllTrim(SXB->XB_ALIAS) == alltrim(cTabela)
		
		If SXB->XB_TIPO == "1" .AND. SXB->XB_COLUNA == "DB"
			cAlias:=Alltrim(SXB->XB_WCONTEM)
		ElseIf SXB->XB_TIPO == "2"
			cIndice:=Alltrim(SXB->XB_COLUNA)
		ElseIf SXB->XB_TIPO == "4" // colunas que serao mostradas
			aadd(aSXB,Alltrim(SXB->XB_WCONTEM))
		ElseIf SXB->XB_TIPO == "5"   // retorno - codigo
			if nCont < 1
				aadd(aSXBRet,Alltrim(SXB->XB_WCONTEM))
				nCont++
			endif
		ElseIf SXB->XB_TIPO == "6"   // filtro
			cFiltro:=Alltrim(SXB->XB_WCONTEM)
		Endif
		
		SXB->(dbSkip())
	EndDo
	
	// alias em branco, retorna vazio
	if Empty(cAlias)
		Return aRetCombo
	endif
	
	If Select(cAlias) >= 0
		dbselectarea(cAlias)
		dbSetOrder(Val(cIndice))
		dbGotop()
		
		if !Empty(cFiltro)
			Set Filter to &cFiltro
			dbFilter()
			dbgotop()
		endif
		
		While ! Eof()
			                        
			// carregar da pesquisa SXB
			// montando o conteudo que devera ser exibido no combo ( regra do tipo 4 )

			for i := 1 to len( aSxB )
			    if !Empty( aSxb[i] )
					cConteudo += alltrim( &( alltrim(aSxb[i]) ) )
	                 if len(aSxB) > i
						cConteudo += " - "
					endif
			     endif
			next i

           // retirar hifem sobressalente
			if substr(cConteudo,len(cConteudo)-1,1) == "-"
			   cConteudo := substr(cConteudo,1,len(cConteudo)-2)
			endif

			
			// pegar chave que devera ser gravada no formulario, na selecao do usuario, em branco, retorna vazio
			if len(aSXBRET) == 0
				Return aRetCombo
			else
				cChave :=  &(  alltrim(aSxbRet[1]) )
			endif
			
			AADD( aRetCombo, { cChave, cConteudo   } )
			
			// limpar cConteudo para proxima interacao
			cConteudo := ""
			
			dbSkip()
			
		EndDo
		
		RestArea(aAreaSx3)
		RestArea(aArea)
		
		if !Empty(cFiltro)
			Set Filter to
			dbFilter()
		endif
		
	endif
	
endif

If lSort
	aRetCombo := Asort( aRetCombo,,, { | x,y | x[2] < y[2]} )
Endif
AADD(aRetCombo,{"X3_RELACAO",cRelacao})
Return aREtCombo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UniSelect ºAutor  ³Microsiga           º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta <Select> conforme campo                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Portal MP811                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UniSelect(cCampo,cTabela, cDefault, lAltCPF, lSort)
Local cHtmlRet 	:= ''
Local nPos     	:= 0
Local nTam     	:= 0
Local aCbo 		:= {}
Local nI		:= 0
Local lDefault	:= .f.

Default lSort := .T.	//  Indica se o ComboBOX tera Ordem Alfabetica.
Default cDefault := ""
Default lAltCPF  := .T. 

aCbo := UniSx3Combo(cCampo,cTabela, lSort)

// verificar se existe controle de x3_relacao
nPos := aScan( aCbo, { |x| Alltrim(x[1])=="X3_RELACAO" } )

if !lAltCPF .and. "CPF"$cCampo // verifica se e permitido alterar o CPF no portal do aluno - PE ACWBE
	cHtmlRet += '<select name="'+cCampo+'" Disabled>' + CRLF
else
	cHtmlRet += '<select name="'+cCampo+'">' + CRLF
endif
cHtmlRet += '<option value="-1">'+STR0041+'</option>' + CRLF //Selecione

// verificar o final do array de dados
if nPos > 0 // eliminar ultima linha, pois eh o x3_relacao
	nTam := len(aCbo)-1
else
	nTam := len(aCbo)
endif

//carregar combo
For nI := 1 to nTam
	cSelected := ""
	// Se ja tiver um default carregado, para de perguntar...
	If !lDefault
		If !Empty(cDefault)
			If Alltrim(aCbo[nI][1]) == cDefault
				cSelected := " selected "
				lDefault := .t.
			Endif
		Else
			// aCbo[nPos][2] eh um valor para ser considerado como default
			If nPos > 0 .and. (!Empty(aCbo[nPos][2])) .and. aCbo[nI][1] == DEL_ASPA(aCbo[nPos][2])
				cSelected := " selected "
				lDefault := .t.
			Endif
		Endif
	Endif
	cHtmlRet += '<option value="'+htmlnotags(aCbo[nI][1]) + '"' + cSelected + '>' + htmlnotags(alltrim(aCbo[nI][2])) + '</option>' + CRLF
Next

cHtmlRet += '</select>' + CRLF
Return cHtmlRet



/*

FUNCAO DE ENCRIPTACAO

PARAMETRO : STRING ( SENHA ) A SER CRIPTOGRAFADA ( MAXIMO DO VALOR DO PARAMETRO = 15 )

RETORNA STRING ENCRIPTOGRAFADA EM BASE 22 + CRC DE CONTROLE DE 02 CARACTERES

AUTOR. JULIO

*/
Function  UniEncript(cString)
Local cRet := '' , nI , nAsc , nCrc := 0
For nI := 1 to len(cString)
	nCrc += asc(Substr(cString,nI,1))
	nAsc := asc(Substr(cString,nI,1)) + 77 + nI
	While nAsc > 255
		nAsc -= 256
	Enddo
	cRet += ntoc(nAsc,22,2)
Next
While nCRC > 255
	nCRC -= 256
Enddo
cRet += ntoc(nCRC,22,2)
Return cRet

/*

FUNCAO DE DESCRIPTACAO

PARAMETRO : STRING EM BASE 22 + CRC DE 02 CARACTERES

RETORNA STRING DESCRIPTOGRAFADA EM STRING ( MAXIMO DO VALOR DO PARAMETRO = 15 )

AUTOR. JULIO

*/
Function  UniDecript(cString)
Local cRet := '' , nI , nAsc , nCrc := 0
For nI := 1 to len(cString)-2 STEP 2
	nAsc := cton(Substr(cString,nI,2),22) - 77 - (len(cRet) + 1)
	While nAsc < 0
		nAsc += 256
	Enddo
	cRet += chr(nAsc)
	nCrc += nAsc
Next
While nCRC > 255
	nCRC -= 256
Enddo
Return IIF( right(cString,2)==ntoc(nCRC,22,2) , cRet , NIL )




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FORCOM    ºAutor  ³WILKER A VALLADARES º Data ³  16/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³RETORNA AS FORMAS DE COMUNICACAO PARA O CANDIDATO           º±±
±±º          ³VESTIBULAR                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPARAMETRO ³  Codigo do Processo Seletivo                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRETORNO   ³ Array aRet[n][1] - Codigo da Forma Comunicacao             º±±
±±º          ³       aRet[n][2] - Descricao                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ForCom(cGrupo)
// guarda ambiente anterior
Local nOrder  := JAO->(indexord())
Local cCodAnt := ""
Local aRet := {}

cGrupo := Padr(cGrupo,TamSx3("JAO_CODIGO")[1])

// ordem por codigo ( processo seletivo )
JAO->(dbSetorder(1))

// pesquisa
if JAO->( dbSeek(xFilial("JAO")+cGrupo)   )
	While JAO->JAO_FILIAL == xFilial("JAO") .and. ALLTRIM(JAO->JAO_CODIGO) == ALLTRIM(cGrupo)  .and.  ! JAO->(EOF())
		if alltrim(cCodAnt) != alltrim(JAO->JAO_FORMA)
			AADD(aRet,{ALLTRIM(JAO->JAO_FORMA),Tabela("F1",JAO->JAO_FORMA,.F.)} ) // busca descricao no SX5
		endif
		cCodAnt := alltrim(JAO->JAO_FORMA)
		JAO->(dbskip())
	End
endif

// restaurar ambiente anterior
JAO->(dbSetOrder(nOrder))
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWLOCAL ºAutor  ³WILKER A VALLADARES º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MOSTRA O GRUPO DE FORMAS DE PAGAMENTO DO PROCESSO          º±±
±±º          ³ SELETIVO                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ void                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código do Local                          º±±
±±º          ³ aRet - aRet[n][2] Descricao do Local                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWLOCAL()
// guarda ambiente anterior
Local nOrder  := JA3->(indexord())
Local aRet    := {} // retorno da funcao

JA3->(dbgotop())
While ! JA3->(Eof())
	AADD(aRet,{ALLTRIM(JA3->JA3_CODLOC),ALLTRIM(JA3->JA3_DESLOC)})
	JA3->(dbskip())
End
// restaurar ambiente anterior
JA3->(dbSetOrder(nOrder))
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWCAPR  ºAutor  ³WILKER A VALLADARES º Data ³  26/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MONTA CURSOR COM CANDIDATOS APROVADOS                      º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cChave - Busca Solicitada                                  º±±
±±ºParametros³ cOpcao - [1] = Pesquisa pelo codigo de inscricao           º±±
±±ºParametros³          [2] = Pesquisa pelo nome                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código da Inscricao                      º±±
±±º          ³        aRet[n][2] Nome do Candidato                        º±±
±±º          ³        aRet[n][3] Status                                   º±±
±±º          ³        aRet[n][4] Descricao do Curso (1a. opcao)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWCAPR(cChave,cOpcao,cOrigem)
Local cQuery    := ""
Local cDesc     := ""
Local aRetorno  := {}    
Local nDiasFim  := GetNewPar("MV_ACWLAPR",0) // numero de dias para mostrar a lista de chamadas


Default cOrigem := ""

cQuery := " SELECT JA1.JA1_PROSEL, JA1.JA1_CODINS, JA1.JA1_NOME, JAX.JAX_ITEM, JA1.JA1_STATUS, JAX.JAX_CODCUR,"
cQuery += " JAV.JAV_PONTUA,JAV.JAV_POSICA,JAC.JAC_DTILA
cQuery += " FROM "+ RetSQLName("JA1")+ " JA1, " + RetSQLName("JAX")+ " JAX, " + RetSQLName("JA6")+ " JA6,  "
cQuery += " " + RetSQLName("JAV") + " JAV, " + RetSQLName("JAC") + " JAC "

cQuery += " WHERE JA1.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JAX.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JA6.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JAV.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JAC.D_E_L_E_T_ <> "+valtosql("*")

cQuery += " AND   JA1.JA1_FILIAL = "+valtosql(xFilial("JA1"))
cQuery += " AND   JAX.JAX_FILIAL = "+valtosql(xFilial("JAX"))
cQuery += " AND   JA6.JA6_FILIAL = "+valtosql(xFilial("JA6"))
cQuery += " AND   JAV.JAV_FILIAL = "+valtosql(xFilial("JAV"))
cQuery += " AND   JAC.JAC_FILIAL = "+valtosql(xFilial("JAV"))

cQuery += " AND   JA1.JA1_PROSEL = JA6.JA6_CODIGO "
cQuery += " AND   JA1.JA1_CODINS = JAV.JAV_CODCAN "
cQuery += " AND   JA1.JA1_PROSEL = JAV.JAV_CODPRO "
cQuery += " AND   JAC.JAC_CODIGO = JA6.JA6_CODIGO "

If nDiasFim > 0 .and. alltrim(cOrigem) != "bt"  .and. alltrim(cOrigem) != "lc"//2a via de boleto
	cQuery += " AND JAC.JAC_DTILA <= "+valtosql( dtos(date()) )
EndIf
If cOrigem == "ap"		 //Aprovados
	cQuery += " AND   JAX.JAX_STATUS = "+valtosql('01')	
ElseIf cOrigem == "bt"  //2a via de boleto
	cQuery += " AND   JA1.JA1_STATUS = "+valtosql('05') //05 Inscrição não paga
	cQuery += " AND   JA6.JA6_VALOR >  "+valtosql(0)	//Trazer somente o que for pago
Endif

cQuery += " AND   JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += " AND   JAX.JAX_ITEM = '01' "
cQuery += " AND   JAX.JAX_CODCUR = JAV.JAV_CODCUR "


If cOpcao == '1' 		//pesquisa por codigo
	cQuery += " AND   JA1.JA1_CODINS = "+valtosql( cChave )
ElseIf cOpcao == '2' 	//pesquisa por nome
	cQuery += " AND   UPPER(JA1.JA1_NOME) = " + valtosql( UPPER(cChave) )
ElseIf cOpcao == '3' 	//pesquisa por CPF
	cQuery += " AND   JA1.JA1_CPF = " + valtosql( UPPER(cChave) )
ElseIf cOpcao == '4' 	//pesquisa por RG
	cQuery += " AND   JA1.JA1_RG = " + valtosql( NoMask(cChave) )
EndIf
cQuery += " ORDER BY JA1.JA1_NOME "

OPEN QUERY cQuery ALIAS "CANDAPR"

While CANDAPR->(!Eof())
	cDesc := ""
	// verificar chamada pto de entrada
	If ExistBlock("ONLISTA")
		cDesc := U_ONLISTA(CANDAPR->JA1_PROSEL,CANDAPR->JAX_CODCUR)
	Endif
	If nDiasFim > 0  .and. alltrim(cOrigem) != "lc"
		If (Stod(CANDAPR->(JAC_DTILA))+nDiasFim) >= date()
			if !Empty(cDesc)
				AADD(aRetorno,{ALLTRIM(JA1_CODINS),ALLTRIM(JA1_NOME),ALLTRIM(JA1_STATUS),cDesc,"N"})
			else
				AADD(aRetorno,{ALLTRIM(JA1_CODINS),ALLTRIM(JA1_NOME),ALLTRIM(JA1_STATUS),;
				ALLTRIM(Posicione("JAH",1,xFilial("JAH")+CANDAPR->JAX_CODCUR,"JAH_DESC")),;
				ALLTRIM(STR(CANDAPR->JAV_PONTUA)),ALLTRIM(STR(CANDAPR->JAV_POSICA))})
			endif
		EndIf
	Else
		if !Empty(cDesc)
			AADD(aRetorno,{ALLTRIM(JA1_CODINS),ALLTRIM(JA1_NOME),ALLTRIM(JA1_STATUS),cDesc,"N"})
		else
			AADD(aRetorno,{ALLTRIM(JA1_CODINS),ALLTRIM(JA1_NOME),ALLTRIM(JA1_STATUS),;
			ALLTRIM(Posicione("JAH",1,xFilial("JAH")+CANDAPR->JAX_CODCUR,"JAH_DESC")),;
			ALLTRIM(STR(CANDAPR->JAV_PONTUA)),ALLTRIM(STR(CANDAPR->JAV_POSICA))})
		endif
	EndIf
	CANDAPR->(dbskip())
Enddo
CLOSE QUERY "CANDAPR"
Dbselectarea("JA2")

Return aRetorno

                      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWICAN  ºAutor  ³WILKER A VALLADARES º Data ³  26/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MONTA CURSOR COM INFORMACOES DOS CANDIDATOS + LOCAL DE     º±±
±±º          ³ PROVA                                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCodInsc - Codigo da Inscricao                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código da Inscricao                      º±±
±±º          ³ aRet - aRet[n][2] Nome                                     º±±
±±º          ³ aRet - aRet[n][3] RG                                       º±±
±±º          ³ aRet - aRet[n][4] Codigo do Curso                          º±±
±±º          ³ aRet - aRet[n][5] Codigo do Periodo                        º±±
±±º          ³ aRet - aRet[n][6] Codigo da Fase                           º±±
±±º          ³ aRet - aRet[n][7] Descricao do Local                       º±±
±±º          ³ aRet - aRet[n][8] Codigo do Local                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWICAN(cCodInsc, cAprovado)
Local 	cOpcao	   := "01"
Local   cQuery     := ""
Local 	cCodPer    := ""
Local 	aRetorno   := {}
Local 	cLocal	   := ""
Local   cDescAndar := ""
Local 	cJA4TERREO := ""
Local 	cJA4ANDINI := ""
Default cAprovado  := ""


SET DATE FORMAT "dd/mm/yyyy"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna se o candidato foi aprovado em alguma opcao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOpcao := ACAWCOPC(cCodInsc) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ALTERACAO DE FONTE (EM 26/10/05, POR EDUARDO DE SOUZA)³
//³SELECIONA O STATUS DO CANDIDATO PARA QUE,             ³
//³MESMO SENDO REPROVADO, CONSTE NA PESQUISA             ³
//³DE RESULTADO DO PROCESSO SELETIVO                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cQuery := " SELECT JA1.JA1_CODINS, JA1.JA1_NOME, JA1.JA1_RG, JA1.JA1_FASATU, JA1.JA1_PROSEL, JA1.JA1_TPCAND, "
cQuery += " JAX.JAX_CODCUR, JA1.JA1_STATUS, JA3.JA3_DESLOC, JA1.JA1_SEXO, JA1.JA1_DTNASC, JA1.JA1_CPF, JA1.JA1_PROSEL, "
cQuery += " JAV.JAV_CODFAS, JAV.JAV_CODPRE, JAV.JAV_ANDAR, JAV.JAV_CODSAL, JAV_CODLOC "
cQuery += " FROM "+ RetSQLName("JA1")+ " JA1, " + RetSQLName("JAX")+ " JAX, "  + RetSQLName("JA3") + " JA3, "+RetSQLName("JAV") + " JAV "
cQuery += " WHERE "
cQuery += "       JA1.JA1_FILIAL = "+valtosql(xFilial("JA1"))
cQuery += " AND   JAX.JAX_FILIAL = "+valtosql(xFilial("JAX"))
cQuery += " AND   JA3.JA3_FILIAL = "+valtosql(xFilial("JA3"))
cQuery += " AND   JAV.JAV_FILIAL = "+valtosql(xFilial("JAV"))
cQuery += " AND   JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += " AND   JA1.JA1_CODINS = "+valtosql(cCodInsc)
cQuery += " AND   JAX.JAX_ITEM   = "+valtosql(cOpcao)
cQuery += " AND   JAV.JAV_CODCAN  = JA1.JA1_CODINS "
cQuery += " AND   JAV.JAV_CODPRO  = JA1.JA1_PROSEL "
cQuery += " AND   JAV.JAV_CODFAS  = JA1.JA1_FASATU "
cQuery += " AND   JAV.JAV_CODCUR  = JAX.JAX_CODCUR "
cQuery += " AND   JAV.JAV_CODLOC  = JA3.JA3_CODLOC "
cQuery += " AND   JA1.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JAX.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JA3.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JAV.D_E_L_E_T_ <> "+valtosql("*")


//VERIFICA-SE PELA VARIÁVEL bAPROVADO SE O FONTE FOI CHAMADO DO FONTE VES_AP01.APW OU VES_LC01.APW
/*if !Empty(cAprovado)
	cQuery += " AND   JAX.JAX_STATUS   = "+valtosql("01")
endif*/

OPEN QUERY cQuery ALIAS "ACAWICAN"

While ACAWICAN->(!Eof())
	// verifica qual eh o periodo
	cCodPer := ALLTRIM(Posicione("JAH",1,xFilial("JAH")+ACAWICAN->JAX_CODCUR,"JAH_TURNO"))
	
	cLocal	:= ACAWICAN->JAV_CODLOC
	cCodPre	:= ACAWICAN->JAV_CODPRE
	cCodAnd	:= ACAWICAN->JAV_ANDAR
	cCodSal	:= ACAWICAN->JAV_CODSAL
	
	//PEGAR A DESCRIÇÃO DO ANDAR
	cJA4Terreo := ALLTRIM(Posicione("JA4",1,xFilial("JA4")+cLocal+cCodPre,"JA4_TERREO"))
	cJA4ANDINI := ALLTRIM(Posicione("JA4",1,xFilial("JA4")+cLocal+cCodPre,"JA4_ANDINI"))
	cDescAndar := if( cJA4Terreo == "1" .and. cCodAnd == cJA4ANDINI, STR0042 , Alltrim( Str( Val( cCodAnd ) ) ) + STR0043 ) //"Térreo" - "º andar"
	
	// montar array de retorno
	AADD(aRetorno,{ ;
	ALLTRIM(JA1_CODINS),;// [01]
	ALLTRIM(JA1_NOME),;// [02]
	ALLTRIM(JA1_RG),;// [03]
	ALLTRIM(Posicione("JAH",1,xFilial("JAH")+ACAWICAN->JAX_CODCUR,"JAH_DESC")),;// [04]
	ALLTRIM(Tabela("F5",cCodPer,.F.)),;// [05]
	ALLTRIM(Tabela("F6",ACAWICAN->JA1_FASATU,.F.)),;// [06]
	ALLTRIM(ACAWICAN->JA3_DESLOC),;// [07]
	ALLTRIM(ACAWICAN->JAV_CODLOC),;// [08]
	ALLTRIM(Posicione("JA4",1,xFilial("JA4")+cLocal+cCodPre,"JA4_DESPRE")),;// [09]
	cDescAndar,;// [10]
	ALLTRIM(Posicione("JA5",1,xFilial("JA5")+cLocal+cCodPre+cCodAnd+cCodSal,"JA5_DESCSA")),;// [11]
	ALLTRIM(ACAWICAN->JA1_PROSEL),;// [12]
	ALLTRIM(ACAWICAN->JA1_TPCAND),;// [13]
	ALLTRIM(ACAWICAN->JA1_SEXO),;//   [14]
	(ACAWICAN->JA1_DTNASC),;//        [15]
	ALLTRIM(ACAWICAN->JA1_CPF),;//    [16]
	ALLTRIM(ACAWICAN->JAX_CODCUR),;// [17]
	ALLTRIM(ACAWICAN->JA1_PROSEL),;//  [18]
	ALLTRIM(ACAWICAN->JA1_STATUS);//  [19] //STATUS DO CANDIDATO: 01-APROVADO 02-REPROVADO	
	})
	
	ACAWICAN->(dbskip())
Enddo
CLOSE QUERY "ACAWICAN"
Dbselectarea("JA2")

Return aRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWCOPC  ºAutor  ³Cesar A. Bianchi    º Data ³  17/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a opcao em string que o candidato foi aprovado.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Portal SIGAGE                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAWCOPC(cCodIns)
Local cQuery := ""
Local cRet   := "01"

cQuery := "SELECT JAX.JAX_ITEM OPC FROM " + retsqlname('JAX') + " JAX "
cQuery += " WHERE JAX.JAX_FILIAL = '" + xFilial('JAX') + "'"
cQuery += " 	AND JAX.JAX_CODCAN = '" + cCodIns + "'"
cQuery += " 	AND JAX.JAX_STATUS = '01' " 
cQuery += " 	AND JAX.D_E_L_E_T_ <> '*' "

OPEN QUERY cQuery ALIAS "ACAWCOPC"
cRet := iif(!empty(ACAWCOPC->OPC),ACAWCOPC->OPC,"01" ) 
CLOSE QUERY "ACAWICAN"   

Dbselectarea("JA2")

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWLCHDA ºAutor  ³WILKER A VALLADARES º Data ³  19/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA DE CHAMADAS                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo Processo Seletivo                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código do Local                          º±±
±±º          ³ aRet - aRet[n][2] Descricao do Local                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWLCHDA(cProcesso)
// guarda ambiente anterior
Local nOrder      := JAC->(indexord())
Local aRet        := {} // retorno da funcao
Local cHoraAtual  := ""
Local bExibe      := .T.
Local nDiasFim    := GetMv("MV_ACWLGAB") // numero de dias para mostrar a lista de chamadas

cProcesso   := Padr(cProcesso,TamSx3("JA6_CODIGO")[1])

cHoraAtual  := substr( time(), 1, 5 )

// ordem por codigo ( processo seletivo )
JAC->(dbSetorder(1))

// pesquisa
if JAC->( dbSeek(xFilial("JAC")+cProcesso)   )
	While JAC->JAC_FILIAL == xFilial("JAC") .and. ALLTRIM(JAC->JAC_CODIGO) == ALLTRIM(cProcesso)  .and.  ! JAC->(EOF())
		
		// verifica se a lista esta habilitada para ser mostrada
		if Empty(JAC->JAC_DTILA)
			bExibe := .T.
		elseif JAC->JAC_DTILA <= date()  .AND. (JAC->JAC_DTILA+nDiasFim) >= date() // esta dentro do periodo 
			// verifica hora de fechamento - publicacao na internet :::::
			bExibe := .T.
			if JAC->JAC_DTILA == date() .AND. cHoraAtual <= JAC->JAC_HRILA
				bExibe := .F.   // ..::: NAO EXIBIR
			endif
		else
			bExibe := .F.
		endif
		
		if bExibe
			AADD(aRet,{ALLTRIM(JAC->JAC_CODCHA),ALLTRIM(Tabela("F7",JAC->JAC_CODCHA,.F.))} ) // busca descricao no SX5
		endif
		
		JAC->(dbskip())
		bExibe := .T.
	End
endif

// restaurar ambiente anterior
JAC->(dbSetOrder(nOrder))
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWIESP  ºAutor  ³WILKER A VALLADARES º Data ³  26/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MONTA CURSOR COM INFORMACOES DOS CANDIDATOS APROVADOS      º±±
±±º          ³(PARAMETROS DIFERENTES UTILIZADOS PARA A 2A OPCAO DO SITE)  º±±
±±º          ³ ********************************************************   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesos - Codigo do Processo Seletivo                    º±±
±±º          ³ cCurso    - Codigo do Curso                                º±±
±±º          ³ cChamada  - Codigo da Chamada                              º±±
±±º          ³ cLetra    - Inicial do Nome                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código da Inscricao                      º±±
±±º          ³        aRet[n][2] Nome do Candidato                        º±±
±±º          ³        aRet[n][3] Status                                   º±±
±±º          ³        aRet[n][4] Descricao do Curso (1a. opcao)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWIESP(cProcesso,cCurso,cChamada,cLetra)
Local cQuery    := ""
Local aRetorno  := {}

cQuery := " SELECT JA1.JA1_CODINS, JA1.JA1_NOME, JAX.JAX_ITEM, JA1.JA1_STATUS, JAX.JAX_CODCUR "
cQuery += " FROM "+ RetSQLName("JA1")+ " JA1, " + RetSQLName("JAX")+ " JAX, "+ RetSQLName("JAC")+ " JAC "
cQuery += " WHERE JA1.D_E_L_E_T_ <> '*' "
cQuery += " AND   JAX.D_E_L_E_T_ <> '*' "
cQuery += " AND   JAC.D_E_L_E_T_ <> '*' "
cQuery += " AND   JA1.JA1_FILIAL = "+valtosql(xFilial("JA1"))
cQuery += " AND   JAX.JAX_FILIAL = "+valtosql(xFilial("JAX"))
cQuery += " AND   JAC.JAC_FILIAL = "+valtosql(xFilial("JAC"))
cQuery += " AND   JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += " AND   JA1.JA1_PROSEL = JAC.JAC_CODIGO"
cQuery += " AND   JA1.JA1_PROSEL = "+valtosql(cProcesso) //PROCESSO SELETIVO
cQuery += " AND   JAX.JAX_STATUS = "+valtosql('01') //APROVADO
cQuery += " AND   JAX.JAX_CODCUR = "+valtosql(cCurso) //CURSO SELECIONADO PELO USUARIO
cQuery += " AND   JAC.JAC_CODCHA = "+valtosql(cChamada) //CURSO SELECIONADO PELO USUARIO
// letra inicial a partir de...(cletra)
cQuery += " AND   LOWER(JA1.JA1_NOME) LIKE " + valtosql(  RetSqlAce(cLetra) + "%" )
cQuery += " ORDER BY JA1.JA1_NOME "

OPEN QUERY cQuery ALIAS "ACAWIESP"

While ACAWIESP->(!Eof())
	AADD(aRetorno,{ALLTRIM(JA1_CODINS),ALLTRIM(JA1_NOME),ALLTRIM(JA1_STATUS),ALLTRIM(Posicione("JAH",1,xFilial("JAH")+ACAWIESP->JAX_CODCUR,"JAH_DESC"))})
	ACAWIESP->(dbskip())
Enddo
CLOSE QUERY "ACAWIESP"
Dbselectarea("JA2")

Return aRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWLGAB  ºAutor  ³WILKER A VALLADARES º Data ³  29/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA GABARITOS                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso - Codigo do Processo Seletivo                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código do Gabarito                       º±±
±±º          ³ aRet - aRet[n][2] Descricao do Gabarito                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWLGAB(cProcesso)
// guarda ambiente anterior
Local nOrder  := JAL->(indexord())
Local aRet    := {} // retorno da funcao

// ordem por descricao ( gabarito )
JAL->(dbSetorder(2))

JAL->(dbgotop())
While JAL->JAL_FILIAL == xFilial("JAL") .and.  ! JAL->(EOF())
	AADD(aRet,{ALLTRIM(JAL->JAL_CODIGO),ALLTRIM(JAL->JAL_DESC)})
	JAL->(dbskip())
End

// restaurar ambiente anterior
JAL->(dbSetOrder(nOrder))
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWLRES  ºAutor  ³WILKER A VALLADARES º Data ³  29/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA RESPOSTAS DO GABARITO                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso  - Codigo do Processo Seletivo                   º±±
±±º          ³ cFase      - Codigo da Fase                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Codigo da Questao                        º±±
±±º          ³ aRet - aRet[n][2] Codigo da Resposta                       º±±
±±º          ³ aRet - aRet[n][3] Percentual de Acerto                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION ACAWLRES(cProcesso,cFase,cDtProva,cGab)
// guarda ambiente anterior
Local aArea      := GetArea()
Local aRet       := {} // retorno da funcao
Local cCodGab    := "" // codigo do gabarito
Local dDtIni     := ""
Local cHrIni     := ""
Local cHoraAtual := ""
Local bExibe     := .T.

Default cGab 	 := "" 

cProcesso   := Padr(cProcesso,TamSx3("JAI_CODIGO")[1])
cFase       := Padr(cFase,TamSx3("JAI_FASE")[1])
cHoraAtual  := substr( time(), 1, 5 )

JAI->(dbsetorder(1))//JAI_FILIAL+JAI_CODIGO+JAI_FASE+DTOS(JAI_DTNOR)+JAI_CODGAB+JAI_HRNDE
if JAI->( dbseek(xFilial("JAI")+cProcesso+cFase+cDtProva+cGab) )
	cCodGab := ALLTRIM(JAI->JAI_CODGAB)
	dDtIni  := JAI->JAI_DTIGB
	cHrIni  := JAI->JAI_HRIGB

	// ordem por descricao ( gabarito )
	JAN->(dbSetorder(1))

	// pesquisa
	if JAN->( dbSeek(xFilial("JAN")+cCodGab)   )
		While JAN->JAN_FILIAL == xFilial("JAN") .and. ALLTRIM(JAN->JAN_CODGAB) == ALLTRIM(cCodGab)  .and.  ! JAN->(EOF())

			if Empty(dDtIni)
				bExibe := .T.
			elseif dDtIni <= date()   // esta dentro do periodo ou a data esta em branco
				bExibe := .T.
				// verifica hora de fechamento - publicacao na internet :::::
				if dDtIni == date() .AND. cHoraAtual <= cHrIni
					bExibe := .F.   // ...::: NAO EXIBIR
				endif
			else
				bExibe := .F.
			endif

			if JAN->JAN_PERC = 100 .AND. bExibe // montar no array somente com 100%
				AADD(aRet,{ALLTRIM(JAN->JAN_CODQUE),ALLTRIM(JAN->JAN_CODRES),JAN->JAN_PERC})
			endif

			JAN->(dbskip())
		End
	endif
endif

// restaurar ambiente anterior
Restarea(aArea)
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWLFAS  ºAutor  ³WILKER A VALLADARES º Data ³  29/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ LISTA AS FASES DISPONIVEIS PARA DETERMINADO PROCESSO       º±±
±±º          ³ SELETIVO                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProcesso  - Codigo do Processo Seletivo                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Codigo da Fase                           º±±
±±º          ³ aRet - aRet[n][2] Descricao da Fase                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWLFAS(cProcesso)
// guarda ambiente anterior
Local aRet    := {} // retorno da funcao
Local cFasAnt := ""
Local cGabAnt := ""
Local cDesGab := ""

cProcesso := Padr(cProcesso,TamSx3("JAI_CODIGO")[1])

DbSelectArea("JAI")
JAI->(dbsetorder(1))

if JAI->( dbseek(xFilial("JAI")+cProcesso) )
	While JAI->JAI_FILIAL == xFilial("JAI") .and. ALLTRIM(JAI->JAI_CODIGO) == ALLTRIM(cProcesso)  .and.  ! JAI->(EOF())
		if cFasAnt <> JAI->JAI_FASE .OR. cGabAnt <> JAI->JAI_CODGAB
			cDesGab := Posicione("JAL",1,xFilial("JAL")+JAI->JAI_CODGAB,"JAL_DESC")
			AADD(aRet,{ALLTRIM(JAI->JAI_FASE),ALLTRIM(Tabela("F6",JAI->JAI_FASE,.F.))+" - "+cDesGab, JAI->JAI_DTNOR, JAI->JAI_CODGAB })
		endif
		
		cFasAnt := JAI->JAI_FASE
		cGabAnt  := JAI->JAI_CODGAB
		JAI->(dbskip())
	End
endif

Return aRet

// Funções temporaria para preenchimento das tabelas de Regra (JDG, JDH)
Function cadregra()
axcadastro("JDG", STR0044) //"Cadastro de regras"
return
Function cadregmenu()
axcadastro("JDH", STR0044) //"Cadastro de regras"
return

/* funcao temporaria para atualizacao das senhas na tabela de funcionarios */
Web Function UpSRA()
Local aArea := GetArea()
Local cMsg  := STR0045 //"funcao executada"
Local nAcao := Val(HttpGet->action)

SRA->(dbgotop())
While ! SRA->(Eof())
	
	if Reclock("SRA",.F.)
		SRA->RA_SENHA := EMBARALHA(ALLTRIM(RA_SENHA),nAcao)
	endif
	
	SRA->(dbskip())
Enddo

if nAcao == 0
	cMsg := cMsg + STR0046 //" [ embaralha ] "
elseif nAcao == 1
	cMsg := cMsg + STR0047 //" [ desembaralha ] "
endif
Restarea(aArea)
return cmsg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcawGrvAluºAutor  ³HARLEY CABRAL       º Data ³  07/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ATUALIZA (ALTERA) OS DADOS DO USUARIO (JA2)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cNumRa     - Numero do Ra do Aluno                         º±±
±±º          ³ aDadosJA2  - Array com os nomes, e conteudo dos campos paraº±±
±±º          ³                atualizacao                                 º±±
±±º          ³ nTipo      - Tipo de atualização a ser realizada           º±±
±±º          ³    1 - Atualizacao de dados cadastrais                     º±±
±±º          ³    2 - Atualizacao de endereço residencial                 º±±
±±º          ³    3 - Atualizacao de endereço de cobrança                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ cRet - Descrição do erro                                   º±±
±±º          ³    "" - Atualizacao efetuada com sucesso                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Web Function AcawGrvAlu(cNumRa, aDadosJA2, nTipo)
Local cRet := ""
Local nPos1 := 0
Local aCep := {}
Local bError := .F.

Default cNumRa := ""
Default aDadosJA2 := {}
Default nTipo := 0

DbSelectArea("JA2")
DbSetOrder(1)

/* Verifica se o RA existe mesmo */
If DbSeek(xFilial("JA2")+cNumRa)
	If RecLock("JA2", .f.)
		Do Case
			Case nTipo == 1
				// CGC passa a ser .t. como default pois nem sempre eh passado pelo site
				lCGC := .t.
				nPos1 := aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CPF" } )
				If nPos1 > 0
					cCGC := aDadosJa2[nPos1][2]
					If CGC(cCGC,"M->cCGC")
						// Executa o code-block de gravacao de campos
						// passando como parametro o array multi-fimensional
						// no formato array[n][1] Nome do CAmpo , [n][2] Conteudo Caracter
						// O Code-block recebe cada linha do array em x , e passa como
						// parametros para a strfieldput() x[1] , x[2]
						aEval( aDadosJA2 , { | x | StrFieldPut( x[1] , x[2] ) } )
					Else
						cRet := "CPF inválido!"
					Endif
				Else
					// Se não encontrar o CPF na lista de HttpPosts, é porque o CPF nao esta podendo
					// ser alterado. Ainda assim, grava os demais campos.
					aEval( aDadosJA2 , { | x | StrFieldPut( x[1] , x[2] ) } )
				EndIf
				
			Case nTipo == 2
				// Atualizando dados do endereço residencial
				
				nPos1 := aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CEP" } )
				
				aCep  := Cep(aDadosJa2[nPos1][2],5)
				
				JA2->JA2_NUMEND := ACWQryStr("JA2_NUMEND", aDadosJa2)
				JA2->JA2_COMPLE := ACWQryStr("JA2_COMPLE", aDadosJa2)
				JA2->JA2_CEP    := ACWQryStr("JA2_CEP"   , aDadosJa2)
				
				If !Empty(Alltrim(aCep[1]))
					// Pego dados da tabela de CEP e ignoro o que o usuario digitou
					JA2->JA2_END	:= aCEP[1]
					JA2->JA2_BAIRRO	:= aCEP[2]
					JA2->JA2_CIDADE	:= aCEP[3]
					JA2->JA2_EST	:= aCEP[4]
				Else
					// verifica se eh cep de cidade
					if  Empty(aCep[3]) // nao existe na base de cep
						bError := .T.
					else 				// Não encontrado logradouro na tabela de CEP, usando o que o usuario digitou - cep valido
						JA2->JA2_END	:= ACWQryStr("JA2_END", aDadosJa2)
						JA2->JA2_BAIRRO	:= ACWQryStr("JA2_BAIRRO", aDadosJa2)
						JA2->JA2_CIDADE	:= aCEP[3]
						JA2->JA2_EST	:= aCEP[4]
					endif
				EndIf
				
				// Se os dados de cobrança estiverem em branco, copio os dados residenciais
				If Empty(JA2->JA2_ENDCOB)
					JA2->JA2_ENDCOB	:= JA2->JA2_END
					JA2->JA2_BAICOB	:= JA2->JA2_BAIRRO
					JA2->JA2_CIDCOB	:= JA2->JA2_CIDADE
					JA2->JA2_ESTCOB	:= JA2->JA2_EST
					JA2->JA2_NUMCOB := JA2->JA2_NUMEND
					JA2->JA2_COMCOB := JA2->JA2_COMPLE
					JA2->JA2_CEPCOB := JA2->JA2_CEP
				Endif
				
			Case nTipo == 3
				// Atualizando dados do endereço de cobrança
				
				nPos1 := aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CEPCOB" } )
				
				aCep  := Cep(aDadosJa2[nPos1][2],5)
				
				JA2->JA2_NUMCOB := ACWQryStr("JA2_NUMCOB", aDadosJa2)
				JA2->JA2_COMCOB := ACWQryStr("JA2_COMCOB", aDadosJa2)
				JA2->JA2_CEPCOB := ACWQryStr("JA2_CEPCOB", aDadosJa2)
				
				If !Empty(aCep[1])
					// Pego dados da tabela de CEP e ignoro o que o usuario digitou
					JA2->JA2_ENDCOB	:= aCEP[1]
					JA2->JA2_BAICOB	:= aCEP[2]
					JA2->JA2_CIDCOB	:= aCEP[3]
					JA2->JA2_ESTCOB	:= aCEP[4]
				Else  // verifica se eh cep de cidade
					
					if  Empty(aCep[3]) // nao existe na base de cep
						bError := .T.
					else
						// Não encontrado na tabela de CEP, usando o que o usuario digitou
						JA2->JA2_ENDCOB	:= ACWQryStr("JA2_ENDCOB", aDadosJa2)
						JA2->JA2_BAICOB	:= ACWQryStr("JA2_BAICOB", aDadosJa2)
						JA2->JA2_CIDCOB	:= aCep[3]
						JA2->JA2_ESTCOB	:= aCep[4]
					endif
				EndIf
				
			Otherwise
				cRet := STR0048 //"Falha na gravação dos dados!"
				
		EndCase
		
		if ! bError
			JA2->(MsUnlock())
		else
			cRet := STR0049 //" CEP - Não encontrado na base "
		endif
		
	Else
		cRet := STR0051 //"Falha na gravação dos dados!"
	Endif
	
Else
	cRet := STR0051 //"Falha na gravação dos dados!"
Endif
Return cRet



//*********************************************************
//* Função: Tela de envio de email de confirmacao de insc *
//* vestibular                                            *
//* Autor.: Wilker Alessandro Valladares                  *
//* Data..: 21/05/2002                                    *
//*********************************************************

Web Function vest_emi(aParms,cInsc)
Local     cSmtp		  := ""
Local     cConta	  := ""
Local     cCorpo      := ""
Local     cSenha	  := ""
Local     cEmailFrom  := ""
Local     cEmailTo	  := ""
Local     cRet        := ""

Private   cTitulo	  := ""
Private   aParametros := aParms
Private   Inscricao   := cInsc


// configuracao do email
// :::::::::::::::::::::::::::::::::::::::::::::::::::::::::
cSmtp      := GetMv("MV_RELSERV")
cConta     := GetMv("MV_RELACNT")
cSenha     := GetMv("MV_RELPSW")
cEmailfrom := GetMv("MV_RELACNT")

cTitulo    := STR0052 //"CONFIRMAÇÃO DA INSCRICAO VESTIBULAR"
cEmailTo   := ACWQryStr("JA1_EMAIL",aParms)

if LEN(cEmailto) == 0
	cRet := "-10"
	Return cRet
endif
//*********************************************
//*	Corpo do E-mail                           *
//*********************************************
HTTPSetPart(.F.)
cCorpo := ExecInPage("ves_emic")
HTTPSetPart(.T.)

cRet := w_Envmail(cSmtp,cConta,cSenha,cEmailFrom,cEmailTo,cTitulo,cCorpo)
Return cRet


// 00002 - SEGUNDA OPCAO DE FUNCAO
//*********************************************************
//* Função: Tela de envio de email de confirmacao de insc *
//* vestibular                                            *
//* Autor.: Wilker Alessandro Valladares                  *
//* Data..: 21/05/2002                                    *
//*********************************************************

Web Function vest_eml(cInsc,aOpcoes,cBoleto,cTipo)
Local     cSmtp		  := ""
Local     cConta	  := ""
Local     cCorpo      := ""
Local     cSenha	  := ""
Local     cEmailFrom  := ""
Local     cEmailTo	  := ""
Local     cRet        := ""
Local     cDescProc   := ""
Local     cBCC         := ""

Private   cTitulo	  := ""
Private   Inscricao   := cInsc
Private   aCursos     := aOpcoes
Private   cChave      := cBoleto
Private   cFree       := "" // verifica se eh inscricao paga sim ou nao

Default   cTipo       := "N"

// carrega variavel private para ser usada no aph - modelo email
cFree := cTipo


// configuracao do email
// :::::::::::::::::::::::::::::::::::::::::::::::::::::::::
cSmtp      := GetMv("MV_RELSERV")
cConta     := GetMv("MV_RELACNT")
cSenha     := GetMv("MV_RELPSW")
cEmailfrom := GetMv("MV_RELACNT")

cTitulo    := STR0053 //"CONFIRMAÇÃO - "

//*********************************************
//*	Corpo do E-mail                           *
//*********************************************
HTTPSetPart(.F.)

dbselectarea("JA1")
dbsetorder(1)

if JA1->(dbseek(xFilial("JA1")+cInsc))
	//pegar a descricao do processo seletivo e a fase atual
	cDescProc  := Alltrim(Posicione("JA6",1,xFilial("JA6")+JA1->JA1_PROSEL,"JA6_DESC"))
	
	cTitulo    += cDescProc + STR0054 + cInsc //" - INSCRIÇÃO Nº "
	
	cEmailTo   := ALLTRIM(JA1->JA1_EMAIL)
	
	// copia oculta
	cBCC        := ALLTRIM(Posicione("JA6",1,xFilial("JA6")+JA1->JA1_PROSEL,"JA6_EMAIL"))
	cCorpo     := ExecInPage("ves_emcd")
	
	HTTPSetPart(.T.)
	cRet := w_Envmail(cSmtp,cConta,cSenha,cEmailFrom,cEmailTo,cTitulo,cCorpo,,cBCC)
else
	cRet := "-10" // erro nao achou
endif
Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWENTIDAD ºAutor  ³WILKER A VALLADARES º Data ³  18/10/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ COMBO ENTIDADE ANTERIOR                                    º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ void                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código do Local                          º±±
±±º          ³ aRet - aRet[n][2] Descricao do Local                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWENTIDAD(cBusca)
Local   aRet    := {} // retorno da funcao
Local   cQuery  := ""
Local   nConta  := 0
Default cBusca  := ""


if Len(cBusca) >= 0 .and. Len(cBusca) <=2
	
	AADD(aRet,{"ERRO","Por favor, detalhe a sua pesquisa"})
	
else
	
	cQuery := " SELECT JCL_CODIGO, JCL_NOME "
	cQuery += " from " + RetSqlName("JCL")+" JCL "
	cQuery += " where "
	cQuery += " JCL.D_E_L_E_T_ <> "+ valtosql( "*" )
	cQuery += " AND "
	
	if !Empty(cBusca)
		cQuery += " ( JCL_NOME LIKE '%"+UPPER(ALLTRIM(STRTRAN(cBusca,"'"," ")))+"%' OR JCL_NOME LIKE '%OUTROS%'  )"
	else
		cQuery += "  JCL_NOME LIKE '%OUTROS%' "
	endif
	cQuery += " ORDER BY JCL_NOME "
	
	OPEN QUERY cQuery ALIAS "CURENTID"
	
	While ! CURENTID->(Eof())
		nConta++
		AADD(aRet,{ALLTRIM(CURENTID->JCL_CODIGO),ALLTRIM(CURENTID->JCL_NOME)})
		
		if nConta > 10
		   Exit
		endif
		
		CURENTID->(dbskip())
	End
	
Endif

if nConta == 0 .AND. Len(aRet) == 0
	AADD(aRet,{"ERRO","Por favor, detalhe a sua pesquisa"})
endif
CLOSE QUERY "CURENTID"
Dbselectarea("JA2")

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DELASPA     ºAutor  ³WILKER A VALLADARES º Data ³  01/11/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ RETIRAR ASPAS                                              º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cTexto                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ cRet - Texto sem as aspas                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


FUNCTION DEL_ASPA(cTexto)
Local cRetorno := ""
cRetorno := STRTRAN(cTexto,"'","")
cRetorno := STRTRAN(cRetorno,'"','')
RETURN cRetorno




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CANDOPC ºAutor  ³WILKER A VALLADARES   º Data ³  01/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MOSTRA AS SELECOES DOS CANDIDATOS                          º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Codigo de Inscricao do Candidato                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Código do Curso                          º±±
±±º          ³ aRet - aRet[n][2] Descricao do Curso                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION CANDOPC(cInscricao)
// guarda ambiente anterior
Local nOrder  := JAX->(indexord())
Local cTurno  := ""
Local aRet    := {}

cInscricao := Padr(cInscricao,TamSx3("JA1_CODINS")[1])

// ordem por codigo ( processo seletivo )
JAX->(dbSetorder(1))

// gravar array de retorno
JAX->(dbSeek(xFilial("JAX")+cInscricao)) // posicionar no processo corrente

// inserir linha default para combobox
While JAX->JAX_FILIAL == xFilial("JAX") .and. ALLTRIM(JAX->JAX_CODCAN) == ALLTRIM(cInscricao)  .and.  ! JAX->(EOF())
	
	cTurno := Posicione("JAH",1,xFilial("JAX")+JAX->JAX_CODCUR,"JAH_TURNO")
	
	AADD(aRet,{ALLTRIM(JAX->JAX_CODCUR),;
	Alltrim(Posicione("JAH",1,xFilial("JAH")+JAX->JAX_CODCUR,"JAH_DESC")),;
	Alltrim(Tabela("F5",cTurno,.F.))	 })
	
	JAX->(dbskip())
End
// restaurar ambiente anterior
JAX->(dbSetOrder(nOrder))
Return aRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWPLCTO ºAutor  ³WILKER A VALLADARES º Data ³  05/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ RETORNO DAS DATAS DO PERIODO DE LANCAMENTO DE NOTAS        º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Codigo do Curso                                            º±±
±±º          ³ Codigo do Periodo                                          º±±
±±º          ³ Codigo da Disciplina                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Data Inicial                             º±±
±±º          ³ aRet - aRet[n][2] Data Final                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACAWPLCTO(cCurso,cPeriodo,cDisciplina,cTurma, cHabili)

Local    aArea := GetArea()
Local    aRet  := {} // retorno das datas

Default  cDisciplina := ""
Default  cTurma      := ""
Default  cHabili     := Padr(cHabili,TamSx3("JC7_HABILI")[1]) 

cCurso      := Padr(cCurso,TamSx3("JBL_CODCUR")[1])
cPeriodo    := Padr(cPeriodo,TamSx3("JBL_PERLET")[1])
cDisciplina := Padr(cDisciplina,TamSx3("JBL_CODDIS")[1])
cTurma      := Padr(cTurma,TamSx3("JBL_TURMA")[1])


JBL->(dbsetorder(4))
if JBL->(dbseek(xFilial("JBL")+cDisciplina+cCurso+cPeriodo+cHabili+cTurma))
	if Empty(JBL->JBL_DATA1) .AND. Empty(JBL->JBL_DATA2)
		JAR->(dbsetorder(1))
		if JAR->(dbseek(xFilial("JAR")+cCurso+cPeriodo+cHabili))
			AADD(aRet,JAR->JAR_DATA1)
			AADD(aRet,JAR->JAR_DATA2)
		endif
	else
		AADD(aRet,JBL->JBL_DATA1)
		AADD(aRet,JBL->JBL_DATA2)
	endif
endif

RestArea(aArea)
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWCOMP ºAutor  ³WILKER A VALLADARES  º Data ³  05/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ COMPARECEU SIM/NAO NA AVALIACAO                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Codigo do Curso                                            º±±
±±º          ³ Codigo do Periodo                                          º±±
±±º          ³ Codigo da Disciplina                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ aRet - aRet[n][1] Data Inicial                             º±±
±±º          ³ aRet - aRet[n][2] Data Final                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 WEB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION ACAWCOMP(cCurso,cPeriodo,cTurma,cDisciplina,cRA, cHabili)
Local cRetorno := "N"
Local aArea       := GetArea()

cCurso      := Padr(cCurso     ,TamSx3("JBS_CODCUR")[1] )
cPeriodo    := Padr(cPeriodo   ,TamSx3("JBS_PERLET")[1] )
cTurma      := Padr(cTurma     ,TamSx3("JBS_TURMA")[1]  )
cDisciplina := Padr(cDisciplina,TamSx3("JBS_CODDIS")[1] )
cRA         := Padr(cRa        ,TamSx3("JBS_NUMRA")[1]  )        
Default cHabili     := Padr(cHabili    ,TamSx3("JBS_HABILI")[1]  )        


JBS->(dbsetorder(3))
if JBS->(dbSeek(xFilial("JBS")+cCurso+cPeriodo+cHabili+cTurma+cDisciplina+cRA ) )
	cRetorno :=  ALLTRIM(JBS->JBS_COMPAR)
endif

RestArea(aArea)
RETURN cRetorno


Function NoMask(cString)
Local cValidos := '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ-'
Local cRet := ''
Local nI
For nI := 1 to len(cString)
	IF substr(cString,nI,1) $ cValidos
		cRet += substr(cString,nI,1)
	Endif
Next
Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RetAluDi    ³ Autor ³ Harley Cabral       ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna lista de alunos para a disciplina                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³ cCodProf -> Código do professor                             ³±±
±±³          ³ cCodLoc  -> Código da localidade                            ³±±
±±³          ³ cCodCur  -> Código do curso                                 ³±±
±±³          ³ cPeriodo -> Código do periodo                               ³±±
±±³          ³ cTurma   -> Código da turma                                 ³±±
±±³          ³ cDicip   -> Código da disciplica                            ³±±
±±³          ³ cNumRa   -> Código do RA do aluno (opcional)                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet                                                        ³±±
±±³          ³   [01] = (JC7_TURMA)  Ra do aluno                           ³±±
±±³          ³   [02] = (JA2_NOME)   Nome do aluno                         ³±±
±±³          ³   [03] = (JC7_CODCUR / JC7_OUTCUR) Codigo do curso          ³±±
±±³          ³   [04] = (JC7_PERLET / JC7_OUPER) Periodo letivo            ³±±
±±³          ³   [05] = (JC7_TURMA / JC7_OUTTUR)  Turma                    ³±±
±±³          ³   [06] = (JC7_DISCIP) Disciplina                            ³±±
±±³          ³   [07] = Disciplina cursada como DP (1/2)                   ³±±
±±³          ³   [08] = (JC7_SITUAC) Situação                              ³±±
±±³          ³   [09] = (JC7_SITDIS) Situação da disciplina                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Web Function RetAluDi(cCodProf, cCodLoc, cCodCur, cPeriodo, cTurma, cDicip, cNumRa, cHabili)

Local cQuery	:= ""
Local aRet		:= {}
Local aRa		:= {}
Local nTam		:= 0
Local x
Default cNumRa 	:= ""
Default cHabili	:= Padr(cHabili,TamSx3("JC7_HABILI")[1])  

cNumRa := StrTran(cNumRa, "'", "")
cNumRa := StrTran(cNumRa, '"', "")
cNumRa := StrTran(cNumRa, ";", ",")
aRa := Separa(Alltrim(cNumRa),",",.t.)
nTam := Len(aRa)

cQuery := " SELECT "
cQuery += " DISTINCT "
cQuery += " JC7.JC7_NUMRA, JA2.JA2_NOME, JA2.JA2_EMAIL, JC7.JC7_CODCUR, JC7.JC7_PERLET,JC7.JC7_HABILI, "
cQuery += " JC7.JC7_TURMA, JC7.JC7_DISCIP, JC7.JC7_SITDIS, JC7.JC7_SITUAC, "
cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT "
cQuery += " FROM "
cQuery += " "+RETSQLNAME("JC7")+" JC7, "
cQuery += " "+RETSQLNAME("JA2")+" JA2, "
cQuery += " "+RETSQLNAME("JBL")+" JBL, "
cQuery += " "+RETSQLNAME("JBE")+" JBE  "
cQuery += " WHERE "

If nTam > 0
	cQuery += " JC7.JC7_NUMRA IN ( "
	For x := 1 to nTam
		cQuery += "'" + Alltrim(aRa[x]) + "'"
		cQuery += iif(x <> nTam, ",", "")
	Next
	cQuery += " ) AND "
Endif

//cQuery+= " JBL.JBL_MATPRF = '"+cCodProf+"' AND "
If !Empty(cCodLoc)
	cQuery += " JC7.JC7_CODLOC = '"+cCodLoc+"'  AND "
EndIf

cQuery += " JC7.JC7_FILIAL = '"+xFilial("JBQ")+"' AND JC7.D_E_L_E_T_ <> '*' AND "
cQuery += " JBL.JBL_FILIAL = '"+xFilial("JBQ")+"' AND JBL.D_E_L_E_T_ <> '*' AND "
cQuery += " JA2.JA2_FILIAL = '"+xFilial("JA2")+"' AND JA2.D_E_L_E_T_ <> '*' AND "
cQuery += " JBE.JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE.D_E_L_E_T_ <> '*' AND "

// Que não seja dependencia
cQuery += " JC7.JC7_OUTCUR = '' AND "
cQuery += " JC7.JC7_OUTPER = '' AND "
cQuery += " JC7.JC7_OUTTUR = '' AND "
cQuery += " JC7.JC7_OUTHAB = '' AND "

cQuery += " JBE.JBE_CODCUR = JBL.JBL_CODCUR AND  "
cQuery += " JBE.JBE_PERLET = JBL.JBL_PERLET AND  "
cQuery += " JBE.JBE_HABILI = JBL.JBL_HABILI AND  "
cQuery += " JBE.JBE_TURMA = JBL.JBL_TURMA   AND   "

cQuery += " JC7.JC7_CODCUR = '"+cCodCur+"'  AND "
cQuery += " JC7.JC7_PERLET = '"+cPeriodo+"' AND "
cQuery += " JC7.JC7_HABILI = '"+cHabili+"' AND "
cQuery += " JC7.JC7_TURMA  = '"+cTurma+"'   AND "
cQuery += " JC7.JC7_DISCIP = '"+cDicip+"'   AND "

cQuery += " JC7.JC7_SITUAC IN ('1','2','3','4','5','6','7') AND "
cQuery += " JC7.JC7_SITDIS IN ('001','002','006','010') AND "
cQuery += " JC7.JC7_NUMRA  = JA2.JA2_NUMRA  AND "

cQuery += " JBE.JBE_NUMRA = JC7.JC7_NUMRA    AND "
cQuery += " JBE.JBE_CODCUR = JC7.JC7_CODCUR  AND "
cQuery += " JBE.JBE_PERLET = JC7.JC7_PERLET  AND "
cQuery += " JBE.JBE_HABILI = JC7.JC7_HABILI  AND "
cQuery += " JBE.JBE_TURMA = JC7.JC7_TURMA    AND "
cQuery += " JBE.JBE_ATIVO = "+valtosql("1")+" AND "
cQuery += " JBE.JBE_SITUAC = "+valtosql("2")+" "

cQuery += " ORDER BY  JC7.JC7_SITDIS, JA2.JA2_NOME, JC7.JC7_DISCIP "

OPEN QUERY cQuery ALIAS "CurAluDi"
While !(CurAluDi->(Eof()))	
	
	Aadd(aRet, { ;
	CurAluDi->JC7_NUMRA,   ; // [01]
	CurAluDi->JA2_NOME,    ; // [02]
	CurAluDi->JC7_CODCUR,  ; // [03]
	CurAluDi->JC7_PERLET,  ; // [04]
	CurAluDi->JC7_TURMA,   ; // [05]
	CurAluDi->JC7_DISCIP,  ; // [06]
	"1",				   ; // [07]
	CurAluDi->JC7_SITUAC,  ; // [08]
	CurAluDi->JC7_SITDIS,  ; // [09]
	CurAluDi->JC7_MEDFIM,  ; // [10]
	CurAluDi->JC7_MEDANT,  ; // [11]
	CurAluDi->JA2_EMAIL ,  ; // [12]  
	CurAluDi->JC7_HABILI   ; // [13]
	})
	CurAluDi->(DbSkip())
End
CLOSE QUERY "CurAluDi"
Dbselectarea("JA2")

// Repito a operação para alunos cursando dependência


cQuery := " SELECT "
cQuery += " DISTINCT "
cQuery += " JC7.JC7_NUMRA, JA2.JA2_NOME, JA2.JA2_EMAIL, JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, "
cQuery += " JC7.JC7_OUTTUR, JC7.JC7_DISCIP, JC7.JC7_SITDIS, JC7.JC7_SITUAC, "
cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT "
cQuery += " FROM "
cQuery += " "+RETSQLNAME("JC7")+" JC7, "
cQuery += " "+RETSQLNAME("JA2")+" JA2, "
cQuery += " "+RETSQLNAME("JBL")+" JBL, "
cQuery += " "+RETSQLNAME("JBE")+" JBE  "
cQuery += " WHERE "

If nTam > 0
	cQuery += " JC7.JC7_NUMRA IN ( "
	For x := 1 to nTam
		cQuery += "'" + Alltrim(aRa[x]) + "'"
		cQuery += iif(x <> nTam, ",", "")
	Next
	cQuery += " ) AND "
Endif

cQuery+= " JBL.JBL_MATPRF = '"+cCodProf+"' AND "
If !Empty(cCodLoc)
	cQuery += " JC7.JC7_CODLOC = '"+cCodLoc+"'  AND "
EndIf

cQuery += " JC7.JC7_FILIAL = '"+xFilial("JBQ")+"' AND JC7.D_E_L_E_T_ <> '*' AND "
cQuery += " JBL.JBL_FILIAL = '"+xFilial("JBQ")+"' AND JBL.D_E_L_E_T_ <> '*' AND "
cQuery += " JA2.JA2_FILIAL = '"+xFilial("JA2")+"' AND JA2.D_E_L_E_T_ <> '*' AND "
cQuery += " JBE.JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE.D_E_L_E_T_ <> '*' AND "

// Que SEJA dependencia
cQuery += " JC7.JC7_OUTCUR = '"+cCodCur+"' AND "
cQuery += " JC7.JC7_OUTPER = '"+cPeriodo+"' AND "
cQuery += " JC7.JC7_OUTHAB = '"+cHabili+"' AND "
cQuery += " JC7.JC7_OUTTUR = '"+cTurma+"' AND "
cQuery += " JC7.JC7_DISCIP = '"+cDicip+"'   AND "
cQuery += " JC7.JC7_SITUAC IN ('1','2','3','4','5','6') AND "
cQuery += " JC7.JC7_SITDIS IN ('001','002','006','010') AND "

cQuery += " JC7.JC7_NUMRA  = JA2.JA2_NUMRA  AND "

cQuery += " JBE.JBE_NUMRA = JC7.JC7_NUMRA    AND "
cQuery += " JBE.JBE_CODCUR = JC7.JC7_CODCUR AND  "
cQuery += " JBE.JBE_PERLET = JC7.JC7_PERLET AND  "
cQuery += " JBE.JBE_HABILI = JC7.JC7_HABILI AND  "
cQuery += " JBE.JBE_TURMA = JC7.JC7_TURMA   AND   "
cQuery += " JBE.JBE_ATIVO = "+valtosql("1")+" AND "
cQuery += " JBE.JBE_SITUAC = "+valtosql("2")+" AND "

cQuery += " JBL.JBL_CODCUR = JC7.JC7_OUTCUR  AND "
cQuery += " JBL.JBL_PERLET = JC7.JC7_OUTPER  AND "
cQuery += " JBL.JBL_HABILI = JC7.JC7_OUTHAB  AND "
cQuery += " JBL.JBL_TURMA = JC7.JC7_OUTTUR "

cQuery += " ORDER BY  JC7.JC7_SITDIS, JA2.JA2_NOME, JC7.JC7_DISCIP "

OPEN QUERY cQuery ALIAS "CurAluDi"

While !(CurAluDi->(Eof()))
	
	Aadd(aRet, { ;
	CurAluDi->JC7_NUMRA,   ; // [01]
	CurAluDi->JA2_NOME,    ; // [02]
	CurAluDi->JC7_OUTCUR,  ; // [03]
	CurAluDi->JC7_OUTPER,  ; // [04]
	CurAluDi->JC7_OUTTUR,  ; // [05]
	CurAluDi->JC7_DISCIP,  ; // [06]
	"2",				   ; // [07]
	CurAluDi->JC7_SITUAC,  ; // [08]
	CurAluDi->JC7_SITDIS,  ; // [09]
	CurAluDi->JC7_MEDFIM,  ; // [10]
	CurAluDi->JC7_MEDANT,  ; // [11]
	CurAluDi->JA2_EMAIL ,  ; // [12]
	CurAluDi->JC7_OUTHAB   ; // [13] 
	})
	CurAluDi->(DbSkip())
End
CLOSE QUERY "CurAluDi"
Dbselectarea("JA2")


Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RetHISTWEB³ Autor ³ WILKER A VALLADARES ³ Data ³ 27/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a grade para o historico parcial do site            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³ cNumRA   -> Numero do RA                                    ³±±
±±³          ³ cCodCur  -> Código do Curso                                 ³±±
±±³          ³ cDiscip  -> Código da Disciplina                            ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Web Function RetHISTWEB(cNumRA, cCodCur, cDiscip, cHabili)
Local cQuery := ""
Local aRet := {}   
Local cCritPer 	:= ""  
Local cPerLet   := ""
Local aEncNot   := {}
Local nPosDis   := 0
Local lACAWHist := ExistBlock("ACAWHist")
Local cSeq 		:= ""
Local cJBEAtivo := ""
Local lSequece  := JBE->( FieldPos("JBE_SEQ") ) > 0

Default cHabili:= Padr(cHabili,TamSx3("JC7_HABILI")[1])    

// ponto de entrada para filtrar periodos dentro do historico parcial - web
if ExistBlock("ACAWFPHP")
   cCritPer := u_ACAWFPHP()                                                   
endif

cQuery := " SELECT DISTINCT JC7.JC7_NUMRA, JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, JC7.JC7_DISCIP, JC7.JC7_SITUAC, JC7.JC7_MEDFIM, JC7.JC7_MEDCON " +CHR(13)+CHR(10)
if lSequece
	cQuery += " , JC7.JC7_SEQ"
endif
cQuery += " FROM "+RETSQLNAME("JC7")+" JC7 "+CHR(13)+CHR(10)
cQuery += " WHERE JC7.D_E_L_E_T_ <> "+valtosql("*")+CHR(13)+CHR(10)
cQuery += " AND JC7.JC7_FILIAL =  "+valtosql( xFilial("JC7")  )+CHR(13)+CHR(10)
cQuery += " AND JC7.JC7_DISDP = '"+Space(TamSx3("JC7_DISDP")[1])+"' "

if !Empty(cNumRA)
	cQuery += " AND   JC7.JC7_NUMRA = "+valtosql(cNumRa)+CHR(13)+CHR(10)
endif

if !Empty(cCodCur)
	cQuery += " AND   JC7.JC7_CODCUR = "+valtosql(cCodCur)+CHR(13)+CHR(10)
endif

if !Empty(cDiscip)
	cQuery += " AND   JC7.JC7_DISCIP = "+valtosql(cDiscip)+CHR(13)+CHR(10)
endif

// adicionar perlets caso tenha algum ponto de entrada                 
if !Empty(cCritPer)
	cQuery += " AND   JC7.JC7_PERLET IN( "+ cCritPer +")"+CHR(13)+CHR(10)
endif
if !Empty(cHabili)
	cQuery += " AND   JC7.JC7_HABILI = "+valtosql(cHabili)+CHR(13)+CHR(10)
endif
cQuery += " ORDER BY JC7.JC7_NUMRA, JC7.JC7_CODCUR, JC7.JC7_DISCIP, JC7.JC7_PERLET "

OPEN QUERY cQuery ALIAS "HISTWEB"

While ! HISTWEB->(Eof())

	dbSelectArea("JBE")
	dbSetOrder(1)
	dbSeek(xFilial("JBE")+HISTWEB->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA))
	while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+HISTWEB->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) )
		if lSequece .and. JBE->JBE_SEQ > cSeq
			cSeq := JBE->JBE_SEQ
			cJBEAtivo := JBE->JBE_ATIVO
		else
			cJBEAtivo := JBE->JBE_ATIVO
		endif
		JBE->( dbSkip() )
	end
	
	
	If cJBEAtivo == "3" .or. (lSequece .and. cSeq <> HISTWEB->JC7_SEQ) //3=Transferência Interna
		HISTWEB->(dbSkip())
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Encerra as notas do aluno antes de disponibilizar as notas do aluno ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if HISTWEB->JC7_PERLET # cPerLet
		cPerLet := HISTWEB->JC7_PERLET
		aEncNot := ACEncNota( HISTWEB->JC7_NUMRA, HISTWEB->JC7_CODCUR, cPerLet, HISTWEB->JC7_TURMA )
	endif

	nPosDis := aScan( aEncNot, { |x| x[4] == HISTWEB->JC7_DISCIP } )

	Aadd(aRet, { ;
	HISTWEB->JC7_NUMRA,     ; // [01]
	HISTWEB->JC7_CODCUR,    ; // [02]
	HISTWEB->JC7_PERLET,    ; // [03]
	HISTWEB->JC7_TURMA,     ; // [04]
	HISTWEB->JC7_DISCIP,    ; // [05]
	if( nPosDis == 0, HISTWEB->JC7_SITUAC, aEncNot[nPosDis,3] ),; // [06]
	if( nPosDis == 0, HISTWEB->JC7_MEDFIM, aEncNot[nPosDis,1] ),; // [07]
	HISTWEB->JC7_HABILI,     ; // [08]	            
	if( nPosDis == 0, HISTWEB->JC7_MEDCON, aEncNot[nPosDis,1] ),; // [09]
	"",; 						// [10]
	"",; 						// [11]
	"",; 						// [12]
	"",; 						// [13]
	""; 						// [14]
	})
	HISTWEB->(DbSkip())
End
CLOSE QUERY "HISTWEB"
Dbselectarea("JA2")


// Repito a operação para alunos cursando dependência
// ::::::::::::::::::::::::::::::::::::::::::::::::::::

cQuery := " SELECT DISTINCT JC7.JC7_NUMRA, JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, JC7.JC7_OUTTUR, JC7.JC7_DISCIP, JC7.JC7_SITUAC, JC7.JC7_MEDFIM, JC7.JC7_MEDCON, JC7_CURORI, JC7_PERORI, JC7_HABORI, JC7_TURORI, JC7_DISORI "+CHR(13)+CHR(10)
cQuery += " FROM "+RETSQLNAME("JC7")+" JC7 "+CHR(13)+CHR(10)
cQuery += " WHERE JC7.D_E_L_E_T_ <> "+valtosql("*")            +CHR(13)+CHR(10)
cQuery += " AND JC7.JC7_FILIAL =  "+valtosql( xFilial("JC7")  )+CHR(13)+CHR(10)
cQuery += " AND JC7_OUTCUR <> '"+Space(TamSx3("JC7_OUTCUR")[1])+"' "

if !Empty(cNumRA)
	cQuery += " AND   JC7.JC7_NUMRA = "+valtosql(cNumRa)+CHR(13)+CHR(10)
endif

if !Empty(cDiscip)
	cQuery += " AND   JC7.JC7_DISCIP = "+valtosql(cDiscip)+CHR(13)+CHR(10)
endif
if !Empty(cHabili)
	cQuery += " AND   JC7.JC7_HABILI = "+valtosql(cHabili)+CHR(13)+CHR(10)
endif
// adicionar perlets caso tenha algum ponto de entrada                 
if !Empty(cCritPer)
	cQuery += " AND   JC7.JC7_OUTPER IN( "+ cCritPer +")"+CHR(13)+CHR(10)
endif

cQuery += " ORDER BY JC7.JC7_NUMRA, JC7.JC7_OUTCUR, JC7.JC7_DISCIP, JC7.JC7_OUTPER, JC7.JC7_OUTHAB "

OPEN QUERY cQuery ALIAS "HISTWEB"



While ! HISTWEB->(Eof())
	
	Aadd(aRet, { ;
	HISTWEB->JC7_NUMRA,     ; // [01]
	HISTWEB->JC7_OUTCUR,    ; // [02]
	HISTWEB->JC7_OUTPER,    ; // [03]
	HISTWEB->JC7_OUTTUR,    ; // [04]
	HISTWEB->JC7_DISCIP,    ; // [05]
	HISTWEB->JC7_SITUAC,    ; // [06]
	HISTWEB->JC7_MEDFIM,    ; // [07] 
	HISTWEB->JC7_OUTHAB,    ; // [08]     
	HISTWEB->JC7_MEDCON,    ; // [09] 
	HISTWEB->JC7_CURORI,    ; // [10]
	HISTWEB->JC7_PERORI,    ; // [11]
	HISTWEB->JC7_HABORI,    ; // [12]
	HISTWEB->JC7_TURORI,    ; // [13]
	HISTWEB->JC7_DISORI     ; // [14]
	})
	HISTWEB->(DbSkip())
End

CLOSE QUERY "HISTWEB"
Dbselectarea("JA2")
             
// Ponto de entrada para adicionar itens customizado pelo cliente no array aRet                    
If lACAWHist 
	U_ACAWHist(@aRet,cNumRA, cCodCur, cDiscip, cHabili,cCritPer)
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AcawAtiXAva ³ Autor ³ Harley Cabral       ³ Data ³ 29/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Array com a Header para tela de faltas e notas X avalia³±±
±±³          ³ ção                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCurso     -  Codigo do curso  (Obrigatorio)                ³±±
±±³          ³ cPeriodo   -  Periodo do curso (Obrigatorio)                ³±±
±±³          ³ cDiscip    -  Código da diciplina                           ³±±
±±³          ³ cCodAva    -  Código da avaliação                           ³±±
±±³          ³ cIntegrada -  Variavel (S/N) integrada                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[x,1] - JDA_ATIVID - Codigo da atividade                ³±±
±±³          ³ aRet[x,2] - JDA_DATIVI - Descrição da atividade             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcawAtiXAva( cCurso, cPeriodo, cTurma, cDiscip, cCodAva, cIntegrada, lAltera, cHabili, cSubTur )
Local aRet			:= {}
Local cFlag			:= ""
Local cQuery		:= ""
Local lAtivid		:= .F.
Local lSubTurma		:= JDA->( FieldPos( "JDA_SUBTUR" ) ) > 0
Default cHabili		:= Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default cIntegrada	:= '' 
Default lAltera		:= .F.

lAtivid := AcIsAtivid(cCurso, cPeriodo, cCodAva, cHabili)

If lAltera     // Indica que está sendo chamado, da funcao de alterar Nota (Prof_eda.apw)
			If lAtivid  .And.  ALLTRIM(cIntegrada)=='S'  
				cQuery := " SELECT JDA_ATIVID ATIVID, JDA_DESC DESCRI, JDA_DATA1 DATA1, JDA_DATA2 DATA2, JDA_DTAPON DTAPON "
				cQuery += " FROM " + RetSqlName("JDA")
				cQuery += " WHERE JDA_FILIAL = '" + xFilial("JDA") + "'"
				cQuery += " AND   JDA_CODCUR = '" + cCurso   + "'"
				cQuery += " AND   JDA_PERLET = '" + cPeriodo + "'"
   				cQuery += " AND   JDA_HABILI = '" + cHabili + "'" 
				cQuery += " AND   JDA_TURMA  = '" + cTurma   + "'"
				cQuery += " AND   JDA_CODDIS = '" + cDiscip  + "'"
				cQuery += " AND   JDA_CODAVA = '" + cCodAva  + "'"
				//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente
				If ! Empty( cSubTur ) .And. lSubTurma
					cQuery += " AND   JDA_SUBTUR = '" + cSubTur  + "'"
				EndIf
				cQuery += " AND   D_E_L_E_T_ <> '*' " 
			Elseif lAtivid  .And.  EMPTY(cIntegrada)
				cQuery := " SELECT JDA_ATIVID ATIVID, JDA_DESC DESCRI, JDA_DATA1 DATA1, JDA_DATA2 DATA2, JDA_DTAPON DTAPON "
				cQuery += " FROM " + RetSqlName("JDA")
				cQuery += " WHERE JDA_FILIAL = '" + xFilial("JDA") + "'"
				cQuery += " AND   JDA_CODCUR = '" + cCurso   + "'"
				cQuery += " AND   JDA_PERLET = '" + cPeriodo + "'"
				cQuery += " AND   JDA_HABILI = '" + cHabili + "'" 
				cQuery += " AND   JDA_TURMA  = '" + cTurma   + "'"
				cQuery += " AND   JDA_CODDIS = '" + cDiscip  + "'"
				cQuery += " AND   JDA_CODAVA = '" + cCodAva  + "'"  
				cQuery += " AND   JDA_TIPO   =  "+valtosql('1') 
				//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente
				If ! Empty( cSubTur ) .And. lSubTurma
					cQuery += " AND   JDA_SUBTUR = '" + cSubTur  + "'"
				EndIf
				cQuery += " AND   D_E_L_E_T_ <> '*' "
		     Else
				cQuery := " SELECT JBQ_CODAVA ATIVID, JBQ_DESC DESCRI, JBQ_DATA DATA1, JBQ_DATA2 DATA2 , JBQ_DTAPON DTAPON "
				cQuery += " FROM  " + RETSQLNAME("JBQ")
				cQuery += " WHERE JBQ_FILIAL = '" + xFilial("JBQ") + "'"
				cQuery += " AND   JBQ_CODCUR = '" + cCurso  + "'"
				cQuery += " AND   JBQ_PERLET = '" + cPeriodo + "'"
				cQuery += " AND   JBQ_HABILI = '" + cHabili + "'"
				cQuery += " AND   JBQ_CODAVA = '" + cCodAva  + "'"
				cQuery += " AND   D_E_L_E_T_ <> '*' "
		    Endif  
			
else	//Chamando da Prof_nat ou Prof_nota (Pode MOSTRAR a integrada lancada para o aluno para o professor)		
		If lAtivid   
				cQuery := " SELECT JDA_ATIVID ATIVID, JDA_DESC DESCRI, JDA_DATA1 DATA1, JDA_DATA2 DATA2, JDA_DTAPON DTAPON "
				cQuery += " FROM " + RetSqlName("JDA")
				cQuery += " WHERE JDA_FILIAL = '" + xFilial("JDA") + "'"
				cQuery += " AND   JDA_CODCUR = '" + cCurso   + "'"
				cQuery += " AND   JDA_PERLET = '" + cPeriodo + "'"
				cQuery += " AND   JDA_HABILI = '" + cHabili + "'"
				cQuery += " AND   JDA_TURMA  = '" + cTurma   + "'"
				cQuery += " AND   JDA_CODDIS = '" + cDiscip  + "'"
				cQuery += " AND   JDA_CODAVA = '" + cCodAva  + "'"
				//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente
				If ! Empty( cSubTur ) .And. lSubTurma
					cQuery += " AND   JDA_SUBTUR = '" + cSubTur  + "'"
				EndIf
				cQuery += " AND   D_E_L_E_T_ <> '*' " 
			
	 	Else
				cQuery := " SELECT JBQ_CODAVA ATIVID, JBQ_DESC DESCRI, JBQ_DATA DATA1, JBQ_DATA2 DATA2 , JBQ_DTAPON DTAPON "
				cQuery += " FROM  " + RETSQLNAME("JBQ")
				cQuery += " WHERE JBQ_FILIAL = '" + xFilial("JBQ") + "'"
				cQuery += " AND   JBQ_CODCUR = '" + cCurso  + "'"
				cQuery += " AND   JBQ_PERLET = '" + cPeriodo + "'"
				cQuery += " AND   JBQ_HABILI = '" + cHabili + "'"
				cQuery += " AND   JBQ_CODAVA = '" + cCodAva  + "'"
				cQuery += " AND   D_E_L_E_T_ <> '*' "
		Endif 
			
Endif

OPEN QUERY cQuery ALIAS "CurAtiAva"

While !CurAtiAva->(Eof())
	
	// ::: VERIFICA SE ABRE AVALIAÇÃO PARA APONTAMENTO SIM OU NAO
	if !Empty(CURATIAVA->DTAPON) // considerar dt apontamento
		cFlag := Iif(CURATIAVA->DATA1 <= DTOS(date()) .and. CURATIAVA->DTAPON >= DTOS(date()),"1","2")
	else // considerar data DATA2
		cFlag := Iif(CURATIAVA->DATA1 <= DTOS(date()) .and. CURATIAVA->DATA2 >= DTOS(date()),"1","2")
	endif
	
	Aadd(aRet, {CurAtiAva->ATIVID, CurAtiAva->DESCRI, cFlag})
	CurAtiAva->(DbSkip())
End
CLOSE QUERY "CurAtiAva"
Dbselectarea("JA2")

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RetAluDomi³ Autor ³SILVANIA C CAETANO ³ 03/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o array dos alunos qu estão em regime domiciliar do ³±±
±±³curso selecionado.
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³ cNumRas   -> Numero dos RAs
±±³												                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function RetAluDomi(cNumRas,cCodCur,cPeriodo, cHabili, lLocal)

Local aRet  := {}
Local cQDom := cNunRAJCM := ""
Default lLocal = .F. // lancamento por local sim ou nao
Default cHabili  := Padr(cHabili,TamSx3("JC7_HABILI")[1])  


SET DATE FORMAT "dd/mm/yyyy"

if !Empty(cNumRas)
cQueAlu := "Select JCM_NUMRA,JA2_NOME,JCM_DATA1,JCM_DATA2 "
cQueAlu += " FROM "
	if lLocal
		cQueAlu += " "+RETSQLNAME("JCM")+" JCM, "
		cQueAlu += " "+RETSQLNAME("JA2")+" JA2  "
		cQueAlu += " WHERE "
		cQueAlu += " JA2.JA2_NUMRA = JCM.JCM_NUMRA  "
		cQueAlu += " AND JCM.JCM_FILIAL = "+ valtosql( xFilial("JCM") )
		cQueAlu += " AND JCM.D_E_L_E_T_ <> '*' "
	else
cQueAlu += " "+RETSQLNAME("JCM")+" JCM, "
cQueAlu += " "+RETSQLNAME("JA2")+" JA2, "
cQueAlu += " "+RETSQLNAME("JAR")+" JAR "
cQueAlu += " WHERE "
cQueAlu += " JA2.JA2_NUMRA = JCM.JCM_NUMRA  "
cQueAlu += " AND JCM.JCM_FILIAL = '"+xFilial("JCM")+"' AND JCM.D_E_L_E_T_ <> '*' AND "
cQueAlu += " JA2.JA2_FILIAL = '"+xFilial("JA2")+"' AND JA2.D_E_L_E_T_ <> '*' AND "
cQueAlu += " JAR.JAR_FILIAL = '"+xFilial("JAR")+"' AND JAR.D_E_L_E_T_ <> '*' AND "
cQueAlu += " JAR.JAR_CODCUR = " +valtosql(cCodCur)
cQueAlu += " AND JAR.JAR_PERLET = " +valtosql(cPeriodo)
cQueAlu += " AND JAR.JAR_HABILI = " +valtosql(cHabili)
cQueAlu += " AND JCM.JCM_NUMRA IN (" +cNumRAs+" )"
	endif
	cQueAlu += " AND JCM.JCM_NUMRA IN (" +cNumRAs+" )"
	cQueAlu += " AND JCM.JCM_DATA1 <= "+valtosql( dtos(date()) )
	cQueAlu += " AND JCM.JCM_DATA2 >= "+valtosql( dtos(date()) )

OPEN QUERY cQueAlu ALIAS "AlunoDo"

While !AlunoDo->(Eof())
	Aadd(aRet, {;
	AlunoDo->JCM_NUMRA, ; // [1]
	AlunoDo->JA2_NOME,  ; // [2]
	AlunoDo->JCM_DATA1, ; // [3]
	AlunoDo->JCM_DATA2  ; // [4]
	})
	AlunoDo->(DbSkip())
End
CLOSE QUERY "AlunoDo"
Dbselectarea("JA2")
endif
return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AcaRetLfal³ Autor ³HARLEY CABRAL                 ³ 08/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o array com os dados do lote de faltas              ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCheck   -> codigo encriptado para identificacao do lote de ³±±
±±³			 ³ faltas                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
cCurso, cPeriodo, cMateria, cSerie, cNomePrf, cDtEmis, cHrEmis})           ³±±
±±³Retorno   ³ aRet[x,1] - Descrição do curso                              ³±±
±±³          ³ aRet[x,2] - Descrição da periodo                            ³±±
±±³          ³ aRet[x,3] - Descrição da materia                            ³±±
±±³          ³ aRet[x,4] - Descrição da serie                              ³±±
±±³          ³ aRet[x,5] - Nome do professor                               ³±±
±±³          ³ aRet[x,6] - Data de emissao (formato caracter)              ³±±
±±³          ³ aRet[x,7] - Hora de emissao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AcaRetLfal(cCheck)
Local aRet		:= {}
Local cCurso	:= ""
Local cPeriodo	:= ""
Local cMateria	:= ""
Local cSerie	:= ""
Local cNomePrf	:= ""
Local cDtEmis	:= ""
Local cHrEmis	:= ""
Local cHabilitacao := ""
Local lSubTurma		:= JCV->( FieldPos( "JCV_SUBTUR" ) ) > 0
Local cSubTur		:= ""

DbSelectArea("JCV")
DbSetOrder(4)
If DbSeek(xFilial("JCV") + Padr(cCheck, TamSX3("JCV_CHECK")[1]))
	
	cCurso		:= Posicione("JAH",1,xFilial("JAH")+JCV->JCV_CODCUR,"JAH_DESC")
	cPeriodo	:= Posicione("JAR",1,xFilial("JAR")+JCV->JCV_CODCUR+JCV->JCV_PERLET+JCV->JCV_HABILI,"JAR_DPERLET")
	cMateria	:= Posicione("JAE",1,xFilial("JAE")+JCV->JCV_DISCIP,"JAE_DESC")
	cSerie		:= JCV->JCV_TURMA
	cNomePrf	:= Posicione("SRA",1,xFilial("SRA")+JCV->JCV_MATPRF,"RA_NOME")
	cDtEmis		:= DtoC(JCV->JCV_EMISS)
	cHrEmis		:= JCV->JCV_HORA
	cHabilitacao:= Posicione("JDK", 1, xFilial("JDK")+JCV->JCV_HABILI,"JDK_DESC")
	cSubTur 	:= If( lSubTurma, JCV->JCV_SUBTUR, "" )
	Aadd(aRet, {cCurso, cPeriodo, cMateria, cSerie, cNomePrf, cDtEmis, cHrEmis, JCV->JCV_PERLET, cHabilitacao, cSubTur })
	
Endif
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CalQtdFal ³ Autor ³WILKER ALESSANDRO VALLADARES  ³ 12/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a quantidade de faltas apontadas no periodo         ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRA   - Codigo do RA                                     ³±±
±±³			 ³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cPerlet  - Codigo do Periodo                                ³±±
±±³			 ³ cTurma   - Codigo da Turma                                  ³±±
±±³			 ³ cMes     - Mes Periodo                                      ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nQtd     - Qtd. de Faltas Apontadas                         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CalQtdFal(cNumRa,cCodCur,cPerlet,cTurma,cDiscip,cHabili, dDataIni, dDataFim, cCodProf)   

Local nQtd    := 0  // quantidade de faltas - retorno
Local cQuery  := ""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default dDataIni := Ctod("")
Default dDataFim := Ctod("")
Default cCodProf := ""

cQuery :=  " SELECT SUM(JCH.JCH_QTD) AS QTD "
cQuery +=  " FROM  "
cQuery +=  RetSqlName("JCH")+" JCH "
cQuery +=  " WHERE JCH.D_E_L_E_T_ <>"+valtosql("*")
cQuery +=  " AND   JCH.JCH_FILIAL = "+valtosql( xfilial("JCH") )
cQuery +=  " AND   JCH.JCH_NUMRA  = "+valtosql(cNumRa)
cQuery +=  " AND   JCH.JCH_CODCUR = "+valtosql(cCodCur)
cQuery +=  " AND   JCH.JCH_PERLET = "+valtosql(cPerlet)
cQuery +=  " AND   JCH.JCH_HABILI = "+valtosql(cHabili)
cQuery +=  " AND   JCH.JCH_TURMA  = "+valtosql(cTurma)
cQuery +=  " AND   JCH.JCH_DISCIP = "+valtosql(cDiscip)


If !Empty( dDataIni ) .And. !Empty( dDataFim )
	cQuery +=  " AND   JCH.JCH_DATA >= " + Dtos( dDataIni )
	cQuery +=  " AND   JCH.JCH_DATA <= " + Dtos( dDataFim )
EndIf

If !Empty( cCodProf ) .and. JCH->(FieldPos("JCH_MATPRF")) > 0
	cQuery +=  " AND   JCH.JCH_MATPRF = "+valtosql(cCodProf)
end

OPEN QUERY cQuery ALIAS "QTDFALTA"
nQtd := QTDFALTA->QTD
CLOSE QUERY "QTDFALTA"
Dbselectarea("JA2")


Return nQtd    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalQtdAbn ºAutor  ³Denis D. Almeida    º Data ³  25/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula Quantidade de Abonos de Faltas cadastrados para o   º±±
±±º          ³filtro em questão                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CalQtdAbn(cNumRa,cCodCur,cPerlet,cTurma,cDiscip, cHabili, cAvaliac, cTipo, dData)
//Variáveis Locais 
Local nQtd    	:= 0  // quantidade de Abono - retorno
Local cQuery  	:= ""
Local lAbonEspec:= !empty(cTipo) //Variavel para controlar se a busca sera para o total de faltas abonadas ou apenas a qtde. de um determinado abono em especifico

Default cHabili 	:= Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default cAvaliac	:= ""
Default dData		:= CtoD("  /  /  ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se campo de Faltas é existente na Base de Dados caso contrário traz o Abono de Faltas como 0³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JCH->( FieldPos("JCH_ABNQTD") ) > 0
	cQuery :=  " SELECT SUM(JCH.JCH_ABNQTD) AS QTD "
	cQuery +=  " FROM  "
	cQuery +=  RetSqlName("JCH")+" JCH "
	cQuery +=  " WHERE JCH.D_E_L_E_T_ <>"+valtosql("*")
	cQuery +=  " AND   JCH.JCH_FILIAL = "+valtosql( xfilial("JCH") )
	cQuery +=  " AND   JCH.JCH_NUMRA  = "+valtosql(cNumRa)
	cQuery +=  " AND   JCH.JCH_CODCUR = "+valtosql(cCodCur)
	cQuery +=  " AND   JCH.JCH_PERLET = "+valtosql(cPerlet)
	cQuery +=  " AND   JCH.JCH_HABILI = "+valtosql(cHabili)
	cQuery +=  " AND   JCH.JCH_TURMA  = "+valtosql(cTurma)
	cQuery +=  " AND   JCH.JCH_DISCIP = "+valtosql(cDiscip)
	if lAbonEspec
		cQuery +=  " AND JCH_CODAVA = '"+cAvaliac+"'"
		cQuery +=  " AND JCH_DATA   = '"+DtoS(dData)+"'"
	endif
	
	OPEN QUERY cQuery ALIAS "QTDABONO"
	nQtd := QTDABONO->QTD
	CLOSE QUERY "QTDABONO"
endif
Dbselectarea("JA2")

Return nQtd
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebHBoleti  ³ Autor ³Harley Cabral               ³ 17/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array para cabecalho da montagem do boletim do aluno³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cPerlet  - Codigo do Periodo                                ³±±
±±³			 ³ cTurma   - Codigo da Turma                                  ³±±
±±³			 ³ cHabili   - Habilitacao                                     ³±±
±±³			 ³ lFilExame - Filtra avaliacoes do tipo - Exame.              ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[x,1]  - Codigo da avaliacao                            ³±±
±±³          ³ aRet[x,2]  - Numero maximo de atividades na avaliação       ³±±
±±³          ³ aRet[x,3]  - Descricao da avaliacao                         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebHBoleti(cCodCur, cPerlet ,cTurma, cHabili, lFilExame, nTipLay)

Local cQuery	:= ""
Local cCodAva	:= ""
Local cDesc		:= ""
Local aRet		:= {}
Local aAvalia	:= {}
Local nMaxAti	:= 0
Local bAux      := .F.
Local x

Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default lFilExame := .F.
Default nTipLay   := 0

If nTipLay == 0
	cQuery := "SELECT JBQ.JBQ_ITEM, JBQ.JBQ_CODAVA, COUNT(JDA.JDA_ATIVID) CONTA, JBQ.JBQ_DESC, JBQ.JBQ_TIPO "
Else
	cQuery := "SELECT JBQ.JBQ_ITEM, JBQ.JBQ_CODAVA, 1 CONTA, JBQ.JBQ_DESC, JBQ.JBQ_TIPO "
EndIf
cQuery += " FROM " + RetSqlName("JAS") + " JAS, "
cQuery += "      " + RetSqlName("JBQ") + " JBQ "

If nTipLay == 0
	cQuery += ",      " + RetSqlName("JDA") + " JDA "
EndIf
cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
cQuery += " AND   JAS.JAS_CODCUR = '" + cCodCur + "' "
cQuery += " AND   JAS.JAS_PERLET = '" + cPerlet + "' "
cQuery += " AND   JAS.JAS_HABILI = '" + cHabili + "' "
cQuery += " AND   JAS.JAS_TIPNOT = '3' "
cQuery += " AND   JAS.D_E_L_E_T_ <> '*' "

cQuery += " AND   JBQ.JBQ_FILIAL = JAS.JAS_FILIAL "
cQuery += " AND   JBQ.JBQ_CODCUR = JAS.JAS_CODCUR "
cQuery += " AND   JBQ.JBQ_PERLET = JAS.JAS_PERLET "
cQuery += " AND   JBQ.JBQ_HABILI = JAS.JAS_HABILI "
cQuery += " AND   JBQ.JBQ_TIPO <> '4' "
If lFilExame
	cQuery += " AND   JBQ.JBQ_TIPO <> '2' " //-- Tipo Exame.
EndIf
// manutencao em 16/05/2003
cQuery += " AND   JBQ.JBQ_ATIVID = '1' "
cQuery += " AND   JBQ.D_E_L_E_T_ <> '*' "

If nTipLay == 0
cQuery += " AND   JDA.JDA_FILIAL = JBQ.JBQ_FILIAL "
cQuery += " AND   JDA.JDA_CODCUR = JBQ.JBQ_CODCUR "
cQuery += " AND   JDA.JDA_PERLET = JAS.JAS_PERLET "
cQuery += " AND   JDA.JDA_HABILI = JAS.JAS_HABILI "
cQuery += " AND   JDA.JDA_TURMA  = '" + cTurma + "' "
cQuery += " AND   JDA.JDA_CODDIS = JAS.JAS_CODDIS "
cQuery += " AND   JDA.JDA_CODAVA = JBQ.JBQ_CODAVA "
cQuery += " AND   JDA.D_E_L_E_T_ <> '*' "
Endif

cQuery += " GROUP BY JBQ.JBQ_ITEM, JAS.JAS_CODDIS, JBQ.JBQ_CODAVA, JBQ.JBQ_DESC, JBQ.JBQ_TIPO "
cQuery += " ORDER BY JBQ.JBQ_ITEM "

OPEN QUERY cQuery ALIAS "qrycur"

If !qrycur->(Eof())
	nMaxAti	:= qrycur->CONTA
	cCodAva	:= qrycur->JBQ_CODAVA
	cDesc	:= Alltrim(qrycur->JBQ_DESC)
	
	While !qrycur->(Eof())
		If cCodAva == qrycur->JBQ_CODAVA
			If nMaxAti < qrycur->CONTA
				nMaxAti	:= qrycur->CONTA
			Endif
			
			bAux := .T.
			
		Else
			If nMaxAti <> 1
				// Se tiver mais q uma atividade na avaliação, adiciono uma coluna para a media
				nMaxAti ++
			Endif
			
			Aadd(aRet, {cCodAva, nMaxAti, cDesc})
			
			// Se for exame
			//			If qrycur->JBQ_TIPO == "2"
			// Adiciono uma coluna para a media entes do exame
			//				Aadd(aRet, {"-1", 1, "Med. Ant."})
			//			Endif
			
			cCodAva := qrycur->JBQ_CODAVA
			nMaxAti	:= qrycur->CONTA
			cDesc	:= Alltrim(qrycur->JBQ_DESC)
		Endif
		qrycur->(DbSkip())
	End
	
	if bAux
		
		If nMaxAti <> 1
			// Se tiver mais q uma atividade na avaliação, adiciono uma coluna para a media
			nMaxAti ++
		Endif
		
	Endif
	
	Aadd(aRet, {cCodAva, nMaxAti, cDesc})
	
	// Verifico se existe alguma avaliação sem atividades (JBQ.JBQ_ATIVID = '2')
	cQuery := "SELECT JBQ.JBQ_CODAVA, JBQ.JBQ_DESC "
	cQuery += " FROM " + RetSqlName("JBQ") + " JBQ "
	cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial("JBQ") + "' "
	cQuery += " AND   JBQ.JBQ_CODCUR = '" + cCodCur + "' "
	cQuery += " AND   JBQ.JBQ_PERLET = '" + cPerlet + "' "
	cQuery += " AND   JBQ.JBQ_HABILI = '" + cHabili + "' "
	cQuery += " AND   JBQ.JBQ_TIPO <> '4' "

	If lFilExame
		cQuery += " AND   JBQ.JBQ_TIPO <> '2' " //-- Tipo Exame.
	EndIf
	cQuery += " AND   JBQ.JBQ_ATIVID = '2' "
	cQuery += " AND   JBQ.D_E_L_E_T_ <> '*' "
	
	Open Query cQuery Alias "CurAva"
	While !CurAva->(Eof())
		Aadd(aRet, {CurAva->JBQ_CODAVA, 1, CurAva->JBQ_DESC})
		CurAva->(DbSkip())
	End
	Close Query "CurAva"
	Dbselectarea("JA2")
	
	Asort( @aRet,,,{|X,Y| X[1] < Y[1]} )
Else
	// Se não existitem avaliações por atividades, adiciono uma atividade (coluna de nota) para cada avaliação
	aAvalia := WebNFCab(cCodCur, cPerlet, cHabili, .T., "", "1", cTurma, "",, lFilExame)
	For x := 1 to Len(aAvalia)
		// Se for exame
		//		If aAvalia[x, 7] == "2"
		// Adiciono uma coluna para a media entes do exame
		//			Aadd(aRet, {"-1", 1, "Med. Ant."})
		//		Endif
		Aadd(aRet, {aAvalia[x,1], 1, aAvalia[x,2]})
	Next
Endif

CLOSE QUERY "qrycur"
Dbselectarea("JA2")

// Verifico se existe avaliação por Nota Única
cQuery := "SELECT JBQ.JBQ_CODAVA, JBQ.JBQ_DESC "
cQuery += " FROM "+RetSqlName("JBQ")+" JBQ "
cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial("JBQ") + "' "
cQuery += " AND   JBQ.JBQ_CODCUR = '" + cCodCur + "' "
cQuery += " AND   JBQ.JBQ_PERLET = '" + cPerlet + "' "
cQuery += " AND   JBQ.JBQ_HABILI = '" + cHabili + "' "
cQuery += " AND   JBQ.JBQ_TIPO = '4' "
cQuery += " AND   JBQ.D_E_L_E_T_ <> '*' "

OPEN QUERY cQuery ALIAS "qrycur"

If !qrycur->(Eof())
	if aScan( aRet, { |x| x[1] == qrycur->JBQ_CODAVA } ) == 0
		Aadd(aRet, {Alltrim(qrycur->JBQ_CODAVA), 1, Alltrim(qrycur->JBQ_DESC)})
	endif
Endif

CLOSE QUERY "qrycur"
Dbselectarea("JA2")
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebBBoleti  ³ Autor ³Harley Cabral               ³ 17/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array para o corpo da montagem do boletim do aluno  ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cPerlet  - Codigo do Periodo                                ³±±
±±³			 ³ cTurma   - Codigo da Turma                                  ³±±
±±³			 ³ cRa      - RA do aluno                                      ³±±
±±³			 ³ aCab     - Array para montagem do cabeçalho (WebHBoleti)    ³±±
±±³			 ³ cHabili  - Habilitacao                                      ³±±
±±³			 ³ cDiscip  - Disciplina                                       ³±±
±±³			 ³ nTipLay  - Tipo do Layout:                                  ³±±
±±³			 ³            1 = Padrao( Avaliacoes e Atividades ).           ³±±
±±³			 ³            2 = Somente Avaliacoes.                          ³±±
±±³			 ³            3 = Somente Atividades.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[x,1]  - Codigo do periodo (cPerlet)                    ³±±
±±³          ³ aRet[x,2]  - Descricao do periodo                           ³±±
±±³          ³ aRet[x,3]  - Ano letivo                                     ³±±
±±³          ³ aRet[x,4]  - Descricao da disciplina                        ³±±
±±³          ³ aRet[x,5]  - Situacao na disciplina (SitDis)                ³±±
±±³          ³ aRet[x,6]  - Media final na disciplina                      ³±±
±±³          ³ aRet[x,7]  - Total de faltas na disciplina                  ³±±
±±³          ³ aRet[x,8]  - Frequencia minima permitida na disciplina      ³±±
±±³          ³ aRet[x,9]  - Codigo da situacao do aluno (Situac)           ³±±
±±³          ³ aRet[x,10] - Descricao da situacao do aluno                 ³±±
±±³          ³ aRet[x,11] - Periodo no ano civil (Period)                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebBBoleti(cCodCur, cPerlet, cTurma, cRa, aCab, cHabili, cDiscip, nTipLay, cType)

Local aSx3Box	 := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local aRet		 := {}
Local aAvalia	 := {}
Local cQuery	 := ""
Local cCodAva	 := ""
Local cCodDis	 := ""
Local cTipNot	 := ""
Local cSituac	 := ""
Local cDesSituac := ""
Local cDesPer	 := ""
Local cPeriod	 := ""
Local cAnoLet	 := ""
Local cSitdis	 := ""
Local nContaAti	 := 0
Local nContaAva	 := 0
Local nContDis	 := 0
Local nContLanc	 := 0
Local x			 := 0
Local aCabOri    := {}
Local nFaltas	 := 0
Local nFRQMin	 := 0
Local y
Local cCurso     := ""
Local cUltDtFa	 := ""		//Armazena a data da ultima atualizacao de falta ocorrida para o aluno
Local nPeso
Local cTipFal    := ""
Local nPosNota   := 14
Local nPosFalta  := 15
Local nPosDisc1  := 20
Local nPosDisc2  := 21
Local nPosDisc3  := 22
Local nPosAbono  := 16
Local nQtdFal    := 0
Local nTotFal    := 0
Local nAbnQtd    := 0
Local nMedApr	 := 0
Local nSeek      := 0
Local nPercFalta := 0
Local nCalcFal   := 0
Local nCalcAbn   := 0
Local nTotNota   := 0
Local nTotPeso   := 0
Local nA         := 0
Local nB         := 0
Local aNotAux    := {}
Local aDiscPai   := {}
Local aTotAulas  := {}
Local aNotSubs   := {}
Local aSituacao  := {}
Local nPosAtiv   := 0
Local nPosMedia  := 0
Local lComparec  := .T.
Local lDivTurma  := .F.
Local lExistPes  := ( JAE->( FieldPos("JAE_PESO") ) > 0 )
Local lJAS_PESO  := ( JAS->( FieldPos("JAS_PESO") ) > 0 ) //Peso da disciplina [-Componentes Curriculares-]
Local lSubTurma  := JBE->( FieldPos("JBE_SUBTUR") ) > 0
Local lAbnQtd    := ( JCH->( FieldPos("JCH_ABNQTD") ) > 0 )
Local aAvaliacoes:= {}
Local lConc		 := .F.
Local nAva     	 := 0
Default cRa		 := ""
Default cHabili  := Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default nTipLay  := 0 //-- Layout padrao.
Default cDiscip  := ""
Default cType    := ""

lExistPes := if(lJAS_PESO, lJAS_PESO, lExistPes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o encerramento para o aluno se necessario, antes de selecionar os dados para Web ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACEncNota( cRA, cCodCur, cPerLet, cTurma )

if cType == "1"
	// Cursando regular e DP ( as dps irao vir com o campo JC7_OUTCUR preenchido )
	cQuery := " SELECT DISTINCT JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
	cQuery += " JC7.JC7_OUTCUR, JC7.JC7_OUTTUR, JC7.JC7_OUTPER,  JC7.JC7_OUTHAB, JC7.JC7_DISCIP, "
	cQuery += " JAE.JAE_DESC, JC7.JC7_MEDFIM, JC7.JC7_SITUAC, "
	cQuery += " JC7.JC7_SITDIS, JC7.JC7_MEDANT "
	
	If lSubTurma
		cQuery += ", JC7.JC7_SUBTUR "
	Endif
	
	If nTipLay == 1
		If lJAS_PESO //Peso da disciplina [-Componentes Curriculares-]
			cQuery += ", JAS.JAS_PESO PESO, JAE.JAE_CARGA, JAE.JAE_DISPAI "
		ElseIf lExistPes
			cQuery += ", JAE.JAE_PESO PESO, JAE.JAE_CARGA, JAE.JAE_DISPAI "
		Else
			cQuery += ", JAE.JAE_CARGA, JAE.JAE_DISPAI "
		EndIF
	EndIF
	
	cQuery += " FROM " + RetSqlName("JC7") + " JC7, " + RetSqlName("JAE") + " JAE, " + RetSqlName("JAS") + " JAS "
	cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JAE.JAE_FILIAL = JC7.JC7_FILIAL "
	cQuery += " AND JAE.JAE_FILIAL = JAS.JAS_FILIAL "
	cQuery += " AND JC7.JC7_NUMRA  = '" + cRa + "' "
	cQuery += " AND JC7.JC7_CODCUR = '" + cCodCur + "' "
	cQuery += " AND JC7.JC7_PERLET = '" + cPerlet + "' "
	cQuery += " AND JC7.JC7_HABILI = '" + cHabili + "' "
	cQuery += " AND JC7.JC7_TURMA  = '" + cTurma + "' "
	cQuery += " AND JC7.JC7_CODCUR = JAS.JAS_CODCUR "
	cQuery += " AND JC7.JC7_PERLET = JAS.JAS_PERLET "
	cQuery += " AND JC7.JC7_HABILI = JAS.JAS_HABILI "
	
	if !Empty(cDiscip)
		cQuery += " AND JC7.JC7_DISCIP = '" + cDiscip + "' "
	endif
	
	cQuery += " AND JC7.JC7_SITDIS <> '008' " // nao mostrar transferido
	cQuery += " AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "
	cQuery += " AND JAE.JAE_CODIGO = JAS.JAS_CODDIS " 
	cQuery += " AND JC7.JC7_OUTCUR = ' ' " 
	cQuery += " AND JAE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAS.D_E_L_E_T_ = ' ' "
	//Tratamento específico para Disciplinas em OutCur
else
	//cQuery += " UNION "
	cQuery += " SELECT DISTINCT JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
	cQuery += " JC7.JC7_OUTCUR, JC7.JC7_OUTTUR, JC7.JC7_OUTPER,  JC7.JC7_OUTHAB, JC7.JC7_DISCIP, "
	cQuery += " JAE.JAE_DESC, JC7.JC7_MEDFIM, JC7.JC7_SITUAC, "
	cQuery += " JC7.JC7_SITDIS, JC7.JC7_MEDANT "
	
	If lSubTurma
		cQuery += ", JC7.JC7_SUBTUR "
	Endif
	
	If nTipLay == 1
		If lJAS_PESO //Peso da disciplina [-Componentes Curriculares-]
			cQuery += ", JAS.JAS_PESO PESO, JAE.JAE_CARGA, JAE.JAE_DISPAI "
		ElseIf lExistPes
			cQuery += ", JAE.JAE_PESO PESO, JAE.JAE_CARGA, JAE.JAE_DISPAI "
		Else
			cQuery += ", JAE.JAE_CARGA, JAE.JAE_DISPAI "
		EndIF
	EndIF
	
	cQuery += " FROM " + RetSqlName("JC7") + " JC7, " + RetSqlName("JAE") + " JAE, " + RetSqlName("JAS") + " JAS "
	cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JAE.JAE_FILIAL = JC7.JC7_FILIAL "
	cQuery += " AND JAE.JAE_FILIAL = JAS.JAS_FILIAL "
	cQuery += " AND JC7.JC7_NUMRA  = '" + cRa + "' "
	cQuery += " AND JC7.JC7_OUTCUR = '" + cCodCur + "' "
	cQuery += " AND JC7.JC7_OUTPER = '" + cPerlet + "' "
	cQuery += " AND JC7.JC7_OUTHAB = '" + cHabili + "' "
	cQuery += " AND JC7.JC7_OUTTUR = '" + cTurma + "' "
	cQuery += " AND JC7.JC7_OUTCUR = JAS.JAS_CODCUR "
	cQuery += " AND JC7.JC7_OUTPER = JAS.JAS_PERLET "
	cQuery += " AND JC7.JC7_OUTHAB = JAS.JAS_HABILI "
	
	if !Empty(cDiscip)
		cQuery += " AND JC7.JC7_DISCIP = '" + cDiscip + "' "
	endif
	cQuery += " AND JC7.JC7_SITDIS <> '008' " // nao mostrar transferido
	cQuery += " AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "
	cQuery += " AND JAE.JAE_CODIGO = JAS.JAS_CODDIS "  
	cQuery += " AND JC7.JC7_OUTCUR <> ' ' "
	cQuery += " AND JAE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JC7_OUTCUR DESC"
endif
OPEN QUERY cQuery ALIAS "CurDiscip"

aCabOri := Aclone(aCab) // guardar o aCab original
For x := 1 to Len(aCab)
	nContaAva += 1
	nContaAti += aCab[x,2]
Next

//-- Por Avaliacoes.
If nTipLay == 1
	JAE->( dbSetOrder( 1 ) )
	JBQ->( dbSetOrder( 3 ) )
//-- Por Atividades.
ElseIf nTipLay == 2
	JD9->( dbSetOrder( 1 ) )
	JDA->( dbSetOrder( 1 ) )
	JBQ->( dbSetOrder( 3 ) )
	JDC->( dbSetOrder( 1 ) )
EndIf

While !CurDiscip->(Eof())
	nContDis	+= 1
	cCodAva  := ""
	nTotFal  := 0

	//-- Define as posicoes inicias de notas e faltas.
	If nTipLay == 1
		nPosNota   := 14
		nPosFalta  := 15
		nPosAbono  := 16
		nPosDisc1  := 20
		nPosDisc2  := 21
		nPosDisc3  := 22

		aAvaliacoes:= {}
	ElseIf nTipLay == 0
		aAvaliacoes:= {}
	EndIf
		
	If nTipLay <> 0
		If !Empty( CurDiscip->JC7_OUTCUR )
			aCab      := {}
			aCab      := WebHBoleti(CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER ,CurDiscip->JC7_OUTTUR, CurDiscip->JC7_OUTHAB, .T., nTipLay )
			nContaAva := 0
			nContaAti := 0
			
			If Empty( aCab ) .And. !Empty( aCabOri )
				aCab := ACLone( aCabOri )
			EndIf
			
			For x := 1 to Len(aCab)
				nContaAva += 1
				nContaAti += aCab[x,2]
			Next
			
			If Empty( aCabOri )
				aCabOri := ACLone( aCab )
			EndIf
		Else
			aCab      := {}
			aCab      := ACLone( aCabOri )
			nContaAva := 0
			nContaAti := 0
			
			For x := 1 to Len(aCab)
				nContaAva += 1
				nContaAti += aCab[x,2]
			Next
		EndIf
	EndIf

	cQuery := " SELECT JAR_DPERLE, JAR_ANOLET, JAR_PERIOD "

	If nTipLay == 1
		cQuery += " , JAR_MEDAPR, JAR_FALTAS "
	EndIF

	cQuery += " FROM "+RetSqlName("JAR")+" JAR "
	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
	
	if Empty(CurDiscip->JC7_OUTCUR)
		cQuery += " AND JAR.JAR_CODCUR = '" + cCodCur + "' "
		cQuery += " AND JAR.JAR_PERLET = '" + cPerlet + "' "
		cQuery += " AND JAR.JAR_HABILI = '" + cHabili + "' "
	else
		cQuery += " AND JAR.JAR_CODCUR = '" + CurDiscip->JC7_OUTCUR + "' "
		cQuery += " AND JAR.JAR_PERLET = '" + CurDiscip->JC7_OUTPER + "' "
		cQuery += " AND JAR.JAR_HABILI= '"  + CurDiscip->JC7_OUTHAB + "' "
	endif
	cQuery += " AND JAR.D_E_L_E_T_ <> '*' "
	
	OPEN QUERY cQuery ALIAS "CurPerlet"
	
	If !CurPerlet->(Eof())
		cDesPer	:= Alltrim(CurPerlet->JAR_DPERLE)
		cAnoLet	:= Alltrim(CurPerlet->JAR_ANOLET)
		cPeriod	:= Alltrim(CurPerlet->JAR_PERIOD)

		If nTipLay == 1
			nMedApr	:= CurPerlet->JAR_MEDAPR
			cTipFal  := Alltrim(CurPerlet->JAR_FALTAS)
		EndIf
	Endif
	CLOSE QUERY "CurPerlet"
	Dbselectarea("JA2")
		
	//-- Obtem os dados da disciplina pai.
	If nTipLay == 1 .And. !Empty( CurDiscip->JAE_DISPAI )
		If JAE->( MsSeek( xFilial("JAE") + CurDiscip->JAE_DISPAI ) )

			If Empty( CurDiscip->JC7_OUTCUR )
				aTotAulas := AcAulas( cCodCur, cPerlet , cTurma, cHabili, CurDiscip->JC7_DISCIP )
			Else
				aTotAulas := AcAulas( CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER , CurDiscip->JC7_OUTTUR, CurDiscip->JC7_OUTHAB, CurDiscip->JC7_DISCIP )
			EndIf
			
			If Empty( CurDiscip->JC7_OUTCUR )
				cTipNot := Posicione("JAS", 2, xFilial("JAS") + cCodCur +  cPerlet + cHabili + cCodDis, "JAS_TIPNOT")
			Else
				cTipNot := Posicione("JAS", 2, xFilial("JAS") + CurDiscip->JC7_OUTCUR +  CurDiscip->JC7_OUTPER +CurDiscip->JC7_OUTHAB + cCodDis, "JAS_TIPNOT")
			EndIf
			
			If cTipNot == "1"
				nContaAva := 1
			EndIf
			
			For nA := 1 To nContaAva
				JBQ->( dbSetOrder(3) )
				
				If Empty( CurDiscip->JC7_OUTCUR )
					cSeekJBQ := xFilial("JBQ") + cCodCur + cPerLet + cHabili + aCab[nA,1]
				Else
					cSeekJBQ := xFilial("JBQ") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB ) + aCab[nA,1]
				EndIf
				
				If JBQ->( MsSeek( cSeekJBQ ) )
					If Empty( aAvaliacoes )
						Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, JBQ->JBQ_DATA, JBQ->JBQ_DATA2 } )
					Else
						dDtaIni := aAvaliacoes[Len( aAvaliacoes ), 3] + 1
						Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, dDtaIni, JBQ->JBQ_DATA2 } )
					EndIf
				EndIf
			Next nA

			If ( nSeek := Ascan( aDiscPai, { |x| x[3] == CurDiscip->JAE_DISPAI} ) ) == 0
				Aadd( aDiscPai, Array( ( nContaAva * 3 ) + 19 ) )
				
				If Empty(CurDiscip->JC7_OUTCUR)
					cTipNot := Posicione("JAS", 2, xFilial("JAS") + cCodCur +  cPerlet + cHabili + CurDiscip->JC7_DISCIP, "JAS_TIPNOT")
					if lExistPes .and. ExistBlock( "ACPeso" )
						nPeso	:= ExecBlock("ACPeso", .F., .F., {cCodCur, cPerLet, cHabili, CurDiscip->JC7_DISCIP, CurDiscip->PESO })
					elseif lExistPes .and. CurDiscip->PESO > 0
						nPeso	:= CurDiscip->PESO
					else
						nPeso	:= 1
					endif
				Else
					cTipNot := Posicione("JAS", 2, xFilial("JAS") + CurDiscip->JC7_OUTCUR +  CurDiscip->JC7_OUTPER +CurDiscip->JC7_OUTHAB + CurDiscip->JC7_DISCIP, "JAS_TIPNOT")
					if lExistPes .and. ExistBlock( "ACPeso" )
						nPeso	:= ExecBlock("ACPeso", .F., .F., {CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTHAB, CurDiscip->JC7_DISCIP, CurDiscip->PESO })
					elseif lExistPes .and. CurDiscip->PESO > 0
						nPeso	:= CurDiscip->PESO
					else
						nPeso	:= 1
					endif
				Endif
				
				aDiscPai[ Len( aDiscPai ), 1  ] := cPeriod
				aDiscPai[ Len( aDiscPai ), 2  ] := cAnoLet
				aDiscPai[ Len( aDiscPai ), 3  ] := CurDiscip->JAE_DISPAI
				aDiscPai[ Len( aDiscPai ), 4  ] := JAE->JAE_DESC
				aDiscPai[ Len( aDiscPai ), 5  ] := JAE->JAE_CARGA
				aDiscPai[ Len( aDiscPai ), 6  ] := nPeso
				aDiscPai[ Len( aDiscPai ), 7  ] := Len( aTotAulas ) //-- Total de Aulas
				aDiscPai[ Len( aDiscPai ), 8  ] := 0                //-- Quantidade de Faltas
				aDiscPai[ Len( aDiscPai ), 9  ] := 0                //-- Media Apos
				aDiscPai[ Len( aDiscPai ), 10 ] := 1                //-- Quantidade de Filhas
				aDiscPai[ Len( aDiscPai ), 11 ] := nMedApr          //-- Media de Aprovacao
				aDiscPai[ Len( aDiscPai ), 12 ] := cTipFal          //-- Tipo de Falta

				If Empty( CurDiscip->JC7_OUTCUR )
					If JBO->( FieldPos("JBO_TRMBND") ) > 0
						aDiscPai[ Len( aDiscPai ), 13 ] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + cCodCur + cPerlet + cHabili + cTurma, "JBO_TRMBND" ) )
					Else
						aDiscPai[ Len( aDiscPai ), 13 ] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + cCodCur + cPerlet + cHabili + cTurma, "JBO_TURMA" ) )
					EndIf
				Else
					If JBO->( FieldPos("JBO_TRMBND") ) > 0
						aDiscPai[ Len( aDiscPai ), 13 ] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ), "JBO_TRMBND" ) )
					Else
						aDiscPai[ Len( aDiscPai ), 13 ] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ), "JBO_TURMA" ) )
					EndIf
				EndIf
//				aDiscPai[ Len( aDiscPai ), 14 ] := CurDiscip->JC7_MEDFIM * nPeso
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aDiscPai[ Len( aDiscPai ), 14 ] := U_ACAA290A( CurDiscip->JC7_MEDFIM * nPeso, cCodCur, cPerLet, cHabili, .T.)
				Else
					aDiscPai[ Len( aDiscPai ), 14 ] := CurDiscip->JC7_MEDFIM * nPeso
				EndIf

				aDiscPai[ Len( aDiscPai ), 15 ] := CurDiscip->JC7_DISCIP           //-- Disciplina Filha.

				If Empty( CurDiscip->JC7_OUTCUR )
					aDiscPai[ Len( aDiscPai ), 16 ] := cCodCur   //-- Curso
					aDiscPai[ Len( aDiscPai ), 17 ] := cPerlet   //-- Periodo Letivo
					aDiscPai[ Len( aDiscPai ), 18 ] := cHabili   //-- Habilitacao
					aDiscPai[ Len( aDiscPai ), 19 ] := cTurma    //-- Turma
				Else
					aDiscPai[ Len( aDiscPai ), 16 ] := CurDiscip->JC7_OUTCUR   //-- Curso
					aDiscPai[ Len( aDiscPai ), 17 ] := CurDiscip->JC7_OUTPER   //-- Periodo Letivo
					aDiscPai[ Len( aDiscPai ), 18 ] := CurDiscip->JC7_OUTHAB   //-- Habilitacao
					aDiscPai[ Len( aDiscPai ), 19 ] := CurDiscip->JC7_OUTTUR   //-- Turma
				EndIf

				For nA := 1 To nContaAva
					
					If Empty( CurDiscip->JC7_OUTCUR )
						aNotAux := WebRetNota(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, aCab[nA,1], cTipNot, 1, cHabili, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					Else
						aNotAux := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, aCab[nA,1], cTipNot, 1, CurDiscip->JC7_OUTHAB, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					EndIf
					
					If ( nSeek := Ascan( aAvaliacoes, { |x| x[1] == aCab[nA,1] } ) ) > 0
						If Empty( CurDiscip->JC7_OUTCUR )
							nQtdFal := CalQtdFal( cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)										
							EndIf
						Else
							nQtdFal := CalQtdFal( cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, CurDiscip->JC7_OUTHAB, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )	
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						EndIf
					EndIf

//					aDiscPai[ Len( aDiscPai ), nPosDisc1 ] := If( "-" $ aNotAux[1], 0, Val( aNotAux[1] ) * nPeso )

					If "-" $ aNotAux[1]
						aDiscPai[ Len( aDiscPai ), nPosDisc1 ] := 0
	                Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                            ³
						//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("ACAA290A")
							aDiscPai[ Len( aDiscPai ), nPosDisc1 ] := U_ACAA290A( Val( aNotAux[1] ) * nPeso, cCodCur, cPerLet, cHabili, .F.)
						Else
							aDiscPai[ Len( aDiscPai ), nPosDisc1 ] := Val( aNotAux[1] ) * nPeso
						EndIf
					EndIf

					aDiscPai[ Len( aDiscPai ), nPosDisc2 ] := nPeso
					aDiscPai[ Len( aDiscPai ), nPosDisc3 ] := nQtdFal
					aDiscPai[ Len( aDiscPai ), 8 ]         += nQtdFal
					
					nPosDisc1 += 3
					nPosDisc2 += 3
					nPosDisc3 += 3
				Next nA
			Else
			
				if lExistPes .and. ExistBlock( "ACPeso" )
					nPeso	:= ExecBlock("ACPeso", .F., .F., {cCodCur, cPerLet, cHabili, CurDiscip->JC7_DISCIP, CurDiscip->PESO })
				elseif lExistPes .and. CurDiscip->PESO > 0
					nPeso	:= CurDiscip->PESO
				else
					nPeso	:= 1
				endif

				aDiscPai[ nSeek,  7] += Len( aTotAulas )
				aDiscPai[ nSeek, 10] += 1

//				aDiscPai[ nSeek, 14] += CurDiscip->JC7_MEDFIM * nPeso
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aDiscPai[ nSeek, 14] += U_ACAA290A( CurDiscip->JC7_MEDFIM * nPeso, cCodCur, cPerLet, cHabili, .T.)
				Else
					aDiscPai[ nSeek, 14] += CurDiscip->JC7_MEDFIM * nPeso
				EndIf

				For nA := 1 To nContaAva
					If Empty( CurDiscip->JC7_OUTCUR )
						aNotAux := WebRetNota(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, aCab[nA,1], cTipNot, 1, cHabili, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					Else
						aNotAux := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, aCab[nA,1], cTipNot, 1, CurDiscip->JC7_OUTHAB, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					EndIf

					If ( nPosAva := Ascan( aAvaliacoes, { |x| x[1] == aCab[nA,1] } ) ) > 0
						If Empty( CurDiscip->JC7_OUTCUR )
							nQtdFal := CalQtdFal( cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nPosAva, 2], aAvaliacoes[nPosAva, 3] )
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						Else
							nQtdFal := CalQtdFal( cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, CurDiscip->JC7_OUTHAB, aAvaliacoes[nPosAva, 2], aAvaliacoes[nPosAva, 3] )	
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						EndIf
					EndIf
					
//					aDiscPai[ nSeek, nPosDisc1 ] += If( "-" $ aNotAux[1], 0, Val( aNotAux[1] ) * nPeso )

					If "-" $ aNotAux[1]
						aDiscPai[ nSeek, nPosDisc1 ] += 0
	                Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                            ³
						//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("ACAA290A")
							aDiscPai[ nSeek, nPosDisc1 ] += U_ACAA290A( Val( aNotAux[1] ) * nPeso, cCodCur, cPerLet, cHabili, .F.)
						Else
							aDiscPai[ nSeek, nPosDisc1 ] += Val( aNotAux[1] ) * nPeso
						EndIf
					EndIf

					aDiscPai[ nSeek, nPosDisc2 ] += nPeso
					aDiscPai[ nSeek, nPosDisc3 ] += nQtdFal
					aDiscPai[ nSeek, 8 ]         += nQtdFal

					nPosDisc1 += 3
					nPosDisc2 += 3
					nPosDisc3 += 3
				Next nA
			EndIf
		EndIf
	ElseIf nTipLay == 2
	
		cCodCur 	:= PadR(cCodCur, TamSx3("JAS_CODCUR")[1])
		cPerlet 	:= PadR(cPerlet, TamSx3("JAS_PERLET")[1])
		cCodDis 	:= PadR(CurDiscip->JC7_DISCIP, TamSx3("JAS_CODDIS")[1])
		cHabili 	:= PadR(CurDiscip->JC7_HABILI, TamSx3("JAS_HABILI")[1])

		For nA := 1 To nContaAva
			JBQ->( dbSetOrder(3) )
				
			If Empty( CurDiscip->JC7_OUTCUR )
				cSeekJBQ := xFilial("JBQ") + cCodCur + cPerLet + cHabili + aCab[nA,1]
			Else
				cSeekJBQ := xFilial("JBQ") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB ) + aCab[nA,1]
			EndIf
				
			If JBQ->( MsSeek( cSeekJBQ ) )
				If Empty( aAvaliacoes )
					Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, JBQ->JBQ_DATA, JBQ->JBQ_DATA2 } )
				Else
					dDtaIni := aAvaliacoes[Len( aAvaliacoes ), 3] + 1
					Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, dDtaIni, JBQ->JBQ_DATA2 } )
				EndIf
			EndIf
		Next nA
	EndIf

	if !Empty(CurDiscip->JC7_OUTCUR)
		If nTipLay == 0
			aCab := WebHBoleti(CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER ,CurDiscip->JC7_OUTTUR, CurDiscip->JC7_OUTHAB)
		EndIf
	else
		aCab    := AClone(aCabOri)
	endif

	
	// Trazando as avaliações
	if Empty(CurDiscip->JC7_OUTCUR)
		aAvalia := WebNFCab(CurDiscip->JC7_CODCUR,CurDiscip->JC7_PERLET,CurDiscip->JC7_HABILI, .T., "", "1", CurDiscip->JC7_TURMA, "")
	else
		aAvalia := WebNFCab(CurDiscip->JC7_OUTCUR,CurDiscip->JC7_OUTPER,CurDiscip->JC7_OUTHAB,.T., "", "1", CurDiscip->JC7_OUTTUR, "")
	endif
	
	cSitdis	:= Posicione("SX5",1,xFilial("SX5") + "F3" + CurDiscip->JC7_SITDIS,"X5_DESCRI")
	cSituac := Alltrim(CurDiscip->JC7_SITUAC)
	
	// Trago a descricao da situação
	If Empty( cSituac )
		cDesSituac := "Em Branco"
	Else
		cDesSituac := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituac } )][3] ))
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do Limite de faltas por diciplina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodDis	:= CurDiscip->JC7_DISCIP
	
	if Empty(CurDiscip->JC7_OUTCUR)
		nFRQMin		:= ACAW290Lim(	cCodcur, cPerlet, cHabili, cTurma, cCodDis, "" )
		nFaltas		:= CalQtdFal(cRa, cCodCur, cPerlet, cTurma, cCoddis, cHabili)
		cUltDtFa 	:= ACWUltDtFa(cRa, cCodCur, cPerlet, cTurma, cCoddis, cHabili)
		If lAbnQtd
			nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, "", "",)
		EndIf
	else
		nFRQMin		:= ACAW290Lim(	CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTHAB, CurDiscip->JC7_OUTTUR, cCodDis, "" )
		nFaltas     := CalQtdFal(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, CurDiscip->JC7_OUTHAB) 
		cUltDtFa    := ACWUltDtFa(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTHAB, CurDiscip->JC7_OUTTUR, cCoddis)
		If lAbnQtd
			nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, "", "",)
		EndIf
	endif
	
	cCodCur 	:= PadR(cCodCur, TamSx3("JAS_CODCUR")[1])
	cPerlet 	:= PadR(cPerlet, TamSx3("JAS_PERLET")[1])
	cCodDis 	:= PadR(CurDiscip->JC7_DISCIP, TamSx3("JAS_CODDIS")[1])
	cHabili 	:= PadR(CurDiscip->JC7_HABILI, TamSx3("JAS_HABILI")[1])

	if Empty(CurDiscip->JC7_OUTCUR)
		cTipNot := Posicione("JAS", 2, xFilial("JAS") + cCodCur +  cPerlet + cHabili + cCodDis, "JAS_TIPNOT")
	else
		cTipNot := Posicione("JAS", 2, xFilial("JAS") + CurDiscip->JC7_OUTCUR +  CurDiscip->JC7_OUTPER +CurDiscip->JC7_OUTHAB + cCodDis, "JAS_TIPNOT")
	endif
	If nTipLay == 0
		Aadd(aRet, Array(nContaAti + 20))
	ElseIf nTipLay == 1
		If cTipNot == "1"
			nContaAva := 1
		EndIf
		Aadd(aRet, Array( ( nContaAva * 2 ) + 13 ) )
	EndIf

	
	If nTipLay == 0
		if Empty(CurDiscip->JC7_OUTCUR)
			aRet[nContDis,1] := cPerlet
		else
			aRet[nContDis,1] := CurDiscip->JC7_OUTPER
		endif
	ElseIf nTipLay == 1
		aRet[nContDis,1] := cPeriod
	EndIf
	
	JAR->(DbSetOrder(1) )
	If JAR->(DbSeek(XFilial("JAR")+ cCodCur + cPerlet + cHabili) )
		lConc := (JAR->JAR_CRIAVA == "2")
	Endif
	If nTipLay == 0
		aRet[nContDis,2] := cDesPer
		aRet[nContDis,3] := cAnoLet
		aRet[nContDis,4] := CurDiscip->JAE_DESC
		aRet[nContDis,5] := cSitDis
		cCurso := Posicione("JAH", 1,  xFilial("JAH") + cCodCur, "JAH_CURSO")
		if !Empty(Posicione("JAF", 1,  xFilial("JAF") + cCurso, "JAF_EQVCON"))
		    aRet[nContDis,6] := WebRetConc( cCodCur, cPerlet ,cTurma, cRa, cHabili, cDiscip, PADR(CurDiscip->JC7_MEDFIM,TamSX3( "JC7_MEDFIM" )[1]) )
		else
			if lConc
		    	aRet[nContDis,6] := Posicione("JC7",1, xFilial("JC7")+cRa+ CurDiscip->JC7_CODCUR + CurDiscip->JC7_Perlet + CurDiscip->JC7_Habili + CurDiscip->JC7_Turma + CurDiscip->JC7_DISCIP, ("JC7_MEDCON"))
		 	Else
				aRet[nContDis,6] := Transform(CurDiscip->JC7_MEDFIM,ACPicture("JBS_NOTA"))		 	
		 	Endif
		endif
	
		aRet[nContDis,7] := nFaltas
		aRet[nContDis,8] := nFRQMin
		aRet[nContDis,9] := cSituac
		aRet[nContDis,10]:= cDesSituac
		aRet[nContDis,11]:= cPeriod
		if Empty(CurDiscip->JC7_OUTCUR)
			aRet[nContDis,12]:= CurDiscip->JC7_TURMA
		else
			aRet[nContDis,12]:= CurDiscip->JC7_OUTTUR
		endif
		// Posições reservadas para possiveis necessidades futuras
		aRet[nContDis,13]:= CurDiscip->JC7_DISCIP
		aRet[nContDis,14]:= cUltDtFa
		aRet[nContDis,15]:= nAbnQtd
		aRet[nContDis,16]:= ""
		aRet[nContDis,17]:= ""
		aRet[nContDis,18]:= ""
		aRet[nContDis,19]:= ""
		aRet[nContDis,20]:= ""     
		
	ElseIf nTipLay == 1
		
		cQuery := "SELECT JBQ.JBQ_CODAVA "
		cQuery += " FROM " + RetSqlName("JBQ") + " JBQ "
		cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial("JBQ") + "' "
		If Empty( CurDiscip->JC7_OUTCUR )
			cQuery += " AND   JBQ.JBQ_CODCUR  = '" + cCodCur + "' "
			cQuery += " AND   JBQ.JBQ_PERLET  = '" + cPerlet + "' "
			cQuery += " AND   JBQ.JBQ_HABILI  = '" + cHabili + "' "
		Else
			cQuery += " AND   JBQ.JBQ_CODCUR  = '" + CurDiscip->JC7_OUTCUR + "' "
			cQuery += " AND   JBQ.JBQ_PERLET  = '" + CurDiscip->JC7_OUTPER + "' "
			cQuery += " AND   JBQ.JBQ_HABILI  = '" + CurDiscip->JC7_OUTHAB + "' "
		EndIf
		cQuery += " AND   JBQ.JBQ_TIPO  = '2' "
		cQuery += " AND   JBQ.D_E_L_E_T_  <> '*' "

		OPEN QUERY cQuery ALIAS "CurAvaExa"

		If !CurAvaExa->(Eof())
			cCodAva := CurAvaExa->JBQ_CODAVA
		Endif

		CLOSE QUERY "CurAvaExa"

		If Empty( CurDiscip->JC7_OUTCUR )
			aNotSubs   := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, cCodAva, "2", 1, cHabili, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
		Else 
			aNotSubs   := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, cCodAva, "2", 1, CurDiscip->JC7_OUTHAB, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
		EndIf

		aRet[nContDis, 2] := cAnoLet
		aRet[nContDis, 3] := CurDiscip->JC7_DISCIP
		aRet[nContDis, 4] := CurDiscip->JAE_DESC

		If CurDiscip->JC7_MEDANT > 0
			aRet[nContDis, 5] := Iif( cSituac $ "7|8|9|A", "-", Transform(CurDiscip->JC7_MEDANT,ACPicture("JBS_NOTA") ) )
			
			If !( "-" $ aRet[nContDis, 5] )
//				aRet[nContDis, 5] := Transform( Val( aRet[nContDis, 5] ), "99.9" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aRet[nContDis, 5] := TransForm( U_ACAA290A( Val( aRet[nContDis, 5] ), cCodCur, cPerLet, cHabili, .T.), ACPicture("JBS_NOTA") )
				Else
					aRet[nContDis, 5] := Transform( Val( aRet[nContDis, 5] ), ACPicture("JBS_NOTA") )
				EndIf
			EndIf
		Else
			aRet[nContDis, 5] := "-"
		EndIf
		
		If CurDiscip->JC7_MEDFIM > 0
			aRet[nContDis, 6] := Iif( cSituac $ "7|8|9|A", "-", Transform(CurDiscip->JC7_MEDFIM,ACPicture("JBS_NOTA") ) )
			
			If !( "-" $ aRet[nContDis, 6] )
//				aRet[nContDis, 6] := Transform( Val( aRet[nContDis, 6] ), "99.9" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aRet[nContDis, 6] := TransForm( U_ACAA290A( Val( aRet[nContDis, 6] ), cCodCur, cPerLet, cHabili, .T.), ACPicture("JBS_NOTA") )
				Else
					aRet[nContDis, 6] := Transform( Val( aRet[nContDis, 6] ), ACPicture("JBS_NOTA") )
				EndIf
			EndIf
		Else
			aRet[nContDis, 6] := "-"
		EndIf

		aRet[nContDis, 7] := Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( CurDiscip->JAE_CARGA, TamSX3("JAE_CARGA")[1], TamSX3("JAE_CARGA")[2] ) ) )
		aRet[nContDis, 8] := ""
		aRet[nContDis, 9] := cSituac

		If Empty( CurDiscip->JAE_DISPAI )
			aRet[nContDis,10] := cDesSituac
		Else
			aRet[nContDis,10] := ""
		EndIf
		
		If Val( aNotSubs[1] ) > 0
			aRet[nContDis,11] := Iif( cSituac $ "7|8|9|A", "-", aNotSubs[1] )
			
			If !( "-" $ aRet[nContDis,11] )
//				aRet[nContDis,11] := TransForm( Val( aRet[nContDis,11] ), "99.9" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aRet[nContDis,11] := TransForm( U_ACAA290A( Val( aRet[nContDis,11] ), cCodCur, cPerLet, cHabili, .F.), ACPicture("JBS_NOTA") )
				Else
					aRet[nContDis,11] := TransForm( Val( aRet[nContDis,11] ), ACPicture("JBS_NOTA") )
				EndIf
			EndIf
		Else
			aRet[nContDis,11] := "-"
		EndIf
		
		If Val( aRet[nContDis,11] ) == 0
			aRet[nContDis, 6] := "-"
		EndIf

		If Empty( CurDiscip->JC7_OUTCUR )
	      	If JBO->( FieldPos("JBO_TRMBND") ) > 0
		      	aRet[nContDis,12] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + cCodCur + cPerlet + cHabili + cTurma, "JBO_TRMBND" ) )
			Else
	    	  	aRet[nContDis,12] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + cCodCur + cPerlet + cHabili + cTurma, "JBO_TURMA" ) )
			EndIf
  		Else
			If JBO->( FieldPos("JBO_TRMBND") ) > 0
				aRet[nContDis,12] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ), "JBO_TRMBND" ) )
			Else
				aRet[nContDis,12] := JBO->( Posicione( "JBO", 1, xFilial("JBO") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ), "JBO_TURMA" ) )
			EndIf
		EndIf
		aRet[nContDis,13] := ""

		If ( nSeek := Ascan( aDiscPai, { |x| x[3] == CurDiscip->JAE_DISPAI} ) ) <> 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe Criterio de Arredondamento.                            ³
			//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("ACAA290A")
				aDiscPai[nSeek, 9] += U_ACAA290A( CurDiscip->JC7_MEDFIM, cCodCur, cPerLet, cHabili, .T.)
			Else
				aDiscPai[nSeek, 9] += CurDiscip->JC7_MEDFIM
			EndIf
		EndIf
	EndIf
	
	If nTipLay == 1
		aAvaliacoes := {}
		For nA := 1 To nContaAva
			JBQ->( dbSetOrder(3) )
			
			If Empty( CurDiscip->JC7_OUTCUR )
				cSeekJBQ := xFilial("JBQ") + cCodCur + cPerLet + cHabili + aCab[nA,1]
			Else
				cSeekJBQ := xFilial("JBQ") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB ) + aCab[nA,1]
			EndIf
			
			If JBQ->( MsSeek( cSeekJBQ ) )
				If Empty( aAvaliacoes )
					Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, JBQ->JBQ_DATA, JBQ->JBQ_DATA2 } )
				Else
					dDtaIni := aAvaliacoes[Len( aAvaliacoes ), 3] + 1
					Aadd( aAvaliacoes, { JBQ->JBQ_CODAVA, dDtaIni, JBQ->JBQ_DATA2 } )
				EndIf
			EndIf
		Next nA
	EndIf
		
	nContLanc := 1
	If cTipNot == "1"

		// Se for nota unica
		if Empty(CurDiscip->JC7_OUTCUR)
			cCodAva := WebRetAvUn(cCodCur, cPerlet, cHabili)
		else
			cCodAva := WebRetAvUn(CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER,CurDiscip->JC7_OUTHAB)
		endif
		
		If !Empty(cCodAva)
			if Empty(CurDiscip->JC7_OUTCUR)
				If nTipLay == 1
					aNotas := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, cCodAva, cTipNot, 1, cHabili, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))			
				Else
					aNotas := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, cCodAva, cTipNot, 1, cHabili, , iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
				EndIf
			else
				If nTipLay == 1
					aNotas := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, cCodAva, cTipNot, 1, CurDiscip->JC7_OUTHAB, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL) )			
				Else
					aNotas := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, cCodAva, cTipNot, 1, CurDiscip->JC7_OUTHAB, , iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))			
				EndIf
			endif
			
			If Len(aNotas) > 0
				If nTipLay == 0
					nAva := Ascan( aAvalia, { |x| x[1] == cCodAva } )
					aRet[nContDis, nAva + 20] := aNotas[1]
				ElseIf nTipLay == 1

					If ( nSeek := Ascan( aAvaliacoes, { |x| x[1] == cCodAva } ) ) > 0
						If Empty( CurDiscip->JC7_OUTCUR )
							nCalcFal := CalQtdFal( cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )
							If lAbnQtd
								nCalcAbn := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						Else
							nCalcFal := CalQtdFal( cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, CurDiscip->JC7_OUTHAB, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )	
							If lAbnQtd
								nCalcAbn := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						EndIf
					EndIf

					aRet[nContDis, nPosNota]  := Iif( cSituac $ "7|8|9|A", "-", AllTrim( aNotas[1] ) )

					If !( "-" $ aRet[nContDis, nPosNota] )
//						aRet[nContDis, nPosNota] := Transform( Val( aRet[nContDis, nPosNota] ), "99.9" )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe Criterio de Arredondamento.                            ³
						//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistBlock("ACAA290A")
							aRet[nContDis, nPosNota] := TransForm( U_ACAA290A( Val( aRet[nContDis, nPosNota] ), cCodCur, cPerLet, cHabili, .F.), ACPicture("JBS_NOTA") )
						Else
							aRet[nContDis, nPosNota] := Transform( Val( aRet[nContDis, nPosNota] ), ACPicture("JBS_NOTA") )
						EndIf
					EndIF

					aRet[nContDis, nPosFalta] := Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( nCalcFal, TamSX3("JCH_QTD")[1], TamSX3("JCH_QTD")[2] ) ) )
					aRet[nContDis, nPosABono] := Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( nCalcAbn, TamSX3("JCH_QTD")[1], TamSX3("JCH_QTD")[2] ) ) )
					nPosNota  += 2
					nPosFalta += 2          
				    nPosAbono += 2

				EndIf
			Endif
			
		Endif

	Else
		// Se for por atividade ou por avaliacao
		
		nContaAva := len(aCab)
		For x := 1 to nContaAva
			nAva := Ascan( aAvalia, { |z| z[1] == aCab[x][1] } )
			If aCab[x,1] == "-1"
				If nTipLay == 0
					aRet[nContDis, nContLanc + 20] := Str(CurDiscip->JC7_MEDANT,TamSX3("JC7_MEDANT")[1],TamSX3("JC7_MEDANT")[2])
					nContLanc ++
				EndIf
			Else
				if Empty(CurDiscip->JC7_OUTCUR)
					If nTipLay == 1
						aNotas := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, aCab[x,1], cTipNot, 1, cHabili, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL) )
					Else
						aNotas := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, aCab[x,1], cTipNot, aCab[x,2], cHabili, ,iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					EndIf

					if nAva > 0 .and. aAvalia[nAva][7] == "4" //Avaliacao tipo [Nota Unica]
						For y := 1 to Len(aNotas)
							aNotas[y] := ""
						next y
					endif
				else
					If nTipLay == 1
						aNotas := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, aCab[x,1], cTipNot, 1, CurDiscip->JC7_OUTHAB, .T., iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL) )
					Else
						aNotas := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, aCab[x,1], cTipNot, aCab[x,2], CurDiscip->JC7_OUTHAB, , iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
					EndIf

					if nAva > 0 .and. aAvalia[nAva][7] == "4" //Avaliacao tipo [Nota Unica]
						For y := 1 to Len(aNotas)
							aNotas[y] := ""
						next y
					endif
				endif
				
				If nTipLay == 1
					cCodAva := aCab[x ,1]
					If ( nSeek := Ascan( aAvaliacoes, { |x| x[1] == cCodAva } ) ) > 0
						If Empty( CurDiscip->JC7_OUTCUR )
							nQtdFal := CalQtdFal( cRa, cCodCur, cPerlet, CurDiscip->JC7_TURMA, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						Else
							nQtdFal := CalQtdFal( cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, CurDiscip->JC7_OUTHAB, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )	
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						EndIf
					EndIf
				EndIf

				If nTipLay == 0 .Or.  nTipLay == 1
					For y := 1 to Len(aNotas)
						If nTipLay == 0   
							aRet[nContDis, nContLanc + 20] := aNotas[y]
							nContLanc ++
						ElseIf nTipLay == 1
							aRet[nContDis, nPosNota]  := Iif( cSituac $ "7|8|9|A", "-", AllTrim( aNotas[y] ) )

							If !( "-" $ aRet[nContDis, nPosNota] )
//								aRet[nContDis, nPosNota] := Transform( Val( aRet[nContDis, nPosNota] ), "99.9" )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifica se existe Criterio de Arredondamento.                            ³
								//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If ExistBlock("ACAA290A")
									aRet[nContDis, nPosNota] := TransForm( U_ACAA290A( Val( aRet[nContDis, nPosNota] ), cCodCur, cPerLet, cHabili, .F.), ACPicture("JBS_NOTA") )
								Else
									aRet[nContDis, nPosNota] := Transform( Val( aRet[nContDis, nPosNota] ), ACPicture("JBS_NOTA") )
								EndIf
							EndIf
							
							aRet[nContDis, nPosFalta] := Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( nQtdFal, TamSX3("JCH_QTD")[1], TamSX3("JCH_QTD")[2] ) ) )
							aRet[nContDis, nPosAbono] := Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( nAbnQtd, TamSX3("JCH_QTD")[1], TamSX3("JCH_QTD")[2] ) ) )
	
							nPosNota  += 2
							nPosFalta += 2
							nPosAbono += 2
							nTotFal   += nQtdFal
						EndIf

					Next
				Else
					nPosAtiv  := 7
					nPosNota  := 8
					cCodAval  := aCab[x,1]
					
					If ( nSeek := Ascan( aAvaliacoes, { |x| x[1] == cCodAval } ) ) > 0
						If Empty( CurDiscip->JC7_OUTCUR )
							nFaltas := CalQtdFal( cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						Else
							nFaltas := CalQtdFal( cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, CurDiscip->JC7_DISCIP, CurDiscip->JC7_OUTHAB, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3] )	
							If lAbnQtd
								nAbnQtd := CalQtdAbn(cRa, cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cHabili, aAvaliacoes[nSeek, 2], aAvaliacoes[nSeek, 3],)
							EndIf
						EndIf
					EndIf

					
					If Empty( CurDiscip->JC7_OUTCUR )
						cSeekJD9 := xFilial("JD9") + cCodCur + cPerlet + cHabili + cTurma + cCodDis + aCab[x,1]
					Else
						cSeekJD9 := xFilial("JD9") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ) + cCodDis + aCab[x,1]
					EndIf

					If JD9->( MsSeek( cSeekJD9 ) )
						//-- Soma a quantidade de atividades da avaliacao.
						cQuery := "SELECT COUNT(*) QTDATIVID FROM " + RetSqlName("JDA")
						cQuery += " WHERE JDA_FILIAL = '" + xFilial("JDA") + "' AND"
						If Empty( CurDiscip->JC7_OUTCUR )
							cQuery += " JDA_CODCUR = '" + cCodCur + "' AND"
							cQuery += " JDA_PERLET = '" + cPerLet + "' AND"
							cQuery += " JDA_HABILI = '" + cHabili + "' AND"
							cQuery += " JDA_TURMA  = '" + cTurma  + "' AND"
						Else
							cQuery += " JDA_CODCUR = '" + CurDiscip->JC7_OUTCUR + "' AND"
							cQuery += " JDA_PERLET = '" + CurDiscip->JC7_OUTPER + "' AND"
							cQuery += " JDA_HABILI = '" + CurDiscip->JC7_OUTHAB + "' AND"
							cQuery += " JDA_TURMA  = '" + CurDiscip->JC7_OUTTUR  + "' AND"
						EndIf                   
						If lSubTurma
							cQuery += " JDA_SUBTUR = '" + CurDiscip->JC7_SUBTUR + "' AND"
						Endif
						cQuery += " JDA_CODDIS = '" + cCodDis + "' AND"
						cQuery += " JDA_CODAVA = '" + aCab[x,1] + "' AND"
						cQuery += " D_E_L_E_T_ = ' '"

						OPEN QUERY cQuery ALIAS "ContAtiv"
						
						If Empty(CurDiscip->JC7_OUTCUR)
							aNotas := WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, aCab[x,1], cTipNot, ( ContAtiv->QTDATIVID + 1 ), cHabili, , iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL) )
						Else
							aNotas := WebRetNota(cRa, CurDiscip->JC7_OUTCUR, CurDiscip->JC7_OUTPER, CurDiscip->JC7_OUTTUR, cCoddis, aCab[x,1], cTipNot, ( ContAtiv->QTDATIVID + 1 ), CurDiscip->JC7_OUTHAB, , iif(lSubTurma,CurDiscip->JC7_SUBTUR, NIL))
						EndIf
						
						if nAva > 0 .and. aAvalia[nAva][7] == "4" //Avaliacao tipo [Nota Unica]
							For y := 1 to Len(aNotas)
								aNotas[y] := ""
							next y
						endif
						//-- Multiplico o numero de atividades por dois, pois preciso de duas colunas para cada atividade,
						//-- uma coluna para descricao e a outra para nota.
						Aadd(aRet, Array( ( ContAtiv->QTDATIVID * 2 ) + 8 ) )
						
						CLOSE QUERY "ContAtiv"
	
						aRet[Len( aRet ), 1] := cPeriod
						aRet[Len( aRet ), 2] := cAnoLet
						aRet[Len( aRet ), 3] := CurDiscip->JC7_DISCIP
						aRet[Len( aRet ), 4] := CurDiscip->JAE_DESC
						aRet[Len( aRet ), 5] := aCab[x,1]

						If Empty( CurDiscip->JC7_OUTCUR )
							aRet[Len( aRet ), 6] := JBQ->( Posicione( "JBQ", 3, xFilial("JBQ") + cCodCur + cPerlet + cHabili + aCab[x,1], "JBQ_DESC" ) )
						Else
							aRet[Len( aRet ), 6] := JBQ->( Posicione( "JBQ", 3, xFilial("JBQ") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB ) + aCab[x,1], "JBQ_DESC" ) )
						EndIf
						
						If Empty( CurDiscip->JC7_OUTCUR )
							cSeekJDA := xFilial("JDA") + cCodCur + cPerlet + cHabili + cTurma + cCodDis + aCab[x,1] + iif(lSubTurma,CurDiscip->JC7_SUBTUR, "") 
						Else
							cSeekJDA := xFilial("JDA") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ) + cCodDis + aCab[x,1] + iif(lSubTurma,CurDiscip->JC7_SUBTUR, "")
						EndIf

						JDA->( dbSetOrder( 6 ) )						
						JDA->( MsSeek( cSeekJDA ) )
						
						While JDA->( !Eof() .And. JDA_FILIAL + JDA_CODCUR + JDA_PERLET + JDA_HABILI + JDA_TURMA + JDA_CODDIS + JDA_CODAVA + iif(lSubTurma,JDA_SUBTUR, "")== cSeekJDA )
							
							lComparec := .T.
							lDivTurma := .F.
							
							If Empty( CurDiscip->JC7_OUTCUR )
								cSeekJDC := xFilial("JDA") + cCodCur + cPerlet + cHabili + cTurma + cCodDis + aCab[x,1] + JDA->JDA_ATIVID + cRa
							Else
								cSeekJDC := xFilial("JDA") + CurDiscip->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ) + cCodDis + aCab[x,1] + JDA->JDA_ATIVID + cRa
							EndIf
							
							If JDC->( MsSeek( cSeekJDC ) )
								lComparec  := JDC->JDC_COMPAR == "1" 
								lDivTurma  := "SUB" $ Upper( JDA->JDA_DESC ) .And. JDC->JDC_COMPAR == "2" .And. Empty( JDC->JDC_NOTA )
							EndIf

							aRet[Len( aRet ), nPosAtiv] := JDA->JDA_DESC
	
							If     !lComparec .And. !lDivTurma
								aRet[Len( aRet ), nPosNota] := "N/C"
							ElseIf lDivTurma
								aRet[Len( aRet ), nPosNota] := "-"
							Else
								aRet[Len( aRet ), nPosNota] := "N"
							EndIF
							
							nPosAtiv += 2
							nPosNota += 2
							
							JDA->( dbSkip() )
						EndDo
						
						nPosAtiv := 7
						nPosNota := 8

						For y := 1 to Len( aNotas )
								
							If aNotas[y] == Nil //.Or. aRet[Len( aRet ), nPosNota] == "N/C"
								Loop
							EndIf
							
							//-- Quando existirem mais de uma atividade, desconsidera a ultima nota que se trata da media da avaliacao.
							If y > 1 .And. y == Len( aNotas )
								Exit
							EndIf

							If aRet[Len( aRet ), nPosNota] == "N"
								aRet[Len( aRet ), nPosNota] := Iif( "-" $ aNotas[y], "A/N", aNotas[y] )
								
								If !( "A/N" $ aRet[Len( aRet ), nPosNota] )
//									aRet[Len( aRet ), nPosNota] := Transform( Val( aRet[Len( aRet ), nPosNota] ), "99.9" )
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Verifica se existe Criterio de Arredondamento.                            ³
									//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If ExistBlock("ACAA290A")
										aRet[Len( aRet ), nPosNota] := TransForm( U_ACAA290A( Val( aRet[Len( aRet ), nPosNota] ), cCodCur, cPerLet, cHabili, .F.), ACPicture("JBS_NOTA") )
									Else
										aRet[Len( aRet ), nPosNota] := Transform( Val( aRet[Len( aRet ), nPosNota] ), ACPicture("JBS_NOTA") )
									EndIf
								EndIf
							EndIf
								
							nPosAtiv += 2
							nPosNota += 2
						Next

						nPosMedia := nPosAtiv
						nPosFalta := nPosAtiv + 1
						nPosAbono := nPosAtiv + 1
						
						aRet[Len( aRet ), nPosMedia ] := Iif( "-" $ aNotas[Len( aNotas )], "A/N", aNotas[Len( aNotas )] )
						
						If !( "A/N" $ aRet[Len( aRet ), nPosMedia ] )
//							aRet[Len( aRet ), nPosMedia ] := Transform( Val( aRet[Len( aRet ), nPosMedia ] ), "99.9" )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica se existe Criterio de Arredondamento.                            ³
							//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ExistBlock("ACAA290A")
								aRet[Len( aRet ), nPosMedia ] := TransForm( U_ACAA290A( Val( aRet[Len( aRet ), nPosMedia ] ), cCodCur, cPerLet, cHabili, .T.), ACPicture("JBS_NOTA") )
							Else
								aRet[Len( aRet ), nPosMedia ] := Transform( Val( aRet[Len( aRet ), nPosMedia ] ), ACPicture("JBS_NOTA") )
							EndIf
						EndIf
						
						aRet[Len( aRet ), nPosFalta ] := nFaltas
						aRet[Len( aRet ), nPosAbono ] := nAbnQtd
					EndIf
				EndIf				
				// Maximo de atividades para esta Avaliacao (Menos) As que foram lançadas
				// Para posicionar no proxima Avaliacao
				nContLanc += (aCab[x,2] - Len(aNotas))
			Endif
		Next
		
		If nTipLay == 1
			nPercFalta := ( nTotFal / CurDiscip->JAE_CARGA ) * 100
			aRet[nContDis, 8]	:= Iif( cSituac $ "7|8|9|A", "-", AllTrim( Str( nPercFalta, 3 ) ) )
		EndIf
	Endif

	CurDiscip->(DbSkip())

End

If nTipLay == 0
	// FAZER A QUEBRA POR ANO / PERIODO /  PERLET
	aRet := aSort( aRet,,,{|x,y| x[3]+x[11]+x[1] < y[3]+y[11]+y[1]} )
EndIf

CLOSE QUERY "CurDiscip"
Dbselectarea("JA2")

If nTipLay == 1
	For nA := 1 To Len( aDiscPai )
		nPosNota    := 14
		nPosFalta   := 15
		nPosDisc1   := 20
		nPosDisc2   := 21
		nPosDisc3   := 22
		nNotaPai    := 0
		nMediaAntes := 0
		nSomaPeso   := 0
		
		aCab      := WebHBoleti(aDiscPai[nA, 16], aDiscPai[nA, 17] ,aDiscPai[nA, 19], aDiscPai[nA, 18], .T., nTipLay )
		nContaAva := 0
		nContaAti := 0
			
		If Empty( aCab )
			aCab := ACLone( aCabOri )
		EndIf
			
		For x := 1 to Len(aCab)
			nContaAva += 1
			nContaAti += aCab[x,2]
		Next

		Aadd(aRet, Array( ( nContaAva * 2 ) + 13 ) )

		aRet[Len( aRet ), 1] := aDiscPai[nA, 1]
		aRet[Len( aRet ), 2] := aDiscPai[nA, 2]
		aRet[Len( aRet ), 3] := aDiscPai[nA, 3]
		aRet[Len( aRet ), 4] := aDiscPai[nA, 4]
		aRet[Len( aRet ), 5] := ""
		aRet[Len( aRet ), 6] := "-"
		aRet[Len( aRet ), 7] := AllTrim( Str( aDiscPai[nA, 5], TamSX3("JAE_CARGA")[1], TamSX3("JAE_CARGA")[2] ) )
		aRet[Len( aRet ), 8] := AllTrim( Str( ( ( aDiscPai[nA, 8] / aDiscPai[nA, 5] ) * 100 ), 3 ) )
		aRet[Len( aRet ), 9] := ""
		aRet[Len( aRet ),10] := ""
		aRet[Len( aRet ),11] := "-"
		aRet[Len( aRet ),12] := aDiscPai[nA, 13]
		aRet[Len( aRet ),13] := Padl( aDiscPai[nA, 3], Len( JAE->JAE_DISPAI ) + 1 )

		For nB := 1 To nContaAva
			nNotaPai    := aDiscPai[ nA, nPosDisc1 ] / aDiscPai[ nA, nPosDisc2 ]
			nMediaAntes += nNotaPai * aDiscPai[ nA, nPosDisc2 ] // Posicione( "JBQ", 3, xFilial("JBQ") + aDiscPai[ nA, 16 ] + aDiscPai[ nA, 17 ] + aDiscPai[ nA, 18 ] + aCab[nB,1] , "JBQ_PESO" )
			nSomaPeso   := aDiscPai[ nA, nPosDisc2 ]
				
			aRet[Len( aRet ), nPosNota ] := Iif( nNotaPai == 0, "-" , Transform(nNotaPai,ACPicture("JBS_NOTA") )) 
				
			If !( "-" $ aRet[Len( aRet ), nPosNota ] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aRet[Len( aRet ), nPosNota ] := TransForm( U_ACAA290A( Val( aRet[Len( aRet ), nPosNota ] ), cCodCur, cPerLet, cHabili, .T.), ACPicture("JBS_NOTA") )
				Else
					aRet[Len( aRet ), nPosNota ] := Transform( Val( aRet[Len( aRet ), nPosNota ] ), ACPicture("JBS_NOTA") )
				EndIf
			EndIf
			
			aRet[Len( aRet ), nPosFalta] := AllTrim( Str( aDiscPai[ nA, nPosDisc3 ], TamSX3("JCH_QTD")[1], TamSX3("JCH_QTD")[2] ) )
			
			nPosDisc1 += 3
			nPosDisc2 += 3
			nPosDisc3 += 3
			nPosNota  += 2
			nPosFalta += 2
		Next nB
				
		If !Empty( aDiscPai[nA, 14] )
			aRet[Len( aRet ), 5]  := Iif( nMediaAntes == 0, "-" ,  Transform(aDiscPai[nA, 14] / nSomaPeso, ACPicture("JBS_NOTA")) ) 
			
			If !( "-" $ aRet[Len( aRet ), 5] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe Criterio de Arredondamento.                            ³
				//³ Quarto parametro indica que eh arredondamento de media, e nao de nota.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("ACAA290A")
					aRet[Len( aRet ), 5] := TransForm( U_ACAA290A( Val( aRet[Len( aRet ), 5] ), cCodCur, cPerLet, cHabili, .T.), ACPicture("JBS_NOTA") )
				Else
					aRet[Len( aRet ), 5] := Transform( Val( aRet[Len( aRet ), 5] ), ACPicture("JBS_NOTA") )
				EndIf
			EndIf
		Else
			aRet[Len( aRet ), 5]  := "-"
		EndIf
			
		JC7->( dbSetOrder( 1 ) )
		If JC7->( !dbSeek( xFilial("JC7") + Padr( cRa, TamSx3("JC7_NUMRA")[1] ) + aDiscPai[ nA, 16 ] + aDiscPai[ nA, 17 ] + aDiscPai[ nA, 18 ] + aDiscPai[ nA, 19 ] + aDiscPai[ nA, 15 ] ) )
			JC7->( dbSetOrder( 8 ) )
			JC7->( dbSeek( xFilial("JC7") + Padr( cRa, TamSx3("JC7_NUMRA")[1] ) + aDiscPai[ nA, 16 ] + aDiscPai[ nA, 17 ] + aDiscPai[ nA, 18 ] + aDiscPai[ nA, 19 ] + aDiscPai[ nA, 15 ] ) )
		EndIf
		
		cSituac := Alltrim( JC7->JC7_SITUAC )
	
		// Trago a descricao da situação
		If Empty( cSituac )
			cDesSituac := "Em Branco"
		Else
			cDesSituac := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituac } )][3] ))
		EndIf

		If cSituac $ "7|8|9|A"
			aRet[Len( aRet ), 5] := "-"
			aRet[Len( aRet ), 6] := "-"
			aRet[Len( aRet ), 7] := "-"
			aRet[Len( aRet ), 8] := "-"
		ElseIf !( "-" $ aRet[Len( aRet ), 5] )
			aSituacao  := AcaSitDis( aDiscPai[ nA, 16 ], aDiscPai[ nA, 17 ], aDiscPai[ nA, 18 ], Val( aRet[Len( aRet ), 5] ), 100 - Val( aRet[Len( aRet ), 8] ), .T., aDiscPai[nA, 11], aDiscPai[nA, 12] == "2" )
			cSituac    := aSituacao[1]
			cDesSituac := aSituacao[2]
			
			If Empty( cSituac )
				cDesSituac := "Em Branco"
			EndIf
		EndIf
		
		aRet[Len( aRet ), 9] := cSituac
		aRet[Len( aRet ),10] := Iif( cSituac == "5", Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = "3" } )][3] )), cDesSituac )
		
		nPosNota  := 14
		nPosFalta := 15

		For nB := 1 To nContaAva
			If cSituac $ "7|8|9|A"
				aRet[Len( aRet ), nPosNota ] := "-"
				aRet[Len( aRet ), nPosFalta] := "-"
				aRet[Len( aRet ), nPosAbono] := "-"
			EndIf
			nPosNota  += 2
			nPosFalta += 2
		Next nB
	Next nA
	
	aRet := aSort( aRet,,,{|x,y| x[3] < y[3] } )
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebRetNota³ Autor ³Harley Cabral                 ³ 17/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array com as notas da avaliação para o boletim do   ³±±
±±³			 ³  aluno                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cRa      - RA do aluno                                      ³±±
±±³          ³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cTurma   - Codigo da Turma                                  ³±±
±±³          ³ cCodDis  - Codigo da Desciplina                             ³±±
±±³			 ³ cCodAva  - Codigo da Avaliacao                              ³±±
±±³          ³ cTipNot  - Tipo de notas (JAS_TIPNOT)                       ³±±
±±³			 ³ nTotNotas- Quantidade maxima de notas para a avaliacao      ³±±
±±³			 ³               (Este parametro deve conter o maximo de       ³±±
±±³			 ³               "colunas" para a avaliacao para a montagem    ³±±
±±³			 ³               do boletim)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna um vetor com todas as notas para a avaliacao e a    ³±±
±±³          ³  media da avaliacao na ultima posicao (nTotNotas)           ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebRetNota(cRa, cCodCur, cPerlet, cTurma, cCoddis, cCodAva, cTipNot, nTotNotas, cHabili, lTipRet, cSubTurma)
Local aRet		:= {}
Local aAtivid	:= {}
Local cQuery	:= ""
Local cCodAti	:= ""
Local x			:= 0
Default cSubTurma := ""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  
Default lTipRet := .F.
aRet := Array(nTotNotas)

// Por atividade
If cTipNot == "3" .And. !lTipRet
	
	// Trazando as atividades
	aAtivid := WebNFCab(cCodCur, cPerlet, cHabili,  .T., cCodDis, "1", cTurma, cCodAva, , ,cSubTurma)
	For x := 1 to Len(aAtivid)
		cCodAti := aAtivid[x,1]
		cQuery := "SELECT JDC.JDC_CONCEI CONCEI, JDC_NOTA NOTA "
		cQuery += " FROM " + RetSqlName("JDC") + " JDC "
		cQuery += " WHERE JDC.JDC_FILIAL  = '" + xFilial("JBS") + "' "
		cQuery += " AND   JDC.JDC_NUMRA   = '" + cRa + "' "
		cQuery += " AND   JDC.JDC_CODCUR  = '" + cCodCur + "' "
		cQuery += " AND   JDC.JDC_PERLET  = '" + cPerlet + "' "
		cQuery += " AND   JDC.JDC_HABILI  = '" + cHabili + "' "
		cQuery += " AND   JDC.JDC_TURMA   = '" + cTurma + "' "
		cQuery += " AND   JDC.JDC_CODDIS  = '" + cCoddis + "' "
		cQuery += " AND   JDC.JDC_CODAVA  = '" + cCodAva + "' "
		cQuery += " AND   JDC.JDC_ATIVID  = '" + cCodAti + "' "
		cQuery += " AND   JDC.D_E_L_E_T_  <> '*' "
		
		OPEN QUERY cQuery ALIAS "CurNotas"
		If !CurNotas->(Eof())
			If Empty(CurNotas->CONCEI)
				cNota := Transform(CurNotas->NOTA,ACPicture("JDC_NOTA"))//Str(CurNotas->NOTA,5,2)
			Else
				cNota := CurNotas->CONCEI
			Endif
		Else
			cNota := "-"
		Endif
		
		if len(aRet) >= x
			aRet[x] := cNota
		endif
		
		CLOSE QUERY "CurNotas"
		Dbselectarea("JA2")
	Next
Endif

cQuery := "SELECT JBS_CONCEI CONCEI, JBS_NOTA NOTA "
cQuery += " FROM " + RetSqlName("JBS") + " JBS "
cQuery += " WHERE JBS.JBS_FILIAL  = '" + xFilial("JBS") + "' "
cQuery += " AND   JBS.JBS_NUMRA   = '" + cRa + "' "
cQuery += " AND   JBS.JBS_CODCUR  = '" + cCodCur + "' "
cQuery += " AND   JBS.JBS_PERLET  = '" + cPerlet + "' "
cQuery += " AND   JBS.JBS_HABILI  = '" + cHabili + "' "
cQuery += " AND   JBS.JBS_TURMA   = '" + cTurma + "' "
cQuery += " AND   JBS.JBS_CODDIS  = '" + cCoddis + "' "
cQuery += " AND   JBS.JBS_CODAVA  = '" + cCodAva + "' "
cQuery += " AND   JBS.D_E_L_E_T_  <> '*' "

OPEN QUERY cQuery ALIAS "CurNotas"
If !CurNotas->(Eof())
	If Empty(CurNotas->CONCEI)
		cNota := Transform(CurNotas->NOTA, ACPicture("JBS_NOTA") )//Str(CurNotas->NOTA,5,2)
	Else
		cNota := CurNotas->CONCEI
	Endif
Else
	cNota := "-"
Endif

aRet[nTotNotas] := cNota

If cTipNot == "2"
	// Se for por avaliação, lanco a nota no lugar da primeira atividade (1ª coluna)
	aRet[1] := cNota
Endif
CLOSE QUERY "CurNotas"
Dbselectarea("JA2")

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebRetAvUn³ Autor ³Harley Cabral                 ³ 17/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o codigo da avaliacao única de discilina            ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cPerlet  - Codigo do Periodo                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Código da avaliacao caso exista, se nao existir retorno     ³±±
±±³          ³  string em branco ("")                                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebRetAvUn(cCodCur, cPerlet, cHabili)
Local cCodAva	:= ""
Local cQuery	:= ""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  

cQuery := "SELECT JBQ.JBQ_CODAVA "
cQuery += " FROM " + RetSqlName("JBQ") + " JBQ "
cQuery += " WHERE JBQ.JBQ_FILIAL = '" + xFilial("JBQ") + "' "
cQuery += " AND   JBQ.JBQ_CODCUR  = '" + cCodCur + "' "
cQuery += " AND   JBQ.JBQ_PERLET  = '" + cPerlet + "' "
cQuery += " AND   JBQ.JBQ_HABILI  = '" + cHabili + "' "
cQuery += " AND   JBQ.JBQ_TIPO  = '4' "
cQuery += " AND   JBQ.D_E_L_E_T_  <> '*' "

OPEN QUERY cQuery ALIAS "CurAvaUni"

If !CurAvaUni->(Eof())
	cCodAva := CurAvaUni->JBQ_CODAVA
Endif

CLOSE QUERY "CurAvaUni"
Dbselectarea("JA2")

Return cCodAva




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WEBDATA³ Autor ³SILVANIA C CAETANO ³ 26/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o array com a data de inicio da disciplina para a tela
de conteúdo programático ³
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  cPerlet  - Codigo do Periodo                                ++
±±³          ³  cCodCur  - Codigo do Curso                                 ³±±
±±³		cDisc  	 - Codigo da Disciplina   		            ±±
±±³		cProfMat - Matricula do Professor
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebData(cPer,	cCurso ,cDisc, cTurma, cProfMat, cHabili, cDiaSem )
Local aRet  := {}
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])

cQuery :="Select DISTINCT JBL.JBL_DIASEM, JAU.JAU_DATA, JBL.JBL_HORA1, JBL.JBL_HORA2"
cQuery +=" FROM  "+RetSqlName("JBL")+" JBL, "+RetSqlName("JAU")+" JAU "
cQuery +=" WHERE JBL.JBL_CODCUR ="  + valtosql(cCurso)
cQuery +=" AND JBL.JBL_PERLET =" + valtosql(cPer)
cQuery +=" AND JBL.JBL_HABILI =" + valtosql(cHabili)
cQuery +=" AND JBL.JBL_CODDIS =" + valtosql(cDisc)
cQuery +=" AND JBL.JBL_TURMA =" + valtosql(cTurma)
cQuery +=" AND JAU.JAU_CODCUR = JBL.JBL_CODCUR"
cQuery +=" AND JAU.JAU_PERLET = JBL.JBL_PERLET "
cQuery +=" AND JAU.JAU_HABILI = JBL.JBL_HABILI "
cQuery +=" AND JAU.JAU_TURMA  = JBL.JBL_TURMA"
cQuery +=" AND JAU.JAU_CODDIS = JBL.JBL_CODDIS"
cQuery +=" AND JAU.JAU_FILIAL = '"+xFilial("JAU")+"' AND JAU.D_E_L_E_T_ <> '*' AND "
cQuery +=" JBL.JBL_FILIAL = '"+xFilial("JBL")+"'AND JBL.D_E_L_E_T_ <> '*' "

if !Empty(cDiaSem)
	cQuery +=" AND JBL.JBL_DIASEM = "+ valtosql( cDiaSem )
else
	if upper(substr(TCGETDB(),1,6))=="ORACLE"
		cQuery +=" AND JBL.JBL_DIASEM = TO_CHAR(TO_DATE(JAU.JAU_DATA, 'YYYYMMDD'),'D')"
	elseif upper(substr(TCGETDB(),1,5))=="MSSQL"
		cQuery +=" AND JBL.JBL_DIASEM = DATEPART(DW,JAU.JAU_DATA) "
	ENDIF
endif
cQuery +=" Order by JAU_DATA "

OPEN QUERY cQuery ALIAS "aData"

While !aData->(Eof())
	Aadd(aRet, {;
	aData->JAU_DATA,;   //  [1]
	aData->JBL_HORA1,;  //  [2]
	aData->JBL_HORA2,;  //  [3]
	aData->JBL_DIASEM;  //  [4]
	})
	aData->(DbSkip())
End

CLOSE QUERY "aData"
Dbselectarea("JA2")

Return aRet

/*

FUNCAO PARA VERIFICAR SE GABARITO ESTA DISPONIVEL

AUTOR. WILKER

*/
Function WebGab_ON(cProcesso,cFase)
Local bExibe := .F.
Local cHora  := ""
Local aArea := GetArea()
Local nDiasFim := GetNewPar("MV_ACWLGAB",30) // numero de dias para mostrar gabarito
Local cGabarito:= ""
Local dDtGab   := CtoD("  /  /  ")
Local cHrGab   := ""

cProcesso   := Padr(cProcesso,TamSx3("JAI_CODIGO")[1])
cFase       := Padr(cFase,TamSx3("JAI_FASE")[1])

JAI->(dbsetorder(1))
cHora := substr( time(),1,5 )
JAI->( dbseek(xFilial("JAI")+cProcesso+cFase) )
cGabarito:= JAI->JAI_CODGAB
dDtGab   := JAI->JAI_DTIGB
cHrGab   := JAI->JAI_HRIGB

if JAI->( dbseek(xFilial("JAI")+cProcesso) )
   While JAI->(!EOF()) .AND. JAI->JAI_CODIGO == cProcesso
	    If cGabarito == JAI->JAI_CODGAB
			If dDtGab < JAI->JAI_DTIGB
			   dDtGab:= JAI->JAI_DTIGB
			   cHrGab:= JAI->JAI_HRIGB
			ElseIf dDtGab == JAI->JAI_DTIGB
				If cHrGab < JAI->JAI_HRIGB
				   cHrGab:= JAI->JAI_HRIGB			
				EndIf
			EndIf
		EndIf
		JAI->(DbSkip())
	End
Endif
If dDtGab <= date()  .AND. (dDtGab+nDiasFim) >= date() // esta dentro do periodo
	If dDtGab == Date()
		If cHrGab <= cHora
			bExibe := .T.
		EndIf
	Else
		bExibe := .T.
	EndIf
else	
	bExibe := .F.   // ..::: NAO EXIBIR
endif
RestArea(aArea)
Return bExibe


Function WebLISTA_ON()
Local bExibe     := .F.
Local cHoraAtual := ""
Local cQuery     := ""

cHoraAtual := substr( time(),1,5 )

cQuery := " SELECT JAC.JAC_DTILA, JAC.JAC_HRILA  "
cQuery += " FROM " + retsqlname("JAC") + " JAC, " + retsqlname('JA6') + " JA6 "
cQuery += " WHERE JAC.JAC_FILIAL = " + valtosql( xfilial("JAC") )
cQuery += " 	AND JA6.JA6_FILIAL = " + valtosql( xfilial("JA6"))
cQuery += " 	AND JAC.JAC_DTILA <= " + valtosql( dtos(date()) ) // DATA INICIO DA LISTA MENOR QUE A DATABASE
cQuery += " 	AND JAC.JAC_DATA2 >= " + valtosql( dtos(date()) ) // DATA FINAL DE MATRICULA MAIOR QUE A DATABASE
cQuery += " 	AND JAC.JAC_DTILA <> " + valtosql( "" ) 		   // DATA INICIO DA LISTA NAO-BRANCO
cQuery += " 	AND JAC.JAC_CODIGO = JA6.JA6_CODIGO "
cQuery += " 	AND JA6.JA6_STATUS = '1' " 						   //SOMENTE PS QUE JA FORAM PROCESSADOS.	
cQuery += "     AND JAC.D_E_L_E_T_  = ' ' " 
cQuery += "     AND JA6.D_E_L_E_T_  = ' ' " 

OPEN QUERY cQuery ALIAS "LISTA"

While ! LISTA->( Eof() )
	bExibe := .T. // se houver pelo menos um processo q satisfaça a condicao
	
	if ( LISTA->JAC_DTILA == dtos( date() ) ) .AND. ( cHoraAtual <= LISTA->JAC_HRILA )
		bExibe := .F.   // ..::: NAO EXIBIR
	endif
	
	LISTA->( dbskip() )
End
CLOSE QUERY "LISTA"
Dbselectarea("JA2")

Return bExibe


/*

funcao que retorna os aproveitamentos de estudo

autor. harley / customizado por wilker

*/

FUNCTION APR_ESTUDO(cNumRA, cCodCur, cHabili)
Local aRetorno  	:={}
Local cQuery    	:= ""
Local cPeriodo  	:= ""
Local cAnolet   	:= ""
Local cSituacao 	:= ""
Default cHabili	    := Padr(cHabili,TamSx3("JC7_HABILI")[1])  

// JBE
JBE->(dbsetorder(1))

// Repito a operação para alunos em aproveitamento de curso
// ::::::::::::::::::::::::::::::::::::::::::::::::::::

CLOSE QUERY "APRESTUDO"
Dbselectarea("JA2")

cQuery := " SELECT DISTINCT JCO.JCO_NUMRA, JCO.JCO_CODCUR, JCO.JCO_PERLET, JCO.JCO_DISCIP, JCO.JCO_ANOINS, JCO.JCO_MEDFIM, JCO.JCO_MEDCON, JCO.JCO_HABILI, " +CHR(13)+CHR(10)
cQuery += " JAR.JAR_PERIOD, JAR.JAR_ANOLET, JAE.JAE_CARGA, JAE.JAE_DESC "
//cQuery += " JAR.JAR_PERIOD, JAR.JAR_ANOLET, JAE.JAE_CARGA, JAE.JAE_DESC, JAW.JAW_DPERLE "

cQuery += " FROM "+RETSQLNAME("JCO")+" JCO, "+CHR(13)+CHR(10)
cQuery += RETSQLNAME("JAR")+" JAR, "+CHR(13)+CHR(10)
cQuery += RETSQLNAME("JAE")+" JAE  "+CHR(13)+CHR(10)
//cQuery += RETSQLNAME("JAH")+" JAH, "+CHR(13)+CHR(10)
//cQuery += RETSQLNAME("JAW")+" JAW "+CHR(13)+CHR(10)
cQuery += " WHERE JCO.D_E_L_E_T_ <> "+valtosql("*")+CHR(13)+CHR(10)
cQuery += " AND JCO.JCO_FILIAL =  "+valtosql( xFilial("JCO")  )+CHR(13)+CHR(10)

cQuery += " AND JAR.D_E_L_E_T_ <> "+valtosql("*")+CHR(13)+CHR(10)
cQuery += " AND JAR.JAR_FILIAL =  "+valtosql( xFilial("JAR")  )+CHR(13)+CHR(10)

cQuery += " AND JAE.D_E_L_E_T_ <> "+valtosql("*")+CHR(13)+CHR(10)
cQuery += " AND JAE.JAE_FILIAL =  "+valtosql( xFilial("JAE")  )+CHR(13)+CHR(10)

//cQuery += " AND JAH.JAH_CURSO = JCO.JCO_CODCUR "
//cQuery += " AND JAW.JAW_CURSO = JAH.JAH_CURSO "
//cQuery += " AND JAW.JAW_VERSAO = JAH.JAH_VERSAO "

// - JAR ( CURSO VIGENTE X PERIODO LETIVO )
cQuery += " AND JAR.JAR_CODCUR = JCO.JCO_CODCUR "
cQuery += " AND JAR.JAR_PERLET = JCO.JCO_PERLET "
cQuery += " AND JAR.JAR_HABILI = JCO.JCO_HABILI "

// - JAE ( DISCIPLINA )
cQuery += " AND JAE.JAE_CODIGO = JCO.JCO_DISCIP "



if !Empty(cNumRA)
	cQuery += " AND   JCO.JCO_NUMRA = "+valtosql(cNumRa)+CHR(13)+CHR(10)
endif

if !Empty(cCodCur)
	cQuery += " AND   JCO.JCO_CODCUR = "+valtosql(cCodCur)+CHR(13)+CHR(10)
endif
if !Empty(cHabili)
	cQuery += " AND   JCO.JCO_HABILI = "+valtosql(cHabili)+CHR(13)+CHR(10)
endif
cQuery += " ORDER BY JCO.JCO_NUMRA, JCO.JCO_CODCUR, JCO.JCO_DISCIP, JCO.JCO_PERLET "

OPEN QUERY cQuery ALIAS "APRESTUDO"


While ! APRESTUDO->(Eof())
	
	
	cAnoLet := ""
	cSituacao := STR0055 //'APROVEITAMENTO DE ESTUDO'
	
	if JBE->(dbseek(xFilial("JBE")+APRESTUDO->JCO_NUMRA+APRESTUDO->JCO_CODCUR+APRESTUDO->JCO_PERLET+APRESTUDO->JCO_HABILI))
		cAnoLet := JBE->JBE_ANOLET
	endif
	
	cPeriodo := Alltrim( Str( Val( APRESTUDO->JAR_PERIOD ), 2, 0 ) )
	
	AADD(aRetorno,{	APRESTUDO->JCO_PERLET,;
	APRESTUDO->JAE_DESC,;
	ALLTRIM(APRESTUDO->JCO_ANOINS),;
	0,;
	APRESTUDO->JCO_MEDFIM,;
	APRESTUDO->JAE_CARGA,;
	cSituacao,;
	cAnoLet,;
	STR0056,;  // "Semestre" jar_dperlet
	APRESTUDO->JAR_PERIOD,;
	JAR->JAR_ANOLET,;
	APRESTUDO->JCO_DISCIP,;
	APRESTUDO->JCO_MEDCON,;
	ALLTRIM(APRESTUDO->JCO_ANOINS)+cPeriodo,;
	APRESTUDO->JCO_HABILI})
	
	APRESTUDO->(DbSkip())
End

CLOSE QUERY "APRESTUDO"
Dbselectarea("JA2")

Return aRetorno




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebProcessoAno³ Autor ³Silvania Cristina       ³ 01/02/03 ³  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retornará a descrição do ano e o período letivo             ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cProcesso  - Código do processo Seletivo                                                  ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retornará o período letivo  e o ano do processo seletivo 	³±±
±±³          ³                                      		    	    	³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebAno(cProcesso)
Local aRetorno :={}

if !Empty (cProcesso)
	cQuery := "SELECT JA6_ANOLET, JA6_PERLET, JA6_DESC  "
	cQuery += " FROM " + RetSqlName("JA6") + " JA6 "
	cQuery += " WHERE JA6.JA6_FILIAL = '" + xFilial("JA6") + "' "
	cQuery += " AND   JA6.JA6_CODIGO= '" + cProcesso + "' "
	cQuery += " AND   JA6.D_E_L_E_T_  <> '*' "


	OPEN QUERY cQuery ALIAS "CurprocAno"	
	
		While !CurprocAno->(Eof())
			
			AADD(aRetorno,{;
			CurprocAno->JA6_PERLET ,; //[1] -  período letivo
			CurprocAno->JA6_ANOLET,;  //[2] -  ano letivo  
		    CurprocAno->JA6_DESC})  //  [3 ] - descrição do processo seletivo. 	
			CurprocAno->(dbskip())
		End
	
	CLOSE QUERY "CurprocAno"
	Dbselectarea("JA2")
Endif	

Return aRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  WebValorPar³ Autor ³Silvania Cristina       ³ 04/02/03 ³    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retornará o valor da primeira parcela do curso               ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCurso   - Código do Curso									³±±
±±³ 		 ³ cPeriodo - Período Letivo                                   ³±±
±±³          ³ cParcela - Parcela que será paga                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retornará o valor da parcela  da primeira parcela do curso									³±±
±±³          ³                                      		    	    	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WEbValorPar(cCurso, cPeriodo, cParcela)
Local cValor :=""

cQuery := "SELECT JB5_Valor "
cQuery += " FROM " + RetSqlName("JB5") + " JB5 "
cQuery += " WHERE JB5.JB5_FILIAL = '" + xFilial("JB5") + "' "
cQuery += " AND   JB5.JB5_CODCUR= '" + cCurso + "' "
cQuery += " AND   JB5.JB5_PERLET= '" + cPeriodo + "' "
cQuery += " AND   JB5.JB5_PARCEL= '" + cParcela + "' "
cQuery += " AND   JB5.D_E_L_E_T_  <> '*' "


OPEN QUERY cQuery ALIAS "CurParcela"


if !CurParcela->(Eof())
	cValor:= CurParcela->JB5_VALOR
End

CLOSE QUERY "CurParcela"
Dbselectarea("JA2")

Return cValor


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  WebDISDP   ³ Autor ³Wilker A Valladares  ³        19/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna as Disciplinas em DP                                ³±±
±±³			 ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRa - Numero do RA                                        ±±
±±             cCurso - Codigo do Curso                                     ±±
±±             cOpcao - 1-Codigo do Curso                                   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retornará array com informacoes da DP    				   ³±±
±±³          ³ aRet[x,1] - C - Codigo Disciplina        	    	       ³±±
±±³          ³ aRet[x,2] - C - Descricao da Disciplina     	    	       ³±±
±±³          ³ aRet[x,3] - C - Carga Horaria   	                	       ³±±
±±³          ³ aRet[x,4] - C - Serie                    	        	   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WEBDISPDP(cNumRa,cCurso,cTurma,cPeriodo,cOpcao, cHabili)
Local cQuery   		:= ""
Local cDiscip     	:= ""
Local cDisEqv		:= ""
Local cDiscipADA  	:= ""
Local cDisEqvADA    := ""
Local cCurEqv		:= ""
Local cCurEqvADA	:= ""
Local cSitDis  		:= ""
Local cCarga   		:= ""
Local cDepAux  		:= ""
Local cLastPer      := "" // Variavel criada para armazenar o ultimo periodo do curso vigente.
Local i        		:= 0
Local nValor   		:= 0
Local nPos     		:= 0
Local bR63          := .F.
Local aRetorno 		:= {}
Local aValDP   		:= {}
Local aValDPADA  	:= {}
Local aEquiv   		:= {}
Local nDPMax   		:= 0
Local bOK      		:= .T.
Local aDisBloq 		:= {}
Local cPerAnt       := StrZero( Val( cPeriodo ) - 1 ,2 )
Local cDescTP  		:= ""  // descricao do tipo
Local cDescAux 		:= ""  // descricao da disciplina padrao
Local cTutoria 		:= ""  // se a rotina acaa060a ( pto. de entrada ) for chamada e retorna msg de erro
// sera mostrada no aph
Local aDisBloqADA   := {} // ira ser utilizar para guardar o retorno da acbloq com a devida validacao de adaptacao/tutoria/dependencia
Local aDisBloqDEP   := {} // ira ser utilizar para guardar o retorno da acbloq com a devida validacao de adaptacao/tutoria/dependencia
Local aDisPreReq    := {} // ira ser utilizada para guardar os pre-requisitos da disciplina

Local bPeriodo      := .F.

// matriculas ( opcionais )
Local aRetOPC       := {}
Local aValDPOPC     := {}
Local nPosTut       := 0
Local cDiscOri      := ""
Local cMatPER       := GetMv("MV_ACMATDP",,"1") // 1 = permite perlet = 01 | 2 = nao permite
Local dDtFinal      := Space(8)
Local dDtAtual      := Date()
Local lDepAgora     := .F. // se reprovou em DPS do periodo atual ( curso de verao )

Default cHabili     := Padr(cHabili,TamSx3("JC7_HABILI")[1])

SET DATE FORMAT "dd/mm/yyyy"

if HttpSession->lGradelivre == nil
   HttpSession->lGradeLivre := Posicione("JAH",1,xFilial("JAH")+Httpsession->ccurso,"JAH_TIPO") == "005"
endif

// colocar no tamanho padrao
cNumRa   := Padr(cNumRa,TamSx3("JC7_NUMRA")[1])
cCurso   := Padr(cCurso,TamSx3("JC7_CODCUR")[1])
cTurma   := Padr(cTurma,TamSx3("JC7_TURMA")[1])
cPeriodo := Padr(cPeriodo,TamSx3("JC7_PERLET")[1])

nDPMax   := Posicione("JAR", 1, xFilial("JAR")+cCurso+cPeriodo + cHabili, "JAR_DPMAX")


if JAR->JAR_DEPREP == "2" .and. ! HttpSession->lGradeLivre // reprova e nao curso de grade livre'
	AADD(aRetorno,{STR0057,STR0058})
	Return aRetorno

elseif cOpcao == "1" .OR. cOpcao == "2" .OR. cOpcao == "3" .OR. cOpcao == "6" .OR. cOpcao == "7"
	
	dbSelectArea("JAR")
	dbsetorder(1)
	If dbSeek(xFilial("JAR")+cCurso+cPeriodo+cHabili)
		dDtFinal:= JAR->JAR_DATA2
	endif
	// Faz a verificacao se o aluno esta fazendo apenas a rematricula de uma DP que ficou pendendente, apos o termino do curso.
	// O parametro MV_ACLIBDP informa se o aluno pode se matricular em DP assim que estiver reprovado (1) ou somente depois de finalizado o período letivo (2)
	if dDtAtual > dDtFinal .or. !Empty( Posicione("JAS", 1, xFilial("JAS")+cCurso+cPeriodo+cHabili,"JAS_DATA1") ) .or. GetMv("MV_ACLIBDP") == "1"
		bR63   := AcBloq(cNumRA, cCurso, cPeriodo, cHabili, nDPMax ,  @aDisBloq )
	else
		bR63   := AcBloq(cNumRA, cCurso, cPerAnt, cHabili, nDPMax ,  @aDisBloq )
	endif
	
	
	// preparar disciplinas para serem pesquisadas
	for i := 1 to len(aDisBloq)
		
		// fazer regra de adaptacao e dependencia
		if aDisBloq[i][7] == "001" .AND. aDisBloq[i][6] == "A" // adaptacao
			
			cDiscipADA += "'"+aDisBloq[i][5]+"',"
			aadd(aValDPADA,aDisBloq[i][5])
			// ira guardar a real solicitacao do usuario, ao inves de guardar todo o retorno da acbloq
			aadd(aDisBloqADA,{aDisBloq[i][1],aDisBloq[i][2],aDisBloq[i][3],aDisBloq[i][4],aDisBloq[i][5],aDisBloq[i][6],aDisBloq[i][7],aDisBloq[i][8]})
			
		elseif aDisBloq[i][6] != "A"
			
			cDiscip    += "'"+aDisBloq[i][5]+"',"
			aadd(aValDP,aDisBloq[i][5])
			// ira guardar a real solicitacao do usuario, ao inves de guardar todo o retorno da acbloq
			aadd(aDisBloqDEP,{aDisBloq[i][1],aDisBloq[i][2],aDisBloq[i][3],aDisBloq[i][4],aDisBloq[i][5],aDisBloq[i][6],aDisBloq[i][7],aDisBloq[i][8]})
			
		endif
		
	next i
	
elseif cOpcao == "4"
	
	aRetOPC := WOPCIONAL(cNumRa,cCurso,cPeriodo,cTurma,cOpcao, cHabili)
	
	for i := 1 to len(aRetOPC)
		
		
		cDiscip += "'"+aRetOPC[i][1]+"',"
		// pesquisar na equivalencia :
		aadd(aValDPOPC,aRetOPC[i][1])
		
	next i
	
elseif cOpcao == "5"
	
	cTrb := CriaTrab( , .F. )
	
	cQuery := "select JAS_CODDIS "
	cQuery += "  from "+RetSQLName("JAS")+" JAS, "
	cQuery += "       "+RetSQLName("JAE")+" JAE "
	cQuery += " where JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
	cQuery += "   and JAS_CODDIS = JAE_CODIGO "
	cQuery += "   and JAS_CODCUR = '"+cCurso+"' "
	cQuery += "   and JAS_PERLET = '"+cPeriodo+"' "
	cQuery += "   and JAS_HABILI = '"+cHabili+"' "
	cQuery += "   and JAE_TIPO   <> '001' "   // JAE_TIPO = 001 -> Teórica
	cQuery += "   and JAS_CODDIS not in "
	cQuery += "     ( select JBL_CODDIS "       // So sera considerada disciplina externa
	cQuery += "         from "+RetSQLName("JBL")+" JBL "   // aquela disciplina que nao estiver alocada
	cQuery += "        where JBL_FILIAL = '"+xFilial("JBL")+"' " // na grade de aula da propria turma
	cQuery += "          and JBL_CODCUR = JAS_CODCUR "
	cQuery += "          and JBL_PERLET = JAS_PERLET "
	cQuery += "          and JBL_HABILI  = '"+cHabili+"' "
	cQuery += "          and JBL_TURMA  = '"+cTurma+"' "
	cQuery += "          and JBL_CODDIS = JAS_CODDIS "
	cQuery += "          and D_E_L_E_T_ <> '*' ) "
	cQuery += "   and JAS_CODDIS not in "
	cQuery += "     ( select JC7_DISCIP "
	cQuery += "         from "+RetSQLName("JC7")+" JC7 "
	cQuery += "        where JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "          and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "          and JC7_CODCUR = '"+cCurso+"' "
	cQuery += "          and JC7_DISCIP = JAS_CODDIS "
	cQuery += "          and JC7_SITUAC not in ('9','A') "   // Se ja estiver na JC7 do aluno como Cancelada
	cQuery += "          and D_E_L_E_T_ <> '*' ) "
	cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAE.D_E_L_E_T_ <> '*' "
	
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cTrb, .F., .F. )
	
	while (cTrb)->( !eof() )
		cDiscip += "'"+(cTrb)->JAS_CODDIS+"',"
		aAdd( aRetOpc  , {(cTrb)->JAS_CODDIS, cCurso, cPeriodo } )
		aAdd( aValDPOpc, (cTrb)->JAS_CODDIS )
		(cTrb)->( dbSkip() )
	end
	(cTrb)->( dbCloseArea() )
	dbSelectArea("JA2")
endif

// pesquisar equivalencias
if cOpcao == "1" .OR. cOpcao == "2" .OR. cOpcao == "6"
	// retorna um array no padrao disciplina pai, disciplina equivalente
	aEquiv := WDISPEQ( Httpsession->ccurpad, Httpsession->cverpad , aValDP )
elseif cOpcao == "3" .OR. cOpcao == "7"
	// retorna um array no padrao disciplina pai, disciplina equivalente
	aEquiv := WDISPEQ( Httpsession->ccurpad, Httpsession->cverpad , aValDPADA )
elseif cOpcao $ "45"
	aEquiv := WDISPEQ( Httpsession->ccurpad, Httpsession->cverpad , aValDPOPC )
endif

// acrescentar as disciplinas de equivalencia se for o caso
for i := 1 to len(aEquiv)
	if cOpcao == "3" .OR. cOpcao == "7"
		cDisEqvADA += if( !empty(aEquiv[i][2]), "'"+aEquiv[i][2]+"',", "" )
		cCurEqvADA += if( !empty(aEquiv[i][3]), "'"+aEquiv[i][3]+"',", "" )
	else
		cDisEqv += if( !empty(aEquiv[i][2]), "'"+aEquiv[i][2]+"',", "" )
		cCurEqv += if( !empty(aEquiv[i][3]), "'"+aEquiv[i][3]+"',", "" )
	endif
next i

// jogar na sessao as dps originadas na funcao ACBLOQ, para nao processar novamente

if cOpcao == "3" .OR. cOpcao == "7"
	HttpSession->aDisBloq := aDisBloqADA
elseif cOpcao == "1" .OR. cOpcao == "2" .OR. cOpcao == "6"
	HttpSession->aDisBloq := aDisBloqDEP
elseif cOpcao $ "45"
	HttpSession->aDisBloq := nil
	HttpSession->aDisOPC  := aRetOpc
endif


if ( ( !Empty(cDiscip) .and. ( cOpcao != "3" .AND.  cOpcao != "7" ) ) .OR. ( !Empty(cDiscipADA) .AND. ( cOpcao == "3" .OR. cOpcao == "7" )) )
	
	if cOpcao == "3" .OR. cOpcao == "7"  // adaptacao e EAD adaptacao
		cDiscipADA := substr(cDiscipADA,1,len(cDiscipADA)-1)
		cCurEqvADA := substr(cCurEqvADA,1,len(cCurEqvADA)-1)
		cDisEqvADA := substr(cDisEqvADA,1,len(cDisEqvADA)-1)
	else
		cDiscip := substr(cDiscip,1,len(cDiscip)-1)
		cDisEqv := substr(cDisEqv,1,len(cDisEqv)-1)
		cCurEqv := substr(cCurEqv,1,len(cCurEqv)-1)
	endif
	
	
	cQuery := " SELECT DISTINCT JAH_CURSO, JAH_DESC, JAH_UNIDAD, JAH_TURNO, JAH_TIPO, JAH_VERSAO, "
	cQuery += " JBK_CODCUR, JBL_CODDIS , JBL_DATA1, JBL_DATA2, JBK_PERLET, JBK_HABILI, JBK_TURMA, JAE_DESC, JAE_CARGA, "
	cQuery += " JAF_REGIME, JAR_ANOLET, JAS_CARGA, JAS_DATA1,  JAS_DATA2, JAR_DATA1, JAR_DATA2, "
	cQuery += "	JAR_DTMAT1, JAR_PERIOD, JAR_DTMAT2,  JA3_CODLOC, JA3_DESLOC, JA4_CODPRE, JA4_DESPRE, JA5_ANDAR, JA5_CODSAL, JA5_DESCSA "
	cQuery += " FROM "
	cQuery +=  RetSqlName("JBK")+" JBK, "
	cQuery +=  RetSqlName("JBL")+" JBL, "
	cQuery +=  RetSqlName("JAH")+" JAH, "
	cQuery +=  RetSqlName("JAE")+" JAE, "
	cQuery +=  RetSqlName("JAS")+" JAS, "
	cQuery +=  RetSqlName("JAF")+" JAF, "
	cQuery +=  RetSqlName("JAR")+" JAR, "
	cQuery +=  RetSqlName("JA3")+" JA3, "
	cQuery +=  RetSqlName("JA4")+" JA4, "
	cQuery +=  RetSqlName("JA5")+" JA5  "
	cQuery += " WHERE JBL.D_E_L_E_T_ <> '*' "
	cQuery += " AND JBK.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAH.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAE.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAF.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAR.D_E_L_E_T_ <> '*' "
	cQuery += " AND JA3.D_E_L_E_T_ <> '*' "
	cQuery += " AND JA4.D_E_L_E_T_ <> '*' "
	cQuery += " AND JA5.D_E_L_E_T_ <> '*' "
	cQuery += " AND JBL_FILIAL = "+valtosql( xFilial("JBL") )
	cQuery += " AND JAH_FILIAL = "+valtosql( xFilial("JAH") )
	cQuery += " AND JAE_FILIAL = "+valtosql( xFilial("JAE") )
	cQuery += " AND JAS_FILIAL = "+valtosql( xFilial("JAS") )
	cQuery += " AND JAF_FILIAL = "+valtosql( xFilial("JAF") )
	cQuery += " AND JBK_FILIAL = "+valtosql( xFilial("JBK") )
	cQuery += " AND JAR_FILIAL = "+valtosql( xFilial("JAR") )
	cQuery += " AND JA3_FILIAL = "+valtosql( xFilial("JA3") )
	cQuery += " AND JA4_FILIAL = "+valtosql( xFilial("JA4") )
	cQuery += " AND JA5_FILIAL = "+valtosql( xFilial("JA5") )
	
	// fazer a regra para pegar adaptacao ou as demais
	if cOpcao == "3" .OR. cOpcao == "7" // adaptacao
		cQuery += " AND (JBL_CODDIS IN(" + cDiscipADA + ") "
		// Trata as equivalencias de adaptacoes
		if ! empty( cDisEqvADA )
			cQuery += " OR (JBL_CODDIS IN ("+ cDisEqvADA + ") "
			if ! empty( cCurEqvADA )
				cQuery += "AND JAH_CURSO IN(" + cCurEqvADA + ") )"
			else 
				cQuery += " ) "
			endif	
		endif	        
		cQuery += " ) "
	else
		cQuery += " AND (JBL_CODDIS IN(" + cDiscip + ") "
		// Trata as equivalencias das demais disciplinas sem ser adaptacao
		if ! empty( cDisEqv )
    		cQuery += " OR (JBL_CODDIS IN (" + cDisEqv + ") "
			if ! empty( cCurEqv )
				cQuery += " AND JAH_CURSO  IN(" + cCurEqv + ") )"
			else             
				cQuery += " ) "
			endif
		endif	
		cQuery += " ) "
	endif
	
	if cMatPER == "2" .and. !( cOpcao$"145" ) // nao permite que seja do 01 perlet ou se opcao for Turmas Especiais/Optativa/Externas libera tudo
		cQuery += " AND ( JBL_PERLET > '01' or JAH_TIPO <> '001' )"
	endif
	
	cQuery += " AND JBL_CODCUR = JBK_CODCUR "
	cQuery += " AND JBL_PERLET = JBK_PERLET "
	cQuery += " AND JBL_TURMA  = JBK_TURMA  "
	cQuery += " AND JBL_HABILI = JBK_HABILI  "
	cQuery += " AND JBK_ATIVO = '1' "
	cQuery += " AND '"+dtos(dDatabase)+"' between JAR_DTMAT1 and JAR_DTMAT2 "
	cQuery += " AND JAR_DATA2 > '"+dtos(dDatabase)+"' "
	cQuery += " AND ( JBL_DATA2 > '"+dtos(dDatabase)+"' OR JBL_DATA2 = '        ' ) "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for disciplina optativa pode ser do mesmo curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	if cOpcao <> "4"
		cQuery += " AND JBL_CODCUR <> " + valtosql( cCurso )
	endif
	
	cQuery += " AND JAH_CODIGO = JBK_CODCUR "
	do case
		case cOpcao == "1" // dependencia/tutoria (turmas exclusivas)
			cQuery += " AND JAH_TIPO IN('002','003') "
		case cOpcao == "2"  // dependencias ( turmas regulares )
			cQuery += " AND JAH_TIPO = '001' "
		case cOpcao == "3"  // adaptacao ( turmas regulares )
			cQuery += " AND JAH_TIPO <> '003' AND JAH_TIPO <> '004' "
		case cOpcao == "4"	// optativas ( turmas regulares )
			cQuery += " AND JAH_TIPO IN (  '001', '006' )  " // regulares, e pool de disciplinas.
		case cOpcao == "5"	// externas ( turmas que nao sejam tutoria )
			cQuery += " AND JAH_TIPO <> '003' AND JAH_TIPO <> '004' "
		case ( cOpcao == "6" .OR. cOpcao == "7"	)// turmas de ead ( dependencia e adaptacao )
			cQuery += " AND JAH_TIPO = '004' "
		otherwise
			AADD(aRetorno,{STR0057,STR0059})
			Return aRetorno
	endcase
	
	
	cQuery += " AND JAF_COD    = JAH_CURSO  "
	cQuery += " AND JAF_VERSAO = JAH_VERSAO "
	cQuery += " AND JAE_CODIGO = JBL_CODDIS "
	cQuery += " AND JAS_CODCUR = JBL_CODCUR "
	cQuery += " AND JAS_PERLET = JBL_PERLET "
	cQuery += " AND JAS_HABILI = JBL_HABILI "
	cQuery += " AND JAS_CODDIS = JBL_CODDIS "
	cQuery += " AND JAR_CODCUR = JBL_CODCUR "
	cQuery += " AND JAR_PERLET = JBL_PERLET "
	cQuery += " AND JAR_HABILI = JBL_HABILI "
	cQuery += " AND JA3_CODLOC = JBL_CODLOC "
	cQuery += " AND JA4_CODLOC = JBL_CODLOC "
	cQuery += " AND JA4_CODPRE = JBL_CODPRE "
	cQuery += " AND JA5_CODLOC = JBL_CODLOC "
	cQuery += " AND JA5_CODPRE = JBL_CODPRE "
	cQuery += " AND JA5_ANDAR  = JBL_ANDAR  "
	cQuery += " AND JA5_CODSAL = JBL_CODSAL "
	
	OPEN QUERY cQuery ALIAS "DISPDP"
	
	While ! DISPDP->( Eof() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³-- verificar se a disciplina possui pré requesito para ser liberada para a matricula³
		//³caso o array de retorno esteja vazio, liberar a disciplina para matricula           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A350PreReq( ExpC1, ExpC2, ExpC3, ExpC4, ExpC5 )           ³
		//³  . ExpC1 : Numero do RA do Aluno                         ³
		//³  . ExpC2 : Codigo do Curso Atual do Aluno                ³
		//³  . ExpC3 : Codido do Curso onde esta a Disciplina        ³
		//³  . ExpC4 : Periodo Letivo do curso onde esta a Disciplina³
		//³  . ExpC5 : Codigo da Disciplina                          ³
		//³                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDisPreReq := A350PreReq(cNumRA, cCurso, DISPDP->JBK_CODCUR, DISPDP->JBK_PERLET,DISPDP->JBK_HABILI,DISPDP->JBL_CODDIS)
		
		if len(aDisPreReq) > 0
			
			DISPDP->(dbskip())
			
			loop
		endif
		
		// consistencia para entrar a disciplina no array de retorno do site
		// verificar dependencia do mesmo periodo
		
		if ! cOpcao$"45"
			if AcRepAgora(cNumra, cCurso, DISPDP->JBL_CODDIS ) .AND. ! AcFerias( cCurso, Soma1( HttpSession->perlet, 2 ),cHabili, DISPDP->JBK_CODCUR, DISPDP->JBK_PERLET, DISPDP->JBK_HABILI )
				
				DISPDP->(dbskip())
				
				loop
			endif
		endif
		
		
		if Empty(DISPDP->JBL_DATA1) .AND. Empty(DISPDP->JBL_DATA2)
			cData_Ini  := DISPDP->JAR_DATA1
			cData_Fim  := DISPDP->JAR_DATA2
		else
			cData_Ini  := DISPDP->JBL_DATA1
			cData_Fim  := DISPDP->JBL_DATA2
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³- fazer consistencias de datas com a data do sistema             ³
		//³- fazer consistencias pelo periodo de matricula                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		bPeriodo := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** verificar se a disciplina pode ser feita em tutoria, se necessario ***³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Parametros :                                                                  ³
		//³                                                                              ³
		//³ ExpC1 = RA do Aluno                                                          ³
		//³ ExpC2 = Curso Origem                                                         ³
		//³ ExpC3 = Periodo Origem                                                       ³
		//³ ExpC4 = Turma Origem                                                         ³
		//³ ExpC5 = Disciplina Origem                                                    ³
		//³ ExpC6 = Disciplina                                                           ³
		//³ ExpL1 = Indica se foi chamado pela Web (.T.) ou ERP (.F.)                    ³
		//³ ExpC7 = Variavel de controle da Web                                          ³
		//³ ExpL2 = Indica se foi chamado na opcao Dependencias da Movimentacao do Aluno.³
		//³ ExpC8 = Marca do campo TR2->TR2_OK                                           ³
		//³ ExpC9 = Codigo do curso vigente de Tutoria                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		
		nPos    := Ascan(aEquiv,{|aVal| aVal[2] == DISPDP->JBL_CODDIS })
		cDepAux := iif( nPos > 0, aEquiv[nPos][1] , DISPDP->JBL_CODDIS )
		
		cDescAux := alltrim(Posicione("JAE",1,xFilial("JAE")+cDepAux,"JAE_DESC"))
		
		
		cTutoria := ""
		// consistencias de validacao do curso tipo tutoria
		if DISPDP->JAH_TIPO == "003"
			
			if ExistBlock("ACAA060A")
				nPosTut := Ascan(aDisBloq,{|x| x[5] == DISPDP->JBL_CODDIS })
				// passar como parametro os codigos referente ao curso/periodo/disciplina que originou a DP
				if nPosTut > 0
					aTmpTut :=  U_ACAA060A(aDisBloq[nPosTut][1],aDisBloq[nPosTut][2],aDisBloq[nPosTut][3],aDisBloq[nPosTut][4],aDisBloq[nPosTut][5],DISPDP->JBL_CODDIS, .T.)
				else // verifica na equivalencia entao, o codigo orignal da disciplina
					nPosTut := Ascan(aEquiv,{|x| x[2] == DISPDP->JBL_CODDIS })
					if nPosTut > 0
						cDiscOri := aEquiv[nPosTut][1] // sei qual eh a disciplina que originou a equivalencia
						// agora, pesquisa no adisbloq para saber qdo os demais parametros q originou a reprovacao ( periodo/turma )
						nPosTut := Ascan(aDisBloq,{|x| x[5] == cDiscOri })
						if nPosTut > 0
							aTmpTut :=  U_ACAA060A(aDisBloq[nPosTut][1],aDisBloq[nPosTut][2],aDisBloq[nPosTut][3],aDisBloq[nPosTut][8],aDisBloq[nPosTut][4],aDisBloq[nPosTut][5],DISPDP->JBL_CODDIS, .T.)
						endif
					endif
				endif
			endif
			
			
			// ira retornar sempre 1 registro
			if len(aTmpTut) > 0
				// verifica se pode fazer a tutoria
				if ! aTmpTut[1][1] // houve consistencia na verificacao da consistencia
					cTutoria := aTmpTut[1][2]
				endif
			endif
			
		endif
		
		// valor a ser apresentado na web ( baseado no fonte do ERP )
		dbSelectArea("JD4")
		dbSetOrder(1)
		
		cCarga  := Padr(alltrim(Str(DISPDP->JAE_CARGA)),TamSx3("JAE_CARGA")[1])
		
		if cOpcao == "1" .OR. cOpcao == "2" .OR. cOpcao == "6"
			cSitDis := iif(DISPDP->JAH_TIPO == "003","006","002")
		elseif cOpcao == "3" .OR. cOpcao == "7"
			cSitDis := "001"
		else
			cSitDis := "002"
		endif
		
		if cOpcao == "4" 
		    if HttpSession->lGradeLivre
		       nValor := Posicione("JB5",1,xFilial("JB5")+cCurso+cPeriodo+cHabili+"01","JB5_VALOR")
		    else
     	       nValor := 0
    		endif	
		else
			if cOpcao == "3" // adaptacao
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se eh adaptacao, pois se for deve ser executada a funcao para³
				//³verificar se eh mesmo periodo, caso seja, o valor deve ser zerado     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				bPeriodo := WDAPTH(DISPDP->JBK_CODCUR,DISPDP->JBL_CODDIS,DISPDP->JBK_PERLET,DISPDP->JBK_TURMA, DISPDP->JBK_HABILI)
			endif
			
			
			
			if   JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + DISPDP->JAH_CURSO + DISPDP->JBK_PERLET + DISPDP->JAH_TURNO + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + DISPDP->JAH_CURSO + DISPDP->JBK_PERLET  + Space( Len( DISPDP->JAH_TURNO ) ) + cCarga +  cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + DISPDP->JAH_CURSO + Space( Len( DISPDP->JBK_PERLET ) ) + DISPDP->JAH_TURNO + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + DISPDP->JAH_CURSO + Space( Len( DISPDP->JBK_PERLET + DISPDP->JAH_TURNO ) ) + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + Space( Len( DISPDP->JAH_CURSO ) ) + DISPDP->JBK_PERLET + DISPDP->JAH_TURNO + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + Space( Len( DISPDP->JAH_CURSO ) ) + DISPDP->JBK_PERLET + Space( Len( DISPDP->JAH_TURNO ) ) + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + Space( Len( DISPDP->JAH_CURSO + DISPDP->JBK_PERLET ) ) + DISPDP->JAH_TURNO + cCarga + cSitDis) ) .or.;
				JD4->( dbSeek(xFilial("JD4") + DISPDP->JAF_REGIME + DISPDP->JAR_ANOLET + DISPDP->JAR_PERIOD + Space( Len( DISPDP->JAH_CURSO + DISPDP->JBK_PERLET + DISPDP->JAH_TURNO ) ) + cCarga + cSitDis) )
				
				nValor := JD4->JD4_VALOR
				
			Else
				nValor := 0
			Endif
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄP¿
		//³caso seja uma adaptacao, e estiver dentro do periodo o valor eh zero³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄPÙ
		if cOpcao == "3" .and. bPeriodo
			nValor := 0                
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posicionar a tabela JBL para pegar os demais campos, para serem³
		//³utilizadas na funcao de verificacao de vagas.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbselectarea("JBL")
		dbsetorder(4)  // disciplina selecionada+curso+perlet+turma
		
		if dbseek(xFilial("JBL")+DISPDP->JBL_CODDIS+DISPDP->JBK_CODCUR+DISPDP->JBK_PERLET+DISPDP->JBK_HABILI+DISPDP->JBK_TURMA)
			bOK	:= AcaVerJCE(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, JBL->JBL_TURMA, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, 4)
		else
			bOk := .F.
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o aluno pode fazer a disciplina em regime de tutoria. Funcao sera excutada³
		//³somente se o curso for do tipo tutoria                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		if bOk
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                   determinar descricao do tipo da disciplina                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if HttpSession->copc == "1"  .OR. HttpSession->copc == "6" // turmas especiais
				cDescTP := Tabela("FG", DISPDP->JAH_TIPO, .F.)
			elseif HttpSession->copc == "2"  // dependencia
				cDescTP := Tabela("F3", "002", .F.)
			elseif HttpSession->copc == "3"  // adaptacao
				cDescTP := Tabela("F3", "001", .F.)
			elseif HttpSession->copc == "7"  // adaptacao EAD
				cDescTP := Tabela("FG", DISPDP->JAH_TIPO, .F.)					
			else
				cDescTP := "N/C"
			endif
			
			/*[01]*/  aadd( aRetorno, { ALLTRIM(DISPDP->JBL_CODDIS)   ,;     // DISCIPLINA PARA MATRICULA ( A MESMA Q FOI REPROVADA OU EQUIVALENTE )
			/*[02]*/                    ALLTRIM(DISPDP->JAE_DESC)     ,;     // DESCRICAO DA DISCIPLINA
			/*[03]*/                    DISPDP->JAS_CARGA             ,;     // CARGA
			/*[04]*/                    DISPDP->JBK_PERLET            ,;     // PERIODO
			/*[05]*/                    DISPDP->JBK_TURMA             ,;     // TURMA
			/*[06]*/                   	ALLTRIM(DISPDP->JA3_DESLOC)   ,;     //DESCRICAO UNIDADE
			/*[07]*/                   	Tabela("F5", DISPDP->JAH_TURNO, .F.),; // PERIODO DESCRICAO ( MANHA,TARDE,NOITE )
			/*[08]*/                 	DISPDP->JAH_TIPO             ,;     // DESCRICAO DO TIPO DE SITUACAO ( ADAPTACAO, TUTORIA, ETC...)
			/*[09]*/                 	cData_Ini        			  ,;     // DATA INICIAL
			/*[10]*/                 	cData_Fim	    			  ,;     // DATA FINAL
			/*[11]*/                    nValor						  ,; 	 // VALOR DA PARCELA
			/*[12]*/                    ALLTRIM(DISPDP->JAH_DESC)	  ,;   	 // DESCRICAO DO CURSO
			/*[13]*/                    ALLTRIM(DISPDP->JBK_CODCUR)	  ,;   	 // CODIGO DO CURSO
			/*[14]*/                    cDepAux	                      ,;   	 // CODIGO DA DISCIPLINA REPROVADA
			/*[15]*/                    cDescTP	                      ,;   	 // DESCRICAO DO TIPO DA DISCIPLINA
			/*[16]*/                    cDescAux	                  ,;   	 // DESCRICAO DA DISCIPLINA PADRAO - REPROVADA
			/*[17]*/                    cTutoria 	                  ,;   	 // DESCRICAO DA TUTORIA
			/*[18] */                   DISPDP->JA3_CODLOC 	          ,;    // CODIGO DO LOCAL
			/*[19]*/                    DISPDP->JBK_HABILI 	          ,;     // CODIGO DA HABILITAÇÃO
			/*[20]*/                    DISPDP->JA4_DESPRE 	          ,;   	 // DESCRICAO DO PREDIO
			/*[21]*/                    DISPDP->JA5_ANDAR 	          ,;   	 // ANDAR
			/*[22]*/                    DISPDP->JA5_DESCSA 	          ;   	 // DESCRICAO DA SALA
			} )
			
		endif
		
		DISPDP->( dbskip() )
	End
	CLOSE QUERY "DISPDP"
	Dbselectarea("JA2")
	
endif

// ordenar array por disciplina
aRetorno := aSort( aRetorno,,,{|x,y| x[1]+x[9]+x[10] < y[1]+y[9]+y[10]} )
Return aRetorno




/*Autor: Silvania C. Caetano     Data: 24/03/2003
Função:WebPerFalta
Objetivo: Trazer  a descrição do período letivo para a tela de lançamento
de faltas por período letivo
*/
Function WebPerFalta(cCurso, cPeriodo, cHabili )

Local cQuery	:= ""
Local cPer   	:= ""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  


cQuery :=" Select JAW.JAW_DPERLE "
cQuery +=" FROM "
cQuery +=RetSqlName("JAW")+" JAW, "
cQuery +=RetSqlName("JAH")+" JAH "
cQuery +=" WHERE "
cQuery +=" JAW.D_E_L_E_T_ <> '*' "
cQuery +=" AND JAH.D_E_L_E_T_ <> '*' "
cQuery +=" AND JAW.JAW_FILIAL = "+valtosql( xFilial("JAW") )
cQuery +=" AND JAH.JAH_FILIAL = "+valtosql( xFilial("JAH") )
cQuery +=" AND JAH.JAH_CODIGO = "+valtosql( cCurso )
cQuery +=" AND JAH.JAH_CURSO = JAW.JAW_CURSO"
cQuery +=" AND JAW_PERLET = "+valtosql( cPeriodo )
if ! Empty( cHabili )
	cQuery +=" AND JAW_HABILI = "+valtosql( cHabili) 
endif

OPEN QUERY cQuery ALIAS "cDesPeriodo"

if !cDesPeriodo->(Eof())
	cPer:= cDesPeriodo->JAW_DPERLE
End

CLOSE QUERY "cDesPeriodo"
Dbselectarea("JA2")

Return cPer

/*
***********************************************************************************
* Autor:    Silvania Cristina Caetano     Data: 28/03/2003                        *
* Objetivo: Busca da úlitma Data (JAR_DATA) de determinado período de aulas.	  *
***********************************************************************************

*/
Function WebFaltaData(cCodCur, cPerlet, cHabili )
   
Local aArea  := GetArea()
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  


JAR->(dbSetOrder(1))
if JAR->(dbSeek(xFilial("JAR")+Padr(cCodCur,TamSX3("JAR_CODCUR")[1])+Padr(cPerLet,TamSX3("JAR_PERLET")[1])+Padr(cHabili,TamSX3("JAR_HABILI")[1])))
	Return JAR->JAR_DATA2
endif

Restarea(aArea)
Return Space(1)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  WebDISPEQ  ³ Autor ³Wilker A Valladares  ³       03/04/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna as Disciplinas em EQUIVALENCIA                      ³±±
±±³	          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCursoPadrao  - Curso Padrao                                 ±±
±±             cVersaoPadrao - Versao do Curso Padrao                       ±±
±±             aValDP        - Array das Disciplinas a serem pesquisadas    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retornará array com informacoes da DP    				   ³±±
±±³          ³ aRet[x,1] - C - Codigo Disciplina        	    	       ³±±
±±³          ³ aRet[x,2] - C - Descricao da Disciplina     	    	       ³±±
±±³          ³ aRet[x,3] - C - Carga Horaria   	                	       ³±±
±±³          ³ aRet[x,4] - C - Serie                    	        	   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

FUNCTION WDISPEQ( cCurso, cVersao , aValDP )
Local aArea   := GetArea()
Local aRet    := {}
Local nTam    := len(aValDP)
Local lAchou  := .F.
Local i                                                         
Local lCurEqv := JC8->( FieldPos( "JC8_CUREQV" ) )  > 0

cCurso   := Padr(cCurso,TamSX3("JC8_CURSO")[1])
cVersao  := Padr(cVersao,TamSX3("JC8_VERSAO")[1])

for i := 1 to nTam

	if TCCanOpen(RetSQLName("JGX")) .and. JGX->( FieldPos( "JGX_CODDIS" ) ) # 0
	
		aValDP[i] := Padr(aValDP[i],TamSX3("JC8_DISC1")[1])
		
		cQuery := " SELECT JGX_DISEQV, JGX_CUREQV "
		cQuery += " FROM " + RetSQLName( "JGX" ) 
		cQuery += " WHERE "
		cQuery += "     JGX_FILIAL = '" + xFilial("JGX")  + "'"
		cQuery += " AND JGX_CURSO  = '" + cCurso          + "'"
		cQuery += " AND JGX_VERSAO = '" + cVersao         + "'"
		cQuery += " AND JGX_NUMRA  = '" + httpsession->ra + "'"
		cQuery += " AND JGX_CODDIS = '" + aValDP[i]       + "'" 
		cQuery += " AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery(cQuery)
		                         
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"TRBJGX", .F., .T.)
		
		do while TRBJGX->( ! eof() )
			AADD( aRet,{ aValDP[1], TRBJGX->JGX_DISEQV, TRBJGX->JGX_CUREQV } )
			TRBJGX->( dbSkip() )
		enddo
		    
		TRBJGX->( dbCloseArea() )

	endif
	
	// PRIMEIRA PESQUISA EM CIMA DO JC8_DISC1
	dbselectarea("JC8")
	dbsetorder(1)
	
	if dbseek(xFilial("JC8")+aValDP[i])
		While JC8->JC8_FILIAL == xFilial("JC8") .AND. ;
			JC8->JC8_DISC1 == aValDP[i]  .AND. ;
			! JC8->(Eof())
			
			if (  ( JC8->JC8_CURSO ==  cCurso ) .AND.  ( JC8->JC8_VERSAO == cVersao ) ) .OR. Empty( JC8->JC8_CURSO )
				if JC8->JC8_TIPO == "1" .OR. JC8->JC8_TIPO == "2"
					
					lAchou := (AScan( aRet, { |x| x[2] == JC8->JC8_DISC2 } ) # 0)
            
            		if !lAchou
                
						if Empty(JC8->JC8_DATA1) .AND. Empty(JC8->JC8_DATA2) // nao tem data
							AADD(aRet,{aValDP[i],JC8->JC8_DISC2, if( lCurEqv, JC8->JC8_CUREQV, "") } )
						endif
						
						if ! Empty(JC8->JC8_DATA1) .AND. ! Empty(JC8->JC8_DATA2) // possui periodo
							if JC8->JC8_DATA1 <= date() .AND. JC8->JC8_DATA2 >= date()
								AADD(aRet,{aValDP[i],JC8->JC8_DISC2,if( lCurEqv, JC8->JC8_CUREQV, "" )})
							endif
						endif
											
						if ! Empty(JC8->JC8_DATA1) .AND. Empty(JC8->JC8_DATA2) // possui somente data inicial
							if JC8->JC8_DATA1 <= date()
								AADD(aRet,{aValDP[i],JC8->JC8_DISC2,if( lCurEqv, JC8->JC8_CUREQV, "" )})
							endif
						endif
						
						if Empty(JC8->JC8_DATA1) .AND. ! Empty(JC8->JC8_DATA2) // possui somente data final
							if JC8->JC8_DATA2 >= date()
								AADD(aRet,{aValDP[i],JC8->JC8_DISC2,if( lCurEqv, JC8->JC8_CUREQV, "")})
							endif
						endif
						
					endif
					
				endif
			endif
			JC8->(dbskip())
		End
	endif
	
	
	// SEGUNDA PESQUISA EM CIMA DO JC8_DISC2
	dbgotop()
	dbsetorder(2)
	
	if dbseek(xFilial("JC8")+aValDP[i])
		While JC8->JC8_FILIAL == xFilial("JC8") .AND. ;
			JC8->JC8_DISC2 == aValDP[i]  .AND. ;
			! JC8->(Eof())
			           
			lAchou := (AScan( aRet, { |x| x[2] == JC8->JC8_DISC1 } ) # 0)
			
			if !lAchou .AND. (  ( JC8->JC8_CURSO ==  cCurso ) .AND.  ( JC8->JC8_VERSAO == cVersao ) ) .OR. Empty( JC8->JC8_CURSO )
				if JC8->JC8_TIPO == "1"
					AADD(aRet,{aValDP[i],JC8->JC8_DISC1,if( lCurEqv, JC8->JC8_CUREQV, "" )})
				endif
			endif
			JC8->(dbskip())
		End
	endif
	
next i

Restarea(aArea)
Return aRet


/*

Autor:  Silvania Cristina Caetano	   Data: 07/04/03
Função: WebTipoNota
Parâmetros: Código do curso
Período Letivo
Disciplina
Objetivo: Trazer o tipo de Nota para determinada disciplina, para ser usada  no apontamento
de faltas por avaliação

*/

Function WebTipoNota(cCodCur, cPerLet, cDiscip, cHabili) //Busca o Tipo da Nota para fazer o apontamento da Falta
Local cQuery	:=""
Local cTipN	:=""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])  

cQuery	:= " Select JAS_TIPNOT "
cQuery	+= " From "
cQuery +=  RetSqlName("JAS")+" JAS "
cQuery +=" WHERE "
cQuery +=" JAS.D_E_L_E_T_ <> '*' "
cQuery +=" AND JAS.JAS_FILIAL = "+valtosql( xFilial("JAS") )
cQuery +=" AND JAS.JAS_CODCUR = "+valtosql( cCodCur )
cQuery +=" AND JAS.JAS_PERLET = "+valtosql(cPerLet )
cQuery +=" AND JAS.JAS_HABILI = "+valtosql(cHabili )
cQuery +=" AND JAS.JAS_CODDIS = "+valtosql(cDiscip )



OPEN QUERY cQuery ALIAS "cTipoNota"


if !cTipoNota->(Eof())
	cTipN := cTipoNota->JAS_TIPNOT
	
End

CLOSE QUERY "cTipoNota"
Dbselectarea("JA2")


return cTipN


/*

Autor:  Silvania Cristina Caetano	   Data: 07/04/03
Função: WebPerAval
Parâmetros: Código do curso
Período Letivo
Disciplina
Tipo da Nota
Objetivo: Trazer as datas finais das avaliações de determianado curso e período letivo para ser usada no apontamento
de faltas por avaliação

*/
Function WebPerAval(cCodCur, cPerLet, cDiscip, cTipNota, cHabili) // Busca as Datas das Avaliações

local cQuery   	 := ""
local aRetorno   := {}
Default cHabili  := Padr(cHabili,TamSx3("JC7_HABILI")[1])  

cQuery	:= " Select  JBQ_DATA, JBQ_DATA2, JBQ_DTAPON, JBQ_DESC, JBQ_CODAVA "
cQuery	+= " From "
cQuery +=  RetSqlName("JBQ")+" JBQ, "
cQuery +=  RetSqlName("JAS")+" JAS "
cQuery +=" WHERE "
cQuery +=" JAS.D_E_L_E_T_ <> '*' "
cQuery +=" AND JBQ.D_E_L_E_T_ <> '*' "
cQuery +=" AND JAS.JAS_FILIAL = "+valtosql( xFilial("JAS") )
cQuery +=" AND JBQ.JBQ_FILIAL = "+valtosql( xFilial("JBQ") )
cQuery +=" AND JBQ.JBQ_CODCUR = "+valtosql( cCodCur )
cQuery +=" AND JAS.JAS_CODCUR = "+valtosql( cCodCur )
cQuery +=" AND JAS.JAS_PERLET = "+valtosql( cPerLet  )
cQuery +=" AND JAS.JAS_HABILI = "+valtosql( cHabili  )
cQuery +=" AND JBQ.JBQ_PERLET = "+valtosql( cPerLet )
cQuery +=" AND JBQ.JBQ_HABILI = "+valtosql( cHabili )
cQuery +=" AND JAS.JAS_CODDIS = "+valtosql( cDiscip )


If cTipNota <> "1"
	cQuery += " AND JBQ.JBQ_TIPO <> '2' "
	cQuery += " AND  JBQ.JBQ_TIPO <> '4'"
else
	cTipNota = "1"
	cQuery += " AND JBQ.JBQ_TIPO ='4'"
	
endif


OPEN QUERY cQuery ALIAS "DTAval"


While !DTAval->(Eof())
	AADD(aRetorno,{;
	DTAval->JBQ_DATA2,;  // [1] - Data final da Avaliação
	DTAval->JBQ_DESC,;   // [2] - Descrição da Avaliação
	DTAval->JBQ_DTAPON,; // [3] - Data limite ao Apontamento de Faltas
	DTAval->JBQ_DATA,;	 // [4] - Data inicial do Apontamento de Faltas
	DTAval->JBQ_CODAVA}) // [5] - Codigo da Avaliacao  
	DTAval->(dbskip())
End


Return aRetorno



/*  Verifica se o professor eh coordenador do curso */
Function wIsCoord(cMatPrf, cCodCur)
Local lRet := .F.
Local cQuery := ""

cQuery := "SELECT JAJ_CODCOO FROM " + RetSqlName("JAJ")
cQuery += " WHERE JAJ_FILIAL = '" + xFilial("JAJ") + "'"
cQuery += " AND JAJ_CODCUR  = '" + cCodCur + "' "
cQuery += " AND JAJ_CODCOO  = '" + cMatPrf + "' "
cQuery += " AND D_E_L_E_T_ = ''"

Open Query cQuery Alias "IsCoord"
If !IsCoord->(Eof())
	lRet := .T.
Endif
Close Query "IsCoord"
Dbselectarea("JA2")

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AcRetAluDi  ³ Autor ³ Harley Cabral       ³ Data ³ 02/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna lista de alunos para a disciplina                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³ cCodLoc  -> Código da localidade                            ³±±
±±³          ³ cCodCur  -> Código do curso                                 ³±±
±±³          ³ cPeriodo -> Código do periodo                               ³±±
±±³          ³ cTurma   -> Código da turma                                 ³±±
±±³          ³ cDicip   -> Código da disciplica                            ³±±
±±³          ³ cNumRa   -> Código do RA do aluno (opcional)                ³±±
±±³          ³ lDepende -> Traz os dependentes?  (opcional)                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet                                                        ³±±
±±³          ³   [01] = (JC7_TURMA)  Ra do aluno                           ³±±
±±³          ³   [02] = (JA2_NOME)   Nome do aluno                         ³±±
±±³          ³   [03] = (JC7_CODCUR / JC7_OUTCUR) Codigo do curso          ³±±
±±³          ³   [04] = (JC7_PERLET / JC7_OUPER) Periodo letivo            ³±±
±±³          ³   [05] = (JC7_TURMA / JC7_OUTTUR)  Turma                    ³±±
±±³          ³   [06] = (JC7_DISCIP) Disciplina                            ³±±
±±³          ³   [07] = Disciplina cursada como DP (1/2)                   ³±±
±±³          ³   [08] = (JC7_SITUAC) Situação                              ³±±
±±³          ³   [09] = (JC7_SITDIS) Situação da disciplina                ³±±
±±³          ³   [10] = (JC7_MEDFIM) Média final                           ³±±
±±³          ³   [11] = (JC7_DEMANT) Média anterior                        ³±±
±±³          ³   [12] = (JA2_EMAIL)  E-mail                                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AcRetAluDi(cCodCur, cPeriodo, cTurma, cDiscip, cNumRa, lDepende, cHabili, cMatPrf, cDiaSem, lFalta, cSubTur )

Local cQuery	:= ""
Local aRet		:= {}
Local aRa		:= {}
Local nTam		:= 0
Local cTempCur	:= ""
Local cTempHab	:= ""
Local cTempPer	:= ""
Local cTempTur	:= ""
Local cTempTipo	:= ""
Local x   
Local lSubTurma := JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0
Local cCurPad	:= ""
Local cProCur	:= ""

Default cNumRa := ""
Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])
Default lDepende := .T.
Default lFalta   := .F.  // indica se a funcao eh chamada por rotina de apontamento de falta
Default cMatPrf	:= ""
Default cDiaSem	:= ""
Default cSubTur   := ""

cNumRa := StrTran(cNumRa, "'", "")
cNumRa := StrTran(cNumRa, '"', "")
cNumRa := StrTran(cNumRa, ";", ",")
aRa := Separa(Alltrim(cNumRa),",",.t.)
nTam := Len(aRa)

cCurPad := Posicione("JAH", 1, xFilial("JAH") + cCodCur, "JAH_CURSO")

//Verifica se o curso estah configurado como Promove Cursando (JAF_PROCUR=1)
cProCur := Posicione("JAF", 6, xFilial("JAF")+"1"+cCurPad, "JAF_PROCUR")

cQuery := " SELECT "
cQuery += " DISTINCT "
cQuery += " JC7.JC7_NUMRA, JA2.JA2_NOME, JA2.JA2_EMAIL, "
cQuery += " JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
cQuery += " JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, JC7.JC7_OUTTUR, "
cQuery += " JC7.JC7_DISCIP, JC7.JC7_SITDIS, JC7.JC7_SITUAC, "

if JC7->( FieldPos( "JC7_AMG" ) ) > 0
	cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT, JBE.JBE_ATIVO, JC7.JC7_AMG "
else
	cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT, JBE.JBE_ATIVO, '2' AS JC7_AMG "
endif

cQuery += " FROM "
cQuery += " "+RETSQLNAME("JC7")+" JC7, "
cQuery += " "+RETSQLNAME("JA2")+" JA2, "
cQuery += " "+RETSQLNAME("JBE")+" JBE, "
cQuery += " "+RETSQLNAME("JBK")+" JBK  "
cQuery += " WHERE "

If nTam > 0
	cQuery += " JC7.JC7_NUMRA IN ( "
	For x := 1 to nTam
		cQuery += "'" + Alltrim(aRa[x]) + "',"
	Next
	// tiro a última virgula
	cQuery := SubStr(cQuery, 1, Len(cQuery) - 1)
	cQuery += " ) AND "
Endif

cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' AND JC7.D_E_L_E_T_ <> '*' AND "
cQuery += " JA2.JA2_FILIAL = '"+xFilial("JA2")+"' AND JA2.D_E_L_E_T_ <> '*' AND "
cQuery += " JBE.JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE.D_E_L_E_T_ <> '*' AND "
cQuery += " JBK.JBK_FILIAL = '"+xFilial("JBK")+"' AND JBK.D_E_L_E_T_ <> '*' AND "

// Que não seja dependencia
cQuery += " JC7.JC7_OUTCUR = '' AND "
cQuery += " JC7.JC7_OUTPER = '' AND "
cQuery += " JC7.JC7_OUTHAB = '' AND "
cQuery += " JC7.JC7_OUTTUR = '' AND "

if !Empty(cMatPrf)
	cQuery += " LTRIM(RTRIM(JC7.JC7_CODPRF)) = '"+Alltrim(cMatPrf)+"'   AND "
endif

if !Empty(cDiaSem)
	cQuery += " JC7.JC7_DIASEM = '"+cDiaSem+"'   AND "
endif

cQuery += " JC7.JC7_CODCUR = '"+cCodCur+"'  AND "
cQuery += " JC7.JC7_PERLET = '"+cPeriodo+"' AND "
cQuery += " JC7.JC7_HABILI = '" +cHabili+"'   AND "
cQuery += " JC7.JC7_TURMA  = '"+cTurma+"'   AND "
cQuery += " JC7.JC7_DISCIP = '"+cDiscip+"'   AND "

cQuery += " JC7.JC7_SITUAC IN ('1','2','3','4','5','6') AND "

if ! lFalta
	cQuery += " JC7.JC7_SITDIS IN ('001','002','006','010') AND "
else
	cQuery += " JC7.JC7_SITDIS IN ('001','002','010') AND "
endif

cQuery += " JC7.JC7_NUMRA  = JA2.JA2_NUMRA  AND "

//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente.
If !Empty( cSubTur ) .And. lSubTurma
	cQuery += " JC7.JC7_SUBTUR = '" + cSubTur + "' AND "
EndIf
cQuery += " JBE.JBE_NUMRA = JC7.JC7_NUMRA    AND "
cQuery += " JBE.JBE_CODCUR = JC7.JC7_CODCUR  AND "
cQuery += " JBE.JBE_HABILI = JC7.JC7_HABILI  AND "
cQuery += " JBE.JBE_PERLET = JC7.JC7_PERLET  AND "
cQuery += " JBE.JBE_TURMA = JC7.JC7_TURMA    AND "

cQuery += " JBE.JBE_ATIVO IN ('1','2','5','B') AND "
cQuery += " JBE.JBE_SITUAC = '2' "

cQuery += " AND JBK_CODCUR = JC7_CODCUR "
cQuery += " AND JBK_PERLET = JC7_PERLET "
cQuery += " AND JBK_HABILI = JC7_HABILI "
cQuery += " AND JBK_TURMA = JC7_TURMA "
if cProCur == "2"
	cQuery += " AND JBK_ATIVO = '1' "
endif


//cQuery += " ORDER BY  JC7.JC7_SITDIS, JA2.JA2_NOME "


// Repito a operação para alunos cursando dependência

If lDepende
	
	cQuery += " UNION "
	
	cQuery += " SELECT "
	cQuery += " DISTINCT "
	cQuery += " JC7.JC7_NUMRA, JA2.JA2_NOME, JA2.JA2_EMAIL, "
	cQuery += " JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
	cQuery += " JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, JC7.JC7_OUTTUR, "
	cQuery += " JC7.JC7_DISCIP, JC7.JC7_SITDIS, JC7.JC7_SITUAC, "
	
	if JC7->( FieldPos( "JC7_AMG" ) ) > 0
		cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT, JBE.JBE_ATIVO, JC7.JC7_AMG "
	else
		cQuery += " JC7.JC7_MEDFIM, JC7.JC7_MEDANT, JBE.JBE_ATIVO, '2' AS JC7_AMG "
	endif
	
	cQuery += " FROM "
	cQuery += " "+RETSQLNAME("JC7")+" JC7, "
	cQuery += " "+RETSQLNAME("JA2")+" JA2, "
	cQuery += " "+RETSQLNAME("JBE")+" JBE, "
	cQuery += " "+RETSQLNAME("JBK")+" JBK  "
	cQuery += " WHERE "
	
	If nTam > 0
		cQuery += " JC7.JC7_NUMRA IN ( "
		For x := 1 to nTam
			cQuery += "'" + Alltrim(aRa[x]) + "',"
		Next
		// tiro a última virgula
		cQuery := SubStr(cQuery, 1, Len(cQuery) - 1)
		cQuery += " ) AND "
	Endif
	
	cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' AND JC7.D_E_L_E_T_ <> '*' AND "
	cQuery += " JA2.JA2_FILIAL = '"+xFilial("JA2")+"' AND JA2.D_E_L_E_T_ <> '*' AND "
	cQuery += " JBE.JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE.D_E_L_E_T_ <> '*' AND "
	cQuery += " JBK.JBK_FILIAL = '"+xFilial("JBK")+"' AND JBK.D_E_L_E_T_ <> '*' AND "
	
	// Que SEJA dependencia
	
	if !Empty(cMatPrf)
		cQuery += " JC7.JC7_CODPRF = '"+cMatPrf+"'   AND "
	endif
	
	if !Empty(cDiaSem)
		cQuery += " JC7.JC7_DIASEM = '"+cDiaSem+"'   AND "
	endif
	
	cQuery += " JC7.JC7_OUTCUR = '"+cCodCur+"' AND "
	cQuery += " JC7.JC7_OUTPER = '"+cPeriodo+"' AND "
	cQuery += " JC7.JC7_OUTHAB = '"+cHabili+"' AND "
	cQuery += " JC7.JC7_OUTTUR = '"+cTurma+"' AND "
	cQuery += " JC7.JC7_DISCIP = '"+cDiscip+"'   AND "
	cQuery += " JC7.JC7_SITUAC IN ('1','2','3','4','5','6') AND "
	
    if ! lFalta 
   	   cQuery += " JC7.JC7_SITDIS IN ('001','002','006','010') AND "
   	else
   	   cQuery += " JC7.JC7_SITDIS IN ('001','002','010') AND "   	
   	endif
	
	cQuery += " JC7.JC7_NUMRA  = JA2.JA2_NUMRA  AND "
	
	//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente.
	If !Empty( cSubTur ) .And. lSubTurma
		cQuery += " JC7.JC7_SUBTUR = '" + cSubTur + "' AND "
	EndIf
	cQuery += " JBE.JBE_NUMRA = JC7.JC7_NUMRA    AND "
	cQuery += " JBE.JBE_CODCUR = JC7.JC7_CODCUR AND  "
	cQuery += " JBE.JBE_PERLET = JC7.JC7_PERLET AND  "
	cQuery += " JBE.JBE_HABILI = JC7.JC7_HABILI AND  " 	
	cQuery += " JBE.JBE_TURMA = JC7.JC7_TURMA   AND   "
	
	cQuery += " JBE.JBE_ATIVO IN ('1','2','3','5','B') AND "
	cQuery += " JBE.JBE_SITUAC IN ('1','2') "
	
	cQuery += " AND JBK_CODCUR = JC7_OUTCUR "
	cQuery += " AND JBK_PERLET = JC7_OUTPER "
	cQuery += " AND JBK_HABILI = JC7_OUTHAB "
	cQuery += " AND JBK_TURMA  = JC7_OUTTUR "
	if cProCur == "2"
		cQuery += " AND JBK_ATIVO = '1' "
	endif
Endif

cQuery += " ORDER BY JC7_SITDIS, JA2_NOME "

OPEN QUERY cQuery ALIAS "CurAluDi"

While !(CurAluDi->(Eof()))
	
	If Alltrim(CurAluDi->JBE_ATIVO) == "2" .and. cProCur == "2" .and. !AcFerias(CurAluDi->JC7_CODCUR, CurAluDi->JC7_PERLET, CurAluDi->JC7_HABILI, CurAluDi->JC7_OUTCUR, CurAluDi->JC7_OUTPER, CurAluDi->JC7_OUTHAB)
		CurAluDi->(DbSkip())
		Loop
	Endif
	
	If Empty(CurAluDi->JC7_OUTCUR)
		cTempCur	:= CurAluDi->JC7_CODCUR
		cTempPer	:= CurAluDi->JC7_PERLET
		cTempHab	:= CurAluDi->JC7_HABILI
		cTempTur	:= CurAluDi->JC7_TURMA
		cTempTipo	:= "1"
	Else
		cTempCur	:= CurAluDi->JC7_OUTCUR
		cTempPer	:= CurAluDi->JC7_OUTPER
		cTempHab	:= CurAluDi->JC7_OUTHAB
		cTempTur	:= CurAluDi->JC7_OUTTUR
		cTempTipo	:= "2"
	Endif
	
	Aadd(aRet, { ;
				CurAluDi->JC7_NUMRA,	; // [01]
				CurAluDi->JA2_NOME,		; // [02]
				cTempCur,				; // [03]
				cTempPer,				; // [04]
				cTempTur,				; // [05]
				CurAluDi->JC7_DISCIP,	; // [06]
				cTempTipo,				; // [07]
				CurAluDi->JC7_SITUAC,	; // [08]
				CurAluDi->JC7_SITDIS,	; // [09]
				CurAluDi->JC7_MEDFIM,	; // [10]
				CurAluDi->JC7_MEDANT,	; // [11]
				CurAluDi->JA2_EMAIL,	; // [12]
				cTempHab,				; // [13]
				CurAluDi->JC7_AMG		; // [14]
				})
	CurAluDi->(DbSkip())
End
CLOSE QUERY "CurAluDi"
Dbselectarea("JA2")


// deixar preparada uma sessao no site para otimizar processos - nao eh necessario fazer a query novamente
HttpSession->aAlunos := aClone(aRet)
Return aRet



Function AcIsAtivid(cCodCur, cPeriodo, cCodAva, cHabili)
Local lRet := .F.
Local cQuery := ""
Default cHabili:= Padr(cHabili,TamSx3("JC7_HABILI")[1])  

cQuery := "SELECT JBQ_ATIVID FROM " + RetSqlName("JBQ")
cQuery += " WHERE JBQ_FILIAL = '"+xFilial("JBQ")+"' AND "
cQuery += " JBQ_CODCUR = '"+cCodCur+"' AND "
cQuery += " JBQ_PERLET = '"+cPeriodo+"' AND "
cQuery += " JBQ_CODAVA = '"+cCodAva+"' AND "
cQuery += " JBQ_HABILI = '"+cHabili+"' AND "
cQuery += " D_E_L_E_T_ <> '*' "

Open Query cQuery Alias "CurAtivi"
If !CurAtivi->(Eof())
	lRet := iif(CurAtivi->JBQ_ATIVID == "2", .F., .T.)
Endif
Close Query "CurAtivi"
Dbselectarea("JA2")


Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACAWLstCoo  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 15/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lista de Coordenadores do curso                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACAWLstCoo(cCurso,lWeb)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCurso  -> Curso do Aluno   									³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAWLstCoo(cCurso,lWeb)
local aReturn	:= {}

default lWeb := .T.

cCurso := PadR( cCurso, TamSX3("JAJ_CODCUR")[1] )

JAJ->( dbSetorder(1) )
JAJ->( dbSeek(xFilial("JAJ")+cCurso) )
While !JAJ->( eof() ) .and. JAJ->JAJ_FILIAL+JAJ->JAJ_CODCUR == xFilial("JAJ")+cCurso
	// Somente coordenadores com e-mail
	if !Empty( Posicione("SRA", 1, xFilial("SRA")+JAJ->JAJ_CODCOO, "RA_EMAIL") )
		aAdd( aReturn, { Alltrim( Posicione("SRA", 1, xFilial("SRA")+JAJ->JAJ_CODCOO, "RA_NOME") ), ACAWCrip( JAJ->JAJ_CODCOO ) } )
	endif
	JAJ->(dbSkip())
End

aReturn := aSort( aReturn,,, { |x,y| x[1] < y[1] } )

Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACAWEmlCoo  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 15/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lista os e-mails dos coordenadores desejados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACAWEmlCoo(cCurso,lWeb)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCoord  -> Array dos Coordenadores               			³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAWEmlCoo(aCoord,lWeb)
local aReturn	:= {}
local i			:= 0

default lWeb := .T.

SRA->( dbSetOrder(1) )
for i := 1 to len(aCoord)
	if SRA->( dbSeek(xFilial("SRA")+ACAWDecrip(aCoord[i])) ) .and. SRA->RA_MAT == ACAWDecrip(aCoord[i])
		aAdd( aReturn, Alltrim(SRA->RA_EMAIL) )
	endif
next i

Return aReturn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WDOCOPEN  ºAutor  ³WILKER VALLADARES   º Data ³  06/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ DOCUMENTOS EM ABERTO PARA O ALUNO                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cRa - Codigo do Aluno                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WDOCOPEN(cRa)
Local aArea := GetArea()
Local aRet  := {}

cRa := Padr(cRa,TamSx3("JC6_NUMRA")[1])

dbselectarea("JC6")
dbsetorder(1)

if dbseek(xFilial("JC6")+cRa)
	
	While ! JC6->( Eof() ) .AND. JC6->JC6_NUMRA == cRa
		if !Empty(JC6->JC6_DOC)
			if JC6->JC6_STATUS == "1"
				AADD(aRet,{JC6->JC6_DOC,Tabela("F0",JC6->JC6_DOC,.F.)})
			endif
		endif
		JC6->(dbskip())
	End
endif

Restarea(aArea)
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WSENDMAIL ºAutor  ³WILKER VALLADARES   º Data ³  26/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ENVIAR EMAILS VIA ASP                                      º±±
±±º          ³ REPASSAR OS PARAMETROS DOS EMAILS DO SISTEMA PARA ES       º±±
±±º          ³ FUNCAO                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WSENDMAIL( cFrom, cTo, cBCC, cCC, cSubject, cBody )
Local cAction  := GetMv('MV_ACLHOST')+"/email/SendMail.asp"
Local nTimeOut := 200 // 120 segundo é o default
Local cRetorno := ""

cPostParms := "cFrom="		+Escape(alltrim(cFrom))		+"&"
cPostParms += "cTo="		+Escape(lower(alltrim(cTo)))+"&"
cPostParms += "cBCC="		+Escape(alltrim(cBCC))		+"&"
cPostParms += "cCc="		+Escape(alltrim(cCC))		+"&"
cPostParms += "cSubject="	+Escape(cSubject)			+"&"

cBody := strtran(cBody,"%","W#")

cPostParms += "cBody="		+ Escape( cBody  )

cRetorno   := HttpPost( cAction , ""  , cPostParms , nTimeOut , {"Content-Type: application/x-www-form-urlencoded"}  )

If cRetorno == "OK"
	cRetorno := "0"
Else
	cRetorno := "-1"
EndIf
Return cRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WAPONTOK  ºAutor  ³WILKER VALLADARES   º Data ³  07/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ VERIFICAR SE O PROFESSOR FALTA APONTAR NOTA                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WAPONTOK( cCurso, cPerlet, cTurma, cDiscip, cHabili )
Local cQuery     := ""
Local i          := 0
Local aRetorno   := {}
Local cAva       := ""
Local lRet       := .F.
Default cHabili  := Padr(cHabili,TamSx3("JC7_HABILI")[1])  
aRetorno := WebNFCab(cCurso, cPerlet,cHabili, .T., cDiscip,,cTurma,,.T.)

for i := 1 to len(aRetorno)
	if aRetorno[i][5] == "1" // esta dentro do periodo de apontamento
		cAva += "'"+aRetorno[i][1]+"',"
	endif
next i

cAva := substr(cAva,1,len(cAva)-1)

if Empty(cAva)
	Return .T.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa SubQuery para tratamento das notas faltantes   		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += " SELECT COUNT(JBR_CODCUR) AS CONTA  "
cQuery += " FROM "+RetSQLName("JBR")+" JBR "
cQuery += " WHERE JBR.JBR_FILIAL = '"+xFilial( "JBR" )+"'  "
cQuery += " AND JBR.JBR_CODCUR = "+ valtosql( cCurso )
cQuery += " AND JBR.JBR_PERLET = "+ valtosql( cPerlet )
cQuery += " AND JBR.JBR_HABILI = "+ valtosql( cHabili )
cQuery += " AND JBR.JBR_TURMA = "+ valtosql( cTurma )
cQuery += " AND JBR.JBR_CODDIS = "+ valtosql( cDiscip )
cQuery += " AND JBR.JBR_CODAVA IN("+ cAva +")"
cQuery += " AND   JBR.D_E_L_E_T_ <> '*' "

OPEN QUERY cQuery ALIAS "NOTASFAL"

if NOTASFAL->CONTA == 0 // nao possui na base, eh necessario apontar
	lRet := .F.
else // possui, esta ok
	lRet := .T.
endif
CLOSE QUERY "NOTASFAL"
dbSelectArea("JA2")

Return lRet


/* retirar caracteres especiais da string */
/* autor. wilker valladares               */
FUNCTION VALCHR(cValor)
Local cRetorno := ""
Local i

for i := 1 to len( cValor )
	
	// testar somente caracteres ascii validos
	
	if  ( Asc(substr(cValor,i,1)) >= 48 .AND. Asc(substr(cValor,i,1)) <= 57 ) .OR. ; 	// numeros entre 0 e 9
		( Asc(substr(cValor,i,1)) >= 65 .AND. Asc(substr(cValor,i,1)) <= 90 ) .OR. ; 	// letras A-Z ( maisculo )
		( Asc(substr(cValor,i,1)) >= 97 .AND. Asc(substr(cValor,i,1)) <= 122 )  		// letras a-z ( minusculo )
		
		cRetorno+=substr(cValor,i,1)
		
	endif
	
	
next i
Return cRetorno



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Webcpf    ºAutor  ³WILKER VALLADARES   º Data ³  01/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ VERIFICAR SE O PROFESSOR FALTA APONTAR NOTA                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function WebCPF( cCGC )
Local nTam, nCnt, i, j, nSum, nDIG
Local cCPF := ""
Local cDVC := ""
Local cDIG := ""
Local lRet := .F.

nTam := Len( AllTrim( cCGC ) )

cDVC := SubStr( cCGC, 13, 02 )
cCGC := SubStr( cCGC, 01, 12 )

for j := 12 to 13
	nCnt := 1
	nSum := 0
	for i := j to 1 Step -1
		nCnt++
		if nCnt > 9
			nCnt := 2
		endif
		nSum += ( val( substr( cCGC,i,1) ) * nCnt )
	next i
	nDIG := if( ( nSum % 11 ) < 2, 0, 11 - ( nSum % 11 ) )
	cCGC := cCGC + STR( nDIG, 1 )
	cDIG := cDIG + STR( nDIG, 1 )
next j

lRet := cDIG == cDVC

if !lRet
	if nTam < 14
		cDVC := SubStr( cCGC, 10, 2 )
		cCPF := SubStr( cCGC, 01, 9 )
		cDIG := ""
		
		for j := 10 to 11
			nCnt := j
			nSum := 0
			for i:= 1 to len( trim( cCPF ) )
				nSum += ( Val( SubStr( cCPF, i, 1 ) ) * nCnt )
				nCnt--
			next i
			nDIG := if( ( nSum % 11 ) < 2, 0, 11 - ( nSum % 11 ) )
			cCPF := cCPF + STR( nDIG, 1 )
			cDIG := cDIG + STR( nDIG, 1 )
		next j
		
		lRet := cDIG == cDVC
	endif
endif
Return lRet

/* contabilizar visitantes no site */
/* autor. wilker */
FUNCTION COUNTUSR(cPortal)
PutGlbValue( "count_"+cPortal , STR(Val(GetGlbValue("count_"+cPortal))+1) )
RETURN

/* visualizar visitantes no site */
/* autor. wilker */

FUNCTION VCOUNTUSR(cPortal)
RETURN GetGlbValue("count_"+cPortal)
 

/* decrementar visitante */
/* autor. wilker */
FUNCTION DECCOUNT(cPortal)
PutGlbValue( "count_"+cPortal , STR(Val(GetGlbValue("count_"+cPortal))-1) )
RETURN  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WebMensagem  ºAutor  ³SILVANIA CAETANO   º Data ³ 10/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que retorna o código das mensagens dos Popup's      º±±
±±º            que terão que abrir quando o aluno ou o professor se logar º±±
±±º            no site.													  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cRaMat - Codigo do Aluno ou Código do Professor            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WebMensagem(cRaMat, cTipo)
Local   aRet   := {}
Local   cQuery := ""
Local   cData  :=  DTOS(date())
Default cTipo  := ""   // acesso no site se é aluno ou professor
Default cRaMat := ""



if alltrim(cTipo)== "A"
	cRaMat := Padr(cRaMat,TamSx3("JA2_NUMRA")[1])
else
	cRaMat := Padr(cRaMat,TamSx3("RA_MAT")[1])
Endif


cQuery := " SELECT JDM.JDM_CODIGO, JDM.JDM_TPMENU "
cQuery += " FROM "+ RetSQLName("JDM")+ " JDM "
cQuery += " WHERE JDM.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JDM.JDM_FILIAL = "+valtosql(xFilial("JDM"))
cQuery += " AND   JDM.JDM_TPMENU = "+valtosql(cTipo)
cQuery += " AND  (JDM.JDM_CODIDE = "+valtosql(cRaMat)
cQuery += " OR    JDM.JDM_CODIDE = "+valtosql("") + ")"
cQuery += " AND	  JDM.JDM_DATA1 <= "+valtosql(cData)
cQuery += " AND   JDM.JDM_DATA2 >= "+valtosql(cData)



OPEN QUERY cQuery ALIAS "CurMens"
While !(CurMens->(Eof()))
	
	Aadd(aRet, { ;
	CurMens->JDM_CODIGO,   ; // [01]
	})
	CurMens->(DbSkip())
End
CLOSE QUERY "CurMens"
Dbselectarea("JA2")

Return aRet




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WebMensagem  ºAutor  ³SILVANIA CAETANO   º Data ³ 10/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que retorna a mensagem para os  Popup's      º±±
±±º            que terão que abrir quando o aluno ou o professor se logar º±±
±±º            no site.													  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cRaMat - Codigo do Aluno ou Código do Professor            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/



Function WebMenPop(cCodigo)
local cQuery := ""
Local aRet   := {}


cQuery := " SELECT JDM.JDM_CODIGO,JDM.JDM_CODIDE, JDM.JDM_TITULO, "
cQuery += " JDM.JDM_MEMO1, JDM.JDM_TPMENU"
cQuery += " FROM "+ RetSQLName("JDM")+ " JDM "
cQuery += " WHERE JDM.D_E_L_E_T_ <> "+valtosql("*")
cQuery += " AND   JDM.JDM_FILIAL = "+valtosql(xFilial("JDM"))
cQuery += " AND   JDM.JDM_CODIGO = "+valtosql(cCodigo)

OPEN QUERY cQuery ALIAS "CurMensagem"
While !(CurMensagem->(Eof()))
	
	Aadd(aRet, { ;
	CurMensagem->JDM_CODIGO,   ; // [01]
	CurMensagem->JDM_CODIDE,   ; // [02]
	CurMensagem->JDM_TITULO,   ; // [03]
	CurMensagem->JDM_MEMO1 ,   ; // [04]
	CurMensagem->JDM_TPMENU    ; // [05]
	})
	
	CurMensagem->(DbSkip())
End
CLOSE QUERY "CurMensagem"
Dbselectarea("JA2")

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WCURSORI  ºAutor  ³WILKER A VALLADARES º Data ³ 19/09/03    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que retorna o curso de origem do aluno.             º±±
±±º            Utilizado nas telas de apontamento de notas e faltas do    º±±
±±º            portal do professor                  					  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cRa - Codigo do Aluno                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION WCURSORI(cRa)
Local aRetorno := {}
Local cQuery   := ""

if ! Empty(cRa)
	
	cQuery := " SELECT JBE.JBE_CODCUR, JBE.JBE_PERLET, JBE.JBE_HABILI, JBE.JBE_TURMA, JAH.JAH_DESC, SX5.X5_DESCRI, JA3.JA3_DESLOC, JA2.JA2_NOME "
	cQuery += " FROM "+RetSqlName("JBE")+" JBE, "+RetSqlName("JAH")+" JAH, "+RetSqlName("SX5")+" SX5, "+RetSqlName("JA3")+" JA3, "
	cQuery += RetSqlName("JA2")+" JA2 "
	
	cQuery += " WHERE JBE.JBE_FILIAL = "+ valtosql( xFilial("JBE") )
	cQuery += " AND JBE.JBE_NUMRA = "+ valtosql( cRa )
	cQuery += " AND JBE.JBE_ATIVO IN('1','5') "
	cQuery += " AND JBE.D_E_L_E_T_ <> '*' "
	
	cQuery += " AND JAH.JAH_FILIAL = "+ valtosql( xFilial("JAH") )
	cQuery += " AND JAH.JAH_CODIGO = JBE.JBE_CODCUR "
	cQuery += " AND JAH.D_E_L_E_T_ <> '*' "
	
	cQuery += " AND SX5.X5_FILIAL = "+ valtosql( xFilial("SX5") )
	cQuery += " AND SX5.X5_TABELA = 'F5' " // cadastro de turnos
	cQuery += " AND SX5.X5_CHAVE = JAH.JAH_TURNO "
	cQuery += " AND SX5.D_E_L_E_T_ <> '*' "
        
    cQuery += " AND JA3.JA3_FILIAL = "+ valtosql( xFilial("JA3") )
    cQuery += " AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
    cQuery += " AND JA3.D_E_L_E_T_ <> '*' "
    
    cQuery += " AND JA2.JA2_FILIAL = "+ valtosql( xFilial("JA2") )
    cQuery += " AND JA2.JA2_NUMRA = "+ valtosql( cRa )
    cQuery += " AND JA2.D_E_L_E_T_ <> '*' "
	
	OPEN QUERY cQuery ALIAS "CURSORI"
	
	While ! CURSORI->( Eof() ) // 01                 02                    03                     04                         05                         06                               07
		AADD(aRetorno, {CURSORI->JBE_CODCUR,CURSORI->JBE_PERLET,CURSORI->JBE_TURMA,alltrim(CURSORI->JAH_DESC),alltrim(CURSORI->X5_DESCRI),alltrim(CURSORI->JA3_DESLOC),alltrim(CURSORI->JA2_NOME), alltrim(CURSORI->JBE_HABILI)} )
		CURSORI->( dbskip() )
	End
	
endif
CLOSE QUERY "CURSORI"
Dbselectarea("JA2")

Return aRetorno
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LIB_ACADEMICOºAutor: Silvania Caetano  º Data ³  12/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se determinado professor eh coordenador de algum   ±±º
±±º 		   curso já disponivel para o apontamento de notas.            ±±º                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6/AP7/AP8                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VerificaCoo(cCodProf)
local cQuery 	:= ""
local aRet      := {}
local lRetorno  := .F.

cQuery := " SELECT JAJ.JAJ_CODCUR, JAH.JAH_DESC, SX5.X5_DESCRI "
cQuery += " FROM " + RetSqlName("JAJ") + " JAJ, " + RetSqlName("JAH") +" JAH, "+RetSqlName("SX5") +" SX5 "
cQuery += " WHERE JAJ.JAJ_FILIAL = '" + xFilial("JAJ") + "' "
cQuery += " AND JAJ.JAJ_CODCOO = '" + cCodProf + "' "
cQuery += " AND JAJ.JAJ_DATA1 <= '" + dtos(date()) + "' "
cQuery += " AND JAJ.JAJ_DATA2 = '' "
cQuery += " AND JAJ.D_E_L_E_T_ = '' "
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += " AND JAH.JAH_CODIGO = JAJ.JAJ_CODCUR "
cQuery += " AND JAH.D_E_L_E_T_ = '' "
cQuery += " AND SX5.X5_FILIAL =  '" + xFilial("SX5") + "' "
cQuery += " AND SX5.X5_TABELA =  'F5' "
cQuery += " AND SX5.X5_CHAVE =  JAH.JAH_TURNO
cQuery += " AND SX5.D_E_L_E_T_ = '' "

cQuery += " UNION "

cQuery += " SELECT JAJ.JAJ_CODCUR, JAH.JAH_DESC, SX5.X5_DESCRI "
cQuery += " FROM " + RetSqlName("JAJ") + " JAJ, " + RetSqlName("JAH") +" JAH, "+RetSqlName("SX5") +" SX5 "
cQuery += " WHERE JAJ.JAJ_FILIAL = '" + xFilial("JAJ") + "' "
cQuery += " AND JAJ.JAJ_CODCOO = '" + Httpsession->prof_mat + "' "
cQuery += " AND JAJ.JAJ_DATA1 <= '" + dtos(date()) + "' "
cQuery += " AND JAJ.JAJ_DATA2 >= '" + dtos(date()) + "' "
cQuery += " AND JAJ.D_E_L_E_T_ = '' "
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += " AND JAH.JAH_CODIGO = JAJ.JAJ_CODCUR "
cQuery += " AND JAH.D_E_L_E_T_ = '' "
cQuery += " AND SX5.X5_FILIAL =  '" + xFilial("SX5") + "' "
cQuery += " AND SX5.X5_TABELA =  'F5' "
cQuery += " AND SX5.X5_CHAVE =  JAH.JAH_TURNO
cQuery += " AND SX5.D_E_L_E_T_ = '' "
cQuery += "ORDER BY JAH_DESC "

Open Query cQuery Alias "CurCoord"

If CurCoord->(!Eof())
	lRetorno := .T.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao exista nenhum coordenador de curso, verificar se existe coordenador de disciplina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRet := ACWCOODISC( Httpsession->prof_mat )
	if len(aRet) > 0
	   lRetorno := .T.
	endif
Endif
Close Query "CurCoord"
return lRetorno


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACWBLQRD    ³ Autor ³WILKER A. VALLADARES ³DATA  ³ 13/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Caso o aluno esteja em regime domiciliar nao mostrar na     ³±±
±±³          ³ web                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³ cNumRa   -> Numero dos RA                                   ³±±
±±³          ³ cDia     -> Dia                                             ³±±
±±³          ³ cMes     -> Mes                                             ³±±
±±³          ³ cAno     -> Ano                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACWBLQRD(cNumRa, cDia, cMes, cAno )
Local cDtPesq   := StrZero(Val(cAno),4)+StrZero(Val(cMes),2)+StrZero(Val(cDia),2)
Local lRet      := .F.

cQueAlu := " Select COUNT(JCM_NUMRA) AS CONTA "
cQueAlu += " FROM "
cQueAlu += " "+RETSQLNAME("JCM")+" JCM "
cQueAlu += " WHERE "
cQueAlu += "  JCM.JCM_FILIAL = "+ valtosql( xFilial("JCM") )
cQueAlu += " AND JCM.JCM_NUMRA = "+ valtosql( cNumRa )
cQueAlu += " AND JCM.JCM_DATA1 <= "+valtosql( cDtPesq )
cQueAlu += " AND JCM.JCM_DATA2 >= "+valtosql( cDtPesq )
cQueAlu += " AND JCM.D_E_L_E_T_ <> '*' "


OPEN QUERY cQueAlu ALIAS "CNTBLQRD" 

if ! CNTBLQRD->( Eof() )
	
	if CNTBLQRD->CONTA > 0
		lRet := .T.
	else
		lRet := .F.
	endif
	
endif

CLOSE QUERY "CNTBLQRD"

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWCOODISCºAutor  ³WILKER VALLADARES   º Data ³  08/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCAO QUE VERIFICA SE O PROFESSOR EH COORDENADOR DE        º±±
±±º          ³DISCIPLINA                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PORTAL DO COORDENADOR - WEB                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACWCOODISC( cMatPrf )
Local aRet    := {}
Local cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a tabela esta criada no ambiente que está rodando³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if Select("JDS") # 0

	cQuery := " SELECT JDS_CODCUR, JAH_DESC, JDS_CODDIS, JAE_DESC, X5_DESCRI "
	cQuery += " FROM "+RetSqlName("JDS")+" JDS, "+RetSqlName("JAE")+" JAE, "+RetSqlName("JAH")+" JAH, "+RetSqlName("SX5")+" SX5 "
	cQuery += "  WHERE JDS_FILIAL = "+valtosql( xFilial("JDS") )
	cQuery += "   AND JDS_CODCOO = "+valtosql( cMatPrf )
	cQuery += "   AND JDS_DATA1 <= "+valtosql( date() )
	cQuery += "   AND JDS_DATA2 >= "+valtosql( date() )
	cQuery += "   AND JDS.D_E_L_E_T_ = ' ' "
	
	cQuery += "   AND JAE_FILIAL = "+valtosql( xFilial("JAE") )
	cQuery += "   AND JDS_CODDIS = JAE_CODIGO "
	cQuery += "   AND JAE.D_E_L_E_T_ = ' ' "
	
	cQuery += "   AND JAH_FILIAL = "+ valtosql( xfilial("JAH") )
	cQuery += "   AND JAH_CODIGO = JDS_CODCUR "
	cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "
	
	
	cQuery += " AND SX5.X5_FILIAL =  '" + xFilial("SX5") + "' "
	cQuery += " AND SX5.X5_TABELA =  'F5' "
	cQuery += " AND SX5.X5_CHAVE =  JAH.JAH_TURNO
	cQuery += " AND SX5.D_E_L_E_T_ = '' "
	
	OPEN QUERY cQuery ALIAS "COODIS"
	
	if ! COODIS->( Eof() )
		While ! COODIS->( Eof() )    //01                02                       03                               04                             05
			AADD( aRet, { COODIS->JDS_CODCUR, alltrim(COODIS->JAH_DESC), alltrim( COODIS->JDS_CODDIS ), alltrim( COODIS->JAE_DESC ), alltrim(COODIS->X5_DESCRI)  } )
			COODIS->(dbskip())
		End
		
	endif
	
	CLOSE QUERY "COODIS"
	
endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WebRetConcºAutor  ³Denis Dias          º Data ³  28/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ cConcei: Retorna o Conceito para a web                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WebRetConc( cCodCur, cPerlet ,cTurma, cRa, cHabili, cDiscip, nMedia )
Local cConcei   := {}
Local cQuery    := "" // Condicao para filtro QueryString

// Selecionar Conceito conforme media passada como parametro
cQuery := " SELECT "
cQuery += " JDF.JDF_CONCEI CONCEITO "
cQuery += " FROM "+RetSqlName("JAF")+" JAF, "
cQuery += " "+RetSqlName("JAH")+" JAH, "
cQuery += " "+RetSqlName("JDF")+" JDF, "
cQuery += " "+RetSqlName("JBQ")+" JBQ, "
cQuery += " "+RetSqlName("JBE")+" JBE "
cQuery += " WHERE JAF.JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += " AND  JAF.D_E_L_E_T_<>'*' "
cQuery += " AND  JDF.JDF_FILIAL  = '"+xFilial("JDF")+"' "
cQuery += " AND  JDF.D_E_L_E_T_<>'*' "
cQuery += " AND  JAH.JAH_FILIAL  = '"+xFilial("JAH")+"' "
cQuery += " AND  JAH.D_E_L_E_T_<>'*' "
cQuery += " AND  JBQ.JBQ_FILIAL  = '"+xFilial("JBQ")+"' "
cQuery += " AND  JBQ.D_E_L_E_T_<>'*' "
cQuery += " AND  JBE.JBE_FILIAL  = '"+xFilial("JBE")+"' "
cQuery += " AND  JBE.D_E_L_E_T_<>'*' "
cQuery += " AND  JAH.JAH_CURSO   = JAF.JAF_COD "
cQuery += " AND  JAF.JAF_EQVCON  = JDF.JDF_CODIGO "
cQuery += " AND  JAH.JAH_CODIGO  = JBQ.JBQ_CODCUR "
cQuery += " AND  JAH.JAH_CODIGO  = JBE.JBE_CODCUR "
cQuery += " AND  JBE.JBE_PERLET  = JBQ.JBQ_PERLET "
if !Empty(cHabili)
	cQuery += " AND  JBE.JBE_HABILI  = '"+cHabili+"' "
endif
cQuery += " AND  ( JDF.JDF_NOTINI <= "+nMedia+" and JDF.JDF_NOTFIN >= "+nMedia+" ) "
cQuery += " AND  JBE.JBE_CODCUR  = '"+cCodCur+"'  "
cQuery += " AND  JBE.JBE_PERLET  = '"+cPerlet+"' "
cQuery += " AND  JBE.JBE_TURMA   = '"+cTurma+"' "
cQuery += " AND  JBE.JBE_NUMRA   = '"+cRa+"' "
cQuery += " GROUP BY "
cQuery += " JDF.JDF_CONCEI "

cQuery := ChangeQuery(cQuery)
OPEN QUERY cQuery ALIAS "Conceit"

if Conceit->( !eof() ) .and. !Empty( Conceit->CONCEITO )
	cConcei := Alltrim(Conceit->CONCEITO) 
endif

CLOSE QUERY "Conceit"
    
Return cConcei

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWUltDtFaºAutora ³Solange Zanardi     º Data ³12.Ago.2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica qual foi a ultima data onde ocorreu o apontamento º±±
±±º          ³ de faltas para o aluno                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Notas e Faltas - Portal do Aluno                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACWUltDtFa(cNumRa,cCodCur,cPerlet,cTurma,cDiscip,cHabili)   
 
Local cDtUltFal	:= "  /  /    " 	//Data do ultimo apontamento
Local cQuery  	:= ""	//Query a ser executada

Default cHabili := Padr(cHabili,TamSx3("JC7_HABILI")[1])

If JCH->( FieldPos("JCH_ABNQTD") ) > 0
	cQuery :=  " SELECT MAX(JCH.JCH_DATA) DATA, JCH.JCH_ABNQTD ABONO "
Else
	cQuery :=  " SELECT MAX(JCH.JCH_DATA) DATA "
EndIf
cQuery +=  " FROM  "
cQuery +=  RetSqlName("JCH")+" JCH "
cQuery +=  " WHERE JCH.D_E_L_E_T_ <>"+valtosql("*")
cQuery +=  " AND   JCH.JCH_FILIAL = "+valtosql(xFilial("JCH"))
cQuery +=  " AND   JCH.JCH_NUMRA  = "+valtosql(cNumRa)
cQuery +=  " AND   JCH.JCH_CODCUR = "+valtosql(cCodCur)
cQuery +=  " AND   JCH.JCH_PERLET = "+valtosql(cPerlet)
cQuery +=  " AND   JCH.JCH_HABILI = "+valtosql(cHabili)
cQuery +=  " AND   JCH.JCH_TURMA  = "+valtosql(cTurma)
cQuery +=  " AND   JCH.JCH_DISCIP = "+valtosql(cDiscip)

If JCH->( FieldPos("JCH_ABNQTD") ) > 0
	cQuery +=  " GROUP BY JCH.JCH_ABNQTD"
EndIf	

OPEN QUERY cQuery ALIAS "QRYDATA"

If JCH->( FieldPos("JCH_ABNQTD") ) > 0 .AND. QRYDATA->ABONO > 0.0
   cDtUltFal := DtoC(StoD(QRYDATA->DATA))
ELSE
   cDtUltFal := DtoC(StoD(QRYDATA->DATA))
Endif

CLOSE QUERY "QRYDATA"

Dbselectarea("JA2")

Return cDtUltFal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACWTurma  ³ Autor ³ Eduardo de Souza      ³ Data ³09/Mar/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a pesquisa para verificar qual era a turma do aluno³±±
±±³          ³ em um determinado periodo letivo.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo³12/04/06³      ³Retorno da Query com Alunos Transferidos  ³±±
±±³- Fab. Soft.³        ³      ³e Ativos (JBE_ATIVO = 3 e 1). Com o ORDER ³±±
±±³            ³        ³      ³BY JBE_DTMATR DESC, o primeiro registro   ³±±
±±³            ³        ³      ³sempre sera o mais atual.                 ³±±
±±³------------³--------³------³------------------------------------------³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWTurma(cRa, cCodCur, cPerlet, cHabili)
Local cTurma	:= ""			//Retorna a turma correta do aluno, para o periodo letivo informado
Local cQuery	:= ""
Local lFormado	:= .F.			//Flag se ativo no periodo letivo informado 

//Indica se a o aluno esta matriculado ou formado no periodo letivo informado no parametro.   
cQuery := " SELECT COUNT(*) TOTAL"
cQuery += " FROM "+ RetSqlName("JBE")+" "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += " AND JBE_NUMRA = '" + cRA + "' "
cQuery += " AND JBE_CODCUR = '" + cCodCur + "' "
cQuery += " AND JBE_PERLET = '" + cPerlet + "' "
cQuery += " AND JBE_HABILI = '" + cHabili + "' "
cQuery += " AND JBE_ATIVO = '1' "
cQuery += " AND  D_E_L_E_T_  <> '*' "
OPEN QUERY cQuery ALIAS "JBETOT"
If JBETOT->TOTAL > 0
	lFormado := .T.
EndIf
CLOSE QUERY "JBETOT"

//localiza a turma do periodo letivo atual
cQuery := " SELECT JBE_TURMA "
cQuery += " FROM "+RetSqlName("JBE")+" "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += " AND JBE_NUMRA = '" + cRA + "' "
cQuery += " AND JBE_CODCUR = '" + cCodCur + "' "
cQuery += " AND JBE_PERLET = '" + cPerlet + "' "
cQuery += " AND JBE_HABILI = '" + cHabili + "' "
if lFormado
	cQuery += " AND JBE_ATIVO IN ('1','5','8','9','A')"
else
	cQuery += " AND JBE_ATIVO IN ('2','3','4','6','7','B')"
endif
cQuery += " AND  D_E_L_E_T_  <> '*' "
cQuery += " ORDER BY JBE_DTMATR DESC, JBE_ATIVO ASC "
OPEN QUERY cQuery ALIAS "JBETMP"
cTurma := JBETMP->JBE_TURMA
CLOSE QUERY "JBETMP"


Return cTurma  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AcawAtiAlu  ³ Autor ³Eduardo de Souza     ³ Data ³10/Jul/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array com a atividade substitutiva do aluno         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[x,1] - JDA_ATIVID - Codigo da atividade                ³±±
±±³          ³ aRet[x,2] - JDA_DATIVI - Descrição da atividade             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcawAtiAlu(cCurso,cPeriodo, cTurma, cDiscip, cCodAva, cHabili, cNumra)
Local cQuery	:= ""
Local aRet		:= {}

cQuery := "SELECT JDA_ATIVID, JDA_DESC, JDC_NOTA FROM " + RetSQLName("JDA") + " JDA, " + RetSQLName("JDC") + " JDC "
cQuery += " WHERE JDC_FILIAL = '" + xFilial("JDC") + "' AND JDA_FILIAL = '" + xFilial("JDC") + "' "
cQuery += " AND JDC_CODCUR = JDA_CODCUR "
cQuery += " AND JDC_PERLET = JDA_PERLET "
cQuery += " AND JDC_HABILI = JDA_HABILI "
cQuery += " AND JDC_CODDIS = JDA_CODDIS "
cQuery += " AND JDC_CODAVA = JDA_CODAVA "
cQuery += " AND JDC_ATIVID = JDA_ATIVID "
cQuery += " AND JDA_CODCUR = '" + cCurso   + "' "
cQuery += " AND JDA_PERLET = '" + cPeriodo + "' "
cQuery += " AND JDA_HABILI = '" + cHabili  + "' "
cQuery += " AND JDA_TURMA  = '" + cTurma   + "' "
cQuery += " AND JDA_CODDIS = '" + cDiscip  + "' "
cQuery += " AND JDA_CODAVA = '" + cCodAva  + "' "
cQuery += " AND JDC_NUMRA  = '" + cNumRA   + "' "
cQuery += " AND JDA_CHAMAD = '1' "
cQuery += " AND JDC_COMPAR = '2' "
cQuery += " AND JDA.D_E_L_E_T_  = ' ' "
cQuery += " AND JDC.D_E_L_E_T_  = ' ' "

OPEN QUERY cQuery ALIAS "CurAtiAlu"

While !CurAtiAlu->(Eof())
	Aadd(aRet, {CurAtiAlu->JDA_ATIVID, CurAtiAlu->JDA_DESC, CurAtiAlu->JDC_NOTA})
	CurAtiAlu->(DbSkip())
End
CLOSE QUERY "CurAtiAlu"
Dbselectarea("JA2")

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebCurPer   ³ Autor ³Viviane Miam         ³ Data ³06/Ago/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna array com os cursos e os períodos letivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodCur  - Codigo do Curso                                  ³±±
±±³			 ³ cPerlet  - Codigo do Periodo                                ³±±
±±³			 ³ cTurma   - Codigo da Turma                                  ³±±
±±³			 ³ cRa      - RA do aluno                                      ³±±
±±³			 ³ cHabili  - Habilitacao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[x,1] - JC7_CODCUR - Codigo do curso                    ³±±
±±³          ³ aRet[x,2] - JC7_CODPER - Codigo do período letivo           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WebCurPer(cCodCur, cPerlet, cTurma, cRa, cHabili, cType)
Local cQuery	:= ""
Local aRet		:= {}

default cType := "1"

if cType == "1"  //Disciplinas que não contenham OutCur - Disciplinas da propria Grade Curricular
	cQuery += " SELECT DISTINCT JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, '1' valor "
	cQuery += " FROM " + RetSqlName("JC7") + " JC7, " + RetSqlName("JAE") + " JAE "
	cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JAE.JAE_FILIAL = JC7.JC7_FILIAL "
	cQuery += " AND JC7.JC7_NUMRA  = '" + cRa + "' "
	cQuery += " AND JC7.JC7_CODCUR = '" + cCodCur + "' "
	cQuery += " AND JC7.JC7_PERLET = '" + cPerlet + "' "
	cQuery += " AND JC7.JC7_HABILI = '" + cHabili + "' "
	cQuery += " AND JC7.JC7_TURMA  = '" + cTurma + "' "
	cQuery += " AND JC7.JC7_SITDIS <> '008' "
	cQuery += " AND JC7.JC7_OUTCUR = ' ' "
	cQuery += " AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "
	cQuery += " AND JAE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
else//Disciplinas que contenham OutCur - Disciplinas de ourtas Grades Curriculares
	cQuery += " SELECT DISTINCT JC7.JC7_OUTCUR, JC7.JC7_OUTPER, JC7.JC7_OUTHAB, JC7.JC7_OUTTUR, '2' valor "
	cQuery += " FROM " + RetSqlName("JC7") + " JC7, " + RetSqlName("JAE") + " JAE "
	cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += " AND JAE.JAE_FILIAL = JC7.JC7_FILIAL "
	cQuery += " AND JC7.JC7_NUMRA  = '" + cRa + "' "
	cQuery += " AND JC7.JC7_CODCUR = '" + cCodCur + "' "
	cQuery += " AND JC7.JC7_PERLET = '" + cPerlet + "' "
	cQuery += " AND JC7.JC7_HABILI = '" + cHabili + "' "
	cQuery += " AND JC7.JC7_TURMA  = '" + cTurma + "' "
	cQuery += " AND JC7.JC7_SITDIS <> '008' "
	cQuery += " AND JC7.JC7_OUTCUR <> ' ' "
	cQuery += " AND JC7.JC7_OUTPER <> ' ' "
	cQuery += " AND JAE.JAE_CODIGO = JC7.JC7_DISCIP "
	cQuery += " AND JAE.D_E_L_E_T_ = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
endif

OPEN QUERY cQuery ALIAS "CurPer"                                        

While !CurPer->(Eof())
	if CurPer->valor == "1"                                                                         
		Aadd(aRet, {CurPer->JC7_CODCUR, CurPer->JC7_PERLET, CurPer->JC7_HABILI, CurPer->JC7_TURMA})
	else 
		Aadd(aRet, {CurPer->JC7_OUTCUR, CurPer->JC7_OUTPER, CurPer->JC7_OUTHAB, CurPer->JC7_OUTTUR})
	endif	
	CurPer->(DbSkip())
End

CLOSE QUERY "CurPer"

If Empty(aRet)
	Aadd(aRet, {'', ''})
Endif    

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACWHabili ³ Autor ³ Eduardo de Souza      ³ Data ³18/Ago/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o codigo da habilitacao correto do aluno           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWHabili(cRa, cCodCur, cPerlet, cHabili)
Local lHab		:= .F.
Local cQuery	:= ""
Local cRet		:= cHabili

cQuery := " SELECT JAR_HABILI "
cQuery += " FROM "+RetSqlName("JAR")+" "
cQuery += " WHERE JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += " AND JAR_CODCUR = '" + cCodCur + "' "
cQuery += " AND JAR_PERLET = '" + cPerlet + "' "
cQuery += " AND JAR_HABILI = '" + cHabili + "' "

OPEN QUERY cQuery ALIAS "JARTMP"
lHab := cHabili == JARTMP->JAR_HABILI
CLOSE QUERY "JARTMP"

If !lHab //Nao encontrou a habilitacao no periodo; pode ser que o aluno possuia outra
	cQuery := " SELECT "
	cQuery += " JBE_HABILI "
	cQuery += " FROM "+RetSqlName("JBE")+" "
	cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
	cQuery += " AND  D_E_L_E_T_ = ' ' "
	cQuery += " AND JBE_NUMRA = '"  + cRA + "' "
	cQuery += " AND JBE_CODCUR = '" + cCodCur + "' "
	cQuery += " AND JBE_PERLET = '" + cPerlet + "' "
	cQuery += " ORDER BY JBE_DTMATR DESC "
	OPEN QUERY cQuery ALIAS "JBETMP"
	cRet := JBETMP->JBE_HABILI
	CLOSE QUERY "JBETMP"
Endif
Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWSimbol	  Autor  ³Cristina Souza      º Data ³ 05 /Out/2006    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada no RA do aluno. Caso o RA utilize um dos        º±±                                                        º±±
±±º          ³caracteres abaixo, na tela de apontamento de notas do professor, º±±
±±Ì          ³o(s) caractere(s) sera(o) trocado(s) por "CHR + o codigo         º±±
±±Ì          ³correspondente da tabela ASCII" e na hora da gravacao o(s) RA(s) º±±
±±Ì          ³voltarao para sua forma original.                                º±±
±±Ì          ³                                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamentos de notas pelo portal do professor                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
  

Function ACWSimbol( cString, lLimpa )
Local cRet := cString    
Local i	
Local aSimbolos := { " ", "-", ".", "@", "#", "$", "%", "*", "&", "(", ")", "/", "\", "|", "+", "=", "[", "]", "?", "!"}

if lLimpa              
    //Efetuara a troca dos caracteres acima para que seja possivel realizar o apontamento de notas
	for i := 1 to len( aSimbolos ) 
	      	cRet := StrTran( cRet, aSimbolos[i], "CHR"+StrZero( Asc(aSimbolos[i]), 3 ) )
	    
	next i
else
	//Os caracteres serao inclusos novamente para que eles sejam gravados
	for i := 1 to len( aSimbolos )  
	    	cRet := StrTran( cRet, "CHR"+StrZero( Asc(aSimbolos[i]), 3 ), aSimbolos[i] )

	next i
endif

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACALISOK  ºAutor  ³Cesar A. Bianchi    º Data ³  29/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o candidato pesquisado pertence a um PS que aindaº±±
±±º          ³nao teve a lista divulgada.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACALISOK(cINSC,cNOME,cCPF,cRG)
Local cQuery := ""
Local lRet := .F.

Default cINSC := ""
Default cNOME := ""
Default cCPF  := ""
Default cRG   := ""

cQuery := " SELECT COUNT(*) TOTAL FROM " 
cQuery += retsqlname('JA1') + " JA1, " + retsqlname('JAC') + " JAC "
cQuery += " WHERE JA1.JA1_FILIAL = '" + xFilial('JA1') + "'"
cQuery += " 	AND JAC.JAC_FILIAL = '" + xFilial('JAC') + "'"
If !Empty(cINSC)
	cQuery += " AND JA1.JA1_CODINS = '" +  cINSC + "'"
elseif !Empty(cNOME)
	cQuery += " AND JA1.JA1_NOME = '" +  cNOME + "'"
elseif !Empty(cCPF)
	cQuery += " AND JA1.JA1_CPF = '" +  cCPF + "'"
elseif !Empty(cRG)
	cQuery += " AND JA1.JA1_RG = '" +  cRG + "'"
endif
cQuery += " 	AND JA1.JA1_PROSEL = JAC.JAC_CODIGO "
cQuery += " 	AND JAC.JAC_DTILA >'" + dtos(date()) + "'"
cQuery += " 	AND JA1.D_E_L_E_T_ <> '*'"
cQuery += " 	AND JAC.D_E_L_E_T_ <> '*'"

CONOUT(cQuery)
conout(substr( time(),1,5 ))

OPEN QUERY cQuery ALIAS "LISTA"
lRet := LISTA->TOTAL > 0
CLOSE QUERY "LISTA"

Return lRet

