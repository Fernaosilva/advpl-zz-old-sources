#INCLUDE "TOTVSWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "tbiconn.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUWS005 ³ Autor ³ Felipe Geraldo        ³ Data ³ 14/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ WebServices Server para Ordem de Embarques Completas - SLIIC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	     ³ PROJETO A031/13 - PROJETO SLIIC - Chamado 287585             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL	            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³10/04/14³287585 ³ Tramaneto do CPNJ para Deposito Fechado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo   ³09/06/14³298414 ³ nao envia embalagem para o sliic,           ³±±
±±³          ³        ³       ³ rotina contem parametro de ativacao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³06/08/14³302535 ³ Ajuste para condicao de deposito fechado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³23/09/15³331167 ³ Reinicia o ambiente mesmo que seja Manaus   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³29/09/15³331713 ³ Envia codigo cliente no CNPJ caso exportacao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre  MRC³29/03/17³358446 ³ Ajustado para enviar dados incompletos da   ³±±
±±³          ³        ³       ³ ordem de embarque ref. projeto cart. pedido ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar³07/02/18³       ³ Ajustado para enviar Nota e data correto O2P³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Retorno dos Dados das Ordens de Embarque
WSSTRUCT OEmbarq
	WSDATA NumeroOE                     AS integer
	WSDATA TipoOE                       AS string  OPTIONAL
	WSDATA CodigoEmbarcador             AS string  OPTIONAL
	WSDATA CNPJEmbarcador               AS string
	WSDATA NomeEmbarcador               AS string
	WSDATA CodEnderecoEmbarcador        AS string  OPTIONAL
	WSDATA CEPEmbarcador                AS string  OPTIONAL
	WSDATA EstadoEmbarcador             AS string  OPTIONAL
	WSDATA CidadeEmbarcador             AS string  OPTIONAL
	WSDATA BairroEmbarcador             AS string  OPTIONAL
	WSDATA TipoLogradouroEmbarcador     AS string  OPTIONAL
	WSDATA LogradouroEmbarcador         AS string  OPTIONAL
	WSDATA NumLogradouroEmbarcador      AS string  OPTIONAL
	WSDATA CodigoDestinoEspecifico      AS string  OPTIONAL
	WSDATA CNPJDestinoEspecifico        AS string  OPTIONAL
	WSDATA NomeDestinoEspecifico        AS string  OPTIONAL
	WSDATA CodEnderecoDestEspecifico    AS string  OPTIONAL
	WSDATA CEPDestEspecifico            AS string  OPTIONAL
	WSDATA EstadoDestEspecifico         AS string  OPTIONAL
	WSDATA CidadeDestEspecifico         AS string  OPTIONAL
	WSDATA BairroDestEspecifico         AS string  OPTIONAL
	WSDATA TipoLogradouroDestEspecifico AS string  OPTIONAL
	WSDATA LogradouroDestEspecifico     AS string  OPTIONAL
	WSDATA NumLogradouroDestEspecifico  AS string  OPTIONAL
	WSDATA CodigoTransportadora			AS string  OPTIONAL
	WSDATA CNPJTransportadora			AS string  OPTIONAL
	WSDATA NomeTransportadora			AS string  OPTIONAL
	WSDATA PlacaCavalo					AS string  OPTIONAL
	WSDATA PlacasCarreta				AS string  OPTIONAL
	WSDATA CodigoTipoVeiculo			AS string  OPTIONAL
	WSDATA DescricaoTipoVeiculo			AS string  OPTIONAL
	WSDATA Eixos					    AS integer OPTIONAL
	WSDATA IndicacaoFrota				AS string  OPTIONAL
	WSDATA NomeMotorista				AS string  OPTIONAL
	WSDATA CPFMotorista					AS string  OPTIONAL
	WSDATA RGMotorista					AS string  OPTIONAL
	WSDATA CNHMotorista					AS string  OPTIONAL
	WSDATA PesoLiquido					AS float   OPTIONAL
	WSDATA PesoBruto					AS float   OPTIONAL
	WSDATA DataEmissao 					AS string  OPTIONAL
	WSDATA DataVinculacao				AS string  OPTIONAL
	WSDATA DataPrevisaoEmbarque			AS string  OPTIONAL
	WSDATA DataEmissaoNFs				AS string  OPTIONAL
	WSDATA DataConclusao				AS string  OPTIONAL
	WSDATA DataConclusaoDeclarada		AS string  OPTIONAL
	WSDATA DataCancelamento				AS string  OPTIONAL
	WSDATA ObsProgramao					AS string  OPTIONAL
	WSDATA ObsTransporte				AS string  OPTIONAL
ENDWSSTRUCT

