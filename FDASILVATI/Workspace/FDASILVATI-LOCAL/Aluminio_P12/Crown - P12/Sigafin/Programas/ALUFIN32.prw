#Include "PROTHEUS.CH"
#include "Font.ch"
#INCLUDE "avprint.ch"

#xtranslate TRACO_BOLD1  => oPrn:Line( _nLi - 1 , 10 , _nLi - 1 , 3000 ) ;
; oPrn:Line( _nLi     , 10 , _nLi     , 3000 ) ;
; oPrn:Line( _nLi + 1 , 10 , _nLi + 1 , 3000 )

#xtranslate TRACO_NORMAL => oPrn:Line( _nLi     , 10 , _nLi     , 3000 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN32 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 12/03/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica de impressao do historico da Aplicacao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Fonte ALUFIN30        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³27/12/13³ Chamado 285690 - Criada a funcao FIN32EXC que³±±
±±³               ³        ³exporta os dados para excel tanto na aplicacao³±±
±±³               ³        ³quanto no emprestimo 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³06/10/14³ Chamado 290284 - Acrescentar informações na  ³±±
±±³               ³        ³exportação dos dados em excel.                ³±±
±±³               ³09/10/14³Correção da conversão de String para Valor.   ³±±
±±³               ³12/11/14³Alterado o calculo para considerar a ultima   ³±±
±±³               ³        ³taxa do mes.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN32(_aDados)

//Variaveis Locais
Local _cTitulo 	:= OemToAnsi("Demonstrativo do Contrato")

//Funcao para leitura e impressao
Processa({|| ALF32RUN(_aDados) }, _cTitulo )

//Fecha o objeto oDlg
oDlg:End()

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALF32RUN ³ Autor ³ Felipe Geraldo        ³ Data ³ 12/03/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relatorio 				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ALUFIN32													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ALF32RUN(_aDados)

//Variaveis Privadas
Private _nPag := 0
Private _nLi  := 5000

//Formato do Relatorio
oPrn:= TMSPrinter():New("Relatório de Movimentação do Contrato")
oPrn:SetLandscape()         //SetPorTrait - SetLandscape()
oPrn:Setup()

