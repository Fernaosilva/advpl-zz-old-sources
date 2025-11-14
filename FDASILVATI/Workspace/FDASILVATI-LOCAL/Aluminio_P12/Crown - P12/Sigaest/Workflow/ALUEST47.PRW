#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#include "Topconn.ch"
#Define STR_PULA Chr(13)+Chr(10)
#DEFINE MAXPASSO 4
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUEST47  บ Autor ณ Fabio Santos       บ Data ณ  19/10/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUEST47(aParams)


Local _cQuery	:= ""
Local cAssunto	:= " - T้rmino de Campanha Promocional Vigente"
Local cRecebe	:= GetMV("CE_WFCOM2")
Local cCopia	:= ""
Local cFile		:= ""
Local lDisplay	:= .F.  
Local dDataVig	:=	CtoD("  /  /    ")
Local nI        := 1
Local cTos
Local _cQuery
Private lRet	:=	.F.  

Conout("ALUEST47")
Prepare Environment EMPRESA aParams[1] Filial aParams[2]
//Prepare Environment EMPRESA "01" Filial "02"

cServer   := Trim(GetMV('MV_RELSERV'))
cAccount  := Trim(GetMV('MV_RELACNT'))
cEnvia    := Trim(GetMV('MV_RELFROM'))
cPassword := Trim(GetMV('MV_RELPSW'))
lAuth     := GetMV('MV_RELAUTH')

_cArqQry:= GetNextAlias()
_cQuery :=	"SELECT "																	+ STR_PULA
_cQuery += 	"B1_COD,B1_A_DTVIG "															+ STR_PULA
_cQuery +=	"FROM "+RetSqlName("SB1")+" SB1 WHERE B1_FILIAL = '"+xFilial("SB1")+"' "	+ STR_PULA  
_cQuery +=  "AND (B1_A_DTVIG = '" + Dtos(dDatabase + 10) + "' OR B1_A_DTVIG = '" + Dtos(dDatabase + 20) + "')"+ STR_PULA 
_cQuery +=	"AND B1_A_DTVIG <> ' ' AND SB1.D_E_L_E_T_ = ' ' "							+ STR_PULA
_cQuery += 	"ORDER BY B1_COD "															+ STR_PULA

MemoWrit("ALUEST47.SQL",_cQuery)
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),_cArqQry,.F.,.T.)
DbSelectArea(_cArqQry)
DbGoTop()

While !Eof()

dDataVig	:=	StoD(&(_cArqQry+"->B1_A_DTVIG"))
dDataVig	:=	DtoC(dDataVig)

cMensagem := '<html>'
cMensagem += '<head>'
cMensagem += '<meta http-equiv="Content-Type"'
cMensagem += 'content="text/html; charset=iso-8859-1">'
cMensagem += '<meta name="GENERATOR" content="Microsoft FrontPage Express 2.0">'
cMensagem += '<title>T้rmino de campanha promocional vigente</title>'
cMensagem += '</head>'
cMensagem += '<body bgcolor="#FFFFFF">'
cMensagem += '<img src="http://www.crownembalagens.com.br/imagens/logo.png">'
cMensagem += '<form action="mailto:%WFMailTo%" method="POST" name="FormCadPro">'
cMensagem += '<h2 align="left"><font color="#006600" face="Verdana"><b>T้rmino de campanha promocional vigente</b></font></h2>'
cMensagem += '</form>' 
cMensagem += '<td width="50"><font size="2" face="Arial"></font></td>'
cMensagem += '<br><b><i> Em '+dDataVig+' se encerrarแ a Campanha Promocional do SKU '+&(_cArqQry+"->B1_COD")+'. </b></I>'
cMensagem += '</p>'
cMensagem += '<br><b><i> Favor atentar-se para o escoamento dos saldos em Estoque, HFI e WIP. </b></I>'
cMensagem += '</p>'
cMensagem += '</p>'
cMensagem += '<br><b><i> Esse ้ um e-mail gerado automaticamente pelo sistema, favor nใo responder. </b></I>'
cMensagem += '</body>'
cMensagem += '</html>'              

CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword Result lConectou

If lConectou
	If lAuth
		MAILAUTH( cAccount, cPassword )
		csituacao := ""
		GET MAIL ERROR csituacao
		If lDisplay
			Alert( csituacao )
		Endif
		If lDisplay
			Alert("Conectado com servidor - " + cServer)
		Endif
	Else
		cError := ""
		GET MAIL ERROR cError
		If lDisplay
			Alert(cError)
		Endif
	Endif
	
	If !Empty(cFile)
		SEND MAIL FROM cEnvia;
		TO cRecebe;
		CC cCopia ;
		SUBJECT &(_cArqQry+"->B1_COD")+cAssunto ;
		BODY cMensagem ;
		ATTACHMENT cFile ;
		RESULT lEnviado
	Else
		SEND MAIL FROM cEnvia;
		TO cRecebe;
		CC cCopia ;
		SUBJECT &(_cArqQry+"->B1_COD")+cAssunto ;
		BODY cMensagem ;
		RESULT lEnviado
	Endif
	
	If lEnviado
		If lDisplay
			Conout("Enviado e-mail para "+cRecebe)
		Endif
	Else
		cMensagem := ""
		GET MAIL ERROR cMensagem
		If lDisplay
			Alert(cMensagem)
		Endif
	Endif
	
	DISCONNECT SMTP SERVER Result lDisConectou
	
	If lDisConectou
		If lDisplay
			Conout("Desconectado do servidor - " + cServer)
		Endif
	Endif
Endif	
	Dbskip()
End

If Select(_cArqQry) > 0
	dbselectArea(_cArqQry)
	dbCloseArea()
EndIf

Return