//Retorno dos Dados dos itens das OEs
WSSTRUCT OEItem
	WSDATA NumeroOE                     AS integer OPTIONAL
	WSDATA NumeroEntrega                AS integer OPTIONAL
	WSDATA NumeroVolume                 AS integer OPTIONAL
	WSDATA CodigoLocalEmbarque          AS string  OPTIONAL
	WSDATA LocalizacaoPatio             AS string  OPTIONAL
	WSDATA Altura						AS float   OPTIONAL
	WSDATA Largura						AS float   OPTIONAL
	WSDATA Comprimento                  AS float   OPTIONAL
	WSDATA CodigoProduto				AS string  OPTIONAL
	WSDATA NomeProduto					AS string  OPTIONAL
	WSDATA NumeroLote					AS string  OPTIONAL
	WSDATA OrdemVenda					AS string  OPTIONAL
	WSDATA NumeroItem					AS string  OPTIONAL
	WSDATA Embalagem					AS string  OPTIONAL
	WSDATA PesoLiquido					AS float   OPTIONAL
	WSDATA PesoBruto 					AS float   OPTIONAL
	WSDATA Quantidade					AS float   OPTIONAL
	WSDATA NomeCliente					AS string  OPTIONAL
ENDWSSTRUCT

//Retorno dos Dados das Notas Fiscais
WSSTRUCT OENota
	WSDATA NumeroOE                     AS integer OPTIONAL
	WSDATA NF		                    AS string  OPTIONAL
	WSDATA Serie	                    AS string  OPTIONAL
	WSDATA DataEmissao                  AS string  OPTIONAL
	WSDATA CentroEmissor                AS string  OPTIONAL
	WSDATA LocalEmissao					AS string  OPTIONAL
	WSDATA NumRemessa					AS integer OPTIONAL
	WSDATA PesoBruto					AS float   OPTIONAL
	WSDATA Quantidade					AS float   OPTIONAL
	WSDATA Altura						AS float   OPTIONAL
	WSDATA Largura						AS float   OPTIONAL
	WSDATA Comprimento					AS float   OPTIONAL
	WSDATA Valor						AS float   OPTIONAL
	WSDATA CondicaoVenda				AS string  OPTIONAL
	WSDATA Placa1						AS string  OPTIONAL
	WSDATA Placa2						AS string  OPTIONAL
	WSDATA Eixos						AS integer OPTIONAL
	WSDATA CodigoRecebedor				AS string  OPTIONAL
	WSDATA CNPJRecebedor				AS string  OPTIONAL
	WSDATA NomeRecebedor				AS string  OPTIONAL
	WSDATA CodEnderecoRecebedor			AS string  OPTIONAL
	WSDATA CEPRecebedor					AS string  OPTIONAL
	WSDATA EstadoRecebedor				AS string  OPTIONAL
	WSDATA CidadeRecebedor				AS string  OPTIONAL
	WSDATA BairroRecebedor				AS string  OPTIONAL
	WSDATA TipoLogradouroRecebedor		AS string  OPTIONAL
	WSDATA LogradouroRecebedor			AS string  OPTIONAL
	WSDATA NumLogradouroRecebedor		AS string  OPTIONAL
ENDWSSTRUCT

//Cria array conforme as estruturas
WSSTRUCT _xDados
	WSDATA RegsOEmb AS ARRAY OF OEmbarq
	WSDATA RegsOEIt AS ARRAY OF OEItem
	WSDATA RegsOENf AS ARRAY OF OENota
ENDWSSTRUCT

WSSERVICE WS_SLC03 DESCRIPTION "WS OEs Completas"
	WSDATA _nNumOEm   AS integer
	WSDATA _xDadosSai AS _xDados
	WSMETHOD OECompleta DESCRIPTION "<b>Método que retorna as Ordens de Embarque de forma completa"
ENDWSSERVICE

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß//
// METODO PARA RETORNAR AS OEs COMPLETAS //
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß//

WSMETHOD OECompleta WSRECEIVE _nNumOEm WSSEND _xDadosSai WSSERVICE WS_SLC03

//Variaveis Locais
Local _nNroOE   := 0
Local _cQuery   := ""
Local _cEmpresa := ""
Local _cFilial  := ""
Local _cPlcCar  := ""
Local _cPlcCav  := ""
Local _cDtEmiOE := ""
Local _cHrInOE  := ""
Local _cDtExcOE := ""
Local _cHrExOE  := ""
Local _cDtEmiNF := ""
Local _cFirstNF := ""
Local _cTransp  := ""
Local _cCodVeic := ""
Local _cDesVeic := ""
Local _cCNPJ    := ""
Local _aNotas   := {}
Local _oDados1
Local _oDados2
Local _oDados3