//Inicializa as fontes
oFont1  := TFont():New("Arial"      ,9,05,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2  := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3  := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4  := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
oFont5  := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

//Regua de Processamento
ProcRegua(Len(_aDados))

//Le os registros
For _nI:=1 To Len(_aDados)
	
	//Incrementa a regua
	IncProc( "Aguarde... Imprimindo as Movimentações!!!" )
	
	//Quebra de Pagina
	If  _nLi > 2000
		oPrn:EndPage()
		ImpCabec()
		_nLi += 50
	EndIf
	
	//Linhas
	oPrn:Say( _nli , 210 , DtoC(_aDados[_nI,1])    , oFont1 ) //Data
	oPrn:Say( _nli , 410 , Alltrim(_aDados[_nI,2]) , oFont1 ) //Saldo Inicial
	oPrn:Say( _nli , 710 , Alltrim(_aDados[_nI,3]) , oFont1 ) //Resgate Principal
	oPrn:Say( _nli ,1010 , Alltrim(_aDados[_nI,4]) , oFont1 ) //Resgate Juros
	oPrn:Say( _nli ,1310 , Alltrim(_aDados[_nI,5]) , oFont1 ) //Resgate IR
	oPrn:Say( _nli ,1610 , Alltrim(_aDados[_nI,6]) , oFont1 ) //Resgate IOF
	oPrn:Say( _nli ,1910 , Alltrim(_aDados[_nI,7]) , oFont1 ) //Rendimento
	oPrn:Say( _nli ,2210 , Alltrim(_aDados[_nI,8]) , oFont1 ) //Saldo Bruto
	oPrn:Say( _nli ,2510 , Alltrim(_aDados[_nI,9]) , oFont1 ) //IOF
	oPrn:Say( _nli ,2710 , Alltrim(_aDados[_nI,10]), oFont1 ) //IR
	oPrn:Say( _nli ,2910 , Alltrim(_aDados[_nI,11]), oFont1 ) //Saldo Final
	_nLi += 35

Next

//Encerra a ultima pagina e mostra o relatorio
oPrn:EndPage()
oPrn:Preview()

//Encerra os objetos fontes
oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpCabec ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCabec()

//Inicia nova Pagina
oPrn:StartPage()

//Atualiza variaveis
_nPag += 1
_nli  := 10

//Cabeçalho
oPrn:SayBitmap(_nli,200,"LGRL99.BMP" , 250, 050)
oPrn:Say( _nli , 1000 , " C O N T R O L E   D E   A P L I C A Ç Ã O"    , oFont2 )
oPrn:Say( _nli , 2900 , "PAG........:"                                  , oFont1 )
oPrn:Say( _nli , 3050 , STRZERO(_nPag,3)                                , oFont1 )
_nli += 70
oPrn:Say( _nli , 200   , SM0->M0_NOMECOM                                , oFont1 )
oPrn:Say( _nli , 2900 , "Emissão: "   + DTOC(dDataBase)                 , oFont1 )
_nLi += 70
oPrn:Say( _nli , 200  , "Aplicação: " + SEH->EH_NUMERO                  , oFont1 )
oPrn:Say( _nli , 500  , "Tipo: "      + SEH->EH_TIPO                    , oFont1 )
oPrn:Say( _nli , 800  , "Banco: "     + SEH->EH_NBANCO                                            , oFont1 )
oPrn:Say( _nli ,1100  , "Valor Aplicado: " + "R$ " + Transform(SEH->EH_VALOR, "@E 99,999,999.99") , oFont1 )
oPrn:Say( _nli ,2900  , "ALUFIN32.PRW"                                                             , oFont1 )
_nLi += 30

//Caixas
oPrn:Box(_nLi , 0200, _nLi+2060, 3100)
oPrn:Box(_nLi+60 , 0200, _nLi+2060, 3100)
_nli += 20

//Label
oPrn:Say( _nli , 210 , "Data"            , oFont1 )
oPrn:Say( _nli , 410 , "Saldo Inicial"   , oFont1 )
oPrn:Say( _nli , 710 , "Rsgt. Principal" , oFont1 )
oPrn:Say( _nli ,1010 , "Rsgt. Juros"     , oFont1 )
oPrn:Say( _nli ,1310 , "Rsgt. IR"        , oFont1 )
oPrn:Say( _nli ,1610 , "Rsgt. IOF"       , oFont1 )
oPrn:Say( _nli ,1910 , "Rendimento"      , oFont1 )
oPrn:Say( _nli ,2210 , "Saldo Bruto"     , oFont1 )
oPrn:Say( _nli ,2510 , "IOF"             , oFont1 )
oPrn:Say( _nli ,2710 , "IR"              , oFont1 )
oPrn:Say( _nli ,2910 , "Saldo Final"     , oFont1 )
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN32EXC ³ Autor ³ Felipe Geraldo        ³ Data ³27/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta dados do contrato para Excel	                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FIN32EXC(_aItens,_cTipoCtr,_nMoeda,_nFolder)

//Variaveis locais
Local _aCabec := {}

Default _nFolder := 1

//Alex Borges 06/10/2014 - Chamado 290284 
If _cTipoCtr = "A"
	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
	   	MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf
	
	If _cTipoCtr == "A" //Aplicacao
		//Monta o cabecalho
		_aCabec := { "Data","Saldo Inicial","Resgate Principal","Resgate Juros","Resgate IR","Resgate IOF","Rendimento","Saldo Bruto","IOF","IR","Saldo Final"}
	Else //Emprestimo
		If _nMoeda = 1
			//Monta o cabecalho
			_aCabec := { "Data","Saldo Principal","Juros","Pagto Principal","Pagto Juros","Prestação Paga","Saldo Devedor","Desconto Sobre Juros","Total com Desconto"}	
		Else
			//Monta o cabecalho
			If _nFolder = 1 //Real
				_aCabec := { "Data","Saldo Princ.Ini.","Pagto Principal","Variação Cambial","Saldo Princ. Fin","Saldo Ini. Juros","Juros","IR","Comissão","Pagto Juros","Pagto IR","Pagto Comissão","VC Juros/IR/Comissão","Saldo Final Juros","Saldo Final Princ.+Juros","Desconto Sobre Juros","Total com Desconto"}
			Else //Dolar
				_aCabec := { "Data","Taxa Dólar","Principal","Juros","IR","Comissão","Pagto Principal","Pagto Juros","Pagto IR","Pagto Comissao","Saldo Final Princ." }
			EndIf
		EndIf
	EndIf
	//Abre MSExcel com os dados
	DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 
Else
	// Ira exportar para o Excel com informações a mais caso for emprestimos.
	nVlrVC := _aItens[Len(_aItens)][4] // Variacao Cambial
	nVlrAb := _aItens[Len(_aItens)][5] // Vlr em Aberto
	cCabec := "Numero;"+SEH->EH_NUMERO+";"+CHR(13)+CHR(10)
	cCabec += "Inst. Financ.;"+SEH->EH_NBANCO+";"+CHR(13)+CHR(10)
	cCabec += "Taxa Nominal;"+Transform(SEH->EH_TAXA,PesqPict("SEH","EH_TAXA"))+";"+CHR(13)+CHR(10)
	cCabec += "Dt. Operacao;"+DTOC(SEH->EH_DATA)+";"+CHR(13)+CHR(10)
	If _nMoeda <> 1 .AND. _nFolder = 1 
		nVlrOper   := SEH->EH_VALOR * SEH->EH_A_TXMOE 
		cCabec += "Vlr. Operacao R$;"+Transform(nVlrOper,PesqPict("SEH","EH_VALOR"))+";"+CHR(13)+CHR(10)
	Else
		nVlrOper   := SEH->EH_VALOR
	EndIf*/
	cCabec += "Vlr. Operacao US$;"+Transform(SEH->EH_VALOR,PesqPict("SEH","EH_VALOR"))+";"+CHR(13)+CHR(10)
	nQtdParTot :=FIN32PARC("0")
	cCabec += "Total Parcelas;"+cValToChar(nQtdParTot)+";"+CHR(13)+CHR(10)
	cCabec += CHR(13)+CHR(10)
	//Efetua os calculos
	nQtdParAb  := FIN32PARC("1")
	nVlrAber   := VAL(strtran(strtran(nVlrAb,".",""),",",".")) // Alex Borges - 09/10/2014 - Chamado 290284
	nVlrAber1  := (SEH->EH_VALOR / nQtdParTot) * nQtdParAb
	nQtdParC   := FIN32PARC("2")
	nVlrCurto  := (VAL(strtran(strtran(nVlrAb,".",""),",",".")) / nQtdParAb) * nQtdParC
	nQtdParL   := FIN32PARC("3") 
	nVlrLongo  := (VAL(strtran(strtran(nVlrAb,".",""),",",".")) / nQtdParAb) * nQtdParL
	nVlrVCCur  := (VAL(strtran(strtran(nVlrVC,".",""),",","."))/nQtdParAb)* nQtdParC
	nVlrVCLon  := (VAL(strtran(strtran(nVlrVC,".",""),",","."))/nQtdParAb)* nQtdParL
	nVlrVCCur1 := (SEH->EH_VALOR/nQtdParTot)* nQtdParC
	nVlrVCLon1 := (SEH->EH_VALOR/nQtdParTot)* nQtdParL
	//exporta informações diferentes caso o usuario selecionar a moeda "R$" para exportar em Excel
	If _nMoeda <> 1 .AND. _nFolder = 1        
		// Considera a taxa da ultima moeda do mes
		// Alex Borges - 12/11/2014 - Chamado 290284
		nDolar := RecMoeda(LastDate(ddatabase),_nMoeda)
		cCabec += ";R$/US$;"+Transform(nDolar,PesqPict("SEH","EH_A_TXMOE"))+";"+CHR(13)+CHR(10)    
		cCabec += ";US$;R$;Variacao Cambial;Parcelas em Aberto;"+CHR(13)+CHR(10)    
		cCabec += "Parcelas em Aberto;"+Transform(nVlrAber1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrAber1*nDolar,PesqPict("SEH","EH_VALOR"))+";"+nVlrVC+";"+cValToChar(nQtdParAb)+";"+CHR(13)+CHR(10)
	    cCabec += "Curto Prazo;"+Transform(nVlrVCCur1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCCur1*nDolar,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCCur,PesqPict("SEH","EH_VALOR"))+";"+cValToChar(nQtdParC)+";"+CHR(13)+CHR(10)
		cCabec += "Longo Prazo;"+Transform(nVlrVCLon1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCLon1*nDolar,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCLon,PesqPict("SEH","EH_VALOR"))+";"+cValToChar(nQtdParL)+";"+CHR(13)+CHR(10)
		
		/*cCabec += ";R$/US$;"+Transform(((val(strtran(strtran(_aItens[Len(_aItens)][2],".",""),",","."))+val(strtran(strtran(nVlrVC,".",""),",",".")))/nVlrAber1),PesqPict("SEH","EH_A_TXMOE"))+";"+CHR(13)+CHR(10)    
		cCabec dd+= ";US$;R$;Variacao Cambial;Parcelas em Aberto;"+CHR(13)+CHR(10)    
		cCabec += "Parcelas em Aberto;"+Transform(nVlrAber1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrAber,PesqPict("SEH","EH_VALOR"))+";"+nVlrVC+";"+cValToChar(nQtdParAb)+";"+CHR(13)+CHR(10)
	    cCabec += "Curto Prazo;"+Transform(nVlrVCCur1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrCurto,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCCur,PesqPict("SEH","EH_VALOR"))+";"+cValToChar(nQtdParC)+";"+CHR(13)+CHR(10)
		cCabec += "Longo Prazo;"+Transform(nVlrVCLon1,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrLongo,PesqPict("SEH","EH_VALOR"))+";"+Transform(nVlrVCLon,PesqPict("SEH","EH_VALOR"))+";"+cValToChar(nQtdParL)+";"+CHR(13)+CHR(10)*/ // Alex Borges - 12/11/2014 - Chamado 290284
	Else
   		cCabec += "Parcelas em Aberto;"+cValToChar(nQtdParAb)+";"+Transform(nVlrAber,PesqPict("SEH","EH_VALOR"))+";"+CHR(13)+CHR(10)
   		cCabec += "Curto Prazo;"+cValToChar(nQtdParC)+";"+Transform(nVlrCurto,PesqPict("SEH","EH_VALOR"))+";"+CHR(13)+CHR(10)
		cCabec += "Longo Prazo;"+cValToChar(nQtdParL)+";"+Transform(nVlrLongo,PesqPict("SEH","EH_VALOR"))+";"+CHR(13)+CHR(10)
	EndIf
	cCabec += CHR(13)+CHR(10) 
	If _nMoeda = 1
		//Monta o cabecalho
		cCabec += "Data;Saldo Principal;Juros;Pagto Principal;Pagto Juros;Prestação Paga;Saldo Devedor;Desconto Sobre Juros;Total com Desconto;"
	Else
		//Monta o cabecalho
		If _nFolder = 1 //Real
			cCabec += "Data;Saldo Princ.Ini.;Pagto Principal;Variação Cambial;Saldo Princ. Fin;Saldo Ini. Juros;Juros;IR;Comissão;Pagto Juros;Pagto IR;Pagto Comissão;VC Juros/IR/Comissão;Saldo Final Juros;Saldo Final Princ.+Juros;Desconto Sobre Juros;Total com Desconto;"
		Else //Dolar
			cCabec += "Data;Taxa Dólar;Principal;Juros;IR;Comissão;Pagto Principal;Pagto Juros;Pagto IR;Pagto Comissao;Saldo Final Princ.;"
		EndIf
	EndIf
    cCabec += CHR(13)+CHR(10)

	// Usuario selecionara onde deseja salvar o arquivo
	CDIRPAD	 := ""
	CCAMINHO := cGetFile(CDIRPAD, "Selecione o diretório para salvar o arquivo CSV...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
	
	If Empty(CCAMINHO)
		Return
	EndIf
	
	cNomeRel := CCAMINHO+"FIN32_"+SEH->EH_NUMERO+".CSV"
	nHdl    := fCreate(cNomeRel)
	If fWrite(nHdl,cCabec,Len(cCabec)) != Len(cCabec)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			Return
		Endif
	Else
		//Grava os itens
		For i:= 1 To Len(_aItens)
			IncProc( "Exportando dados...")
			
			cString := ""
			For x := 1 To Len(_aItens[i])
				cCampo := _aItens[i][x]
				
				If ValType(cCampo) = 'D'
					cCampo := dToc(cCampo)
				ElseIf ValType(cCampo) = 'N'
				    cCampo := cValToChar(cCampo)
				EndIf
				
				cString +=cCampo+";"				
			Next x
			cString += +CHR(13)+CHR(10)
			
			If fWrite(nHdl,cString,Len(cString)) != Len(cString)
				If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
					Exit
				Endif
		   	Endif  
		Next i
	EndIf
	fClose(nHdl)
	
	If ! ApOleClient( 'MsExcel' )
   		MsgAlert('Falha ao Abrir Excel') //
		Return
	EndIf
	
	IncProc( "Abrindo Planilha...")		
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( cNomeRel) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
	
EndIf	


Return


Static Function FIN32PARC(cTipo)
/* 
0 - Total de parcelas
1 - Parcelas em Aberto
2 - Parcelas em Aberto Curto Prazo
3 - Parcelas em Aberto Longo Prazo
*/

nParcela := 0

cQuery := " SELECT Count(*) QTD_PARC "
cQuery += "  FROM "+RetSqlName("PC1") 
cQuery += " WHERE PC1_FILIAL = '"+xFilial("PC1")+"' "
cQuery += "   AND PC1_A_NUM  = '"+SEH->EH_NUMERO+SEH->EH_REVISAO+"' " 
If cTipo <> '0'
	cQuery += "   AND PC1_A_DTBX = ' ' "
EndIf
cQuery += "   AND D_E_L_E_T_ <> '*' "
If cTipo = '2'
	cQuery += "   AND PC1_A_VENC <= '"+dTos(dDatabase+365)+"' "
ElseIf cTipo = '3'
	cQuery += "   AND PC1_A_VENC > '"+dTos(dDatabase+365)+"' "
EndIf

_cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), "TMPX", .F., .T. )

//Define a quantidade de parcelas em aberto
TMPX->(DbGoTop())
While TMPX->(!EOF())
	nParcela := TMPX->QTD_PARC 
	TMPX->(dbSkip())
EndDo
TMPX->(dbCloseArea()) 


Return nParcela
