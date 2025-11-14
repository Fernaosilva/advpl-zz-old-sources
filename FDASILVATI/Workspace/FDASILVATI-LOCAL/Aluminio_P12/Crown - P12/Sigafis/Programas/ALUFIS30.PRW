#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFIS30  º Autor ³ Luis Alberto       º Data ³  22/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera registros na tabela CFD -Ficha controle importacao.   º±±
±±º          ³                                                            º±±
±±º          ³ Chamado 269197                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Fiscal                                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³24/09/13³269197  ³Considerar apenas os produtos com codigo³±±
±±³            ³        ³        ³de origem 5(NACIONAL-MERC/BEM COM CONT  ³±±
±±³            ³        ³        ³DE IMPORT INF OU IGUAL A 40%            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³24/09/13³269197  ³Correcao no calculo do mes/ano          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³24/09/13³269197  ³Excluir registros apenas sem codigo da  ³±±
±±³            ³        ³        ³FCI.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³01/10/13³269197  ³Incluida pergunta mv_par09 com opcao    ³±±
±±³            ³        ³        ³para gravar o codigo da FCI do periodo  ³±±
±±³            ³        ³        ³anterior ou deixar o codigo em branco.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIS30()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cdesc1       := "Este programa tem como objetivo criar registro na  "
Local _cdesc2       := "tabela CFD -Ficha de conteudo de importacao                 "
Local _cdesc3       := " "
Local _cPict        := ""
Local _ctitulo       := "Geracao tabela CFD-Ficha de conteudo de importacao "
Local _nLin         := 80
Local _cCabec1       := ""
Local _cCabec2       := ""
Local _aOrd := {}
Private _cCabec      := ""
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private _CbTxt      := ""
Private _climite     := 132
Private _cTamanho    := "G"
Private _cnomeprog   := "ALUFIS30" // Coloque aqui o nome do programa para impressao no cabecalho
Private _nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private _cPerg      := "ALUFIS30"
Private _cbtxt      := Space(10)
Private _cbcont     := 00
Private m_pag      := 01
Private _wnrel      := "ALUFIS30" // Coloque aqui o nome do arquivo usado para impressao em disco

Private _cString := "CFD"

dbSelectArea("CFD")
dbSetOrder(1)

VerPerg()
pergunte(_cPerg,.F.)

Private _apos        := {}
Private _aDados      := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_wnrel := SetPrint(_cString,_cnomeprog,_cPerg,@_ctitulo,_cdesc1,_cdesc2,_cdesc3,.F.,_aOrd,.T.,_cTamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
	Return
Endif

_nTipo := If(aReturn[4]==1,15,18)

//Alberto - 01/10/13- Inclusao do campo do codigo da FCI
_cCabec := "Filial;Periodo Calculo;Periodo Venda;Codigo;Descricao;Valor Parc Imp;Valor Saida IE;Conteudo Importacao;Data;Doc;Quantidade;Valor;ICMS;CFOP;CST;Tabela Preco;Cliente;Estado;Codigo FCI"

		   //0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
           //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_cCabec1 := "Filial Per Cal Per Ven Codigo          Descricao                       Valor Parc Imp Valor Saida IE Cont.Importacao Data NF  DOC       Quantidade   Valor          ICMS CFOP CST Tabela Cliente Estado Codigo FCI"
//           xx      99/9999 99/9999 xxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 999,999,999.99 999,999,999.99 999,999,999.99  99/99/99 999999999 9,999,999.99 999,999,999.99 99   9999 999 xxx    xxxxxx  xx     XXXXXXXXXXXXXXXXXXXX  
_apos :=    {00,    08,     16,     24,             40,                            71,            86,            101,            117,    126,      136,         149,           164, 169, 174,178,   185,    193,  200 }
//            1            2         3                                         4                     5                   6                    7                  8     					9
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin) },_ctitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin)

Local nOrdem,_cQuery

Private _aAux := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta os registros existentes por data                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Dbselectarea("CFD")
Dbsetorder(1) //CFD_PERCAL+CFD_PERVEN+CFD_COD