RPCSETType(3) //Nao utiliza licenca
PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" //Abro o ambiente Manaus pois preciso de um ambiente carregado para fazer a query e nao sei de qual filial eh a OE

//Valida se ja existe o alias
If SELECT("TRBOES") > 0
	dbSelectArea("TRBOES")
	dbCloseArea()
EndIf

//Query que retorna as OEs
_cQuery := " SELECT * "
_cQuery	+= " FROM " + RetSQLName("ZZC") + " ZZC "
_cQuery += " INNER JOIN " + RetSQLName("ZZD") + " ZZD ON"
_cQuery += "         ZZD.ZZD_FILIAL = ZZC.ZZC_FILIAL "
_cQuery += "     AND ZZD.ZZD_A_OE   = ZZC.ZZC_A_OE "
_cQuery += "     AND ZZD.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE "
_cQuery	+= "     ZZC.ZZC_FILIAL = '" + xFilial("ZZC") + "'"
_cQuery += " AND ZZC.ZZC_A_OE   = " + AllTrim( STR( _nNumOEm ) )
_cQuery += " AND ZZC.D_E_L_E_T_ = ' ' "
_cQuery := ChangeQuery( _cQuery )
MemoWrite("\SYSTEM\QUERY\WS_SLC03.SQL", _cQuery )
dbUseArea(.T., "TOPCONN", TCGENQRY( , , _cQuery ), "TRBOES", .F., .T.)

