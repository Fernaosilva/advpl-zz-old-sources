#include 'protheus.ch'
#include 'topconn.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBPLS04  ºAutor  ³Roger Cangianeli    º Data ³  05/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca dinamica da conta, conforme configuracao flexivel    º±±
±±º          ³ no arquivo especifico BAV para contabilizar comissoes.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Unimed e cooperativas                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este programa fara uma busca de conta conforme a string busca³
//³(cBusca) que será montada. Esta string ira variar conforme a ³
//³combinacao de informacoes que serao avaliadas.               ³
//³Os arquivos estao sempre posicionados no momento do          ³
//³lancamento, portanto somente sera posicionado o arquivo de   ³
//³combinacoes de contas.                                       ³
//³Roger Cangianeli.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Function PLSCTP04(lLog,nTipo,cChaCT5,cCtaFix,cDebCre)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis neste ambiente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCodPla   := Space(4)
Local cRet, cBusca, aArea, nHand, cFile, cBi3ModPag,cBi3ApoSrg,cBi3TipCon,cBi3Tipo,cBi3CodSeg
Local cLog, cLog1, cPlano, cBi3TpBen, cBG9Tipo, cCT5Vlr, cCT5Dsc

Local aRegCT5   := CT5->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta variável nTipo identifica se o campo tratado para retorno da conta ³
//³será:                                                                   ³
//³1 --> BAV_CONTA - conta débito contra-partida da transitória do controle³
//³de comissões na geração das faturas.                                    ³
//³2 --> BAV_CTAENC - conta débito contra-partida dos encargos na baixa    ³
//³dos títulos.                                                            ³
//³3 --> BAV_CONTA -conta crédito contra-partida da transitória do controle³
//³de comissões na exclsão das faturas. Para este caso, em relação a opção ³
//³do código 1, somente modifica o log.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default lLog	:= .F.
Default nTipo 	:= 1
Default cChaCT5	:= ''
Default cCtaFix	:= ''
Default cDebCre	:= 'D'

IF FUNNAME() == 'CTBA080'
	RETURN('1')
EndIf


// Salva ambiente original
aArea	:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³POSICIONAR PRODUTO -  BI3           		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Identifica se o plano esta no usuario ou na familia
If Empty(BA1->BA1_CODPLA)
	cPlano	:= BA3->BA3_CODPLA+BA3->BA3_VERSAO
	cCodPla := BA3->BA3_CODPLA
Else
	cPlano	:= BA1->BA1_CODPLA+BA1->BA1_VERSAO
	cCodPla := BA1->BA1_CODPLA
EndIf

If Select('TRBBI3') > 0
	TRBBI3->(dbCloseArea())
EndIf
cSqlBI3	:= "SELECT BI3_TPBEN, BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG FROM "+RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
cSqlBI3	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
csqlBI3	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
cSqlBI3	+= "' AND D_E_L_E_T_ = ' ' "
cSqlBI3	:= ChangeQuery(cSqlBI3)
TcQuery cSqlBI3 New Alias 'TRBBI3'

cBi3ModPag		:= TRBBI3->BI3_MODPAG
cBi3ApoSrg		:= TRBBI3->BI3_APOSRG
cBi3TipCon		:= TRBBI3->BI3_TIPCON
cBi3Tipo		:= TRBBI3->BI3_TIPO
cBi3CodSeg		:= TRBBI3->BI3_CODSEG
cBi3TpBen		:= TRBBI3->BI3_TPBEN
TRBBI3->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO BENEFICIARIO                                                    ³
//³Verifica conteudo do campo BI3_TPBEN ( Char(1) ), especifico que indica³
//³o tipo de beneficiario do contrato. As opcoes sao:                      ³
//³1 - BE - Beneficiario Exposto                                           ³
//³2 - ENB - Exposto Nao Beneficiario                                      ³
//³3 - BNE - Beneficiario Nao Exposto                                      ³
//³4 - PS - Prestacao de Servicos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	:= cBi3TpBen			//BI3->BI3_TPBEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MODALIDADE DE COBRANCA                                      ³
//³Verifica se a modalidade eh Pre-Pagamento, senao classifica ³
//³direto em demais modalidades.                               ³
//³1 - Pre-Pagamento                                           ³
//³2 - Demais Modalidades                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= IIf( AllTrim(cBi3ModPag) $'1', '1', '2' )
                                                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PLANO REGULAMENTADO                                   ³
//³Analisa se o plano do usuario e regulamentado. Opcoes:³
//³0 - Nao                                               ³
//³1 - Sim                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= IIf( cBi3ApoSrg == '1', '1', '0' )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE PLANO / CONTRATO                                     ³
//³Analisa o tipo de plano / contrato do usuario. As opcoes sao:³
//³1 - Individual / Familiar                                    ³
//³2 - Coletivo Empresarial                                     ³
//³3 - Coletivo por Adesáo                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBi3Tipo == "1"	//BI3_TIPO => 1=Pessoa Fisica;2=Pessoa Juridica;3=Ambas
	cBusca	+= "1"	// 1 - Individual / Familiar
