#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA430SE2 ³ Autor ³ Andre (MRC)                   ³ Data ³29/08/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ O ponto de entrada FA430SE2 será utilizado para atualizar o campo .³±±
±±³          ³ E2_A_IDBCO no retorno do cnab e sera utilizado na geracao do arq.  ³±±
±±³          ³ de cancelamento. O Santander utiliza esse campo p/ identificar     ³±±
±±³          ³ internamente o titulo a ser cancelado                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de Entrada padrao do Siga.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data     ³Chamado³ Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³ 29/08/16 ³       ³ Checagem de informações do arquivo de ret. ³±±
±±³               ³          ³       ³ com dados exsitentes na tabela SE2         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³ 14/09/16 ³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET        ³±±
±±³               ³          ³       ³ Qdo ocorrencia - BV (parametro CE_CODOCOR) ³±±
±±³               ³          ³       ³ coloca titulo em carteira.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³ 18/04/17 ³362518 ³ Ajuste para retornar apenas 5 digitos do   ³±±
±±³               ³          ³       ³ codigo da agencia para verificação de      ³±±
±±³               ³          ³       ³ inconsistencia                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER Function FA430SE2()

LOCAL aAreaAtu	:= GetArea()
LOCAL cIdCnab	:= PARAMIXB[1][1]
LOCAL cOcorr	:= AllTrim( PARAMIXB[1][12] )																//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria

PUBLIC cAssunto	:= "Aviso - Notificação de Pagamento"														//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC cDestino	:= GetMV("CE_WFAUDIT")																		//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC cCopia	:= ""																						//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC cFile	:= ""																						//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC lDisplay	:= .F.																						//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC lAuditoria:= .F.

PUBLIC cMensagem:= ""																						//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC cCNPJ	:= Substr( PARAMIXB[1][16], 004, 014 )														//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC cCodBco	:= Substr( PARAMIXB[1][16], 096, 003 )														//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria

//Andre (MRC) - Chamado: 362518
//Ajustado Substring de 06 para 04
//Ajustado Substring de 099 para 100
PUBLIC cCodAg	:= Substr( PARAMIXB[1][16],	100, 004 )														//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria

PUBLIC cCodCta	:= Substr( PARAMIXB[1][16],	105, 015 )														//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC dDtVencto:= STOD( Substr( PARAMIXB[1][16], 166, 008 ) )												//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
PUBLIC nVlr		:= VAL( Substr( PARAMIXB[1][16], 205, 013 ) + "." + Substr( PARAMIXB[1][16], 218, 002 ) )	//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria


dbSelectArea("SE2")
dbSetOrder(11)
If dbSeek( xFilial("SE2") + cIdCnab )
	//André (MRC) - 13/09/2016 - Chamado: 346263 - Quando ocorrencia for "BV - Exclusao Efetuada" coloca o título em carteira
	//Ajuste realizado após reunião em 12/09/2016 quando Daniel solicitou que somente fosse colocado em carteira quando da confirmação
	//do arquivo de retorno do banco
	If cOcorr $ GetMV("CE_CODOCOR")
		//André (MRC) - 13/09/2016 - Chamado: 346263 - Primeiro excluo o Bordero e caso OK retorno o titulo para carteira
		If GetMV("CE_BXAUTFI")		//André (MRC) - 13/09/2016 - Chamado: 346263 - Parametro para controlar se o retorno do titulo para carteira sera automatico ou manual pelas rotina de Manutencao de Bordero ou Bordero de Pagamento
			dbSelectArea("SEA")
			dbSetOrder( 1 )
			If dbSeek( xFilial("SEA") + SE2->E2_NUMBOR + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA )
				RecLock("SEA", .F.)
				dbDelete()
				MsUnLock()

				//André (MRC) - 13/09/2016 - Chamado: 346263 - Retornando Título para Carteira
				dbSelectArea("SE2")
				RecLock("SE2", .F.)
				SE2->E2_NUMBOR	:= ""
				SE2->E2_A_DTBOR	:= STOD("")
				//SE2->E2_OCORREN := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
				SE2->E2_IDCNAB	:= ""
				//SE2->E2_A_STBCO := ""		//André (MRC) - 13/07/2016 - Chamado: 346263 - Solicitado que não fosse alterado a ocorrencia para controle interno do departamento
				SE2->E2_A_APRN1 := ""
				SE2->E2_A_DTAN1 := STOD("")
				SE2->E2_A_APRN2 := ""
				SE2->E2_A_DTAN2 := STOD("")
				SE2->E2_A_DTARQ	:= STOD("")
				SE2->E2_A_IDBCO := ""
				MsUnLock()
			Else
				MsgInfo("Não foi possível retornar o Título para Carteira", "FA430SE2 - Retorno Título Carteira")
			Endif
		Else
			RecLock("SE2", .F.)
			//SE2->E2_A_IDBCO := Substr( PARAMIXB[1][15], 07, 09 )
			SE2->E2_A_IDBCO := Substr( PARAMIXB[1][16], 142, 09 )
			SE2->E2_OCORREN := Substr( PARAMIXB[1][12], 01, 02 )
			SE2->E2_A_STBCO := Substr( PARAMIXB[1][12], 01, 02 )
			SE2->E2_A_TPCAN := "M"
		Endif
	Else
		RecLock("SE2", .F.)
		//SE2->E2_A_IDBCO := Substr( PARAMIXB[1][15], 07, 09 )
		SE2->E2_A_IDBCO := Substr( PARAMIXB[1][16], 142, 09 )
		//SE2->E2_OCORREN := Substr( PARAMIXB[1][12], 01, 02 )
		SE2->E2_A_STBCO := Substr( PARAMIXB[1][12], 01, 02 )
		SE2->E2_A_TPCAN := " "
	Endif

	//André (MRC) - 29/08/2016 - Chamado: 346263 - Não valida caso ocorrencia seja de cancelamento de pagamento - Ocorrencia "BV - Exclusao Efetuada"
	If !cOcorr $ GetMV("CE_CODOCOR")
		//André (MRC) - 29/08/2016 - Chamado: 346263 - Utilizado para realizar confronto de informações entre Arq. CNAB e SE2. Especifico Auditoria
		//VALIDA CNPJ DO FORNECEDOR
		If cCNPJ != GetAdvFVal("SA2", "A2_CGC", xFilial("SA2") + cCNPJ, 3, "" )
			lAuditoria := .T.
		EndIf

		//VALIDA DO BANCO
		If cCodBco != GetAdvFVal("SA2", "A2_BANCO", xFilial("SA2") + cCNPJ, 3, "" )
			lAuditoria := .T.
		EndIf

		//Andre (MRC) - Chamado: 362518
		//Ajustado Substring de 06 para 04
		//VALIDA AGENCIA
		If StrZero( VAL( cCodAg ), 4 ) !=  StrZero( VAL( Substr( AllTrim( GetAdvFVal("SA2", "A2_AGENCIA", xFilial("SA2") + cCNPJ, 3, "" ) ), 01, 04 ) ), 4 )		//StrZero( VAL( AllTrim( SE2->E2_A_AGFOR ) ), 6 )
			lAuditoria := .T.
		EndIf

		//VALIDA CONTA
		If StrZero( VAL( cCodCta ), 15 ) !=  StrZero( VAL( AllTrim( GetAdvFVal("SA2", "A2_NUMCON", xFilial("SA2") + cCNPJ, 3, "" ) ) ), 15 )	//StrZero( VAL( AllTrim( SE2->E2_A_CTFOR ) ), 15 )
			lAuditoria := .T.
		EndIf

		//VALIDA DATA DE PAGTO
		If dDtVencto != SE2->E2_VENCREA
			lAuditoria := .T.
		EndIf

		//VALIDA VALOR
		If nVlr != SE2->E2_VALOR
			lAuditoria := .T.
		EndIf

		//Se houve divergencia envia email notificando
		If lAuditoria
			//---montando workflow para envio de email
			fMontaHtml()

			//---envio de email
			fSendEMail( cDestino, cCopia, cAssunto, cMensagem, cFile, lDisplay )
		Endif
	Endif