//Verifica se encontrou a OE
dbSelectArea("TRBOES")
dbGoTop()
If !EOF()

    //Empresa e Filial que gerou a OE
	_cEmpresa := Alltrim( TRBOES->ZZC_EMPORI )
	_cFilial  := Alltrim( TRBOES->ZZC_FILORI )

	//Variaveis de Ordem de Embarque
	_nNroOE   := TRBOES->ZZC_A_OE
	_cDtEmiOE := TRBOES->ZZC_A_DTIN
	_cDtExcOE := TRBOES->ZZC_A_DTEX
	_cPlcCav  := Alltrim(TRBOES->ZZC_A_PLCV)
	_cHrInOE  := TRBOES->ZZC_A_HRIN
	_cHrExOE  := TRBOES->ZZC_A_HREX
	_cTransp  := TRBOES->ZZC_A_TRAN
	_cCodVeic := TRBOES->ZZC_A_TPVE
	_cDesVeic := Posicione("ZZF",1,xFilial("ZZF") + TRBOES->ZZC_A_TPVE,"ZZF_A_DESC")
	_cFirstNF := TRBOES->ZZD_A_DOC + TRBOES->ZZD_A_SER

	//Notas e placas das carretas que compoem a Ordem de Embarque
	While TRBOES->(!Eof())

		Aadd(_aNotas,{TRBOES->ZZD_A_DOC,TRBOES->ZZD_A_SER})
		If Empty(_cPlcCar)
			_cPlcCar := Alltrim(TRBOES->ZZD_A_PLCR)
		Else
			_cPlcCar := _cPlcCar + "/" + Alltrim(TRBOES->ZZD_A_PLCR)
		EndIf

		dbSelectArea("TRBOES")
		TRBOES->(dbSkip())

	End

	//Reinicia o ambiente agora com a filial correta - Felipe MRC - 23/09/15 - Ch. 331167 - Reinicia o ambiente mesmo que seja Manaus
	RESET ENVIRONMENT
	RPCSETType(3) //Nao utiliza licenca
	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial

	//Instancia a nova classe
	::_xDadosSai:RegsOEmb:={} //Inicia o array de retorno (zerado)
	::_xDadosSai:RegsOEIt:={} //Inicia o array de retorno (zerado)
	::_xDadosSai:RegsOENf:={} //Inicia o array de retorno (zerado)

	//Posiciona no cabecalho da NF
	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek( xFilial("SF2") + _cFirstNF )

		//Dt Emissao da NF
		_cDtEmiNF := DtoS(SF2->F2_EMISSAO)

		//Posiciona no cliente da NF
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek( xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA )

		//Felipe - 10/04/14 - Tratamento do CPNJ para Deposito Fechado ("000447" e "000498")
		If _cEmpresa + _cFilial == "0102" .AND. !Empty(SA1->A1_A_FATUR) //Felipe - 06/08/14 - Ajuste para condicao de deposito fechado
			dbSeek( xFilial("	SA1") + SA1->A1_A_FATUR )
			_cCNPJ := SA1->A1_CGC
			dbSeek( xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA )
		Else
			//Felipe - 29/09/15 - Chamado 331713 - Envia codigo cliente no CNPJ caso exportacao
			If SA1->A1_EST == "EX"
				_cCNPJ := SA1->A1_COD + SA1->A1_LOJA
			Else
				_cCNPJ := SA1->A1_CGC
			EndIf
		EndIf

		//Posiciona na transportadora da NF
		dbSelectArea("SA4")
		dbSetOrder(1)
		dbSeek( xFilial("SA4") + _cTransp )

		//Cria uma nova instancia dos cliente OEmbarq
		_oDados1:=WSClassNew("OEmbarq")

		//Alimenta a instancia do cliente OEmbarq
		_oDados1:NumeroOE						:= _nNroOE
		_oDados1:TipoOE							:= ""
		_oDados1:CodigoEmbarcador				:= _cEmpresa + _cFilial
		_oDados1:CNPJEmbarcador					:= SM0->M0_CGC
		_oDados1:NomeEmbarcador					:= Alltrim(SM0->M0_NOME)
		_oDados1:CodEnderecoEmbarcador			:= ""
		_oDados1:CEPEmbarcador					:= Alltrim(SM0->M0_CEPENT)
		_oDados1:EstadoEmbarcador				:= SM0->M0_ESTENT
		_oDados1:CidadeEmbarcador				:= Alltrim(SM0->M0_CIDENT)
		_oDados1:BairroEmbarcador				:= Alltrim(SM0->M0_BAIRENT)
		_oDados1:TipoLogradouroEmbarcador		:= ""
		_oDados1:LogradouroEmbarcador			:= Alltrim(SM0->M0_ENDENT)
		_oDados1:NumLogradouroEmbarcador		:= ""
		_oDados1:CodigoDestinoEspecifico		:= SA1->A1_COD + SA1->A1_LOJA
		_oDados1:CNPJDestinoEspecifico			:= _cCNPJ  //SA1->A1_CGC
		_oDados1:NomeDestinoEspecifico			:= SUBSTR(SA1->A1_NOME,1,30)
		_oDados1:CodEnderecoDestEspecifico		:= ""
		_oDados1:CEPDestEspecifico				:= SA1->A1_CEP
		_oDados1:EstadoDestEspecifico			:= SA1->A1_EST
		_oDados1:CidadeDestEspecifico			:= Alltrim(SA1->A1_MUN)
		_oDados1:BairroDestEspecifico			:= Alltrim(SA1->A1_BAIRRO)
		_oDados1:TipoLogradouroDestEspecifico	:= ""
		_oDados1:LogradouroDestEspecifico		:= SUBSTR(SA1->A1_END,1,30)
		_oDados1:NumLogradouroDestEspecifico	:= ""
		_oDados1:CodigoTransportadora			:= SF2->F2_TRANSP
		_oDados1:CNPJTransportadora				:= SA4->A4_CGC
		_oDados1:NomeTransportadora				:= SUBSTR(SA4->A4_NOME,1,20)
		_oDados1:PlacaCavalo					:= _cPlcCav
		_oDados1:PlacasCarreta					:= _cPlcCar
		_oDados1:CodigoTipoVeiculo				:= _cCodVeic
		_oDados1:DescricaoTipoVeiculo			:= Alltrim(_cDesVeic)
		//_oDados1:Eixos						:= 0
		_oDados1:IndicacaoFrota					:= "TERCEIRO"
		_oDados1:NomeMotorista					:= ""
		_oDados1:CPFMotorista					:= ""
		_oDados1:RGMotorista					:= ""
		_oDados1:CNHMotorista					:= ""
		_oDados1:PesoLiquido					:= SF2->F2_PLIQUI
		_oDados1:PesoBruto						:= SF2->F2_PBRUTO
		_oDados1:DataEmissao					:= Substr(_cDtEmiOE,1,4) + "-" + Substr(_cDtEmiOE,5,2) + "-" + Substr(_cDtEmiOE,7,2) + " " + SF2->F2_HORA + ":00"
		_oDados1:DataVinculacao					:= Substr(_cDtEmiNF,1,4) + "-" + Substr(_cDtEmiNF,5,2) + "-" + Substr(_cDtEmiNF,7,2) + " " + SF2->F2_HORA + ":00"  // Luiz Cesar - 07/02/18 - chamado 366903
		_oDados1:DataPrevisaoEmbarque			:= ""
		_oDados1:DataEmissaoNFs					:= Substr(_cDtEmiNF,1,4) + "-" + Substr(_cDtEmiNF,5,2) + "-" + Substr(_cDtEmiNF,7,2) + " " + _cHrInOE
		_oDados1:DataConclusao					:= ""
		_oDados1:DataConclusaoDeclarada			:= ""
		_oDados1:DataCancelamento				:= Substr(_cDtExcOE,1,4) + "-" + Substr(_cDtExcOE,5,2) + "-" + Substr(_cDtExcOE,7,2) + " " + _cHrExOE
		_oDados1:ObsProgramao					:= ""
		_oDados1:ObsTransporte					:= ""

		//Adiciona os objetos ao array de retorno _xDadosSai
		AAdd( ::_xDadosSai:RegsOEmb,_oDados1 )

		For _nI:=1 To Len(_aNotas)

			dbSelectArea("SF2")
			dbSetOrder(1)
			If dbSeek( xFilial("SF2") + _aNotas[_nI,1] + _aNotas[_nI,2] )

				//Posiciona no cliente da NF
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek( xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA )

				//Dt Emissao da NF
				_cDtEmiNF := DtoS(SF2->F2_EMISSAO)

				//Cria uma nova instancia dos cliente OENota
				_oDados2:=WSClassNew("OENota")

				//Alimenta a instancia do cliente OENota
				_oDados2:NumeroOE						:= _nNroOE
				_oDados2:NF								:= _aNotas[_nI,1]
				_oDados2:Serie							:= _aNotas[_nI,2]
				_oDados2:DataEmissao					:= Substr(_cDtEmiNF,1,4) + "-" + Substr(_cDtEmiNF,5,2) + "-" + Substr(_cDtEmiNF,7,2) + " " + SF2->F2_HORA + ":00"  // Luiz Cesar - ch 366903-07/02/2018
				_oDados2:CentroEmissor					:= ""
				_oDados2:LocalEmissao					:= Alltrim(SM0->M0_CIDENT)
				//_oDados2:NumRemessa					:=
				_oDados2:PesoBruto						:= SF2->F2_PBRUTO
				//_oDados2:Quantidade					:=
				//_oDados2:Altura						:=
				//_oDados2:Largura						:=
				//_oDados2:Comprimento					:=
				_oDados2:Valor							:= SF2->F2_VALBRUT
				_oDados2:CondicaoVenda					:= SF2->F2_COND
				_oDados2:Placa1							:= _cPlcCav
				_oDados2:Placa2							:= _cPlcCar
				//_oDados2:Eixos						:=
				_oDados2:CodigoRecebedor				:= SF2->F2_CLIENTE + SF2->F2_LOJA
				_oDados2:CNPJRecebedor					:= _cCNPJ //SA1->A1_CGC
				_oDados2:NomeRecebedor					:= SUBSTR(SA1->A1_NOME,1,30)
				_oDados2:CodEnderecoRecebedor			:= ""
				_oDados2:CEPRecebedor					:= SA1->A1_CEP
				_oDados2:EstadoRecebedor				:= SA1->A1_EST
				_oDados2:CidadeRecebedor				:= Alltrim(SA1->A1_MUN)
				_oDados2:BairroRecebedor				:= Alltrim(SA1->A1_BAIRRO)
				_oDados2:TipoLogradouroRecebedor		:= ""
				_oDados2:LogradouroRecebedor			:= SUBSTR(SA1->A1_END,1,30)
				_oDados2:NumLogradouroRecebedor			:= ""

				//Adiciona os objetos ao array de retorno _xDadosSai
				AAdd( ::_xDadosSai:RegsOENf,_oDados2 )

			EndIf

			dbSelectArea("SD2")
			dbSetOrder(3)
			dbSeek( xFilial("SD2") + _aNotas[_nI,1] + _aNotas[_nI,2] )
			While SD2->(!Eof()) .AND. SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_DOC == _aNotas[_nI,1] .AND. SD2->D2_SERIE == _aNotas[_nI,2]

				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek( xFilial("SB1") + SD2->D2_COD )

				//Cria uma nova instancia dos cliente OEItem
				_oDados3:=WSClassNew("OEItem")

				//Alimenta a instancia do cliente OEItem
				_oDados3:NumeroOE				:= _nNroOE
				_oDados3:NumeroEntrega			:= _nNroOE

				//CHAMADO : 358446
				//DATA    : 29/03/17
				//DESCRIC : Trocado DE: _nNumOEm PARA : ZZJ->ZZJ_A_PRPE
				//          Ajustado para enviar a informação correta desse campo a ser apresentado no Sliic
				_oDados3:NumeroVolume			:= VAL( SD2->D2_ITEMPV )

				//_oDados3:CodigoLocalEmbarque	:=
				//_oDados3:LocalizacaoPatio		:=
				//_oDados3:Altura				:=
				//_oDados3:Largura				:=
				//_oDados3:Comprimento			:=
				_oDados3:CodigoProduto			:= Alltrim(SD2->D2_COD)
				_oDados3:NomeProduto			:= Alltrim(SB1->B1_DESC)
				_oDados3:NumeroLote				:= ""
				_oDados3:OrdemVenda				:= SD2->D2_PEDIDO
				_oDados3:NumeroItem				:= SD2->D2_ITEMPV
				_oDados3:Embalagem				:= ""
				//_oDados3:PesoLiquido			:=
				//_oDados3:PesoBruto			:=
				_oDados3:Quantidade				:= SD2->D2_QUANT
				_oDados3:NomeCliente			:= ""

				// RICARDO LIMA - 09/06/2014, CHAMADO: 298414
				If GetMV("CE_ALUWS05") = 'N' // com o parametro ativado, so inclui os produto PA no sllic
					If SD2->D2_TP = 'PA'
						//Adiciona os objetos ao array de retorno _xDadosSai
						AAdd( ::_xDadosSai:RegsOEIt,_oDados3 )
					Endif
				Else
					//Adiciona os objetos ao array de retorno _xDadosSai
					AAdd( ::_xDadosSai:RegsOEIt,_oDados3 )
				Endif

				dbSelectArea("SD2")
				SD2->(dbSkip())
			Enddo
		Next
	Else

		//Cria uma nova instancia dos cliente OEmbarq
		_oDados1:=WSClassNew("OEmbarq")
		_oDados1:CNPJEmbarcador		:= SM0->M0_CGC
		_oDados1:NomeEmbarcador		:= Alltrim(SM0->M0_NOME)
		_oDados1:NumeroOE			:= _nNroOE
		AAdd( ::_xDadosSai:RegsOEmb, _oDados1 )

		//Cria uma nova instancia dos cliente OENota
		_oDados2 := WSClassNew("OENota")
		_oDados2:DataEmissao	:= ""
		_oDados2:NF				:= ""
		_oDados2:NumeroOE		:= _nNroOE
		_oDados2:Serie			:= ""
		AAdd( ::_xDadosSai:RegsOENf, _oDados2 )

		//Cria uma nova instancia dos cliente OEItem
		_oDados3 := WSClassNew("OEItem")
		_oDados3:NumeroEntrega			:= _nNroOE
		_oDados3:NumeroOE				:= _nNroOE
		_oDados3:NumeroVolume			:= 0
		AAdd( ::_xDadosSai:RegsOEIt, _oDados3 )

	EndIf
