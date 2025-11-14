#INCLUDE "TOTVSWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TbiCode.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Ap5mail.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUWS010   ³AUTOR: ³Andre (MRC)            ³DATA: ³ 15/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina WebService que coleta quais DTs sofreram atualizacao³±±
±±³          ³  seja Transportadora, Placa Caminhao e ETC                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³07/02/18³ Ajuste para O2P                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER Function ALUWS010()

CONOUT("INICIO EXECUCAO ALUWS010 " + DTOC( MsDate( ) ) + " " + Time( ) )

RPCSetType(3)    //não consumir licenças
If SELECT("SX2") == 0
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01"
//	fProcessa( )
    U_FWSSliic()
	RESET ENVIRONMENT
Else
	Processa( { || U_FWSSliic() } )
EndIf

CONOUT("FIM EXECUCAO ALUWS010 " + DTOC( MsDate( ) ) + " " + Time( ) )

Return


USER Function fWSSliic()

Public oWSDTOER	:= Nil		//---variavel para iniciar Client WSDL
Public oXMLOERR	:= Nil		//---objeto do metodo "obtemOrdensEmbarqueResumidas"
Public bProcOER	:= ""
Public nNumDT	:= 0
Public nIdDT	:= 0
Public dDtAtu	:= CTOD("  /  /  ")
Public nResult	:= ""
Public cTransp	:= ""
Public cPLCARR	:= ""
Public cPLCAVA	:= ""
Public cUsrNa	:= GetMV("CE_USRSLII")
Public cPasWd	:= GetMV("CE_PSWSLII")
Public dDtConcl := Nil

//---Instanciando classe client
//---Alimenta as propriedades de envio (parametros)
bProcOER := { || oWSDTOER := WSExportacaoEmissorWSMService():New(), ;
				 oWSDTOER:cusername := cUsrNa, ;
				 oWSDTOER:cpassword := cPasWd, ;
				 oWSDTOER:obtemOrdensEmbarqueResumidas();
			}

//---Executando bloco de codigo
nResult := EVAL( bProcOER )

//---Obtendo o retorno método do WebService Sliic para obter os dados
oXMLOERR := oWSDTOER:oWSobtemOrdensEmbarqueResumidasReturn

//---Mapeando todos os retornos originados
For nCont := 1 TO LEN( oXMLOERR:OWSOrdemEmbarqueResumida )
	//---Obtendo o Numero da DT
	dDtAtu	:= Substr( oXMLOERR:OWSOrdemEmbarqueResumida[ nCont ]:cDataAtualizacao, 9, 2 ) + "/" + Substr( oXMLOERR:OWSOrdemEmbarqueResumida[ nCont ]:cDataAtualizacao, 6, 2 ) + "/" + Substr( oXMLOERR:OWSOrdemEmbarqueResumida[ nCont ]:cDataAtualizacao, 1, 4 )
	nNumDT	:= oXMLOERR:OWSOrdemEmbarqueResumida[ nCont ]:NNUMEROOE
	nIdDT	:= oXMLOERR:OWSOrdemEmbarqueResumida[ nCont ]:NIDOE

	//---Chamando Metodo obtemOrdemEmbarque
	//---Observacao: Metodo responsavel por devolver todas informações importantes referente a Ordem de Embarque
	If fDetalhaDT( nNumDT )				//If !Empty( fDetalhaDT( nNumDT ) )

		dbSelectArea("ZZC")
		dbSetOrder( 1 )
		If dbSeek( xFilial("ZZC") + Alltrim( Str( nNumDT ) ) )

			// Luiz Cesar - 07/02/18 - chamado 366903 - ajuste para O2P
			RecLock("ZZC", .F.)
/* 				dbSelectArea("SA4")
				dbSetOrder( 3 )
				if dbSeek( xFilial("SA4") + AllTrim( cTRANSP ) )
					ZZC->ZZC_A_TRAN := SA4->A4_COD
				endif                             */
				if !empty(cPLCAVA)
					ZZC->ZZC_A_PLCV := cPLCAVA
				endif
				if !empty(dDtConcl)
					ZZC->ZZC_A_DTCE := dDtConcl
				endif
			MSUnLock()
  
			//---Invocando metodo para retornar DT atualizadas no Protheus. Notifica Sliic que DT esta OK
			fConfirDT( nNumDT, nIdDT )

		Endif

	Endif
