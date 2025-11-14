#Include "Protheus.ch"
#Include "Topconn.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ALUCOM69 ³ Autor ³ Alex Borges          ³ Data ³09/06/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina que envia email para o departamento de suprimentos  ³±±
±±³          ³ de fornecedores com risco com data de análise vencida.     ³±±
±±³          ³ Projeto A001/16 - Chamado 348446                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ALUCOM69()

Private lAuto   := IIF(Select("SM0") > 0, .F., .T.)

IF lAuto
	CONOUT("INICIO EXECUCAO ALUCOM69 - "+ Dtoc(MsDate())+" "+Time()) 

	RpcSetType(03)
	RpcSetEnv("01","01") 

	Processa( { || 	fProcessa() } , "Aviso de Fornecedor com analise a vencer...") 

   	RpcClearEnv() // Fecha Ambiente

Else
	Processa( { || 	fProcessa() } , "Aviso de Fornecedor com analise a vencer...")
EndIf
	
If lAuto
	CONOUT("FIM EXECUCAO ALUCOM69 - "+ Dtoc(MsDate())+" "+Time())   
EndIf


Return


Static Function fProcessa

Local cNumMeses      := GETMV("CE_MESANV") 
Local cMails         := GETMV("CE_MAILRIS")
Local lPossui        := .F.

_cQuery := "SELECT A2_COD, A2_LOJA, A2_CGC,A2_NOME,A2_RAMO,A2_DDI ||'('||A2_DDD||') '||A2_TEL TELEFONE,A2_EMAIL,A2_A_DTAN "+CRLF
_cQuery += "  FROM "+ RetSqlName("SA2")
_cQuery += " WHERE A2_FILIAL = ' ' "+CRLF 
_cQuery += "   AND A2_A_RISCO = 'S' "+CRLF 
_cQuery += "   AND A2_A_DTAN <= TO_CHAR(add_months(sysdate,-"+cNumMeses+"),'YYYYMMDD') "+CRLF 
_cQuery += "   AND A2_MSBLQL <> '1'  "+CRLF
_cQuery += "   AND D_E_L_E_T_ <> '*' "+CRLF 
_cQuery += "ORDER BY A2_COD "+CRLF           

cAliasX  := GetNextAlias()

IF SELECT(cAliasX) > 0 
	(cAliasX)->( dbclosearea() )
Endif 

TcQuery _cQuery New Alias (cAliasX)

_oProcess:=TWFProcess():New( "FORVENC", "Fornecedores com analise a vencer" )
_oProcess:NewVersion(.T.)
_oProcess:NewTask( "100100", "\WORKFLOW\WfVisFORrisco.htm" )
_oProcess:ClientName( Subs(cUsuario,7,15))
_oHtml:=_oProcess:oHtml
	
Do While !(cAliasX)->(Eof())

	lPossui := .T.

	dbSelectArea("SA2")
	IF dbSeek(xFilial("SA2")+(cAliasX)->A2_COD+(cAliasX)->A2_LOJA)
			
		AAdd(_oHtml:valbyname("ped.cod"    		)   , (cAliasX)->A2_COD + "-" + (cAliasX)->A2_LOJA )
		AAdd(_oHtml:valbyname("ped.cnpj"   		)   , Alltrim((cAliasX)->A2_CGC)   )
		AAdd(_oHtml:valbyname("ped.nome"   		)   , Alltrim((cAliasX)->A2_NOME)  )
		AAdd(_oHtml:valbyname("ped.ramo"  		)   , Alltrim((cAliasX)->A2_RAMO)  )
		AAdd(_oHtml:valbyname("ped.tel"  		)   , Alltrim((cAliasX)->TELEFONE) )
		AAdd(_oHtml:valbyname("ped.email"  		)   , Alltrim((cAliasX)->A2_EMAIL) )
		AAdd(_oHtml:valbyname("ped.dtAnalise" 	)   , Alltrim(dToC(sToD((cAliasX)->A2_A_DTAN))) )

	EndIf    
			
	(cAliasX)->(dbSkip())
		
EndDo
	
If lPossui

	cAssunto := "Fornecedores com a analise a Vencer "
	
	_oProcess:cTo      := cMails
	_oProcess:cBCC     := "" 
	_oProcess:cSubject := _cAssunto

	_oProcess:Start()
	_oProcess:Finish()
	
	WFSendMail()
		
endif








Return