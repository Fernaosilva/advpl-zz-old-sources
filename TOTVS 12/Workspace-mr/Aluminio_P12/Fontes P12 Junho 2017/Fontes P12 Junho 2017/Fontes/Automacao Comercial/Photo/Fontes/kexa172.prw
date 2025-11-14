#include "fivewin.ch"
#include "siga.ch"
#include "kexa172.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA172  บ Autor ณ Marcelo Hruschka   บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ BAIXA DE TITULOS                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ DATA     ณ BOPS ณPrograd.ณALTERACAO                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ 15/09/05 ณ002912ณA.Veiga ณAlteracao da picture da tela para captacao  ณฑฑ
ฑฑณ          ณ (FNC)ณ        ณdos valores de multa do titulo. Tem que res-ณฑฑ
ฑฑณ          ณ      ณ        ณpeitar a picture do SL2 por que o KRMS tem  ณฑฑ
ฑฑณ          ณ      ณ        ณum conceito de gravar o SL1/SL2 a cada baixaณฑฑ
ฑฑณ          ณ      ณ        ณde titulo                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA172()

Local   cCondicao  := ""
Local   cFilSE1    := ".T."
Local   aIndSE1    := {}
Local   aFixe      := {{ OemToAnsi(STR0006)       ,"E1_PREFIXO" },;   	//"Prefixo"
								{ OemToAnsi(STR0007)       ,"E1_NUM"     },;		//"Titulo"
								{ OemToAnsi(STR0008)       ,"E1_PARCELA" },;		//"Parcela"
								{ OemToAnsi(STR0009)       ,"E1_TIPO"    },;		//"Tipo"
								{ OemToAnsi(STR0010)       ,"E1_NATUREZ" },;		//"Natureza"
								{ OemToAnsi(STR0011)       ,"E1_PORTADO" },;		//"Portador"
								{ OemToAnsi(STR0012)       ,"E1_CLIENTE" },;		//"Cliente"
								{ OemToAnsi(STR0013)       ,"E1_LOJA"    },;		//"Loja"
								{ OemToAnsi(STR0014)       ,"E1_EMISSAO" },;		//"Dt.Emissao"
								{ OemToAnsi(STR0015)       ,"E1_VENCTO"  },;		//"Vencimento"
								{ OemToAnsi(STR0016)       ,"E1_VENCREA" },;		//"Venc.Real"
								{ OemToAnsi(STR0017)       ,"E1_VALOR"   },;		//"Vlr.Titulo"
								{ OemToAnsi(STR0018)       ,"E1_SALDO"   },;		//"Saldo a Pagar"
								{ OemToAnsi(STR0019)       ,"E1_BAIXA"   }}			//"Baixa"

Local aLegenda    := {	{'!EMPTY(SE1->E1_SALDO)  .AND. !"REC POR:"$SE1->E1_HIST', 'ENABLE' },;	
			   	 		{  'EMPTY(SE1->E1_SALDO) .AND. !"REC POR:"$SE1->E1_HIST', 'DISABLE'},;
				      	{ '"REC POR:"$SE1->E1_HIST', 'BR_AZUL'}}

Private cCadastro   := OemToAnsi(STR0001)		//"Baixa de Titulos"
Private aRotina     := {{ OemToAnsi(STR0021) ,"AxPesqui"  , 0 , 1},;		//"Pesquisar"
						 { OemToAnsi(STR0022) ,'KEXA172a' , 0 , 2},;	//"Baixar"
						 { OemToAnsi(STR0023) ,'KEXA172a' , 0 , 3},;		//"Cancelar"
           	    		{OemToAnsi(STR0053) ,"KX172LEG", 0 , 8}}		//"Legenda"

Private _nVlrPagoClone :=0

cFiltro             := ""
cTrabSE1            := ""
cIndexSE1           := ""