Next

Return (.T.)	//---Retorna que a operação foi feita com sucesso para a camada do Protheus.


//---------------------------------------------------------------------------------------------------------------------------------
//--Funcao responsável por retornar detalhes da Ordem de Embarque. Nessa caso estamos retornando somente o Codigo da Transportadora
//---------------------------------------------------------------------------------------------------------------------------------
STATIC Function fDetalhaDT( nDT )

Local oWSOOE	:= Nil		//---variavel para iniciar Client WSDL
Local oXMLOOE	:= Nil		//---objeto do metodo "obtemOrdemEmbarque"

Local nResult	:= ""
Local lRet		:= .F.		//---criando para futuras implementações
Local bProcOOE	:= Nil

//---Instanciando classe client
//---Alimenta as propriedades de envio (parametros)
bProcOOE := { || oWSOOE := WSExportacaoEmissorWSMService():New(), ;
				 oWSOOE:cusername := cUsrNa, ;
				 oWSOOE:cpassword := cPasWd, ;
				 oWSOOE:nnumeroOE := nDT, ;
				 oWSOOE:obtemOrdemEmbarque();
			}

//---Executando bloco de codigo
nResult := EVAL( bProcOOE )

//---Obtendo o retorno método do WebService Sliic para obter os dados
oXMLOOE := oWSOOE:oWSobtemOrdemEmbarqueReturn

If !Empty( oXMLOOE:CPLACACAVALO )
	cPLCAVA := oXMLOOE:CPLACACAVALO
	lRet	:= .T.
Else
	cPLCAVA := ""
Endif

If !Empty( oXMLOOE:oWSTransportadora )
	cTRANSP := oXMLOOE:oWSTransportadora:CCNPJ
	lRet	:= .T.
Else
	cTRANSP := ""
Endif


If Empty( oXMLOOE:CDATACONCLUSAO )
	dDtConcl := CTOD("  /  /  ")
Else
	dDtConcl:= CTOD( Substr( oXMLOOE:CDATACONCLUSAO, 9, 2 ) + "/" + Substr( oXMLOOE:CDATACONCLUSAO, 6, 2 ) + "/" + Substr( oXMLOOE:CDATACONCLUSAO, 1, 4 ) )
	lRet	:= .T.
Endif

Return lRet


//----------------------------------------------------------------------------------------------------------
//--Funcao responsável por confirmar ao Sliic que a Ordem de Embarque foi atualizaca com sucesso no Protheus
//----------------------------------------------------------------------------------------------------------
STATIC Function fConfirDT( nNumDT, nIdDT )

Local oWSCROER		:= Nil		//---variavel para iniciar Client WSDL
Local oXMLCROER		:= Nil		//---objeto do metodo "confirmaRecebimentoOrdemEmbarqueResumida"

Local nResult		:= ""
Local lRet			:= .T.		//---criando para futuras implementações
Local bProcCROER	:= Nil

//---Instanciando classe client
//---Alimenta as propriedades de envio (parametros)
bProcCROER := { || oWSCROER := WSExportacaoEmissorWSMService():New(), ;
				   oWSCROER:cusername := cUsrNa, ;
				   oWSCROER:cpassword := cPasWd, ;
				   oWSCROER:nnumeroOE := nNumDT, ;
				   oWSCROER:nid := nIdDT, ;
				   oWSCROER:confirmaRecebimentoOrdemEmbarqueResumida();
			  }

//---Executando bloco de codigo
nResult := EVAL( bProcCROER )

//---Obtendo o retorno método do WebService Sliic para obter os dados
oXMLCROER := oWSCROER:lconfirmaRecebimentoOrdemEmbarqueResumidaReturn

lRet := oXMLCROER

Return lRet