//Alberto - 24/09/13-Correcao no calculo do mes/ano
_nAnoRef := RetYear(Alltrim(Str(Year(MV_PAR01))),StrZero( Month(MV_PAR01),2),1)  
_nMesRef := RetYear(Alltrim(Str(Year(MV_PAR01))),StrZero( Month(MV_PAR01),2),2) 

//Alberto - 01/10/13-Calculo do periodo anterior
_nAnoAnt := RetAnt(_nAnoRef,_nMesRef,1)  
_nMesAnt := RetAnt(_nAnoRef,_nMesRef,2) 
_cPerAnt := _nMesAnt+_nAnoAnt

_cPerCal := _nMesRef+_nAnoRef
//_nMesRef := Month(MV_PAR01)
_cPerVen := StrZero(Month(MV_PAR01),2)+StrZero(Year(MV_PAR01),4)

Dbseek(xfilial("CFD")+_cPerCal, .T. )
While !eof() .and. CFD_FILIAL+CFD->CFD_PERCAL = xfilial("CFD")+_cPerCal
    //Alberto -24/09/13-Excluir apenas os registros sem codigo FCI
    If empty(CFD_FCICOD)
		RecLock("CFD", .f.)
		dbDelete()
		MSUnlock()
    Endif
	dbskip()
Enddo


dbSelectArea("SB1")
dbSetorder(1)
Dbseek(xfilial("SB1")+MV_PAR03,.T.)