DbSelectArea("SE1")
dbSetOrder(1)
mBrowse( 6, 1,22,75,"SE1",aFixe,,,,,aLegenda)		

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRestaura a integridade da rotina                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SE1")

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA172A บ Autor ณ Marcelo Hruschka   บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ BAIXA DE TITULOS                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออัออออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ DATA     ณ BOPS ณAnalistaณALTERACAO                                   บฑฑ
ฑฑฬออออออออออุออออออุออออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ 16/02/06 ณ092869ณDanilo  ณConsidera o paramtro MV_TOLER (tolerancia   บฑฑ
ฑฑบ          ณ      ณ        ณpara juros)na Baixa Tit Caixa.              บฑฑ
ฑฑศออออออออออฯออออออฯออออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA172a(Alias,nRec,nOpcx)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define variaveis         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aResultado  	:= {}							// Array que armazena Resultado	
Local _nMoeda     	:= 1                         	// Moeda
Local nPzoJuros	  	:= SuperGetMV("MV_TOLER") 		// Dias de toleria para juros

Private cCodCli     := CriaVar("A1_COD")
Private cLoja       := CriaVar("A1_LOJA")
Private aFormas     := {}
Private _nVlrPago   := 0
Private nDinheiro   := 0
Private nCarCre     := 0
Private nCarDeb     := 0
Private nResto      := 0
Private nCtotal     := 0
Private cTitulo    	:= ""
Private cSituacao1 	:= ""
Private cSituacao2 	:= ""
Private oCncc
Private nCNCC      	:= 0
Private cTel       	:=""
Private linicio     :=.T.
Private bFilSE1 := {|| Nil}
Private cCond,aIdxSE1 := {}
Private nMoedaCor := 1
Private nTaxa     := 0
Private _nRecTit   := SE1->(Recno())
Private oResto
Private oSindlg
Private oCliente,oLoja,oSinal,oDinheiro,oCheque,oCarCre,oCarDeb
Private oCtotal
Private oButton3,oButton4,oDlg2
// Nova Tela
Private _oDataRec, _oCaixa , _oValor  , _oSaldo  , _oVlrDesc, _oMulta   , _oJuros
Private _oVlrPago, _oTitulo, _oPrefixo, _oParcela, _oTipo   , _oDlgBaixa
Private _oCliente, _oNome  , _oDataEmi, _oDataVen

Private _dDataRec, _cCaixa , _nValor  , _nSaldo  , _nVlrDesc, _nMulta   , _nJuros
Private _nVlrPago, _cTitulo, _cPrefixo, _cParcela, _cTipo   , _cNaturez
Private _cCliente, _cNome  , _dDataEmi, _dDataVen, _cFatura, _cCliLoj

Private _cParcGer := ""

DbSelectArea("SE1")
// Valida se pode baixar

If "REC POR:"$SE1->E1_HIST
	MsgInfo(OemToAnsi(STR0057),OemToAnsi(STR0000)) 	// "Nenhuma manuten็ใo pode ser efetuada em tํtulo gerado por baixa, somente pelo tํtulo principal ou pelo financeiro"
	Return(.T.)
ElseIf nOpcx == 2 .AND. SE1->E1_SALDO <= 0
	MsgInfo(OemToAnsi(STR0024),OemToAnsi(STR0000))	//"Titulo ja foi baixado!"
	Return(.T.)
ElseIf nOpcx == 3 .AND. SE1->E1_SALDO == SE1->E1_VALOR
	MsgInfo(OemToAnsi(STR0025),OemToAnsi(STR0000))	//"Titulo ainda nao foi baixado!"
	Return(.T.)
ElseIf nOpcx == 3 .AND. Empty(SE1->E1_FATURA)
	MsgInfo(OemToAnsi(STR0026)+Chr(13)+OemToAnsi(STR0027),OemToAnsi(STR0000))	
	//"Este titulo nao foi baixado por esta rotina."  ### "Portanto nao podera ser cancelado."
	Return(.T.)
