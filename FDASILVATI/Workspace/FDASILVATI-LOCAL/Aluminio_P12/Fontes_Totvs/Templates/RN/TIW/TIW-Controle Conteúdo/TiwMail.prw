#Include "RwMake.ch"
#Include "ap5mail.ch"

Function TiwMail(aDadosUser,lUD)

#DEFINE	CRLF CHR(13)+CHR(10)

Local	lEnviado	:= .F.
Local	lConectou	:= .F.

Local	cDe			:= ""	,;
		cPara		:= ""	,;
		cAssun		:= ""	,;
		mCorpo		:= ""
                     
Local	cSerMail	:= GetMV("MV_RELSERV")	,;	// Servidor SMTP
		cConta		:= GetMV("MV_RELACNT")	,;	// Conta de Email
		cSenha		:= GetMV("MV_RELPSW")		// Senha de Email

Local	cBuffer		:= ""
Local	nHandle		:= 0
Local	nFFim		:= 0

Local	cNomeGar := ""
Local	cTecnico := ""
Local	cCliente := ""
Local	aSel     := {}

Do Case

	Case lUD
		
		cNomeGar := M->LDV_RTEC   + ' - ' + M->LDV_NOMGAR
		cTecnico := M->LDV_TECNIC + ' - ' + M->LDV_NOMTEC
		cCliente := M->LDV_COD    + ' - ' + M->LDV_NOME
		aSel     := AClone(aSelecao)

		cDe		:= "tiw@microsiga.com.br"
		cPara	:= "tiw@microsiga.com.br" //; atb@microsiga.com.br"
		cAssun	:= "Aplicação Template Implantação - TIW"
		mCorpo :=	'GAR     : ' + cNomeGar + CRLF + CRLF + ;
			  		'TÉCNICO : ' + cTecnico + CRLF + CRLF + ;
					'CLIENTE : ' + cCliente + CRLF + CRLF + ;
					'O TIW foi utilizado pelo técnico supra, instalando na base do cliente o seguinte conteúdo : ' + CRLF + CRLF

		AEval(aSel,{|x,y| mCorpo += If(x[1]==1,'   ' + x[2] + ' - ' + x[4] + CRLF + CRLF,"") })

	Case _nFuncao == 13
	
		nHandle	:= FOPEN("\Mail1.txt")
	
		cDe		:= "tiw@microsiga.com.br"
		cPara	:= Trim(aDadosUser[3])
		cAssun	:= "Inclusao de Acerador de Implantação"
		mCorpo	+= "Acelerador :"+M->LDP_CODIGO+"-"+M->LDP_DESCRI+CRLF+CRLF
		mCorpo	+= "Caro "+Trim(aDadosUser[2])+","+CRLF
			
	Case _nFuncao == 23 .And. M->LDP_ACAO == "1"

		nHandle	:= FOPEN("\Mail2.txt")
	               
		PswOrder(2)
		PswSeek(Trim(M->LDP_MATALO))
		cPara	:= PswRet()[1,14]
		PswSeek(Trim(Substr(cUsuario,7,15)))
		PswOrder(1)	
		cDe		:= "tiw@microsiga.com.br"
		cAssun	:= "Alocação de Acerador de Implantação"
		mCorpo	+= "Acelerador :"+M->LDP_CODIGO+"-"+M->LDP_DESCRI+CRLF+CRLF
		mCorpo	+= "Caro "+Posicione("SA9",1,xFilial("SA9")+M->LDP_MATALO,"A9_NOME")+","+CRLF
		mCorpo	+= CRLF+CRLF

	Case  _nFuncao == 23 .And. M->LDP_ACAO == "2"

		nHandle	:= FOPEN("\Mail3.txt")
	
		cDe		:= "tiw@microsiga.com.br"
		cPara	:= Trim(aDadosUser[3])
		cAssun	:= "Homologação de Acerador de Implantação"
		mCorpo	+= "Acelerador :"+M->LDP_CODIGO+"-"+M->LDP_DESCRI+CRLF+CRLF
		mCorpo	+= "Caro "+Trim(aDadosUser[2])+","+CRLF

	Case _nFuncao == 34

		nHandle	:= FOPEN("\Mail4.txt")
	               
		PswOrder(2)
		PswSeek(Trim(M->LDP_MATRES))
		cPara	:= PswRet()[1,14]
		PswSeek(Trim(Substr(cUsuario,7,15)))
		PswOrder(1)	
		cDe		:= "tiw@microsiga.com.br"
		cAssun	:= "Alocação de Acerador de Implantação"
		mCorpo	+= "Acelerador :"+M->LDP_CODIGO+"-"+M->LDP_DESCRI+CRLF+CRLF
		mCorpo	+= "Caro "+Posicione("SA9",1,xFilial("SA9")+M->LDP_MATRES,"A9_NOME")+","+CRLF
		mCorpo	+= CRLF+CRLF

OtherWise

	Return .T.

EndCase

If !lUD
	If U_Ferror()
		nFFim	:= FSEEK(nHandle, 0, 2)
		FSEEK(nHandle, 0, 0)
		FREAD(nHandle, @cBuffer, nFFim )
		mCorpo	+= CRLF+cBuffer+CRLF
	Else
		cPara	:= "tiw@microsiga.com.br"
		mCorpo	+= "Erro no arquivo de email."
	EndIf
	FClose(nHandle)
EndIf
	
CONNECT SMTP SERVER cSerMail ACCOUNT cConta PASSWORD cSenha Result lConectou

SEND MAIL 	FROM cDe ;
To cPara ;
SUBJECT	cAssun ;
Body mCorpo;
RESULT lEnviado

DISCONNECT SMTP SERVER

If !(lConectou .AND. lEnviado)
	MsgAlert("Erro - E-mail nao enviado ! Contate o Administrador !")
Endif

Return