While !eof() .and. SB1->B1_FILIAL+SB1->B1_COD <= XFILIAL("SB1")+MV_PAR04
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif

    //Alberto - 24/09/13- Nao processar registros como o codigo de origem diferente de 5
	If SB1->B1_ORIGEM <>'5'
		dbskip()
		loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(_ctitulo,_cCabec1,_cCabec2,_cnomeprog,_cTamanho,_nTipo)
		_nLin := 08
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o produto esta na tabela de preco                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_lprocessa :=.f.
	Dbselectarea("SZS")
	Dbsetorder(2)
	If Dbseek(xfilial("SZS")+SB1->B1_COD)
		While !eof()  .AND. ZS_FILIAL+ZS_CODPRO = XFILIAL("SZS")+SB1->B1_COD
			//Verifica data da tabela de preco
			Dbselectarea("SZR")
			Dbseek(xfilial("SZR")+SZS->ZS_CODTAB)
			If found()
				If SZR->ZR_DATADE >= MV_PAR05 .AND. SZR->ZR_DATAATE <= MV_PAR06
					_lprocessa :=.t.
					exit
				Endif
			Endif
			Dbselectarea("SZS")
			dbskip()
		Enddo
	Endif
	
	dbSelectArea("SB1")
	If !_lprocessa
		dbskip()
		loop
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MONTA ARQUIVO DE TRABALHO ATRAVES DE QUERY                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cMV_FCIVE  	:= GetNewPar("MV_FCIVE"	,"")	//CFOPS de venda operacoes interestaduais
	MQUERYCFD(SB1->B1_COD,_cMV_FCIVE) //Retorna as notas fiscais com saidas interestaduais
	
	dbSelectArea("TRBCFD")
	TRBCFD->(dbgotop())
	If eof()
		//Se nao retornou nenhum registro com a saida interestadual, pesquisa com saida estaduais
		_cMV_FCIVI  	:= GetNewPar("MV_FCIVI"	,"")	//CFOPS de venda operacoes estaduais
		MQUERYCFD(SB1->B1_COD,_cMV_FCIVI )
		
	Endif
	
	dbSelectArea("TRBCFD")
	TRBCFD->(dbgotop())
	If eof()  
		//Se nao encontrou nota de saida calcula valor da saida estimado pela tabela de preco
	    _cEstCli    := GetAdvFVal("SA1","A1_EST",XFILIAL("SA1")+SZR->ZR_CLIENTE+SZR->ZR_LOJACLI,1,"")  //Estado do cliente
        _cEStCrown  := GetMv('MV_ESTADO')  //Estado da filial
		_nICMPAD	:= GetMv('MV_ICMPAD')  //Aliquota interna do estado na filial
        _cEstNorte  := GetMv('MV_NORTE')  //Estados do norte nordeste
        _nAliqICMS  := 0
        If _cEStCli = _cEstCrown
	        _nAliqICMS  := _nICMPAD
	    Elseif _cEstCrown $ 'SP/PR' //Se a filial for Cabreuva ou Ponta Grossa
            If _cEstcli $ _cEstNorte	        
		        _nAliqICMS  := 7
		    Else
		        _nAliqICMS  := 12
		    Endif
	    Elseif _cEstCrown $ 'SE/AM' //Se a filial for Estancia ou Manaus
		        _nAliqICMS  := 12
        Endif
        _nUnit := SZS->ZS_PRCVEN *((100-_nAliqICMS)/100)

        //Alberto - 01/10/13- Obtem o codigo da FCI do periodo anterior 
        If mv_par09 = 2   
		    _cFciAnt    := GetAdvFVal("CFD","CFD_FCICOD",XFILIAL("CFD")+SB1->B1_COD+_cPerAnt,2,"")  //Codigo da FCI periodo anterior
        Else
		    _cFciAnt    := " "
        Endif
			@_nLin,_apos[1] PSAY SZS->ZS_FILIAL
			@_nLin,_apos[2] PSAY _cPerCal
			@_nLin,_apos[3] PSAY _cPerVen
			@_nLin,_apos[4] PSAY SB1->B1_COD
			@_nLin,_apos[5] PSAY SUBSTR(SB1->B1_DESC,1,30)
			@_nLin,_apos[6] PSAY MV_PAR08 PICTURE  "@E 999,999,999.99"
			@_nLin,_apos[7] PSAY _nUnit PICTURE  "@E 999,999,999.99"
			@_nLin,_apos[8] PSAY (MV_PAR08/_nUnit)*100 PICTURE  "@E 999,999,999.99"
			
			@_nLin,_apos[9] PSAY DTOC(SZR->ZR_DATAATE) PICTURE "@D"
			@_nLin,_apos[10] PSAY " "
			@_nLin,_apos[11] PSAY 0  PICTURE "@E 999,999.99"
			@_nLin,_apos[12] PSAY SZS->ZS_PRCVEN  PICTURE "@E 999,999,999.99"
			@_nLin,_apos[13] PSAY _nAliqICMS   PICTURE "@E 99"
			@_nLin,_apos[14] PSAY " "
			@_nLin,_apos[15] PSAY " "
			@_nLin,_apos[16] PSAY SZS->ZS_CODTAB
			@_nLin,_apos[17] PSAY SZR->ZR_CLIENTE
			@_nLin,_apos[18] PSAY _cEstCli
			//Alberto - 01/10/13- Inclusao do campo do codigo da FCI
			@_nLin,_apos[19] PSAY _cFciAnt
			
			_nLin := _nLin + 1 // Avanca a linha de impressao
			
			aadd(_aDados,{SZS->ZS_FILIAL,;
			_cPerCal,;
			_cPerVen,;
			SB1->B1_COD,;
			SB1->B1_DESC,;
			mv_par08,;
			_nUnit,;
			(MV_PAR08/_nUnit)*100,;
			DTOC(SZR->ZR_DATAATE),;
			" ",;
			0,;
			SZS->ZS_PRCVEN,;
			_nAliqICMS,;
			" ",;
			" ",;
			SZS->ZS_CODTAB,;
			SZR->ZR_CLIENTE,;
			_cEstCli,;
			_cFciAnt})
			
		Dbselectarea("CFD")
		Dbsetorder(2)

        
        If !Dbseek(xfilial("CFD")+SB1->B1_COD+_cPerCal)
			If RecLock("CFD",.T.)
				CFD->CFD_FILIAL  := xFilial("CFD")
				CFD->CFD_PERCAL  := _cPerCal
				CFD->CFD_PERVEN  := _cPerVen
				CFD->CFD_COD     := SB1->B1_COD
				CFD->CFD_VPARIM  := MV_PAR08
				CFD->CFD_VSAIIE  := _nUnit
				CFD->CFD_CONIMP  := (MV_PAR08/_nUnit)*100
				CFD->CFD_FCICOD  := _cFciAnt  //Alberto - 01/10/13- Grava o codigo da FCI do periodo anterior se existir
				MsUnlock()
			Endif
		Endif
	Else
		_cQuebra:=StrZero(Month(STOD(TRBCFD->D2_EMISSAO)),2)+StrZero(Year(STOD(TRBCFD->D2_EMISSAO)),4)
		_nValor:=0
		_nQtde :=0
		_nUnit :=0
		
		While !TRBCFD->(EOF()) .and. _cQuebra = StrZero(Month(STOD(TRBCFD->D2_EMISSAO)),2)+StrZero(Year(STOD(TRBCFD->D2_EMISSAO)),4)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o cancelamento pelo usuario...                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If lAbortPrint
				@_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
				Exit
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do relatorio. . .                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
				Cabec(_ctitulo,_cCabec1,_cCabec2,_cnomeprog,_cTamanho,_nTipo)
				_nLin := 08
			Endif
			
			_nValor += TRBCFD->D2_TOTAL - TRBCFD->D2_VALICM
			_nQtde  += TRBCFD->D2_QUANT
			_nUnit :=  (TRBCFD->D2_TOTAL - TRBCFD->D2_VALICM) / TRBCFD->D2_QUANT
			//		_cDesc:= GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCFD->D2_COD,1,"")
			//_cQuery := " SELECT D2_FILIAL,D2_COD,D2_QUANT,D2_PRCVEN,D2_TOTAL,D2_VALIPI,D2_VALICM,D2_CF,D2_IPI,D2_PICM,D2_EMISSAO,D2_TIPO,D2_VALBRUT "
	
	        //Alberto - 01/10/13- Obtem o codigo da FCI do periodo anterior 
    	    If mv_par09 = 2   
			    _cFciAnt    := GetAdvFVal("CFD","CFD_FCICOD",XFILIAL("CFD")+SB1->B1_COD+_cPerAnt,2,"")  //Codigo da FCI periodo anterior
	        Else
			    _cFciAnt    := " "
        	Endif
			
			@_nLin,_apos[1] PSAY TRBCFD->D2_FILIAL
			@_nLin,_apos[2] PSAY _cPerCal
			@_nLin,_apos[3] PSAY _cPerVen
			@_nLin,_apos[4] PSAY TRBCFD->D2_COD
			@_nLin,_apos[5] PSAY SUBSTR(SB1->B1_DESC,1,30)
			@_nLin,_apos[6] PSAY MV_PAR08 PICTURE  "@E 999,999,999.99"
			@_nLin,_apos[7] PSAY _nUnit PICTURE  "@E 999,999,999.99"
			@_nLin,_apos[8] PSAY (MV_PAR08/_nUnit)*100 PICTURE  "@E 999,999,999.99"
			
			@_nLin,_apos[9] PSAY DTOC(STOD(TRBCFD->D2_EMISSAO)) PICTURE "@D"
			@_nLin,_apos[10] PSAY TRBCFD->D2_DOC
			@_nLin,_apos[11] PSAY TRBCFD->D2_QUANT  PICTURE "@E 999,999.99"
			@_nLin,_apos[12] PSAY TRBCFD->D2_TOTAL  PICTURE "@E 999,999,999.99"
			@_nLin,_apos[13] PSAY TRBCFD->D2_PICM   PICTURE "@E 99"
			@_nLin,_apos[14] PSAY TRBCFD->D2_CF
			@_nLin,_apos[15] PSAY TRBCFD->D2_CLASFIS
			//Alberto - 01/10/13- Inclusao do campo do codigo da FCI
			@_nLin,_apos[19] PSAY _cFciAnt
			
			_nLin := _nLin + 1 // Avanca a linha de impressao
			
			aadd(_aDados,{TRBCFD->D2_FILIAL,;
			_cPerCal,;
			_cPerVen,;
			TRBCFD->D2_COD,;
			SB1->B1_DESC,;
			mv_par08,;
			_nUnit,;
			(MV_PAR08/_nUnit)*100,;
			DTOC(STOD(TRBCFD->D2_EMISSAO)),;
			TRBCFD->D2_DOC,;
			TRBCFD->D2_QUANT,;
			TRBCFD->D2_TOTAL,;
			TRBCFD->D2_PICM,;
			TRBCFD->D2_CF,;
			TRBCFD->D2_CLASFIS,;
			" ",;
			" ",;
			" ",;
			_cFciAnt})
			
			TRBCFD->(dbskip())
			
		End
		//Imprime o total e grava o registro na tabela CFD
		_nUnit :=  _nValor / _nQtde
		@_nLin,_apos[1] PSAY 'Total'
		@_nLin,_apos[6] PSAY MV_PAR08 PICTURE  "@E 999,999,999.99"
		@_nLin,_apos[7] PSAY _nUnit   PICTURE  "@E 999,999,999.99"
		@_nLin,_apos[8] PSAY (MV_PAR08/_nUnit)*100   PICTURE  "@E 999,999,999.99"
		@_nLin,_apos[11] PSAY _nQtde  PICTURE  "@E 999,999.99"
		@_nLin,_apos[12] PSAY _nValor PICTURE  "@E 999,999,999.99"
		_nLin := _nLin + 2 // Avanca a linha de impressao
		
		Dbselectarea("CFD")
		Dbsetorder(2)

        If !Dbseek(xfilial("CFD")+SB1->B1_COD+_cPerCal)
			If RecLock("CFD",.T.)
				CFD->CFD_FILIAL  := xFilial("CFD")
				CFD->CFD_PERCAL  := _cPerCal
				CFD->CFD_PERVEN  := _cPerVen
				CFD->CFD_COD     := SB1->B1_COD
				CFD->CFD_VPARIM  := MV_PAR08
				CFD->CFD_VSAIIE  := _nUnit
				CFD->CFD_CONIMP  := (MV_PAR08/_nUnit)*100
				CFD->CFD_FCICOD  := _cFciAnt  //Alberto - 01/10/13- Grava o codigo da FCI do periodo anterior se existir
				MsUnlock()
			Endif
		Endif
	Endif
	Dbselectarea("SB1")
	dbskip()
	