ElseIf nOpcx == 3 .AND. SE1->E1_BAIXA <> dDataBase
	MsgInfo(OemToAnsi(STR0028)+Chr(13)+OemToAnsi(STR0029)+Chr(13)+	OemToAnsi(STR0030),OemToAnsi(STR0000))
	//"Somente poderam ser cancelados titulos" ### "baixados hoje, para nao haver diferenca" 
	//"no fechamento de caixa."
	Return(.T.)
//ElseIf nOpcx == 3 .AND. (Empty(SE1->E1_NUMNOTA) .AND. AllTrim(SE1->E1_TIPO) <> "DP")
//	MsgInfo(OemToAnsi("Este titulo e' complemento de um outro titulo.") + Chr(13) + ;
//	OemToAnsi("Portanto nao podera ser cancelado."))
//	Return(.T.)
Else
	If Empty(xNumCaixa())
		MsgInfo(OemToAnsi(STR0031)+Chr(13)+OemToAnsi(STR0032),OemToAnsi(STR0000))
		//"Usuario atual, nao e um caixa." ### "Somente caixas, poderao baixar titulos por esta rotina."
		Return(.T.)
	Else
		_nRecTit := SE1->(Recno())
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Pego o Numero do Cliente do mBrowse               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cCodcli:= SE1->E1_CLIENTE
cLoja  := SE1->E1_LOJA