Else
	//Andre (MRC) 04/10/16
	//	Chamado..: 358446
	//	Projeto..: Chamado relacionado ao Projeto A003/15 Carteira de Pedido
	//	Descric..: Adicionado condição para enviar dados ao Sliic quando o processo de faturamento ainda não ocorreu

	//Instancia a nova classe
	::_xDadosSai:RegsOEmb := {} //Inicia o array de retorno (zerado)
	::_xDadosSai:RegsOEIt := {} //Inicia o array de retorno (zerado)
	::_xDadosSai:RegsOENf := {} //Inicia o array de retorno (zerado)

	//POSICIONANDO NAS TABELAS PARA RETORNO DAS INFORMAÇÕES
	dbSelectArea("ZZC")
	dbSetOrder( 1 )
	dbSeek( xFilial("ZZC") + AllTrim( STR ( _nNumOEm ) ) )

	Posicione("SM0", 1, Alltrim( ZZC->ZZC_EMPORI ) + Alltrim( ZZC->ZZC_FILORI ),"M0_FILIAL")

	//CHAMADO : 358446
	//DATA    : 29/03/17
	//DESCRIC : AJUSTE PARA CONTEMPLAR ENVIO DE INFORMAÇÃO DO CLIENTE REMESSA QUANDO OPERAÇÃO TRIANGULAR
	dbSelectArea("ZZJ")
	dbSetOrder( 5 )
	dbSeek( ZZC->ZZC_FILORI + AllTrim( STR( _nNumOEm ) ) )

	//CHAMADO : 358446
	//DATA    : 29/03/17
	//DESCRIC : AJUSTE PARA CONTEMPLAR ENVIO DE INFORMAÇÃO DO CLIENTE REMESSA QUANDO OPERAÇÃO TRIANGULAR
	dbSelectArea("SC5")
	dbSetOrder( 1 )
	dbSeek( ZZC->ZZC_FILORI + ZZJ->ZZJ_A_PED )

	//CHAMADO : 358446
	//DATA    : 29/03/17
	//DESCRIC : AJUSTE PARA CONTEMPLAR ENVIO DE INFORMAÇÃO DO CLIENTE REMESSA QUANDO OPERAÇÃO TRIANGULAR
	If SC5->C5_CRWTIPO != "T"
		dbSelectArea("SA1")
		dbSetOrder( 1 )
		dbSeek( xFilial("SA1") + ZZC->ZZC_A_CLI + ZZC->ZZC_A_LJCL )		//dbSeek( xFilial("SA1") + ZZC->ZZC_A_CLI + ZZC->ZZC_A_LJCL )
	Else
		dbSelectArea("SA1")
		dbSetOrder( 1 )
		dbSeek( xFilial("SA1") + SC5->C5_CLIR + SC5->C5_LOJAR )
	Endif

	dbSelectArea("SA4")
	dbSetOrder( 1 )
	dbSeek( xFilial("SA4") + ZZC->ZZC_A_TRAN )

	dbSelectArea("ZZF")
	dbSetOrder( 1 )
	dbSeek( xFilial("ZZF") + ZZC->ZZC_A_TPVE )

	//Cria uma nova instancia dos cliente OEmbarq
	_oDados1 := WSClassNew("OEmbarq")

 	//Adiciona os objetos ao array de retorno _xDadosSai
	_oDados1:NumeroOE						:= _nNumOEm
	_oDados1:TipoOE							:= ""

	_oDados1:CodigoEmbarcador				:= Alltrim( ZZC->ZZC_EMPORI ) + Alltrim( ZZC->ZZC_FILORI )
	_oDados1:CNPJEmbarcador					:= SM0->M0_CGC
	_oDados1:NomeEmbarcador					:= Alltrim( SM0->M0_NOME )
	_oDados1:CodEnderecoEmbarcador			:= ""
	_oDados1:CEPEmbarcador					:= Alltrim( SM0->M0_CEPENT )
	_oDados1:EstadoEmbarcador				:= SM0->M0_ESTENT
	_oDados1:CidadeEmbarcador				:= Alltrim( SM0->M0_CIDENT )
	_oDados1:BairroEmbarcador				:= Alltrim( SM0->M0_BAIRENT )
	_oDados1:TipoLogradouroEmbarcador		:= ""
	_oDados1:LogradouroEmbarcador			:= Alltrim( SM0->M0_ENDENT )
	_oDados1:NumLogradouroEmbarcador		:= ""
	_oDados1:CodigoDestinoEspecifico		:= ""
	_oDados1:CNPJDestinoEspecifico			:= SA1->A1_CGC
	_oDados1:NomeDestinoEspecifico			:= SUBSTR( SA1->A1_NOME, 01, 30 )
	_oDados1:CodEnderecoDestEspecifico		:= ""
	_oDados1:CEPDestEspecifico				:= SA1->A1_CEP
	_oDados1:EstadoDestEspecifico			:= SA1->A1_EST
	_oDados1:CidadeDestEspecifico			:= Alltrim( SA1->A1_MUN )
	_oDados1:BairroDestEspecifico			:= Alltrim( SA1->A1_BAIRRO )
	_oDados1:TipoLogradouroDestEspecifico	:= ""
	_oDados1:LogradouroDestEspecifico		:= SUBSTR( SA1->A1_END, 01, 30 )
	_oDados1:NumLogradouroDestEspecifico	:= ""
	_oDados1:CodigoTransportadora			:= ZZC->ZZC_A_TRAN
	_oDados1:CNPJTransportadora				:= SA4->A4_CGC
	_oDados1:NomeTransportadora				:= SUBSTR( SA4->A4_NOME, 01, 20 )
	_oDados1:PlacaCavalo					:= ""
	_oDados1:PlacasCarreta					:= ""
	_oDados1:CodigoTipoVeiculo				:= ZZC->ZZC_A_TPVE
	_oDados1:DescricaoTipoVeiculo			:= AllTrim( ZZF->ZZF_A_DESC )
	_oDados1:IndicacaoFrota					:= "TERCEIRO"
	_oDados1:NomeMotorista					:= ""
	_oDados1:CPFMotorista					:= ""
	_oDados1:RGMotorista					:= ""
	_oDados1:CNHMotorista					:= ""
	_oDados1:PesoLiquido					:= 0
	_oDados1:PesoBruto						:= 0
	_oDados1:DataEmissao					:= SUBSTR( DTOS( ZZC->ZZC_A_DTIN ), 01, 04 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTIN ), 05, 02 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTIN ), 07, 02 ) + " " + ZZC->ZZC_A_HRIN		//SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 01, 04 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 05, 02 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 07, 02 ) + " " + ZZC->ZZC_A_HRIN
	_oDados1:DataVinculacao					:= ""

	//CHAMADO : 358446
	//DATA    : 29/03/17
	//DESCRIC : Trocado DE: ZZC->ZZC_A_DTIN PARA : ZZC->ZZC_A_DTCA
	//          Necessário para que a Logistica tenha informação da data de carregamento no painel do Sliic
	_oDados1:DataPrevisaoEmbarque			:= SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 01, 04 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 05, 02 ) + "-" + SUBSTR( DTOS( ZZC->ZZC_A_DTCA ), 07, 02 ) + " " + ZZC->ZZC_A_HRIN

	_oDados1:DataEmissaoNFs					:= ""
	_oDados1:DataConclusao					:= ""
	_oDados1:DataConclusaoDeclarada			:= ""
	_oDados1:DataCancelamento				:= ""

	//CHAMADO : 358446
	//DATA    : 29/03/17
	//DESCRIC : Trocado DE: ZZC->ZZC_A_DTIN PARA : ZZC->ZZC_A_DTCA
	//          Necessário para que a Logistica tenha informação da data de carregamento no painel do Sliic
	_oDados1:ObsProgramao				:= "Dt. Entrega : " + IIf( !Empty( DTOC( ZZC->ZZC_A_DTEN ) ), DTOC( ZZC->ZZC_A_DTEN ), "" ) + " Local Embarque : "
	_oDados1:ObsTransporte				:= "Dt. Entrega : " + DTOC( ZZC->ZZC_A_DTEN ) + " Local Embarque : "

	AAdd( ::_xDadosSai:RegsOEmb, _oDados1 )

	//Cria uma nova instancia dos cliente OENota
	_oDados2 := WSClassNew("OENota")
	//_oDados2:NumeroOE		:= _nNroOE
	//_oDados2:NF				:= ""
	//_oDados2:Serie			:= ""
	//_oDados2:DataEmissao	:= ""
	AAdd( ::_xDadosSai:RegsOENf, _oDados2 )

	If GetMV("CE_SLIIC")
		dbSelectArea("ZZJ")
		dbSetOrder( 5 )
		If dbSeek( ZZC->ZZC_FILORI + AllTrim( STR( _nNumOEm ) ) )
			While !EOF() .AND. ZZJ->ZZJ_A_OE == _nNumOEm

				dbSelectArea("SB1")
				dbSetOrder( 1 )
				dbSeek( ZZC->ZZC_FILORI + ZZJ->ZZJ_A_PRPE )

				//Cria uma nova instancia dos cliente OEItem
				_oDados3				:= WSClassNew("OEItem")
				_oDados3:NumeroOE		:= _nNumOEm
				_oDados3:NumeroEntrega	:= _nNumOEm

				//CHAMADO : 358446
				//DATA    : 29/03/17
				//DESCRIC : Trocado DE: _nNumOEm PARA : ZZJ->ZZJ_A_PRPE
				//          Ajustado para enviar a informação correta desse campo a ser apresentado no Sliic
				_oDados3:NumeroVolume	:= VAL( ZZJ->ZZJ_A_ITPE )

				_oDados3:CodigoProduto	:= ZZJ->ZZJ_A_PRPE
				_oDados3:NomeProduto	:= AllTrim( SB1->B1_DESC )
				_oDados3:NumeroLote		:= ""
				_oDados3:OrdemVenda		:= ZZJ->ZZJ_A_PED
				_oDados3:NumeroItem		:= ZZJ->ZZJ_A_ITPE
				_oDados3:Embalagem		:= ""
				_oDados3:Quantidade		:= ZZJ->ZZJ_A_QTPA
				_oDados3:NomeCliente	:= SUBSTR( SA1->A1_NOME, 01, 30 )
				AAdd( ::_xDadosSai:RegsOEIt, _oDados3 )

				dbSelectArea("ZZJ")
			 	dbSkip()
			Enddo
		Else
			//Cria uma nova instancia dos cliente OEItem
			_oDados3 := WSClassNew("OEItem")
			//_oDados3:NumeroOE			:= _nNumOEm
			//_oDados3:NumeroEntrega	:= _nNumOEm
			//_oDados3:NumeroVolume		:= _nNumOEm
			//_oDados3:Quantidade		:= 0
			AAdd( ::_xDadosSai:RegsOEIt, _oDados3 )
		Endif
	Else
		//Cria uma nova instancia dos cliente OEItem
		_oDados3 := WSClassNew("OEItem")
		//_oDados3:NumeroOE			:= _nNumOEm
		//_oDados3:NumeroEntrega	:= _nNumOEm
		//_oDados3:NumeroVolume		:= _nNumOEm
		//_oDados3:Quantidade		:= 0
		AAdd( ::_xDadosSai:RegsOEIt, _oDados3 )
	Endif

EndIf

//Valida se ja existe o alias
If SELECT("TRBOES") > 0
	dbSelectArea("TRBOES")
	dbCloseArea()
EndIf

Return( .T. )