Enddo

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(_wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || ProcExQ(_aDados,_cCabec,1) } )
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±ÍÍ±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MQueryCFD ºAutor  ³Luis Alberto        º Data ³  05/07/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do Arquivo CFD                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MQueryCFD(_cCod,_cCFOP)

Local _cQuery := " "
Local _cContaini := MV_PAR03
Local _cContafim := MV_PAR04
_cMV_FCIALIQ	:= GetNewPar("MV_FCIALIQ"	,"")	//Aliquotas na venda que serao consideradas no processo


If SELECT("TRBCFD") <> 0
	TRBCFD->(dbCloseArea())
EndIf

If SELECT("TRBTEMP") <> 0
	TRBTEMP->(dbCloseArea())
EndIf


_cQuery := " SELECT D2_FILIAL,D2_COD,D2_QUANT,D2_PRCVEN,D2_TOTAL,D2_VALIPI,D2_VALICM,D2_CF,D2_IPI,D2_PICM,D2_EMISSAO,D2_TIPO,D2_VALBRUT,D2_DOC,D2_CF,D2_CLASFIS "
_cQuery += "   FROM "   +RETSQLNAME('SD2')+" SD2
_cQuery += " WHERE D2_FILIAL='"+xFilial("SD2")+"'"
_cQuery += "   AND D2_COD = '" + _cCod + "' "
_cQuery += "   AND D2_TIPO = 'N' "
//_cQuery += "   AND D2_CF IN ("+_cMV_FCIVE+_cMV_FCIVI+") "
_cQuery += "   AND D2_CF IN ("+_cCFOP+") "
_cQuery += "   AND D2_PICM IN ("+_cMV_FCIALIQ+") "
_cQuery += "   AND SD2.D_E_L_E_T_<>'*' "
_cQuery += " ORDER BY D2_EMISSAO DESC "