linicio:=.F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a Tela de Acordo com a Opcao                ณ
//ณ Baixar nOpcx == 2  //   Cancelar nOpcx == 3       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cTitulo:=IF(nOpcx == 2,OemToAnsi(STR0001),OemToAnsi(STR0002))	//"Baixa de Titulos" ### "Cancelamento de Titulos"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao de Fontes para esta janela ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If nOpcx = 2

	_dDataRec := dDataBase
	_dDataVen := SE1->E1_VENCREA
	_dDataEmi := SE1->E1_EMISSAO
	_cCaixa   := xNumCaixa() + " - " + Posicione("SA6",1,xFilial("SA6")+xNumCaixa(),"A6_NOME")
	_nValor   := SE1->E1_VALOR
	_nSaldo   := SE1->E1_SALDO
	_nVlrDesc := 0
	_nMulta   := 0
	_nMoeda   := Max(SE1->E1_MOEDA,1)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica o parametro MV_TOLERณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPzoJuros == 0 .OR. Empty(nPzoJuros)
	
		If _dDataRec > _dDataVen
			_nDias  := _dDataRec - _dDataVen
			_nJuros := Round((SE1->E1_SALDO*(_nDias*SE1->E1_PORCJUR))/100,2)
		Else
			_nJuros := 0
		Endif
	
	Else 

		If _dDataRec > _dDataVen + nPzoJuros
			_nDias  := _dDataRec - _dDataVen
			_nJuros := Round((SE1->E1_SALDO*(_nDias*SE1->E1_PORCJUR))/100,2)
		Else
			_nJuros := 0
		Endif
		
	EndIf	
		
	
	_nVlrPago := Round(_nSaldo - _nVlrDesc + _nMulta + _nJuros,2)
	_cTitulo  := SE1->E1_NUM
	_cNaturez := SE1->E1_NATUREZ
	_cPrefixo := SE1->E1_PREFIXO
	_cParcela := SE1->E1_PARCELA
	_cTipo    := SE1->E1_TIPO
	_cCliente := SE1->E1_CLIENTE+"/"+SE1->E1_LOJA
	_cCliLoj  := SE1->E1_CLIENTE+SE1->E1_LOJA
	
	DbSelectArea("SA1")
	MsSeek(xFilial("SA1")+_cCliLoj)
	_cNome    := SA1->A1_NOME
	
	DEFINE MSDIALOG _oDlgBaixa FROM 074,015 To 395,640 Title OemToAnsi(STR0001) PIXEL	//"Baixa de Titulos"
	@ 004,007 To 052,255 Label OemToAnsi(STR0020) PIXEL	//"Principal"
	
	@ 015,013 Say OemToAnsi(STR0007) Size 20,8 PIXEL		//"Titulo"
	@ 015,070 Say OemToAnsi(STR0006) Size 20,8 PIXEL		//"Prefixo"
	@ 015,130 Say OemToAnsi(STR0008) Size 20,8 PIXEL		//"Parcela"
	@ 015,193 Say OemToAnsi(STR0009) Size 20,8 PIXEL		//"Tipo"
	@ 035,013 Say OemToAnsi(STR0012) Size 20,8 PIXEL		//"Cliente"
	
	@ 015,035 MsGet _oTitulo  VAR _cTitulo  Size 30,10 Of _oTitulo  Picture "@!" Pixel When .F.
	@ 015,095 MsGet _oPrefixo VAR _cPrefixo Size 15,10 Of _oPrefixo Picture "@!" Pixel When .F.
	@ 015,155 MsGet _oParcela VAR _cParcela Size 10,10 Of _oParcela Picture "@!" Pixel When .F.
	@ 015,205 MsGet _oTipo    VAR _cTipo    Size 15,10 Of _oTipo    Picture "@!" Pixel When .F.
	@ 035,035 MsGet _oCliente VAR _cCliente Size 30,8  Of _oCliente Picture "@!" Pixel When .F.
	@ 035,075 MsGet _oNome    VAR _cNome    Size 135,8 Of _oNome    Picture "@!" Pixel When .F.
	
	@ 059,007 To 159,305 Label OemToAnsi(STR0033) PIXEL		//"Dados do Recebimento"
	
	@ 069,013 Say OemToAnsi(STR0034)  Size 55,8 PIXEL		//"Data Vencimento"
	@ 086,013 Say OemToAnsi(STR0035)  Size 55,8 PIXEL		//"Data Emissao"
	@ 103,013 Say OemToAnsi(STR0036)  Size 55,8 PIXEL		//"Data Recebimento"
	@ 120,013 Say OemToAnsi(STR0037)  Size 55,8 PIXEL		//"Caixa"
	@ 137,013 Say OemToAnsi(STR0038)  Size 55,8 PIXEL		//"Valor Titulo"
	@ 069,175 Say OemToAnsi(STR0018)  Size 55,8 PIXEL		//"Saldo a Pagar"
	@ 086,175 Say OemToAnsi(STR0039)  Size 55,8 PIXEL		//"Desconto"
	@ 103,175 Say OemToAnsi(STR0040)  Size 55,8 PIXEL		//"Multa"
	@ 120,175 Say OemToAnsi(STR0041)  Size 55,8 PIXEL		//"Tx Permanencia"
	@ 137,175 Say OemToAnsi(STR0042)  Size 55,8 PIXEL		//"Valor Recebido"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ O campo do total de baixa de titulo nao pode ultrapassar o campo do  ณ
	//ณ valor total da venda (L2_VRUNIT). O KRMS tem um conceito que na baixaณ
	//ณ do titulo e' criado uma movimentacao do SL1/SL2 e se a picture uti-  ณ
	//ณ lizada nao for a do SL2 havera' um erro de "Data width error" duranteณ
	//ณ a gravacao.                                                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 069,083 MsGet _oDataVen VAR _dDataVen Size 35,10 Of _oDataVen Pixel When .F.
	@ 086,083 MsGet _oDataEmi VAR _dDataEmi Size 35,10 Of _oDataEmi Pixel When .F.
	@ 103,083 MsGet _oDataRec VAR _dDataRec Size 35,10 Of _oDataRec Pixel When .F.
	@ 120,083 MsGet _oCaixa   VAR _cCaixa   Size 75,10 Of _oCaixa   Pixel When .F.
	@ 137,083 MsGet _oValor   VAR _nValor   Size 45,10 Of _oValor   Picture PesqPict("SE1","E1_VALOR",14,_nMoeda)   Pixel When .F.
	@ 069,244 MsGet _oSaldo   VAR _nSaldo   Size 45,10 Of _oSaldo   Picture PesqPict("SE1","E1_VALOR",14,_nMoeda)   Pixel When .F.
	@ 086,244 MsGet _oVlrDes  VAR _nVlrDesc Size 45,10 Of _oVlrDesc Picture PesqPict("SE1","E1_DESCONT") 			Pixel Valid(ValDigt())
	@ 103,244 MsGet _oMulta   VAR _nMulta   Size 45,10 Of _oMulta   Picture PesqPict("SL2","L2_VRUNIT")   			Pixel Valid(ValDigt())
	@ 120,244 MsGet _oJuros   VAR _nJuros   Size 45,10 Of _oJuros   Picture PesqPict("SE1","E1_JUROS",14,_nMoeda)   Pixel When .F.
	@ 137,244 MsGet _oVlrPago VAR _nVlrPago Size 45,10 Of _oVlrPago Picture PesqPict("SL2","L2_VRUNIT")				Pixel Valid(ValPago())
	
	DEFINE SBUTTON FROM  015,275  _oConfirma TYPE 1 ENABLE OF _oDlgBaixa ;
	Action (IIF(K172Baix(cCodCli,nOpcx,dDataBase,_nVlrPago,cTel),_oDlgBaixa:End(),))
	
	DEFINE SBUTTON FROM  035,275  _oCancela  TYPE 2 ENABLE OF _oDlgBaixa ;
	Action (_oDlgBaixa:End())
	
	Activate MSDIALOG _oDlgBaixa CENTERED