Else
	If Select('TRBBII') > 0
		TRBBII->(dbCloseArea())
	EndIf
	cSqlTmp := "SELECT BII_TIPPLA FROM "
	cSqlTmp += RetSqlName('BII')+" WHERE BII_FILIAL = '"
	cSqlTmp	+= xFilial('BII')+"' AND BII_CODIGO = '"+cBi3TipCon
	cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
    cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBII'

	cBusca	+= TRBBII->BII_TIPPLA		// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao

	TRBBII->(dbCloseArea())
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PATROCINIO                                              ³
//³Analisa se o plano tem patrocinio ou nao. As opcoes sao:³
//³0 - Sem patrocinio                                      ³
//³1 - Com patrocinio                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBi3Tipo == "3" //Ambos
	If cBG9Tipo == "1" //Pessoa Fisica
		cBusca	+= "0"
	Else
		cBusca	+= IIf( BQC->BQC_PATROC == '1', '1', '0' )
	Endif
Else
	If cBi3Tipo == '1'			// Plano Individual/Familiar, nunca tera patrocinio
		cBusca	+= '0'
	Else
		// Plano coletivo, forca que o campo esteja preenchido ou retorna sem patrocinio
		cBusca	+= IIf( BQC->BQC_PATROC == '1', '1', '0' )
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SEGMENTACAO                                                ³
//³Segue a segmentacao conforme o cadastro no proprio produto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= cBi3CodSeg

If nTipo = 0
	cRet := cCtaFix
Else
	dbSelectArea('BAV')
	BAV->(DBSetOrder(1))
	If BAV->(DBSeek(xFilial('BAV')+cBusca+cCodPla, .F.))
		If nTipo == 2
			cRet := If(Empty(BAV->BAV_CTAENC), 'C->'+cBusca, BAV->BAV_CTAENC)
		Else
			cRet := If(Empty(BAV->BAV_CONTA), 'C->'+cBusca, BAV->BAV_CONTA)
		EndIf
	ElseIf BAV->(DBSeek(xFilial('BAV')+cBusca+Space(4), .F.))
		If nTipo == 2
			cRet	:= IIf(Empty(BAV->BAV_CTAENC), 'C->'+cBusca, BAV->BAV_CTAENC )
		Else
			cRet	:= IIf(Empty(BAV->BAV_CONTA),  'C->'+cBusca, BAV->BAV_CONTA  )
		EndIf
	Else
		If ' ' $ cBusca
			cRet	:= 'L->'+cBusca
		Else
			cRet	:= 'N->'+cBusca
		EndIf
	EndIf
Endif

CT5->(DbSetOrder(1))
CT5->(MsSeek(xFilial("CT5")+cChaCT5))

cCT5Vlr := CT5->CT5_VLR01
cCT5Dsc := CT5->CT5_HIST

// Aciona gravacao de Log
cLog	:= 'Chave:'+cBusca+'|Conta:'+cRet
cLog	+= '|Comp:'+BXQ->BXQ_MES+'/'+BXQ->BXQ_ANO+'|Titulo:'+BXQ->(BXQ_PREFIX+BXQ_NUM+BXQ_PARC+BXQ_TIPO)
cLog	+= '|Cod.Vend:'+BXQ->BXQ_CODVEN+'|Cod.Eqp:'+BXQ->BXQ_CODEQU+'|Parcela:'+BXQ->BXQ_NUMPAR
cLog	+= '|Dt.Ger.:'+DTOC(BXQ->BXQ_DATA)
cLog	+= '|Valor:'+Stuff( StrZero(&cCT5Vlr,14,2), AT('.',StrZero(&cCT5Vlr,14,2)), 1, ',' )


cLog1	:= '|Matric:'+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
cLog1	+= '|MatAnt:'+BA1->BA1_MATANT
cLog1	+= '|Cod.Plano:'+BI3->BI3_CODIGO+'/'+BI3->BI3_VERSAO
If cBG9Tipo == "1" //Pessoa Fisica
	cLog1	+= '|Grp.Fis:'+BA1->BA1_CODEMP
Else
	cLog1	+= '|Grp.Emp:'+BA1->BA1_CODEMP+'|Contr:'+BQC->BQC_NUMCON+'/'+BQC->BQC_VERCON
	cLog1	+= '|Subcont:'+BQC->BQC_SUBCON+'/'+BQC->BQC_VERSUB
EndIf
If !Empty(cCT5Dsc)
	cLog1 += '|Desc:'+&cCT5Dsc
Endif
cLog1 += '|Tipo:'

Do Case
	Case substr(cChaCT5,1,3)=="9BT"		//"P80"
		cLog1 += 'Geração'
	Case substr(cChaCT5,1,3)=="9BU"		//"P81"
		cLog1 += 'Pagamento'
	Case substr(cChaCT5,1,3)=="9BX"		//"P82"
		cLog1 += 'Cancelamento'
EndCase

cLog1 += '|Deb/Cre:'+IIF(cDebCre=="D","Débito","Crédito")

If Subs(cRet,1,1) $ 'CLN'
	
	If Subs(cRet,1,1) $ 'C'
		cLog1	+= '|Falta Conta para Combinacao'
	ElseIf Subs(cRet,1,1) $ 'N'
		cLog1	+= '|Falta Combinacao'
	Else
		cLog1	+= '|Combinacao Invalida'
	EndIf
	// Grava log de registro com problema
	PlgrvLog( cLog+cLog1, IIf(nTipo==2,"COM|ENC", IIf(nTipo==3,"COM|EXC", "COM|GER" ) ) )
	
ElseIf lLog
	// Grava registro ok
	PlGrvLgB( cLog+cLog1, IIf(nTipo==2,"COM|ENC", IIf(nTipo==3,"COM|EXC", "COM|GER" ) ) )
	
EndIf

RestArea(aRegCT5)
RestArea(aArea)
Return(cRet)