Endif

//Restaurando area de trabalho
//RestArea( aAreaAtu )

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fMontaHtml³ Autor ³ Andre MRC            ³ Data ³ 29.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao criar estrutura do html                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³André MRC   ³29/08/16³ Chamado XXXXXX, Projeto A020/15                 ³±±
±±³            ³        ³ Criação da estrutura do html                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fMontaHtml()

cMensagem := '<html>'
cMensagem += '<head>'
cMensagem += '<meta http-equiv="Content-Type"'
cMensagem += 'content="text/html; charset=iso-8859-1">'
cMensagem += '<meta name="GENERATOR" content="Microsoft FrontPage Express 2.0">'
cMensagem += '<title>Aviso - Notificação de Pagamento</title>'
cMensagem += '</head>'
cMensagem += '<body bgcolor="#FFFFFF">'
cMensagem += '<img src="http://www.crownembalagens.com.br/imagens/logo.png">'
cMensagem += '<form action="mailto:%WFMailTo%" method="POST" name="FrontPage_Form1">'
cMensagem += '    <h2 align="center"><font color="#006600" face="Verdana"><b>Aviso - Notificação de Pagamento</b></font></h2>'
cMensagem += '    <p><font color="#006600" face="Verdana"><b>Dados Enviados</b></font></p>'
cMensagem += '    <table border="1" width="950">'
cMensagem += '        <tr>'
cMensagem += '			<td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Emp/Filial</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Prefixo</b></font></td>'
cMensagem += '            <td width="200" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Título</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Parcela</b></font></td>'
cMensagem += '            <td width="600" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Fornecedor</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Banco</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Agência</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Conta</b></font></td>'
cMensagem += '            <td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Dt. Vencto</b></font></td>'
cMensagem += '            <td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Valor R$</b></font></td>'
cMensagem += '        </tr>'
cMensagem += '        <tr>'
cMensagem += '            <td width="150"><font size="2" face="Arial">'+SE2->E2_FILIAL+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+SE2->E2_PREFIXO+'</font></td>'
cMensagem += '            <td width="200"><font size="2" face="Arial">'+SE2->E2_NUM+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+SE2->E2_PARCELA+'</font></td>'
cMensagem += '            <td width="600"><font size="2" face="Arial">'+SE2->E2_FORNECE+' - '+SE2->E2_NOMFOR+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+GetAdvFVal("SA2", "A2_BANCO", xFilial("SA2") + cCNPJ, 3, "" )+'</font></td>'

//Andre (MRC) - Chamado: 362518
//Ajustado Substring de 06 para 04
cMensagem += '            <td width="100"><font size="2" face="Arial">'+StrZero( VAL( Substr( AllTrim( GetAdvFVal("SA2", "A2_AGENCIA", xFilial("SA2") + cCNPJ, 3, "" ) ), 01, 04 ) ), 4 )+'</font></td>'

cMensagem += '            <td width="100"><font size="2" face="Arial">'+StrZero( VAL( AllTrim( GetAdvFVal("SA2", "A2_NUMCON", xFilial("SA2") + cCNPJ, 3, "" ) ) ), 15 )+'</font></td>'
cMensagem += '			  <td width="150"><font size="2" face="Arial">'+DTOC( SE2->E2_VENCREA )+'</font></td>'
cMensagem += '			  <td width="150"><font size="2" face="Arial">'+STR( SE2->E2_VALOR )+'</font></td>'
cMensagem += '        </tr>'
cMensagem += '    </table>'
cMensagem += '</p></p></p></p><font color="#006600" face="Verdana"><b>Dados Recebidos</b></font></p>'
cMensagem += '    <table border="1" width="950">'
cMensagem += '        <tr>'
cMensagem += '			<td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Emp/Filial</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Prefixo</b></font></td>'
cMensagem += '            <td width="200" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Título</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Parcela</b></font></td>'
cMensagem += '            <td width="600" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Fornecedor</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Banco</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Agência</b></font></td>'
cMensagem += '            <td width="100" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Conta</b></font></td>'
cMensagem += '            <td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Dt. Vencto</b></font></td>'
cMensagem += '            <td width="150" bgcolor="#CCCCCC"><font size="2" face="Verdana"><b>Valor R$</b></font></td>'
cMensagem += '        </tr>'
cMensagem += '        <tr>'
cMensagem += '            <td width="150"><font size="2" face="Arial">'+SE2->E2_FILIAL+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+SE2->E2_PREFIXO+'</font></td>'
cMensagem += '            <td width="200"><font size="2" face="Arial">'+SE2->E2_NUM+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+SE2->E2_PARCELA+'</font></td>'
cMensagem += '            <td width="600"><font size="2" face="Arial">'+GetAdvFVal("SA2", "A2_COD", xFilial("SA2") + cCNPJ, 3, "" )+' - '+GetAdvFVal("SA2", "A2_NREDUZ", xFilial("SA2") + cCNPJ, 3, "" )+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+cCodBco+'</font></td>'