Else
	_dDataRec := dDataBase
	_dDataVen := SE1->E1_VENCREA
	_dDataEmi := SE1->E1_EMISSAO
	_cCaixa   := xNumCaixa() + " - " + Posicione("SA6",1,xFilial("SA6")+xNumCaixa(),"A6_NOME")
	_nSaldo   := SE1->E1_SALDO
	_nValor   := SE1->E1_VALOR
	_nVlrDesc := SE1->E1_DESCONT
	_nMulta   := SE1->E1_MULTA
	_nJuros   := SE1->E1_JUROS
	_nVlrPago := SE1->E1_VALLIQ
	_nMoeda   := Max(SE1->E1_MOEDA,1)
	_cTitulo  := SE1->E1_NUM
	_cPrefixo := SE1->E1_PREFIXO
	_cParcela := SE1->E1_PARCELA
	_cTipo    := SE1->E1_TIPO
	_cCliente := SE1->E1_CLIENTE+"/"+SE1->E1_LOJA
	_cCliLoj  := SE1->E1_CLIENTE+SE1->E1_LOJA
	
	DbSelectArea("SA1")
	MsSeek(xFilial("SA1")+_cCliLoj)
	_cNome    := SA1->A1_NOME
	_cFatura  := SE1->E1_FATURA
	
	DEFINE MSDIALOG _oDlgBaixa FROM 074,015 To 395,640 Title OemToAnsi(STR0002) PIXEL	//"Cancelamento de Baixa"
	@ 004,007 To 052,255 Label OemToAnsi(STR0020) PIXEL		//"Principal"
	
	@ 015,013 Say OemToAnsi(STR0007)  Size 20,8 PIXEL		//"Titulo"
	@ 015,070 Say OemToAnsi(STR0006)  Size 20,8 PIXEL		//"Prefixo"
	@ 015,130 Say OemToAnsi(STR0008)  Size 20,8 PIXEL		//"Parcela"
	@ 015,193 Say OemToAnsi(STR0009)  Size 20,8 PIXEL		//"Tipo"
	@ 035,013 Say OemToAnsi(STR0012)  Size 20,8 PIXEL		//"Cliente"
	
	@ 015,035 MsGet _oTitulo  VAR _cTitulo  Size 30,10 Of _oTitulo  Picture "@!" Pixel When .F.
	@ 015,095 MsGet _oPrefixo VAR _cPrefixo Size 15,10 Of _oPrefixo Picture "@!" Pixel When .F.
	@ 015,155 MsGet _oParcela VAR _cParcela Size 10,10 Of _oParcela Picture "@!" Pixel When .F.
	@ 015,205 MsGet _oTipo    VAR _cTipo    Size 15,10 Of _oTipo    Picture "@!" Pixel When .F.
	@ 035,035 MsGet _oCliente VAR _cCliente Size 30,8  Of _oCliente Picture "@!" Pixel When .F.
	@ 035,075 MsGet _oNome    VAR _cNome    Size 135,8 Of _oNome    Picture "@!" Pixel When .F.
	
	@ 059,007 To 159,305 Label OemToAnsi(STR0033) PIXEL		//"Dados do Recebimento"
	
	@ 069,013 Say OemToAnsi(STR0034)  Size 55,8 PIXEL		//"Data Vencimento"
	@ 086,013 Say OemToAnsi(STR0035)  Size 55,8 PIXEL		//"Data Emissao"
	@ 103,013 Say OemToAnsi(STR0036)  Size 55,8 PIXEL		//"Data Recebimento"
	@ 120,013 Say OemToAnsi(STR0037)  Size 55,8 PIXEL		//"Caixa"
	@ 137,013 Say OemToAnsi(STR0038)  Size 55,8 PIXEL		//"Valor Titulo"
	@ 069,175 Say OemToAnsi(STR0043)  Size 55,8 PIXEL		//"Saldo em Aberto"
	@ 086,175 Say OemToAnsi(STR0039)  Size 55,8 PIXEL		//"Desconto"
	@ 103,175 Say OemToAnsi(STR0040)  Size 55,8 PIXEL		//"Multa"
	@ 120,175 Say OemToAnsi(STR0041)  Size 55,8 PIXEL		//"Tx Permanencia"
	@ 137,175 Say OemToAnsi(STR0042)  Size 55,8 PIXEL		//"Valor Recebido"
	
	@ 069,083 MsGet _oDataVen VAR _dDataVen Size 35,10 Of _oDataVen Pixel When .F.
	@ 086,083 MsGet _oDataEmi VAR _dDataEmi Size 35,10 Of _oDataEmi Pixel When .F.
	@ 103,083 MsGet _oDataRec VAR _dDataRec Size 35,10 Of _oDataRec Pixel When .F.
	@ 120,083 MsGet _oCaixa   VAR _cCaixa   Size 75,10 Of _oCaixa   Pixel When .F.
	@ 137,083 MsGet _oValor   VAR _nValor   Size 45,10 Of _oValor   Picture PesqPict("SE1","E1_VALOR",14,_nMoeda)   Pixel When .F.  //"@E 999,999.99" 
	@ 069,244 MsGet _oSaldo   VAR _nSaldo   Size 45,10 Of _oSaldo   Picture PesqPict("SE1","E1_VALOR",14,_nMoeda)   Pixel When .F.  //"@E 999,999.99" 
	@ 086,244 MsGet _oVlrDes  VAR _nVlrDesc Size 45,10 Of _oVlrDesc Picture PesqPict("SE1","E1_DESCONT",14,_nMoeda) Pixel When .F.  //"@E 999,999.99" 
	@ 103,244 MsGet _oMulta   VAR _nMulta   Size 45,10 Of _oMulta   Picture PesqPict("SE1","E1_MULTA",14,_nMoeda)   Pixel When .F.  //"@E 999,999.99" 
	@ 120,244 MsGet _oJuros   VAR _nJuros   Size 45,10 Of _oJuros   Picture PesqPict("SE1","E1_JUROS",14,_nMoeda)   Pixel When .F.  //"@E 999,999.99" 
	@ 137,244 MsGet _oVlrPago VAR _nVlrPago Size 45,10 Of _oVlrPago Picture PesqPict("SE1","E1_VALOR",14,_nMoeda)   Pixel When .F.  //"@E 999,999.99" 
	
	DEFINE SBUTTON FROM  015,275  _oConfirma TYPE 1 ENABLE OF _oDlgBaixa ;
	Action (K172Canc(cCodCli,dDataBase,_nVlrPago,nDinheiro,nCarCre,nCarDeb,nResto,oResto),_oDlgBaixa:End())
	
	DEFINE SBUTTON FROM  035,275  _oCancela  TYPE 2 ENABLE OF _oDlgBaixa ;
	Action (_oDlgBaixa:End())
	
	Activate MSDIALOG _oDlgBaixa CENTERED