memowrite("ALUFIS30.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBCFD", .F.)

//_aStruct := dbStruct()
//_aStruct[4][3]:=30   //Alteracao do tamanho do campo CT2_VALOR
//_cArqOri := Criatrab(Nil,.F.)
//MsCreate(_cArqOri, _aStruct, 'DBFCDXADS')
//DBUseArea(.T., "DBFCDXADS",_cArqOri,"TRBCT2",.t.,.f.)

//DbSelectArea("TRBTEMP")
//DbGotop()
//While !Eof()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    ProcExQ³ Autor ³ Luis Alberto         ³ Data ³ 05-07-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcExQ(_aDados,_cCabec,_nOpcao)

LOCAL _cDirDocs   := MsDocPath()

Local _cArquivo := alltrim(MV_PAR07)
Local _cPath		:= AllTrim(GetTempPath())

Local _cFileName := Alltrim(MV_PAR07)
Local _cDirPad	 := ""

Local _oExcelApp
Local _nHandle
Local _cCrLf 	:= Chr(13) + Chr(10)
Local _nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

_cArquivo := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo EXCEL...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)

_cArquivo += _cFileName

_nHandle := MsfCreate(_cArquivo+".CSV",0)

If _nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
	//	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )
	
	fWrite(_nHandle,_cCabec)
	fWrite(_nHandle, _cCrLf ) // Pula linha
	
	For _nX := 1 to Len(_aDados)
		IncProc("Aguarde! Gerando arquivo de integração com Excel...")
		
		fWrite(_nHandle, Transform(_aDados[_nX,1],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,2],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,3],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,4],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,5],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,6],"@E 99,999,999,999.99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,7],"@E 99,999,999,999.99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,8],"@E 99,999,999,999.99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,9],"@D") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,10],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,11],"@E 99,999,999,999.99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,12],"@E 99,999,999,999.99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,13],"@E 99") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,14],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,15],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,16],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,17],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,18],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,19],"@!") + ";" )
		
		fWrite(_nHandle, _cCrLf ) // Pula linha
		
	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(_nHandle)
	
	alert("Gerada Planilha em " + _cArquivo)
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('Falha ao Abrir Excel') //
		Return
	EndIf
	
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( _cArquivo+".CSV" ) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo excel" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Verperg    ³ Autor ³ Luis Alberto         ³ Data ³ 05-07-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta pergunta no SX1                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerPerg()

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSx1(_cPerg,"01","Data de            ?","","","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Data ate           ?","","","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"03","Produto de         ?","","","mv_ch3","C",15,0,0,"G","","SB1","",,"mv_par03","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"04","Produto ate        ?","","","mv_ch4","C",15,0,0,"G","","SB1","",,"mv_par04","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"05","Data de tab preco  ?","","","mv_ch5","D",08,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"06","Data ate tab preco ?","","","mv_ch6","D",08,0,0,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"07","Nome Arquivo Excel ?","","","mv_ch7","C",20,0,0,"G","",""	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"08","Valor Parc Imp.    ?","","","mv_ch8","N",20,2,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"09","Codigo da FCI      ?","","","mv_ch9","N",01,0,0,"C","","   ","","","mv_par09","Novo","","","","Copia Mes Ant","","","","","","","","","","","",{"",""},{},{})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RetYear    ³ Autor ³ Luis Alberto         ³ Data ³ 24-09-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Retorna mes e ano                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RetYear( cAno , cMes, nTipo )
Local	cNwYear	:=	""
Default nTipo	:= 1

//----------------------------------------------------------------------
//  Caso esteja processando Novembro ou Dezembro, atualizo ano posterior
//----------------------------------------------------------------------
If nTipo == 1		// Ano
	If cMes $ "11/12"
		cNwYear	:=	Alltrim( Str( Val( cAno ) +1 ) )
	Else
		cNwYear	:=	cAno
	Endif
Else				// Mes
	If cMes = "11"
    	cNwYear	:= '01'
    	
	ElseIf cMes == "12"
    	cNwYear	:= '02'
			
	Else
		cNwYear	:=	StrZero( Val(cMes)+2, 2)
	Endif
EndIf

Return cNwYear

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RetAnt     ³ Autor ³ Luis Alberto         ³ Data ³ 01-10-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Retorna mes e ano anterior                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RetAnt( cAno , cMes, nTipo )
Local	cNwYear	:=	""
Default nTipo	:= 1

//----------------------------------------------------------------------
//  Caso esteja processando Novembro ou Dezembro, atualizo ano posterior
//----------------------------------------------------------------------
If nTipo == 1		// Ano
	If cMes $ "01"
		cNwYear	:=	Alltrim( Str( Val( cAno ) -1 ) )
	Else
		cNwYear	:=	cAno
	Endif
Else				// Mes
	If cMes = "01"
    	cNwYear	:= '12'
			
	Else
		cNwYear	:=	StrZero( Val(cMes)-1, 2)
	Endif
EndIf

Return cNwYear

