#Include "Rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"
#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Rcomw08  ºAutor  ³ Sergio Oliveira    º Data ³  Jan/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Notifica os compradores com relacao as suas cotacoes.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³16/08/11³ Correção do posicionamento p/ filial correta ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³22/01/13³ Exclui fornecedor estrangeiro do WF CH 255489³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³29/01/16³ CH 303631 - PROJETO A002/14 - UC DE CADASTRO ³±±
±±³               ³        ³ Utiliza SA2 compartilhado                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

User Function TSTCot()

U_Rcomw08( {"02","01"} )

Return

User Function Rcomw08( aParams, pcChave )

If ValType(aParams) == 'A'
	_lViaMenu := .f.
	WfPrepEnv(aParams[1], aParams[2])
	cFilAnt := aParams[2]
	CHKFILE("SC8")
	CHKFILE("SE4")
	CHKFILE("SA2")
	CHKFILE("SB1")
	CHKFILE("SB5")
	OkProc(aParams, pcChave)
Else
	_lViaMenu := .t.
	aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(aParams, pcChave) }, 'Processando Cotacoes...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Sergio Oliveira    º Data ³  Jan/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rcomw08.prw                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc(aParams, pcChave)

Local _lProcesso := .f.
Local _aProc     := {}

If Select("TRC8") > 0
	DbSelectArea("TRC8")
	DbcloseArea("TRC8")
EndIf

//Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)

_cQ8 := " SELECT '  ' AS TROK, SC8.R_E_C_N_O_ NREC, C8_NUM, C8_FORNECE, "+Chr(13)+Chr(10)
_cQ8 += " C8_LOJA, "+Chr(13)+Chr(10)
_cQ8 += " C8_USER,A2_NOME, C8_X_DTENV, A2_CONTATO, A2_TEL "+Chr(13)+Chr(10)
_cQ8 += " FROM "+RetSqlName("SC8")+" SC8,  "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
_cQ8 += " WHERE SC8.C8_NUMPED = '      ' "+Chr(13)+Chr(10)
_cQ8 += " AND   SC8.C8_X_ENVFR = 'E' " +Chr(13)+Chr(10) // Enviado ao Fornecedor
_cQ8 += " AND   SC8.C8_PRECO = 0 " +Chr(13)+Chr(10) // Sem Resposta
_cQ8 += " AND   SC8.C8_X_DTENV <= '"+Dtos( Date()-GetMV("MV_X_DCOT") )+"' " +Chr(13)+Chr(10) // Sem Resposta
_cQ8 += " AND   SC8.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
_cQ8 += " AND   A2_EST <> 'EX' "+Chr(13)+Chr(10)
//_cQ8 += " AND   A2_FILIAL = C8_FILIAL " // Correção do posicionamento para filial correta Fernando Avelar 16/08/2011
_cQ8 += " AND   A2_COD    = C8_FORNECE "
_cQ8 += " AND   A2_LOJA   = C8_LOJA "
_cQ8 += " AND   C8_FILIAL = '"+xFilial('SC8')+"' " // Correção do posicionamento para filial correta Fernando Avelar 16/08/2011
_cQ8 += " AND   A2_FILIAL = '"+xFilial('SA2')+"' "
_cQ8 += " AND   SA2.D_E_L_E_T_ = ' ' "
_cQ8 += " ORDER BY C8_FILIAL, C8_NUM, C8_FORNECE, C8_LOJA "
MemoWrite('\system\querycot.sql',_cQ8)
TCQUERY _cQ8 NEW ALIAS "TRC8"

DbSelectArea("TRC8")
DbGoTop()

While !TRC8->(Eof())
	
	_cNumero  := TRC8->C8_NUM
	_cFornece := TRC8->C8_FORNECE
	_cLoja 	  := TRC8->C8_LOJA
	_cNome    := TRC8->A2_NOME
	_cTel     := TRC8->A2_TEL
	_cContato := TRC8->A2_CONTATO
	_cUSer    := TRC8->C8_USER
	_lProcesso:= .t.
	
	DbSelectArea("TRC8")
	
	While !Eof() .And. TRC8->C8_NUM == _cNumero .And.;
		TRC8->(C8_FORNECE+C8_LOJA) == _cFornece+_cLoja
		
		aadd(_aProc,{ TRC8->NREC, 1 })     // Para colocar flag no registro (ja enviou)
		
		DbSelectArea('TRC8')
		DbSkip()
		
	EndDo
	
	oProcess:= TWFProcess():New( "000002", "Cotacao de Precos" )
	oProcess:NewVersion(.T.)
	oProcess:NewTask( "Cotacao de Precos", "\WORKFLOW\HTML\NOTCOT.HTM" )
	oHtml   := oProcess:oHTML
	
	aAdd( (oHtml:ValByName( "t1.cotacao"  )), _cNumero )
	aAdd( (oHtml:ValByName( "t1.dtenv"    )), TRC8->C8_X_DTENV )
	aAdd( (oHtml:ValByName( "t1.forn"     )), _cFornece )
	aAdd( (oHtml:ValByName( "t1.loja"     )), _cLoja )
	aAdd( (oHtml:ValByName( "t1.fornece"  )), _cNome )
	aAdd( (oHtml:ValByName( "t1.tel"      )), _cTel )
	aAdd( (oHtml:ValByName( "t1.contato"  )), _cContato )
	
	oProcess:cTo      := UsrRetMail(_cUSer)

	*---------------------------------------------------------------*
	*Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
	*---------------------------------------------------------------*
	oProcess:cBCC := GetMv("CE_WFCBCC")		   
	*---------------------------------------------------------------*
	
	oProcess:cSubject := 'Cotacoes nao Respondidas'
	
	oProcess:Start()
	
EndDo

If Select("TRC8") > 0
	DbSelectArea("TRC8")
	DbcloseArea("TRC8")
EndIf

For _a := 1 to len(_aProc)
	DbSelectArea("SC8")
	DbSetOrder(1) // soh para garantir
	Dbgoto(_aProc[_a][1])
	
	Reclock("SC8",.F.)
	SC8->C8_X_ENVFR := "C"  // Comprador notificado
	Msunlock()
	
Next

If !_lProcesso
	ConOut('Nao Houve Processamento')
EndIf

Return