Endif

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValDigt  บ Autor ณ Marcelo Hruschka   บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos dados digitados										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
// Validacoes de digitacao na tela
Static Function ValDigt()

Local _lRet := .F.

If (_nSaldo - _nVlrDesc + _nMulta + _nJuros) > 0
	_nVlrPago := Round(_nSaldo - _nVlrDesc + _nMulta + _nJuros,2)
	_oVlrPago:Refresh()
	_lRet:=.T.
Endif

Return(_lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValPago  บ Autor ณ Marcelo Hruschka   บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao do valor pago												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
// Valida Valor pago, digitado
Static Function ValPago()

Local _lRet := .F.

If _nVlrPago <= (_nSaldo-_nVlrDesc+_nMulta+_nJuros)
	_lRet := .T.
Endif

Return(_lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK172SldCliบ Autor ณ Marcelo Hruschka   บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza o saldo do cliente apos baixa ou cancelamento.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ K172SLDCLI, atualiza o valor do saldo do cliente, ณ 
//ณ apos a baixa e o cancelamento.                    ณ
//ณ Campos a serem atualizados: A1_SALDUPM, A1_SALDUP ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Function K172SldCli(cParam1,cParam2,cParam3)

Local cCodCli	:=	cParam1	//	Codigo do Cliente
Local cLojCli	:=	cParam2	//	Loja do Cliente
Local nValor	:=	cParam3	//	Valor a Atualizar - Informe Valores Negativos para Debitos
Local aAreaSA1
Local cAlias	:=	Alias()
Local nIndex	:=	IndexOrd()
Local nRecno	:=	Recno()

DbSelectArea("SA1")
aAreaSA1 := GetArea()
dbSetOrder(1)
If MsSeek(xFilial("SA1")+cParam1+cParam2)	//	Filial + Cod. Cliente + Loja Cliente
	RecLock("SA1",.F.)
	SA1->A1_SALDUP  :=	SA1->A1_SALDUP + nValor
	SA1->A1_SALDUPM :=	SA1->A1_SALDUPM + nValor
	MsUnlock()
Endif

RestArea(aAreaSA1)

DbSelectArea(cAlias)
dbSetOrder(nIndex)
dbGoTo(nRecno)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ KX172LEG   | Autor ณ Marco Aurelio       ณ Data ณ08/12/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Exibe uma legenda contendo as descricoes das cores dos     ณฑฑ
ฑฑณ          ณ status dos orcamentos.                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ KX172LEG()                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KX172LEG()

Local aLegenda := { 	{"BR_VERDE"   ,OemToAnsi(STR0054)},;	//"Titulo em Aberto"
                     {"BR_VERMELHO",OemToAnsi(STR0055)},;	//"Titulo Baixado"
                     {"BR_AZUL"    ,OemToAnsi(STR0056)}}		//"Titulo Gerado por Baixa"

BrwLegenda(OemToAnsi(STR0001),OemToAnsi(STR0053),aLegenda)	//"Baixa de Tํtulos" ### "Legenda"

Return .T.