//Andre (MRC) - Chamado: 362518
//Ajustado Substring de 06 para 04
cMensagem += '            <td width="100"><font size="2" face="Arial">'+StrZero( VAL( cCodAg ), 4 )+'</font></td>'
cMensagem += '            <td width="100"><font size="2" face="Arial">'+StrZero( VAL( cCodCta ), 15 )+'</font></td>'
cMensagem += '			<td width="150"><font size="2" face="Arial">'+DTOC( dDtVencto )+'</font></td>'
cMensagem += '			<td width="150"><font size="2" face="Arial">'+STR( nVlr )+'</font></td>'
cMensagem += '        </tr>'
cMensagem += '    </table>'
cMensagem += '</form>'
cMensagem += '<br><b><i> O Título acima possui divergência entre o arquivo de remessa enviado ao banco pela Crown, e o arquivo de retorno enviado pelo Banco. </b></I></p></p>'
cMensagem += '<br><b><i> Esse é um e-mail gerado automaticamente pelo sistema, favor não responder. </b></I>'
cMensagem += '</body>'
cMensagem += '</html>'

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fSendEMail³ Autor ³ Andre MRC            ³ Data ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para envio de mensagem por email                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³André MRC   ³08/08/16³ Chamado 353522, Projeto A020/15                 ³±±
±±³            ³        ³ Criado validação para envio de email e bloqueio ³±±
±±³            ³        ³ de produto enquando departamento  não preencher ³±±
±±³            ³        ³ todos os campos necessário de validação         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fSendEMail(cRecebe, cCopia, cAssunto, cMensagem, cFile, lDisplay)
     /*/
     ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
     ±±³Observacao³ cRecebe     e-mail do destinatario (usar , para mais de 1) ³±±
     ±±³          ³ cCopia      e-mail com copia para                          ³±±
     ±±³          ³ cAssunto    Assunto do e-mail                              ³±±
     ±±³          ³ cMensagem   Mensagem do e-mail                             ³±±
     ±±³          ³ cFile       Arquivo anexado (opcional)                     ³±±
     ±±³          ³ lDisplay    .T. Exibe mensagens, .F. nao Exibe             ³±±
     ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
     /*/

     Local cServer   := Trim(GetMV('MV_RELSERV'))
     Local cAccount  := Trim(GetMV('MV_RELACNT'))
     Local cEnvia    := Trim(GetMV('MV_RELFROM'))
     Local cPassword := Trim(GetMV('MV_RELPSW'))
     Local lAuth     := GetMV('MV_RELAUTH')
     Local nI        := 1
     Local cTos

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
           SUBJECT cAssunto ;
           BODY cMensagem ;
           ATTACHMENT cFile ;
           RESULT lEnviado
        Else
           SEND MAIL FROM cEnvia;
           TO cRecebe;
           CC cCopia ;
           SUBJECT cAssunto ;
           BODY cMensagem ;
           RESULT lEnviado
        Endif

        If lEnviado
           If lDisplay
              Alert("Enviado e-mail para "+cRecebe)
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
              Alert("Desconectado do servidor - " + cServer)
           Endif
        Endif
     Endif
Return