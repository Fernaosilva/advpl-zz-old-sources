#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM805.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GPEM805  บAutor  ณ Ademar Fernandes        บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de arquivo PDT                                          บฑฑ
ฑฑบ          ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  บฑฑ
ฑฑฬออออออออออออัออออออออัอออออออออออัออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador ณ Data   ณ BOPS/FNC  ณ  Motivo da Alteracao                     บฑฑ
ฑฑฬออออออออออออุออออออออุอออออออออออุออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบTiago Malta ณ06/08/10ณ017944/2010ณAlterado o uso do campo RA_ESTADO para    บฑฑ
ฑฑบ            ณ        ณ           ณo campo RA_CEP.                           บฑฑ
ฑฑบMarcelo     ณ25/11/10ณ025865/2010ณAjuste na geracao do arquivo REM opcao "I"บฑฑ
ฑฑบLeandro Dr. ณ05/03/12ณ     TEPWPHณAjuste na query de carga de horas do pontoบฑฑ
ฑฑณClaudinei S.ณ15/07/13ณ     THKSK5ณFoi retirado o espaco entre as colunas e  ณฑฑ
ฑฑณ            ณ        ณ           ณfoi incluido o Tipo 26 - Outras condicoes.ณฑฑ
ฑฑณM. Silveira ณ22/11/13ณ     THYGVHณAjustes p/ atender ao layout atual:       ณฑฑ
ฑฑณ            ณ        ณ           ณ* Retirada a validacao de Adm/Demitidos.  ณฑฑ
ฑฑณ            ณ        ณ           ณ* Pesquisar pela Filial correta conforme oณฑฑ
ฑฑณ            ณ        ณ           ณ  a alteracao durante o processamento.    ณฑฑ
ฑฑณ            ณ        ณ           ณ* Tratamento de horas extras por verbas p/ณฑฑ
ฑฑณ            ณ        ณ           ณ  ambientes que nao utilizam o Ponto.     ณฑฑ
ฑฑณ            ณ        ณ           ณ* Acumulacao dos valores de remuneracao.  ณฑฑ
ฑฑณ            ณ        ณ           ณ* Exibir a Msg apenas para os arquivo que ณฑฑ
ฑฑณ            ณ        ณ           ณ  estao sendo processados.                ณฑฑ
ฑฑณ            ณ        ณ           ณ* Considera as ausencias apenas que geram ณฑฑ
ฑฑณ            ณ        ณ           ณ  valores nos acumulados.                 ณฑฑ
ฑฑณ            ณ        ณ           ณ* Foi retirado o endereco da tabela SRA noณฑฑ
ฑฑณ            ณ        ณ           ณ  arquivo de dependentes (usa somente SRB)ณฑฑ
ฑฑณ            ณ        ณ           ณFoi implementada de query nos principais  ณฑฑ
ฑฑณ            ณ        ณ           ณleiautes para melhoria de performance.    ณฑฑ
ฑฑณM. Silveira ณ06/03/14ณ     TIIRJVณCorrecao no layout 14 para nao somar dadosณฑฑ
ฑฑณ            ณ        ณ           ณde funcionarios processados.              ณฑฑ
ฑฑศออออออออออออฯออออออออฯอออออออออออฯออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณR.Berti 	 ณ20/03/15ณ     TRGKNNณAjuste no leiaute 15, considerar ausenciasณฑฑ
ฑฑณ            ณ        ณ           ณda SR8 e nao dos acumulados (incapacidadesณฑฑ
ฑฑณ            ณ        ณ           ณpagas por ESSALUD nao geram movtos.na SRD)ณฑฑ
ฑฑณ            ณ        ณ           ณ(Replica de TQRENM)						ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPEM805()

Local aSays     := {}
Local aButtons  := {}
Local cPerg     := "GPM805"
Local cCadastro := STR0001	//"Arquivos PDT"
Local cDescr    := STR0002	//"Gera็ใo dos Arquivos do PDT Peru."

If !VerBasePDT()
    MsgInfo(OemToAnsi(STR0009))  //"Antes de prosseguir ้ necessแrio executar a atualiza็ao 'Geracao do arquivo PDT layout 12/2011', disponํvel para o m๓dulo SIGAGPE no compatibilizador RHUPDMOD."
    Return(.F.)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega as Perguntas                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX1->(dbSetOrder(1))
If !SX1->(dbSeek(cPerg))
	ValidPerg(cPerg)
EndIf
Pergunte(cPerg,.F.)

AADD(aSays, cDescr )

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.) } } )
AADD(aButtons, { 1,.T.,{|| If( GPM805Ok(), FechaBatch(), ) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GPM805Ok บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM805Ok()

Local aTabEmp   := {}

Local cEps    := ""
Local cRuc    := ""
Local cCodEst := ""
Local cTipEst := ""
Local cRisco  := ""
Local cDescr  := ""

Private aLogFile	:= {}
Private aLogTitle	:= {}
Private lGerou 		:= .F.
Private lErro		:= .F.
Private lTpCic		:= .F.
Private lCic		:= .F.
/*
Parametros da Rotina
MV_PAR01 - Data Base das Informacoes
MV_PAR02 - Diretorio a ser gravado os arquivos
MV_PAR03 - Opcoes a serem executadas
*/
If Empty(MV_PAR01) .OR. Empty(MV_PAR02) .OR. Empty(MV_PAR03)
	Alert(STR0003)	//"Preencher os Parametros"
	Return(.F.)
EndIf

Private dDataIni	:= FirstDate(MV_PAR01)
Private dDataFim	:= LastDate(MV_PAR01)
Private cAnoMesArq	:= AnoMes(MV_PAR01)

fRetTab(@aTabEmp,"S015",,,dDataBase)

If Len(aTabEmp) > 0
	cEps    := aTabEmp[5]
	cRuc    := aTabEmp[6]
	cCodEst := aTabEmp[9]
	cTipEst := aTabEmp[10]
	cRisco  := aTabEmp[11]
EndIf

nPOS := fPosTab("S027", cTipEst, "==", 04)
If nPOS > 0
	cDescr := fTabela("S027",nPOS,05)
EndIf

Processa( {|lEnd| GPM805Proc(cRuc,cCodEst,cTipEst,cRisco,cDescr), STR0001 })	//"Gerando Arquivos... Aguarde!"

If lGerou
	MsgInfo(STR0005)	//"PDT Gerado com Sucesso!!"
Else
	MsgInfo(STR0010) 	//"Nenhum arquivo gerado!"
EndIf

If Len(aLogFile) > 0
	aAdd(aLogTitle , STR0015 ) //'Se encontraron inconsistencias en la generaci๓n del PDT'
	
	fMakeLog(	{aLogFile}															,;	//Array que contem os Detalhes de Ocorrencia de Log
				aLogTitle															,;	//Array que contem os Titulos de Acordo com as Ocorrencias
				"GPM805"															,;	//Pergunte a Ser Listado
				.T.																	,;	//Se Havera "Display" de Tela
				NIL																	,;	//Nome Alternativo do Log
				CriaTrab( NIL , .F. )												,;	//Titulo Alternativo do Log
				"G"																	,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
				"L"																	,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
				NIL																	,;	//Array com a Mesma Estrutura do aReturn
				.F.																	 ;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
			 )
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPM805ProcบAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GPM805Proc(cRuc,cCodEst,cTipEst,cRisco,cDescr)

Local cDir		:= Alltrim(MV_PAR02)
Local cQbr		:= "|"
Local aTexto	:= {}
Local aTexto2	:= {}
Local aVrbPen	:= {}
Local aDadPen	:= {}
Local aTabRCC	:= {}
Local aTxtAux	:= {}
Local aTipoAus	:= {}
Local cFilHE	:= ""
Local cTipoAus	:= ""
Local cZona		:= ""
Local cTipoRes	:= ""
Local cTpSusp	:= ""
Local cMadreRes := ""
Local cHorNor	:= ""
Local cHorExt	:= ""
Local cMinNor	:= ""
Local cMinExt	:= ""
Local cOcupac	:= ""
Local cVbHorNor := ""
Local cVer5Cat	:= fCargaPd('1118')
Local lGrava	:= .F.
Local lDemAnoMes:= .T.
Local nX		:= 0
Local nDias		:= 0
Local nValor	:= 0
Local nPerc		:= 0
Local nHorNor	:= 0
Local nHorExt	:= 0
Local nMinExt	:= 0 
Local nFatorH	:= 0

PRIVATE cAliasSRA	:= "QSRA"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona as areas primarias                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("RGB")
dbSetOrder(1)
dbSelectArea("SRD")
dbSetOrder(1)
dbSelectArea("SRJ")
dbSetOrder(1)
dbSelectArea("SRQ")
dbSetOrder(1)
dbSelectArea("SRG")
dbSetOrder(1)
dbSelectArea("SRV")
dbSetOrder(1)
dbSelectArea("RCM")
dbSetOrder(1)
dbSelectArea("SRA")
dbSetOrder(1)

ProcRegua( ("SRA")->(RecCount()) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 1 - "Datos de Establecimientos Propios"								ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "1" $ MV_PAR03

	IncProc(STR0006+"1 (Establec. Propios...)")	//"Processando Estrutura "
	
	aTexto := {}
	cArquivo := "RP_" + cRuc + ".esp"

	/*Efetuado alteracao de acordo com resolucao ministerial 121-2011-TR - Enviado pela OAS */
	aAdd(aTexto,;
				AllTrim(cCodEst) + cQbr + 	  	/* 01 - Codigo do estabelecimento */ ;
				AllTrim(cRisco) + cQbr )		/* 02 - Centro de Riesgo */
	
	GerarArq( cArquivo , aTexto , cDir )
	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 2 - "Empleadores a quienes destaco o desplazo personal"	   			ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "2" $ MV_PAR03

	IncProc(STR0006+"2 (Empleadores a quienes...)")	//"Processando Estrutura "

	fCarrTab( @aTabRCC,'S045', MV_PAR01 , .T. )

   	aTexto 	:= {}
	aTexto2 := {}

	For nX := 1 to Len(aTabRCC)
		If aTabRCC[nX][8] == "S"
			aAdd(aTexto,AllTrim(aTabRCC[nX][6]) + cQbr +			/* 01 - RUC del empleador a quien destaco o desplazo personal*/;
						AllTrim(aTabRCC[nX][10]) + cQbr +			/* 02 - Servicio prestado al empleador al que destaco o desplazo personal*/;
						ConvData(aTabRCC[nX][11]) + cQbr +			/* 03 - Fecha de inicio de la prestaci๓n del servicio*/;
						ConvData(aTabRCC[nX][12]) + cQbr )			/* 04 - Fecha de fin de la prestaci๓n del servicio*/

			aAdd(aTexto2,AllTrim(aTabRCC[nX][6]) + cQbr +			/* 01 - RUC del empleador a quien destaco o desplazo personal*/;
						 AllTrim(aTabRCC[nX][7]) + cQbr +     		/* 02 - Codigo del establecimiento del empleador a donde destaco o desplazo personal.*/;
						 Iif(aTabRCC[nX][9]=="S","1","0") + cQbr )	/* 03 - Indicador si personal desarrollarแ actividad de riesgo SCTR.*/		
		EndIf	
	Next nX
	
	If !Empty(aTexto)
		cArquivo := "RP_" + cRuc + ".edd"
		GerarArq( cArquivo , aTexto , cDir )
		cArquivo := "RP_" + cRuc + ".ldd"
		GerarArq( cArquivo , aTexto2 , cDir )		
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 3 - "Empleadores que me destacan o desplazan personal"	   			ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "3" $ MV_PAR03

	IncProc(STR0006+"3 (Emp. que me dest...)")	//"Processando Estrutura "

	aTexto := {}
	
	If Empty(aTabRCC)
		fCarrTab( @aTabRCC,'S045', MV_PAR01 , .T. )
	EndIf
		
	cArquivo := "RP_" + cRuc + ".med"
	
	For nX := 1 to Len(aTabRCC)
		If aTabRCC[nX][8] == "N"
			aAdd(aTexto,;
						AllTrim(aTabRCC[nX][6]) + cQbr +		/* 01 - RUC del empleador a quien destaco o desplazo personal*/;
						AllTrim(aTabRCC[nX][10]) + cQbr +		/* 02 - Servicio prestado al empleador al que destaco o desplazo personal*/;
						ConvData(aTabRCC[nX][11]) + cQbr +		/* 03 - Fecha de inicio de la prestaci๓n del servicio*/;
						ConvData(aTabRCC[nX][12]) + cQbr )		/* 04 - Fecha de fin de la prestaci๓n del servicio*/

		EndIf	
	Next nX
	
	GerarArq( cArquivo, aTexto, cDir )

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ (*) Inicia as variaveis principais dos arquivos a serem gerados		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aTxt04 := {}
cArq04 := "RP_" + cRuc + ".ide"

aTxt05 := {}
cArq05 := "RP_" + cRuc + ".tra"

aTxt06 := {}
cArq06 := "RP_" + cRuc + ".pen"

aTxt09 := {}
cArq09 := "RP_" + cRuc + ".pfl"

aTxt10 := {}
cArq10 := "RP_" + cRuc + ".ter"

aTxt11 := {}
cArq11 := "RP_" + cRuc + ".per"

aTxt12 := {}
cArq12 := "0601" + AnoMes(MV_PAR01) + cRuc +  ".or5"

aTxt13 := {}
cArq13 := "RD_" + cRuc + "_" + Substr(DTOS(MV_PAR01),7,2) + Substr(DTOS(MV_PAR01),5,2) + Substr(DTOS(MV_PAR01),1,4) + "_ALTA.txt"

aTxt14 := {}
cArq14 := "0601" + AnoMes(MV_PAR01) + cRuc + ".jor"

aTxt15 := {}
cArq15 := "0601" + AnoMes(MV_PAR01) + cRuc + ".snl"

aTxt17 := {}
cArq17 := "RP_" + cRuc + ".est"

aTxt18 := {}
cArq18 := "0601" + AnoMes(MV_PAR01) + cRuc + ".rem"

aTxt19 := {}
cArq19 := "0601" + AnoMes(MV_PAR01) + cRuc + ".pen"

aTxt21 := {}
cArq21 := "0601" + AnoMes(MV_PAR01) + cRuc + ".for"

aTxt22 := {}
cArq22 := "0601" + AnoMes(MV_PAR01) + cRuc + ".pte"

aTxt23 := {}
cArq23 := "RP_" + cRuc + ".lug"

aTxt24 := {}
cArq24 := "RD_" + cRuc + "_" + Substr(DTOS(dDataBase),7,2) + Substr(DTOS(dDataBase),5,2) + Substr(DTOS(dDataBase),1,4) + "_BAJA.txt"

aTxt25 := {}
cArq25 := "0601" + AnoMes(MV_PAR01) + cRuc + ".tas"

aTxt26 := {}
cArq26 := "0601" + AnoMes(MV_PAR01) + cRuc + ".toc"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 4 - "Datos principales del trabajador, pensionista, prestador de	ณ
//ณ      servicios-modalidades	formativas y personal de terceros"		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "4" $ MV_PAR03

	IncProc(STR0006+"4 (Datos princ. trab...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_NASC, SRA.RA_PRISOBR,
				SRA.RA_SECSOBR, SRA.RA_PRINOME, SRA.RA_SEXO, SRA.RA_NACIONA, SRA.RA_CODAREA, SRA.RA_TELEFON, SRA.RA_EMAIL,
				SRA.RA_TIPOVIA, SRA.RA_ENDEREC, SRA.RA_NUMERO, SRA.RA_COMPLEM, SRA.RA_TPZONA, SRA.RA_REFER, SRA.RA_CEP
		FROM %table:SRA% SRA
		
		WHERE ( SRA.RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = %exp:cAnoMesArq% )
			AND SRA.%notDel%
	    
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql
	
	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt04,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;									//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;											//02 - Numero de documento
					AllTrim((cAliasSRA)->RA_CODPAIS) + cQbr + ;									//03 - Pais emissor do documento
					QrConvData((cAliasSRA)->RA_NASC) + cQbr + ;									//04 - Fecha de nacimiento
					AllTrim((cAliasSRA)->RA_PRISOBR) + cQbr + ;									//05 - Apellido paterno
					AllTrim((cAliasSRA)->RA_SECSOBR) + cQbr + ;									//06 - Apellido materno
					AllTrim((cAliasSRA)->RA_PRINOME) + cQbr + ;						   			//07 - Nombres
					Iif((cAliasSRA)->RA_SEXO=="M","1","2") + cQbr + ;					   			//08 - Sexo
					Iif(Empty((cAliasSRA)->RA_NACIONA),"0000",(cAliasSRA)->RA_NACIONA) + cQbr + ;	//09 - Nacionalidad
					AllTrim((cAliasSRA)->RA_CODAREA) + cQbr + ;						   			//10 - Codigo Larga Distancia Nacional
					AllTrim((cAliasSRA)->RA_TELEFON) + cQbr + ;									//11 - Tel้fono
					AllTrim((cAliasSRA)->RA_EMAIL) + cQbr + ;										//12 - Correo electr๓nico
					AllTrim((cAliasSRA)->RA_TIPOVIA) + cQbr + ;									//13 - Domicilio del trabajador - Tipo de vํa
					AllTrim((cAliasSRA)->RA_ENDEREC) + cQbr + ;									//14 - Domicilio del trabajador - Nombre de vํa
					AllTrim((cAliasSRA)->RA_NUMERO) + cQbr + ;										//15 - Domicilio del trabajador - N๚mero de vํa
					AllTrim( SubStr((cAliasSRA)->RA_CEP,1,2) ) + cQbr + ;							//16 - Domicilio del trabajador - Departamento
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,1,4)) + cQbr +	;						//17 - Domicilio del trabajador - Interior
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,5,4)) + cQbr +	;						//18 - Domicilio del trabajador - Manzana
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,9,4)) + cQbr +	;						//19 - Domicilio del trabajador - Lote
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,13,4)) + cQbr +	 ;						//20 - Domicilio del trabajador - Kilometro
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,17,4)) + cQbr +	 ;						//21 - Domicilio del trabajador - Block
					AllTrim(SubStr((cAliasSRA)->RA_COMPLEM,21,4)) + cQbr +	 ;						//22 - Domicilio del trabajador - Etapa
					Alltrim(fDescRCC("S019",(cAliasSRA)->RA_TPZONA,3,30)) + cQbr +	 ;				//24 - Domicilio del trabajador - Nombre de zona
					AllTrim((cAliasSRA)->RA_REFER) + cQbr + ;							   			//25 - Domicilio del trabajador - Referencia
					AllTrim((cAliasSRA)->RA_CEP) + cQbr + ;										//26 - Domicilio del trabajador - Ubigeo
					cQbr + ;																		//27 - Domicilio 2 del trabajador - Tipo de vํa
					cQbr + ;															   			//28 - Domicilio 2 del trabajador - Nombre de vํa
					cQbr + ;															   			//29 - Domicilio 2 del trabajador - N๚mero de vํa
					cQbr + ;				 							   				   			//30 - Domicilio 2 del trabajador - Departamento
					cQbr + ;					 						   				   			//31 - Domicilio 2 del trabajador - Interior
					cQbr + ;				 					  						   			//32 - Domicilio 2 del trabajador - Manzana
					cQbr + ;				 				   							   			//33 - Domicilio 2 del trabajador - Lote
					cQbr + ;				 				   							  			//34 - Domicilio 2 del trabajador - Kilometro
					cQbr + ;				 				   							   			//35 - Domicilio 2 del trabajador - Block
					cQbr + ;				 				   							   			//36 - Domicilio 2 del trabajador - Etapa
					cQbr + ;								  							   			//37 - Domicilio 2 del trabajador - Tipo de zona
					cQbr + ;								   							   			//38 - Domicilio 2 del trabajador - Nombre de zona
					cQbr + ;								   							   			//39 - Domicilio 2 del trabajador - Referencia
					cQbr + ;								   							   			//40 - Domicilio 2 del trabajador - Ubigeo
					"1" + cQbr )
		
		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt04) > 0
		GerarArq( cArq04, aTxt04, cDir )
		aTxt04 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 5 - "Datos del trabajador"											ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "5" $ MV_PAR03

	IncProc(STR0006+"5 (Datos del trabajador)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA

		SELECT 	SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_GRINRAI,SRA.RA_CODFUNC,
				SRA.RA_SITEPS, SRA.RA_CTDEPSA, SRA.RA_CUSPP, SRA.RA_SCRTPEN, SRA.RA_MOTCON, SRA.RA_SINDICA, SRA.RA_SALARIO,	
				SRA.RA_TPFUNC, SRA.RA_TIPOPGT, SRA.RA_CONV2TR, SRA.RA_SITTRAB, SRJ.RJ_OCUPAC
				
		FROM %table:SRA% SRA
		
		INNER JOIN %table:SRJ% SRJ
		    ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO
	    
		WHERE ( SRA.RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = %exp:cAnoMesArq% )
			AND SRA.%notDel%
			AND SRJ.%notDel%
	    
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt05,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;																	//01 - Tipo de documento del trabajador
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;																			//02 - Numero de documento del trabajador
					Alltrim((cAliasSRA)->RA_CODPAIS) + cQbr + ;																	//03 - Pais emissor do documento
					"1" + cQbr + ;																									//04 - Regimen Laboral => 1:Privado e 2:Publico
					AllTrim((cAliasSRA)->RA_GRINRAI) + cQbr + ;																  	//05 - Nivel educativo
					Alltrim((cAliasSRA)->RJ_OCUPAC) + cQbr + ;																		//06 - Ocupaci๓n
					"0" + cQbr + ;																									//07 - Discapacidad
					AllTrim((cAliasSRA)->RA_CUSPP) + cQbr + ;																		//08 - CUSPP
					Alltrim(Iif(Empty((cAliasSRA)->RA_SCRTPEN),"0","2")) + cQbr + ; 												//09 - SCTR Pension
					AllTrim((cAliasSRA)->RA_MOTCON) + cQbr + ;																		//10 - Tipo de contrato de trabajo
					"0" + cQbr + ;																									//11 - Trabajador sujeto a r้gimen alternativo, acumulativo o atํpico de jornada de trabajo y descanso
					"0" + cQbr + ;																									//12 - Trabajador sujeto a jornada de trabajo mแxima
					"0" + cQbr + ;																									//13 - Trabajador sujeto a horario nocturno
					AllTrim(Iif(Empty((cAliasSRA)->RA_SINDICA),"0","1")) + cQbr + ; 												//14 - Es sindicalizado
					Iif((cAliasSRA)->RA_TIPOPGT=="M","1",Iif((cAliasSRA)->RA_TIPOPGT=="S","3","5")) + cQbr + ;					//15 - Periodicidad de la remuneraci๓n o retribuci๓n
					AllTrim((cAliasSRA)->RA_SALARIO) + cQbr + ; 																	//16 - Monto de la remuneraci๓n bแsica inicial de los trabajadores sujetos al r้gimen del D.Leg. 728
					AllTrim((cAliasSRA)->RA_SITEPS) + cQbr + ;																		//17 - Situacion
					"0" + cQbr + ;																									//18 - Rentas de quinta categorํa exoneradas (inciso e) del Art. 19 de la Ley del Impuesto a la Renta)
					Iif(Empty((cAliasSRA)->RA_SITTRAB) .Or. (cAliasSRA)->RA_SITTRAB=="3","0",(cAliasSRA)->RA_SITTRAB) +cQbr+ ; 	//19 - Situacion especial del trabajador
					Iif(Empty((cAliasSRA)->RA_CTDEPSA),"1","2") + cQbr + ;															//20 - Tipo de pago
					AllTrim((cAliasSRA)->RA_TPFUNC) + cQbr + ;																		//21 - Categorํa ocupacional del trabajador
					AllTrim((cAliasSRA)->RA_CONV2TR) + cQbr + ;																  	//22 - Convenio para evitar la doble tributacion
					Iif((cAliasSRA)->RA_TPFUNC=="67", Alltrim((cAliasSRA)->RA_RG), "") + cQbr  )									//23 - N. de RUC
		
		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt05) > 0
		GerarArq( cArq05, aTxt05, cDir )
		aTxt05 := Array(0)
	EndIf

EndIf
		
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 13 - "Importar Datos de derechohabientes - ALTAS"              		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "D" $ MV_PAR03

	IncProc(STR0006+"13 (ALTAS Derechohabientes)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA

		SELECT 	SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODAREA, SRA.RA_TELEFON, SRA.RA_EMAIL,
				SRB.RB_TPCIC, SRB.RB_CIC, SRB.RB_PAISPAS, SRB.RB_DTNASC, SRB.RB_NOMEPAT, SRB.RB_NOMEMAT, SRB.RB_NOME,
				SRB.RB_GRAUPAR,	SRB.RB_TPDOCPA, SRB.RB_DOCPAT, SRB.RB_MESCONC, SRB.RB_LOGRADO, SRB.RB_ENDEREC, SRB.RB_ENDEREC,
				SRB.RB_COMPLEM, SRB.RB_SEXO, SRB.RB_TPZONA, SRB.RB_ZONA, SRB.RB_REFEREN, SRB.RB_CEP, SRB.RB_NUMERO	
		FROM %table:SRA% SRA
		
		INNER JOIN %table:SRB% SRB
		    ON SRA.RA_FILIAL = SRB.RB_FILIAL
			AND	SRA.RA_MAT = SRB.RB_MAT
	    
		WHERE ( SRA.RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = %exp:cAnoMesArq% )
			AND SRB.RB_DTBAIXA = ' '
			AND SRB.%notDel%
			AND SRA.%notDel%
	    
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt13,;
					Alltrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ; 						//01- Tipo de documento funcionario
					Alltrim((cAliasSRA)->RA_RG) + cQbr + ; 							//02- Numero do documento
					Alltrim((cAliasSRA)->RB_TPCIC) + cQbr + ; 							//03- Tipo de documento dependente
					Alltrim((cAliasSRA)->RB_CIC) + cQbr + ; 							//04- Numero do documento dependente
					Alltrim((cAliasSRA)->RB_PAISPAS) + cQbr + ;						//05- Pais emissor passaporte
					QrConvData((cAliasSRA)->RB_DTNASC,10) + cQbr + ;					//06- Data nascimento
					Alltrim((cAliasSRA)->RB_NOMEPAT) + cQbr + ;						//07- Nome paterno
					Alltrim((cAliasSRA)->RB_NOMEMAT) + cQbr + ;						//08- Nome materno
					Alltrim((cAliasSRA)->RB_NOME) + cQbr + ;							//09- Nome dependente
					Iif((cAliasSRA)->RB_SEXO=="M","1","2") + cQbr + ;					//10- Sexo
					Alltrim((cAliasSRA)->RB_GRAUPAR) + cQbr + ;						//11- Vinculo familiar
					Alltrim((cAliasSRA)->RB_TPDOCPA) + cQbr + ; 						//12- Documento do vinculo
					Alltrim((cAliasSRA)->RB_DOCPAT) + cQbr + ;							//13- Num. documento do vinculo
    				Alltrim((cAliasSRA)->RB_MESCONC) + cQbr + ; 						//14- Mes de concepcao
					Alltrim((cAliasSRA)->RB_LOGRADO) + cQbr + ; 						//15- Tipo via  INICIO ENDERECO1
					Alltrim((cAliasSRA)->RB_ENDEREC) + cQbr + ; 						//16- Nome via
					Alltrim((cAliasSRA)->RB_NUMERO) + cQbr + ;							//17- Numero
					Alltrim(SubStr((cAliasSRA)->RB_CEP,1,2)) + cQbr + ;				//18- Departamento
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,1,4)) + cQbr + ;	   		//19- Interior
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,5,4)) + cQbr + ;	  		//20- Manzana
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,9,4)) + cQbr + ;	   		//21- Lote
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,13,4)) + cQbr + ;   		//22- Kilometro
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,17,4)) + cQbr + ;   		//23- Bloco
					Alltrim(SubStr((cAliasSRA)->RB_COMPLEM,21,4)) + cQbr + ;			//24- Etapa
					Alltrim((cAliasSRA)->RB_TPZONA) + cQbr + ;							//25- Tipo zona
					Alltrim(fDescRCC("S019",(cAliasSRA)->RB_TPZONA,3,30)) + cQbr + ;	//26- Nome da zona
					Alltrim((cAliasSRA)->RB_REFEREN) + cQbr + ;	   					//27- Referencia
					Alltrim((cAliasSRA)->RB_CEP) + cQbr  + ;		  					//28- UBIGEO
					cQbr + ; 															//29- Tipo via	INICIO ENDERECO1
					cQbr + ; 															//30- Nome via
					cQbr + ;															//31- Numero
					cQbr + ;							  								//32- Departamento
					cQbr + ;						 									//33- Interior
					cQbr + ;						 									//34- Manzana
					cQbr + ;						 									//35- Lote
					cQbr + ;						 									//36- Kilometro
					cQbr + ;						 									//37- Bloco
					cQbr + ;						 									//38- Etapa
					cQbr + ;									 						//39- Tipo zona
					cQbr + ;									  						//40- Nome zona
					cQbr + ;		 							  	   					//41- Referencia
					cQbr + ;										   					//42- UBIGEO
					"1" + cQbr + ;								   	   					//43- Endereco para assist.medica
					Alltrim((cAliasSRA)->RA_CODAREA) + cQbr + ;						//45- Codigo larga distancia nacional
					Alltrim((cAliasSRA)->RA_TELEFON) + cQbr + ;						//45- Telefone
					Alltrim((cAliasSRA)->RA_EMAIL) + cQbr )							//46- Email 
					MntLogError('D',.T.)

		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt13) > 0
		GerarArq( cArq13, aTxt13, cDir )
		aTxt13 := Array(0)
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 15 - "Datos de los dias subsidiados del trabajador"					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "F" $ MV_PAR03

	IncProc(STR0006+"15 (Dias Subsid. Trab...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA
	
		SELECT SRA.RA_FILIAL, SRA.RA_TPDOCTO, SRA.RA_RG, SR8.R8_DATAINI, SR8.R8_DATAFIM, SR8.R8_DURACAO, RCM.RCM_TPSUSP
		FROM %table:SRA% SRA

		INNER JOIN %table:SR8% SR8
		ON SRA.RA_FILIAL = SR8.R8_FILIAL 
		AND SRA.RA_MAT = SR8.R8_MAT

		INNER JOIN %table:RCM% RCM
		ON RCM.RCM_TIPO = SR8.R8_TIPOAFA

		WHERE SRA.RA_FILIAL = SR8.R8_FILIAL
		AND SRA.RA_MAT = SR8.R8_MAT
		AND ( ( SR8.R8_DATAINI >= %exp:DToS(dDataIni)% AND SR8.R8_DATAINI <= %exp:DToS(dDataFim)%)  OR 
			  ( SR8.R8_DATAFIM >= %exp:DToS(dDataIni)% AND SR8.R8_DATAFIM <= %exp:DToS(dDataFim)%)  OR 
			  ( SR8.R8_DATAINI <= %exp:DToS(dDataIni)% AND SR8.R8_DATAFIM >= %exp:DToS(dDataIni)%)  OR
			  ( SR8.R8_DATAINI <= %exp:DToS(dDataFim)% AND SR8.R8_DATAFIM = %exp:' '%) )
		AND RCM.RCM_TPSUSP <> %exp:' '%
		AND SRA.%notDel% 
		AND SR8.%notDel%
		AND RCM.%notDel%
				
		ORDER BY SRA.RA_FILIAL, SRA.RA_TPDOCTO, SRA.RA_RG, RCM.RCM_TPSUSP

	EndSql
	
	While (cAliasSRA)->( !Eof() )

		If Empty((cAliasSRA)->R8_DATAFIM) .Or. SToD((cAliasSRA)->R8_DATAFIM) > dDataFim
			If SToD((cAliasSRA)->R8_DATAINI) < dDataIni
				nDias := dDataFim - dDataIni + 1
			Else
				nDias := dDataFim - SToD((cAliasSRA)->R8_DATAINI) + 1
			EndIf
		Else
			If SToD((cAliasSRA)->R8_DATAINI) < dDataIni
				nDias := SToD((cAliasSRA)->R8_DATAFIM) - dDataIni + 1
			Else
				nDias := (cAliasSRA)->R8_DURACAO
			EndIf
		EndIf

		aAdd(aTxt15,;
					Alltrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;	//01 - Tipo de Documento
					Alltrim((cAliasSRA)->RA_RG) + cQbr + ;			//02 - Numero do documento
					Alltrim((cAliasSRA)->RCM_TPSUSP) + cQbr + ;	//03 - Tipo de suspensใo da relacao laboral
					AllTrim(Transform(nDias,"@. 99")) + cQbr)		//04 - Numero de dias de suspensao

		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())	

	If Len(aTxt15) > 0
		GerarArq( cArq15, aTxt15, cDir )
		aTxt15 := Array(0)
	EndIf
	
EndIf
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 18 - "Datos del detalle de los ingresos, tributos y descuentos del  ณ
//ณ      trabajador"													ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "I" $ MV_PAR03

	IncProc(STR0006+"18 (Ingr, Trib, Desc Trab...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	
		
		SELECT SRA.RA_FILIAL, SRA.RA_TPDOCTO, SRA.RA_RG, SRV.RV_CODREMU, SUM(SRD.RD_VALOR) AS RD_VALOR
		FROM %table:SRA% SRA 

		INNER JOIN %table:SRD% SRD
		ON SRA.RA_FILIAL = SRD.RD_FILIAL 
		AND SRA.RA_MAT = SRD.RD_MAT

		INNER JOIN %table:SRV% SRV 
		ON SRD.RD_PD = SRV.RV_COD
				
		WHERE SRA.RA_FILIAL = SRD.RD_FILIAL
		AND SRD.RD_DATARQ = %exp:cAnoMesArq%
		AND SRA.RA_MAT = SRD.RD_MAT
		AND SRD.RD_PD = SRV.RV_COD
		AND SRV.RV_GERAPDT = %exp:'1'%
		AND SRV.RV_CODREMU <> %exp:' '%
		AND SRA.%notDel%
		AND SRD.%notDel%
		AND SRV.%notDel%
				
		GROUP BY SRA.RA_FILIAL, SRA.RA_TPDOCTO, SRA.RA_RG, SRV.RV_CODREMU
		ORDER BY SRA.RA_FILIAL, SRA.RA_RG, SRV.RV_CODREMU
		
	EndSql

	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt18,;
					Alltrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;								//01 - Tipo de documento
					Alltrim((cAliasSRA)->RA_RG) + cQbr + ;										//02 - Numero de documento
					Alltrim((cAliasSRA)->RV_CODREMU) + cQbr + ;								//03 - Codigo da verba
					AllTrim(Transform((cAliasSRA)->RD_VALOR,"@. 9999999999999.99")) + cQbr + ;	//04 - Monto devengado
					AllTrim(Transform((cAliasSRA)->RD_VALOR,"@. 9999999999999.99")) + cQbr )	//05 - Monto pagado/descontado

		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt18) > 0
		GerarArq( cArq18, aTxt18, cDir )
		aTxt18 := Array(0)
	EndIf

EndIf
 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 24 - "Importar Datos de derechohabientes - BAIXAS"             		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "O" $ MV_PAR03

	IncProc(STR0006+"24 (BAJAS - Derechohabientes)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	
		
		SELECT 	SRA.RA_FILIAL, 	SRA.RA_MAT, 	SRA.RA_NOME, 	SRA.RA_TPDOCTO,	SRA.RA_RG, 		SRB.RB_TPCIC, 
				SRB.RB_CIC, 	SRB.RB_PAISPAS,	SRB.RB_DTNASC, 	SRB.RB_NOMEPAT,	SRB.RB_NOMEMAT, SRB.RB_NOME, 
				SRB.RB_GRAUPAR,	SRB.RB_DTBAIXA, SRB.RB_MOTIVOB
		FROM %table:SRA% SRA       
		INNER JOIN %table:SRB% SRB
	    ON SRA.RA_FILIAL = SRB.RB_FILIAL
		AND	SRA.RA_MAT = SRB.RB_MAT
	    
		WHERE SRA.RA_ADMISSA <= %exp:dDataFim%
		AND ( SRA.RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = %exp:cAnoMesArq% )
		AND SRB.RB_DTBAIXA <> ' '
		AND SRB.%notDel%
		AND SRA.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt24,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;		//01- Tipo de documento funcionario
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;				//02- Numero do documento
					AllTrim((cAliasSRA)->RB_TPCIC) + cQbr + ;			//03- Tipo de documento dependente
					AllTrim((cAliasSRA)->RB_CIC) + cQbr + ;			//04- Numero do documento dependente
					AllTrim((cAliasSRA)->RB_PAISPAS) + cQbr + ;		//05- Pais emissor passaporte
					QrConvData((cAliasSRA)->RB_DTNASC) + cQbr + ;		//06- Data nascimento
					AllTrim((cAliasSRA)->RB_NOMEPAT) + cQbr + ;		//07- Nome paterno
					AllTrim((cAliasSRA)->RB_NOMEMAT) + cQbr + ;		//08- Nome materno
					AllTrim((cAliasSRA)->RB_NOME) + cQbr + ;			//09- Nome dependente
					AllTrim((cAliasSRA)->RB_GRAUPAR) + cQbr + ;		//10- Vinculo familiar
					QrConvData((cAliasSRA)->RB_DTBAIXA,10) + cQbr + ;	//11- Data da baixa
					AllTrim((cAliasSRA)->RB_MOTIVOB) + cQbr )			//12- Motivo da baixa
					MntLogError('O',.T.)

		(cAliasSRA)->( DbSkip() )	
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt24) > 0
		GerarArq( cArq24, aTxt24, cDir )
		aTxt24 := Array(0)
	EndIf

EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 26 - "Trabajador - Otras condiciones" .toc                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "Q" $ MV_PAR03

	IncProc(STR0006+"26 (Trabajador - Otras cond...)")	//"Processando Estrutura "
	
	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODAFP, SRA.RA_SEGUROV, SRA.RA_DOMICIL
		FROM %table:SRA% SRA      
		WHERE SRA.RA_ADMISSA <= %exp:DToS(dDataFim)%
		AND ( SRA.RA_SITFOLH <> 'D' OR SUBSTRING(RA_DEMISSA,1,6) = %exp:cAnoMesArq% )
		
		AND SRA.%notDel%
	    ORDER BY SRA.RA_RG
	    
	EndSql
	
	While (cAliasSRA)->( !Eof() )

		aAdd(aTxt26,;
				Alltrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;				//01- Tipo de documento del trabajador
				Alltrim((cAliasSRA)->RA_RG) + cQbr + ;						//02- Numero de documento del trabajador
				Iif((cAliasSRA)->RA_CODAFP=="05","1","0") + cQbr +	 ;		//03- Indicador de aporte a Asegura tu Pension
				Iif(!Empty((cAliasSRA)->RA_SEGUROV),"1","0") + cQbr + 	;	//04- Indicador de aporte a Vida Seguro de accidentes
				cQbr + ;													//05- Indicador de aporte al Fondo de Derechos Sociales del Artista (FDSA)
				Iif((cAliasSRA)->RA_DOMICIL=="1","1","2") + cQbr )			//06- Domiciliado

		(cAliasSRA)->( DbSkip() )
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())
	
	If Len(aTxt26) > 0
		GerarArq( cArq26, aTxt26, cDir )
		aTxt26 := Array(0)
	EndIf	
		
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 17 - "Establecimientos donde labora el trabajador"					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "H" $ MV_PAR03

	IncProc(STR0006+"17 (Establec. donde labora ...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_EMPTER
		FROM %table:SRA% SRA      
		WHERE SRA.RA_CATPDT <> '4'
		
		AND SRA.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )
	
		aAdd(aTxt17,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;      																										//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;	  		   																										//02 - Num. de Documento
					Iif((cAliasSRA)->RA_TPDOCTO=="07",AllTrim((cAliasSRA)->RA_CODPAIS),"") + cQbr + ;																		//03 - Pais emissor do Documento
					Iif(Empty((cAliasSRA)->RA_EMPTER),AllTrim(cRuc),AllTrim((cAliasSRA)->RA_EMPTER)) + cQbr + ;															//04 - RUC propio o del empleador a quien destaco o desplazo Personal
					Iif(Empty((cAliasSRA)->RA_EMPTER),AllTrim(cCodEst),AllTrim(fTabela('S045',fPosTab("S045", (cAliasSRA)->RA_EMPTER, "=", 6 ),6,MV_PAR01 ))) + cQbr ) 	//05 - C๓digo de establecimiento

		(cAliasSRA)->( DbSkip() )
		
	EndDo		    		

	(cAliasSRA)->(DbCloseArea())
	
	If Len(aTxt17) > 0
		GerarArq( cArq17, aTxt17, cDir )
		aTxt17 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 10 - "Datos del personal de terceros"                        		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "A" $ MV_PAR03

	IncProc(STR0006+"10 (Personal de terceros...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_EMPTER, SRA.RA_SCRTPEN
		FROM %table:SRA% SRA      
		WHERE SRA.RA_CATPDT = '4'
		
		AND SRA.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )  

		aAdd(aTxt10,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;      													//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;	  		   								  					//02 - Num. de Documento
					Iif((cAliasSRA)->RA_TPDOCTO=="07",AllTrim((cAliasSRA)->RA_CODPAIS),"") + cQbr + ;					//03 - Pais emissor do Documento
					AllTrim((cAliasSRA)->RA_EMPTER) + cQbr + ;															//04 - RUC del empleador que me destaca/desplazo Personal
					Iif(Empty((cAliasSRA)->RA_SCRTPEN),"1",(Iif((cAliasSRA)->RA_SCRTPEN == '04','2','1'))) + cQbr )	//05 - SCTR Pension

		(cAliasSRA)->( DbSkip() )

	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt10) > 0
		GerarArq( cArq10, aTxt10, cDir )
		aTxt10 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 9 - "Datos del PERSONAL EN FORMACION -  modalidad formativa laboral y otros"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "9" $ MV_PAR03

	IncProc(STR0006+"9 (Personal en formacion...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_TPFORM, SRA.RA_EMPTER, SRA.RA_SCRTPEN,
				SRA.RA_CODFUNC, SRA.RA_TPDEFFI, SRA.RA_TPCFORM, SRA.RA_TNOTRAB
		FROM %table:SRA% SRA      

		WHERE SRA.RA_CATPDT = '5' //ESTAGIARIO
		
		AND SRA.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )  

		If SRJ->( dbSeek(xFilial("SRJ",(cAliasSRA)->RA_FILIAL)+(cAliasSRA)->RA_CODFUNC,.F.) )
			cOcupac := SRJ->RJ_OCUPAC
		Else
			cOcupac := ""
		EndIf

		If SRA->RA_SEXO == "M"
			cMadreRes := ""
		Else
		 	If SRB->( dbSeek(xFilial("SRB",(cAliasSRA)->RA_FILIAL)+(cAliasSRA)->RA_MAT,.F.) )
		 		cMadreRes := "1"
		 	Else
		 		cMadreRes := "0"
		 	EndIf
		EndIf

		aAdd(aTxt09,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;    	  								//01 - Tipo documento do estagiario
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;	              								//02 - Num. Doc. estagiario
					Iif((cAliasSRA)->RA_TPDOCTO=="07",AllTrim((cAliasSRA)->RA_CODPAIS),"") + cQbr + ;	//03 - Pais emissor do documento
					AllTrim((cAliasSRA)->RA_TPFORM) + cQbr + ;	 										//04 - Tipo de modalidad formativa laboral
					"1" + cQbr + ;													   					//05 - Seguro M้dico
					AllTrim((cAliasSRA)->RA_GRINRAI) + cQbr + ;								 		//06 - Nivel educativo
					AllTrim(cOcupac) + cQbr + ;													 		//07 - Ocupacion
					cMadreRes + cQbr + ;														 		//08 - Madre con responsabilidad Familiar
					Iif((cAliasSRA)->RA_TPDEFFI == "0", "0", "1" ) + cQbr +	;						//09 - Discapacidad
					AllTrim((cAliasSRA)->RA_TPCFORM) + cQbr + ;								   		//10 - Tipo de Centro de Formaci๓n Profesional
					Iif(fTrabHnot(),"1","0") + cQbr )  										 		//11 - Sujeto a trabajo en horario nocturno

		(cAliasSRA)->( DbSkip() )

	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt09) > 0
		GerarArq( cArq09, aTxt09, cDir )
		aTxt09 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 11 - "Datos de periodos"                                     		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "B" $ MV_PAR03

	IncProc(STR0006+"11 (Datos de periodos)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CODPAIS, SRA.RA_CATPDT, 
				SRA.RA_ADMISSA, SRA.RA_DEMISSA, SRA.RA_TPFUNC, SRA.RA_SCRTSAL
		FROM %table:SRA% SRA      

		WHERE ( SRA.RA_SITFOLH = 'D' AND SRA.RA_DEMISSA <> ' ' )
		
		AND SRA.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )  

		If SRG->( dbSeek(xFilial("SRG",(cAliasSRA)->RA_FILIAL)+(cAliasSRA)->RA_MAT,.F.) )
			cTipoRes := SRG->RG_TIPORES
		Else
			cTipoRes := ""
		EndIf
	
		aAdd(aTxt11,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;											//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;													//02 - Num. de Documento
					Iif((cAliasSRA)->RA_TPDOCTO=="07",AllTrim((cAliasSRA)->RA_CODPAIS),"") + cQbr + ;		//03 - Pais emissor do Documento
					AllTrim((cAliasSRA)->RA_CATPDT) + cQbr + ;												//04 - Categoria
					Iif(Empty(cTipoRes),'2','1') + cQbr + ;												//05 - Tipo de registro - FALTA INFORMACAO
					QrConvData((cAliasSRA)->RA_ADMISSA) + cQbr + ;											//06 - Data de inicio/reinicio
					Iif(Empty((cAliasSRA)->RA_DEMISSA),"",QrConvData((cAliasSRA)->RA_DEMISSA)) +cQbr+ ;	//07 - Data final
					AllTrim(Iif(Empty(cTipoRes),(cAliasSRA)->RA_TPFUNC,cTipoRes)) + cQbr + ;				//08 - Indicador de tipo de registro
					SubStr(AllTrim((cAliasSRA)->RA_SCRTSAL),2) + cQbr )									//09 - EPS/Servicios Propios
	
		(cAliasSRA)->( DbSkip() )

	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt11) > 0
		GerarArq( cArq11, aTxt11, cDir )
		aTxt11 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 12 - "Trabajador - Otras Rentas de 5ta. categorํa"            		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "C" $ MV_PAR03 .and. !Empty(cVer5Cat)

	IncProc(STR0006+"12 (Trabajador Otras Rentas...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_TPDOCTO, SRA.RA_RG, RGB.RGB_RUCEMP, RGB.RGB_VALOR
		FROM %table:SRA% SRA      

		INNER JOIN %table:RGB% RGB
	    ON SRA.RA_FILIAL = RGB.RGB_FILIAL
		AND	SRA.RA_MAT = RGB.RGB_MAT

		WHERE SRA.RA_SITFOLH <> 'D'
		AND RGB.RGB_DTREF = %exp:cAnoMesArq%
		AND RGB.RGB_PD = %exp:cVer5Cat%
		AND SRA.%notDel%
		AND RGB.%notDel%
	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	    
	EndSql

	While (cAliasSRA)->( !Eof() )  
	
		aAdd(aTxt12,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;      									//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;	  		   									//02 - Num. de Documento
					AllTrim((cAliasSRA)->RGB_RUCEMP) + cQbr + ;										//03 - RUC del otro empleador
					PADL(AllTrim(Transform((cAliasSRA)->RGB_VALOR,"@. 9999999.99")),10," ") + cQbr ) 	//04 - Monto de la renta de quinta percibida en el otro empleador
		MntLogError('C',.T.)

		(cAliasSRA)->( DbSkip() )

	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt12) > 0
		GerarArq( cArq12, aTxt12, cDir )
		aTxt12 := Array(0)
	EndIf

EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ 23 - "Lugar de formaci๓n de Personal en Formaci๓n - modalidad		ณ
//ณ formativa laboral y otros y de destaque del Personal de Terceros	ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "N" $ MV_PAR03 

	IncProc(STR0006+"23 (Lugar formacion...)")	//"Processando Estrutura "

	BeginSql alias cAliasSRA	

		SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_TPDOCTO, SRA.RA_RG, SRA.RA_CATPDT
		FROM %table:SRA% SRA      

		WHERE SRA.RA_CATPDT BETWEEN %exp:'4'% AND %exp:'5'%

	    ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	
	EndSql

	While (cAliasSRA)->( !Eof() )  
	
		aAdd(aTxt23,;
					AllTrim((cAliasSRA)->RA_TPDOCTO) + cQbr + ;										//01 - Tipo de documento
					AllTrim((cAliasSRA)->RA_RG) + cQbr + ;				   								//02 - Numero do documento
					Iif((cAliasSRA)->RA_TPDOCTO=="07",AllTrim((cAliasSRA)->RA_CODPAIS),"") + cQbr + ;	//03 - Pais emissor do Documento
					AllTrim((cAliasSRA)->RA_CATPDT) + cQbr + ;											//04 - Categoria
					AllTrim(cCodEst) + cQbr )															//05 - Codigo do estabelecimento

		(cAliasSRA)->( DbSkip() )

	EndDo		    		

	(cAliasSRA)->(DbCloseArea())

	If Len(aTxt23) > 0
		GerarArq( cArq23, aTxt23, cDir )
		aTxt23 := Array(0)
	EndIf
	
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ LAYOUTS NAO OTIMIZADOS POR QUERY - Necessario implementacao futura  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SRA")
SRA->( Dbgotop() )

While SRA->( !eof() ) 

	If SRA->RA_SITFOLH <> "D" .Or. AnoMes(MV_PAR01) >= AnoMes(SRA->RA_DEMISSA)

	    lErro  := .F.
	    lTpCic := .F.
	    lCic   := .F.
		MntLogError()

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 14 - "Importar Datos de la jornada laboral por trabajador"   		ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If "E" $ MV_PAR03 .And. ( SRA->RA_SITFOLH <> "D" .Or. lDemAnoMes )

			IncProc(STR0006+"14 (Datos de la jornada...)")	//"Processando Estrutura "

			If Empty(cVbHorNor) .Or. cFilHE	<> SRA->RA_FILIAL
				cFilHE	  := SRA->RA_FILIAL
				cVbHorNor := fGetCodFol("0031",,cFilHE) +"/"+ fGetCodFol("0032",,cFilHE) +"/"+ fGetCodFol("0033",,cFilHE) +"/"+ fGetCodFol("0048",,cFilHE) +"/"+ fGetCodFol("0072",,cFilHE) +"/"+ fGetCodFol("1054",,cFilHE)
			EndIf

			nHorNor	:= 0
			nHorExt	:= 0
			nMinExt	:= 0

			If SRD->( dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+AnoMes(MV_PAR01),.F.) )
			
				nFatorH := If( SRA->RA_CATFUNC $ "H", 1, SRA->RA_HRSMES / 30 )
			
				While SRD->( !Eof() ) .And. SRA->RA_FILIAL+SRA->RA_MAT+AnoMes(MV_PAR01) == SRD->RD_FILIAL+SRD->RD_MAT+SRD->RD_DATARQ
				
					If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+SRD->RD_PD,.F.) ) .And. SRV->RV_GERAPDT=="1" .And. !Empty(SRV->RV_CODREMU)
					
						nHorNor += Iif( SRD->RD_PD $ cVbHorNor, SRD->RD_HORAS * nFatorH, 0 )
						nHorExt += Iif( SRV->RV_HE $ "S", SRD->RD_HORAS, 0 )
						nMinExt	+= Val(Substr(StrZero(nHorExt,9),Len(StrZero(nHorExt,9))-2,2))

					EndIf   

					SRD->( dbSkip() )
					
				Enddo

				If nHorNor > 0 .Or. nHorExt > 0
			
					aAdd(aTxt14,;
								Alltrim(SRA->RA_TPDOCTO) + cQbr + ;						//01 - Tipo de documento
								Alltrim(SRA->RA_RG) + cQbr + ;							//02 - Numero do documento
								AllTrim(Transform(nHorNor,"@. 999")) + cQbr + ;		//03 - Numero de horas ordinarias trabalhadas
								"0" + cQbr + ;											//04 - Numero de minutos ordinarios trabalhados
								AllTrim(Transform(Int(nHorExt),"@. 999")) + cQbr +	;	//05 - Numero de horas extras trabalhadas
								AllTrim(Transform(nMinExt,"@. 99")) + cQbr )			//06 - Numero de minutos extras trabalhados
				EndIf
				
			EndIf
			
		EndIf


		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 6 - "Datos del pensionista"											ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If "6" $ MV_PAR03 .Or. "J" $ MV_PAR03

			IncProc(STR0006+"6 (Datos pensionista)")	//"Processando Estrutura "
			
			aVrbPen := {}
			aDadPen := {}

			If SRQ->( dbSeek(xFilial("SRQ",SRA->RA_FILIAL)+SRA->RA_MAT,.F.) )
				
				While SRQ->( !Eof() ) .And. SRA->RA_FILIAL+SRA->RA_MAT == SRQ->RQ_FILIAL+SRQ->RQ_MAT
				
					If "6" $ MV_PAR03
						aAdd(aTxt06,;
									AllTrim(SRQ->RQ_TPDOCTO) + cQbr + ;    									//01 - Tipo documento pensionista
									AllTrim(SRQ->RQ_RG) + cQbr + ;             								//02 - Num. Doc. Pensionista
									Iif(SRQ->RQ_TPDOCTO=="07",AllTrim(SRQ->RQ_PAISPAS),"") + cQbr + ;		//03 - Pais emissor do documento
									AllTrim(SRQ->RQ_TPPENS) + cQbr + ;		           						//04 - Tipo de Pensionista
									AllTrim(SRQ->RQ_REGPENS) + cQbr + ;	          							//05 - Regime pensionario
									cQbr + ;						   										//06 - CUSPP
									Iif(Empty(SRQ->RQ_CTDEPBE),"1","2") + cQbr )   						//07 - Tipo de Pago
					EndIf
					MntLogError('6')
					If "J" $ MV_PAR03
						aAdd(aVrbPen, "'" + ;
										SRQ->RQ_VERBADT + "*" + ;
										SRQ->RQ_VERBFOL + "*" + ;
										SRQ->RQ_VERBFER + "*" + ;
										SRQ->RQ_VERB131 + "*" + ;
										SRQ->RQ_VERB132 + "*" + ;
										SRQ->RQ_VERBPLR + "'" )
						aAdd(aDadPen, {SRQ->RQ_TPDOCTO,SRQ->RQ_RG} )
					EndIf
					SRQ->( dbSkip() )
				Enddo
			EndIf

		EndIf
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 19 - "Datos del detalle de los ingresos, tributos y descuentos del  ณ
		//ณ      pensionista"								  					ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IF "J" $ MV_PAR03
			
			IncProc(STR0006+"19 (Ingr, Trib, Desc Pens...)")	//"Processando Estrutura "
			
			//# Ordem1 = RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
			If SRD->( dbSeek(xFilial("SRD",SRA->RA_FILIAL)+SRA->RA_MAT+AnoMes(MV_PAR01),.F.) )
				
				lGrava := .F.
				While SRD->( !Eof() ) .And. SRA->RA_FILIAL+SRA->RA_MAT+AnoMes(MV_PAR01) == SRD->RD_FILIAL+SRD->RD_MAT+SRD->RD_DATARQ
					If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+SRD->RD_PD,.F.) ) .And. SRV->RV_GERAPDT=="1" .And. !Empty(SRV->RV_CODREMU) .And. Len(aVrbPen)>0 .And.;
					 !(SRV->RV_CODREMU $ '0100|0200|0300|0400|0500|0600|0601|0602|0604|0605|0606|0607|0608|0609|0610|0612|0613|0614|0700|0702|0704|0705|0800|0801|0802|0803|0804|0805|0806|0807|0808|0810|0811')
						
						For nX := 1 to Len(aVrbPen)
							If SRD->RD_PD $ aVrbPen[nX]
								lGrava := .T.
								Exit
							EndIf
						Next nX
						
						If lGrava
							aAdd(aTxt19,;
										AllTrim(aDadPen[nX][1]) + cQbr + ;																			//01 - Tipo de documento
										AllTrim(aDadPen[nX][2]) + cQbr + ;                                                     					//02 - Numero do documento
										SRV->RV_CODREMU + cQbr + ;   	                                                           					//03 - Codigo da verba
										Iif(SRV->RV_TIPOCOD$"1*3",PADL(AllTrim(Transform(SRD->RD_VALOR,"@. 9999999.99")),10,""),"") + cQbr + ;	//04 - Monto devengado
										Iif(SRV->RV_TIPOCOD$"2*4",PADL(AllTrim(Transform(SRD->RD_VALOR,"@. 9999999.99")),10,""),"") + cQbr )    	//05 - Monto pagado/descontado
							lGrava := .F.
						EndIf
					EndIf
					SRD->( dbSkip() )
				Enddo
			EndIf
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 21 - "Monto pagado a los prestadores de servicios - modalidad 		ณ
		//ณ      formativa"														ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If "L" $ MV_PAR03 .and. SRA->RA_CATPDT == '5'
		
			IncProc(STR0006+"21 (Monto pagado...)")	//"Processando Estrutura "
			
			If SRD->( dbSeek(xFilial("SRD",SRA->RA_FILIAL)+SRA->RA_MAT+AnoMes(MV_PAR01),.F.) )
				nValor := 0
				While SRD->( !Eof() ) .And. SRA->RA_FILIAL+SRA->RA_MAT+AnoMes(MV_PAR01) == SRD->RD_FILIAL+SRD->RD_MAT+SRD->RD_DATARQ
					
					If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+SRD->RD_PD,.F.) )
						If SRV->RV_TIPOCOD == '1'  //Provento
							nValor += SRD->RD_VALOR
						ElseIf SRV->RV_TIPOCOD == '2' //Desconto
							nValor -= SRD->RD_VALOR
						EndIf
					EndIf
					SRD->( dbSkip() )                                                    
				Enddo
				
				aAdd(aTxt21,;
							AllTrim(SRA->RA_TPDOCTO) + cQbr + ;									//01 - Tipo de documento
							AllTrim(SRA->RA_RG) + cQbr + ;				   						//02 - Numero do documento
							PADL(AllTrim(Transform(nValor,"@. 9999999.99")),10," ") + cQbr )	//03 - Monto pagado

			EndIf

		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 22 - "Datos del detalle de personal de terceros - SCTR"             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If "M" $ MV_PAR03 .and. SRA->RA_CATPDT == '4'

			IncProc(STR0006+"22 (Personal de terc...)")	//"Processando Estrutura "
			
			nValor := 0
			SRV->(dbSetOrder(2))
			If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+"1120",.F.) ) //Busca verba referente a base de SCRT
				If SRD->( dbSeek(xFilial("SRD",SRA->RA_FILIAL)+SRA->RA_MAT+AnoMes(MV_PAR01)+SRV->RV_COD,.F.) )
					nValor := SRD->RD_VALOR
					If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+"1122",.F.) ) //Busca verba de desconto de SCRT
						If SRD->( dbSeek(xFilial("SRD",SRA->RA_FILIAL)+SRA->RA_MAT+AnoMes(MV_PAR01)+SRV->RV_COD,.F.) )
							nPerc := SRD->RD_HORAS
							aAdd(aTxt22,;
										AllTrim(SRA->RA_TPDOCTO) + cQbr + ;							   		//01 - Tipo de documento
										AllTrim(SRA->RA_RG) + cQbr + ;				   						//02 - Numero do documento
										PADL(AllTrim(Transform(nPerc,"@. 999.99")),6," ") + cQbr + ;		//03 - Tasa SCTR
										PADL(AllTrim(Transform(nValor,"@. 9999999.99")),10," ") + cQbr )	//04 - Base de calculo SCTR
						EndIf
					EndIf					
				EndIf
			EndIf
			SRV->(dbSetOrder(1))    //Retorna a ordem original

		EndIf
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ 25 - "Trabajador - Tasas SCTR-EsSalud y/o convenio IES"       		ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If "P" $ MV_PAR03 .and. !(SRA->RA_CATPDT $ '4|5')

			IncProc(STR0006+"25 (Trabajador - Tasas...)")	//"Processando Estrutura "
				
			SRV->(dbSetOrder(2))
			nPerc := 0
			If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+"1122",.F.) ) //Busca verba de desconto de SCRT
				If SRD->( dbSeek(xFilial("SRD",SRA->RA_FILIAL)+SRA->RA_MAT+AnoMes(MV_PAR01)+SRV->RV_COD,.F.) )
					nPerc := SRD->RD_HORAS
					aAdd(aTxt25,;
								Alltrim(SRA->RA_TPDOCTO) + cQbr + ;								//01 - Tipo de documento
								Alltrim(SRA->RA_RG) + cQbr + ;				   					//02 - Numero do documento
								"1" + cQbr + ;													//03 - Indicador:  SCTR-EsSalud o Convenio IES - 1: SCTR - EsSalud / 2: Convenio IES
								PADL(AllTrim(Transform(nPerc,"@. 999.99")),6," ") + cQbr )		//04 - Tasa
				EndIf
			EndIf
			SRV->(dbSetOrder(1))    //Retorna a ordem original
		
		EndIf		

	EndIf
	
	SRA->( dbSkip() )

Enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ (*) Executa a geracao dos arquivos necessarios                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aTxt25) > 0
	GerarArq( cArq25, aTxt25, cDir )
EndIf		
If Len(aTxt22) > 0
	GerarArq( cArq22, aTxt22, cDir )
EndIf
If Len(aTxt21) > 0
	GerarArq( cArq21, aTxt21, cDir )
EndIf
If Len(aTxt19) > 0
	GerarArq( cArq19, aTxt19, cDir )
EndIf
If Len(aTxt06) > 0
	GerarArq( cArq06, aTxt06, cDir )
EndIf
If Len(aTxt14) > 0
	GerarArq( cArq14, aTxt14, cDir )
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GerarArq บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GerarArq( cNomArq , aTexto , cDir )
Local i
Local nHdlArq	:= 0
Local cArquivo  := cDir+cNomArq
Local cTexto    := ""

If File(cArquivo)
	FErase(cArquivo)
Endif

nHdlArq  := fCreate(cArquivo)

For i=1 to Len(aTexto)
	cTexto := aTexto[i]+CHR(13)+CHR(10)
	fWrite(nHdlArq, cTexto, Len(cTexto))
Next i

FClose(nHdlArq)

lGerou := .T.

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GetDir   บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetDir()
Local cDirPesq
Local cCpo     := readvar()

cDirPesq := cGetFile( STR0007,STR0008,,"C:\",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_RETDIRECTORY)	//"Arquivo Texto"###"Gerar no Diretorio"
If Len(cDirPesq) = 0
	cDirPesq := "C:\"
EndIf
&(cCpo) := cDirPesq
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ fOpcPDT  บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fOpcPDT()
Local cTitulo	:= STR0002	//"Gera็ใo PDT"
Local MvParDef	:= ""
Local MvPar		:= ""
Local aResul	:={}

MvPar	:=	&(Alltrim(ReadVar()))
mvRet	:=	Alltrim(ReadVar())

aResul  := {"Datos de Establecimientos Propios", ;												//-01
			"Empleadores a quienes destaco o desplazo personal", ;								//-02
			"Empleadores que me destacan o desplazan personal", ;								//-03			
			"Datos principales del trabajador, pensionista, prestador de servicios-cuarta categorํa, prestador de servicios-modalidades formativas y personal de terceros" , ;	//-04
			"Datos del trabajador", ;															//-05
			"Datos del pensionista", ;															//-06
			"Datos del PERSONAL EN FORMACIำN -  modalidad formativa laboral y otros",;			//-09
			"Datos del PERSONAL DE TERCEROS",;													//-10.a
			"Datos de perํodos", ;																//-11.b
			"Trabajador - Otras Rentas de 5ta. categorํa",;										//-12.c
			"Importar Datos de derechohabientes - ALTAS", ;										//-13.d
			"Trabajador - Datos de la Jornada Laboral", ;										//-14.e			
			"Trabajador - Dํas subsidiados y otros no laborados", ;								//-15.f
			"Establecimientos donde labora el trabajador", ;									//-17.h
			"Trabajador - Detalle de ingresos, tributos y descuentos" , ;						//-18.i
			"Pensionista - Detalle de ingresos, tributos y descuentos",; 						//-19.j
			"Modalidad en Formaci๓n - Modalidad formativa laboral y Otros - Monto pagado",;		//-21.l
			"Personal de terceros - SCTR ESSALUD",;												//-22.m
			"Lugar de formaci๓n de Personal en Formaci๓n - modalidad formativa laboral y otros y de destaque del Personal de Terceros",;//-23.n
			"Importar derechohabientes - BAJA" ,;												//-24.o
			"Trabajador - Tasas SCTR-EsSalud y/o convenio IES" ,;								//-25.p
			"Trabajador - Otras Condiciones" }													//-26.q
MvParDef	:=	"1234569ABCDEFHIJLMNOPQ"

f_Opcoes(@MvPar,cTitulo,aResul,MvParDef)
&MvRet := mvpar

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidPergบAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidPerg(cPerg)
Local aArea	:= 	GetArea()
Local aRegs		:= {}
Local i, j		:= 0

cPerg			:= PADR(cPerg, 6)

SX1->(dbSetOrder(1))

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs, {cPerg, "01", "DataBase das Informacoes ", "DataBase das Informacoes ", ".", "mv_ch1", "D", 08, 0, 0, "G", "NaoVazio()                ", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
aAdd(aRegs, {cPerg, "02", "Arquivo de Destino       ", "Arquivo de Destino       ", ".", "mv_ch2", "C", 99, 0, 0, "G", "NaoVazio() .and. GetDir() ", "mv_par02", "", "", "", "C:\", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
aAdd(aRegs, {cPerg, "03", "Gerar Arquivos           ", "Gerar Arquivos           ", ".", "mv_ch3", "C", 99, 0, 0, "G", "NaoVazio() .and. fOpcPDT()", "mv_par03", "", "", "", "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})

For i := 1 to Len(aRegs)
	If	!SX1->(dbSeek(cPerg + aRegs[i, 2]))
		RecLock("SX1", .t.)
		For j := 1 to FCount()
			FieldPut(j, aRegs[i, j])
		Next
		MsUnlock("SX1")
	EndIf
Next

RestArea (aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ConvTxt  บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ConvTxt(cNCpo,nTCpo)
Local cAuxTxt := ""

cAuxTxt := AllTrim(cNCpo) + Space(nTCpo - Len(AllTrim(cNCpo)))
If Len(cAuxTxt) > nTCpo
	cAuxTxt := SubStr(cAuxTxt,1,nTCpo)
EndIf

Return(cAuxTxt)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ConvData บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ConvData(dData)
Local cAuxData := Space(10)

If !Empty(dData)
	cAuxData := Substr(DTOC(dData),1,6)+Substr(DTOS(dData),1,4)
EndIf

Return(cAuxData)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ QrConvData บAutor  ณ M. Silveira      บ Data ณ 21/10/2013  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Usado na funcao principal com uso de query                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Localizacao Peru                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function QrConvData(dData)
Local cAuxData := Space(10)

If !Empty(dData)

	If ValType(dData) == "D"  
		dData := DTOC(dData)
	EndIf
	cAuxData := Substr(dData,7,2)+"/"+Substr(dData,5,2)+"/"+Substr(dData,1,4)
EndIf

Return(cAuxData)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfEstAfast บAutor  ณ Ademar Fernandes   บ Data ณ 16/01/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao indica se o funcionario esta afastado na data infor-บฑฑ
ฑฑบ          ณ mada como parametro                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fEstAfast(cMatr,dData)
Local aArea 	:= GetArea()
Local lRet  	:= .F.

DbSelectArea("SR8")
DbSetOrder(1)

If DbSeek(xFilial("SR8",SRA->RA_FILIAL)+cMatr+AnoMes(dDataIni),.F.)
	
	While !Eof() .And. SR8->R8_FILIAL+SR8->R8_MAT == cMatr
		
		If ( SR8->R8_DATAINI >= dDataIni .And. SR8->R8_DATAINI <= dDataFim ) .Or. ( SR8->R8_DATAFIM >= dDataIni .and. SR8->R8_DATAFIM <= dDataFim )
			lRet := .T.
			Exit
		EndIf
		
		DbSkip()
	EndDo
EndIf

RestArea(aArea)

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerBasePDTบAutor  ณ Leandro Drumond    บ Data ณ 27/12/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se todos os campos necessarios foram criados.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerBasePDT()
Local aArea := GetArea()
Local lRet  := .T.

DbSelectArea("SRA")
If !( SRA->( FieldPos( "RA_CODPAIS" ) ) > 0 ) .or. !( SRA->( FieldPos( "RA_TPCFORM" ) ) > 0 ) .or. !( SRA->( FieldPos( "RA_CATPDT" ) ) > 0 ) .or. !( SRA->( FieldPos( "RA_EMPTER" ) ) > 0 )  .or. !( RGB->( FieldPos( "RGB_RUCEMP" ) ) > 0 ) //Verificar se o campo existe, caso nใo exista nใo foi executado o update
	lRet := .F.
EndIf

RestArea(aArea)
		
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfTrabHnot บAutor  ณ Leandro Drumond    บ Data ณ 19/12/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o funcionario trabalha em periodo noturno.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fTrabHnot()
Local aArea		:= GetArea()
Local cFilter	:= ""
Local cIniHNot  := ""
Local cFimHNot	:= ""
Local lRet 		:= .F.
Local lUseSPJ 	:= SuperGetMv("MV_USESPJ",NIL,"0")  == "1"
Local lExInAs400


If SR6->(DbSeek(xFilial('SR6',(cAliasSRA)->RA_FILIAL)+(cAliasSRA)->RA_TNOTRAB))
	cIniHNot := Alltrim(Str(SR6->R6_INIHNOT))
	cFimHNot := Alltrim(Str(SR6->R6_FIMHNOT))

	#IFDEF TOP
		lExInAs400 := ExeInAs400()
		If lUseSPJ
			cAliasQuery := GetNextAlias()
					
			cFilter := " PJ_FILIAL = '"+(cAliasSRA)->RA_FILIAL+"'"
			cFilter += " AND PJ_TURNO = '"+(cAliasSRA)->RA_TNOTRAB+"'"
			cFilter += " AND ( ( PJ_ENTRA1 >= '" + cIniHNot + "' OR PJ_ENTRA2 >= '" + cIniHNot + "' OR PJ_ENTRA3 >= '" + cIniHNot + "' OR PJ_ENTRA4 >= '" + cIniHNot + "' "
			cFilter += " OR PJ_SAIDA1 > '" + cIniHNot + "' OR PJ_SAIDA2 > '" + cIniHNot + "' OR PJ_SAIDA3 > '" + cIniHNot + "' OR PJ_SAIDA4 > '" + cIniHNot + "' ) "
			cFilter += " OR PJ_SAIDA1 < PJ_ENTRA1 OR PJ_SAIDA2 < PJ_ENTRA1 OR PJ_SAIDA3 < PJ_ENTRA1 OR PJ_SAIDA4 < PJ_ENTRA1 ) OR "
			cFilter += " ( PJ_ENTRA1 < '" + cFimHNot + "' OR PJ_ENTRA2 <= '" + cFimHNot + "' OR PJ_ENTRA3 <= '" + cFimHNot + "' OR PJ_ENTRA4 <= '" + cFimHNot + "' "
			cFilter += " OR PJ_SAIDA1 < '" + cFimHNot + "' OR PJ_SAIDA2 < '" + cFimHNot + "' OR PJ_SAIDA3 < '" + cFimHNot + "' OR PJ_SAIDA4 < '" + cFimHNot + "' ) "
			cFilter += " OR PJ_SAIDA1 < PJ_ENTRA1 OR PJ_SAIDA2 < PJ_ENTRA1 OR PJ_SAIDA3 < PJ_ENTRA1 OR PJ_SAIDA4 < PJ_ENTRA1 ) ) "
		
			If !lExInAs400
				cFilter    += " AND D_E_L_E_T_ = ' ' "
			Else
				cFilter    += " AND @DELETED@ = ' ' "
			EndIf
			
			cFilter := "%"+cFilter+"%"
		
			BeginSql alias cAliasQuery
				%NoParser%
				SELECT 
					MIN(cAliasQuery.PJ_ENTRA1) MINHRA
				FROM 
					%Table:SPJ% cAliasQuery
				WHERE 
					%Exp:cFilter%
			EndSql
							
			If !Empty((cAliasQuery)->(MINHRA))
				lRet := .T.
			EndIf
			
			(cAliasQuery)->(dbCloseArea())	
		Else
			cAliasQuery := GetNextAlias()
					
			cFilter := " RF7_FILIAL = '"+(cAliasSRA)->RA_FILIAL+"'"
			cFilter += " AND RF7_MAT = '"+(cAliasSRA)->RA_MAT+"'"
			cFilter += " AND ( RF7_ENTRA >= '" + cIniHNot + "' OR RF7_SAIDA >= '" + cIniHNot + "' OR RF7_ENTRA < '" + cFimHNot + "' OR RF7_SAIDA <= '" + cFimHNot + "' OR ( RF7_DATAS > RF7_DATAE ) )"
		
			If !lExInAs400
				cFilter    += " AND D_E_L_E_T_ = ' ' "
			Else
				cFilter    += " AND @DELETED@ = ' ' "
			EndIf
			
			cFilter := "%"+cFilter+"%"
		
			BeginSql alias cAliasQuery
				%NoParser%
				SELECT 
					MIN(cAliasQuery.RF7_ENTRA) MINHRA
				FROM 
					%Table:RF7% cAliasQuery
				WHERE 
					%Exp:cFilter%
			EndSql
							
			If !Empty((cAliasQuery)->(MINHRA))
				lRet := .T.
			EndIf
			
			(cAliasQuery)->(dbCloseArea())	
		EndIf
	#ENDIF
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณfCargaHorasบAutor  ณ Leandro Drumond    บ Data ณ 22/12/2011 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega o horario trabalhado do funcionario.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCargaHoras(nHorNor,nHorExt)
Local cQuery 	:= ""
Local cAliasAux := ""
Local cPrefixo  := ""
Local cAliasQry := ""
Local nX		:= 0

For nX := 1 to 2
	If nX == 1
		cAliasAux := "SPC"
	Else
		cAliasAux := "SPH"
	EndIf
	
	cPrefixo  := ( PrefixoCpo( cAliasAux ) + "_" )
	
	cAliasQry := GetNextAlias()

	cQuery := " SELECT " 
	cQuery +=			cPrefixo + "PD AS EVENTO, "
	cQuery +=           cPrefixo + "QUANTC AS HORAS, "
	cQuery += "         P9_IDPON AS IDPON "
	cQuery += " FROM " + InitSqlName( cAliasAux ) + " SPC INNER JOIN " + InitSqlName( "SP9" ) + " SP9 "
	cQuery += " ON P9_CODIGO = " + cPrefixo + "PD "
	cQuery += " WHERE " + cPrefixo + "FILIAL = " + SRA->RA_FILIAL + " AND " 
	cQuery +=        	+ cPrefixo + "MAT = " + SRA->RA_MAT + " AND " 
	cQuery +=        	+ cPrefixo + "DATA >= " + DtoS(dDataIni) + " AND "
	cQuery +=        	+ cPrefixo + "DATA <= " + DtoS(dDataFim) + " AND "
	cQuery += "		  SPC.D_E_L_E_T_= ' ' AND SP9.D_E_L_E_T_ = ' ' AND ( " 			
	cQuery += "       P9_IDPON = '001A' OR "
	cQuery += "       P9_IDPON = '003N' OR "
	cQuery += "       P9_IDPON = '004N' OR "
	cQuery += "       P9_IDPON = '026A' OR "
	cQuery += "       P9_IDPON = '029A' OR "
	cQuery += "       P9_IDPON = '028A' OR "
	cQuery += "       P9_IDPON = '027N' ) "
	
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())	
	EndIf
	
	If ( MsOpenDbf(.T.,"TOPCONN",TcGenQry(NIL,NIL,cQuery),cAliasQry,.F.,.T.) )
		While (cAliasQry)->(!Eof())
			If (cAliasQry)->IDPON $ '001A|003N|004N|026A'
				nHorNor := SomaHoras( nHorNor , (cAliasQry)->HORAS )
			Else
				nHorExt := SomaHoras( nHorExt , (cAliasQry)->HORAS )
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo	

		(cAliasQry)->(dbCloseArea())

	EndIf

Next nX

Return (!Empty(nHorNor) .or. !Empty(nHorExt))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณfCargaPd   บAutor  ณ Leandro Drumond    บ Data ณ 11/01/2012 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega a verba referente ao identificador.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCargaPd(cCodFol)
Local cRet := ''

SRV->(dbSetOrder(2))

If SRV->( dbSeek(xFilial("SRV",SRA->RA_FILIAL)+cCodFol,.F.) )
	cRet := SRV->RV_COD
EndIf

SRV->(dbSetOrder(1))

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณMntLogErrorบAutor  ณ Leandro Drumond    บ Data ณ 13/01/2012 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica existencia de inconsistencias e monta log.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Protheus                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MntLogError(cCod,lQuery)

Local aLogClone := aClone(aLogFile)
Local cAliasTab	:= ""

DEFAULT cCod := 'XX'
DEFAULT lQuery := .F.

cAliasTab := If( lQuery, '(cAliasSRA)', 'SRA' )

If !lErro
	aAdd(aLogFile, " ")
	
	If cCod $ "E|6|J|L|M|P|XX"
		aAdd(aLogFile, STR0014 + SRA->RA_MAT + " - " + SRA->RA_NOME )  //Ocorrencias para o funcionแrio: ###
	Else
		aAdd(aLogFile, STR0014 + (cAliasSRA)->RA_MAT + " - " + (cAliasSRA)->RA_NOME )  //Ocorrencias para o funcionแrio: ###
	EndIf
	
	aAdd(aLogFile, " ")
EndIf

If cCod == 'XX'
	If (cAliasTab)->RA_TPDOCTO == '07' .and. Empty((cAliasTab)->RA_CODPAIS)
		aAdd(aLogFile, STR0011 + "'RA_CODPAIS'" + STR0012 )  //Campo #### deve ser preenchido quando o tipo de coumento ้ passaporte
		lErro := .T.
	EndIf
	If Empty((cAliasTab)->RA_RG)
		aAdd(aLogFile, STR0011 + "'RA_RG'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf
	If Empty((cAliasTab)->RA_TPDOCTO)
		aAdd(aLogFile, STR0011 + "'RA_TPDOCTO'" + STR0013) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf
	
	If "4" $ MV_PAR03
		If Empty((cAliasTab)->RA_SEXO)
			aAdd(aLogFile, STR0011 + "'RA_SEXO'" + STR0013) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf
	EndIf
	
	If "5" $ MV_PAR03
		If Empty((cAliasTab)->RA_MOTCON)
			aAdd(aLogFile, STR0011 + "'RA_MOTCON'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf
		If Empty((cAliasTab)->RA_TIPOPGT)
			aAdd(aLogFile, STR0011 + "'RA_TIPOPGT'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf
		If Empty((cAliasTab)->RA_SITTRAB)
			aAdd(aLogFile, STR0011 + "'RA_SITTRAB'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf	
	EndIf
	
	If "9" $ MV_PAR03
		If Empty((cAliasTab)->RA_TPFORM)
			aAdd(aLogFile, STR0011 + "'RA_TPFORM'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf
		If Empty((cAliasTab)->RA_GRINRAI)
			aAdd(aLogFile, STR0011 + "'RA_GRINRAI'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf
		If Empty((cAliasTab)->RA_TPCFORM)
			aAdd(aLogFile, STR0011 + "'RA_TPCFORM'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf	
	EndIf
	
	If "A" $ MV_PAR03
		If Empty((cAliasTab)->RA_EMPTER)
			aAdd(aLogFile, STR0011 + "'RA_EMPTER'" + STR0013 ) //Campo #### deve ser preenchido
			lErro := .T.
		EndIf	
	EndIf
	
	If Empty((cAliasTab)->RA_CATPDT) .and. ( "9" $ MV_PAR03 .or. "A" $ MV_PAR03 .or. "B" $ MV_PAR03 .or. "H" $ MV_PAR03 .or. "L" $ MV_PAR03 .or. "M" $ MV_PAR03 .or. "N" $ MV_PAR03 .or. "P" $ MV_PAR03 )
		aAdd(aLogFile, STR0011 + "'RA_CATPDT'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf	
	
EndIf

If cCod == "6"
	If Empty(SRQ->RQ_TPPENS)
		aAdd(aLogFile, STR0011 + "'RQ_TPPENS'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf
	If Empty(SRQ->RQ_REGPENS)
		aAdd(aLogFile, STR0011 + "'RQ_REGPENS'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf
	If SRQ->RQ_TPDOCTO == '07' .and. Empty(SRQ->RQ_PAISPAS)
		aAdd(aLogFile, STR0011 + "'RQ_PAISPAS'" + STR0012 )  //Campo #### deve ser preenchido quando o tipo de coumento ้ passaporte
		lErro := .T.
	EndIf
	If Empty(SRQ->RQ_RG)
		aAdd(aLogFile, STR0011 + "'RQ_RG'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf
	If Empty(SRQ->RQ_TPDOCTO)
		aAdd(aLogFile, STR0011 + "'RQ_TPDOCTO'" + STR0013) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf	
EndIf

If cCod == "C"
	If Empty((cAliasTab)->RGB_RUCEMP)
		aAdd(aLogFile, STR0011 + "'RGB_RUCEMP'" + STR0013 ) //Campo #### deve ser preenchido
		lErro := .T.
	EndIf		
EndIf

If cCod == "D" .or. cCod == "O"
	If (cAliasSRA)->RB_TPCIC == '07' .and. Empty((cAliasSRA)->RB_PAISPAS) .and. !lTpCic
		aAdd(aLogFile, STR0011 + "'RB_PAISPAS'" + STR0012 )  //Campo #### deve ser preenchido quando o tipo de coumento ้ passaporte
		lTpCic := .T.
		lErro  := .T.
	EndIf
	If Empty((cAliasSRA)->RB_CIC) .and. !lCic
		aAdd(aLogFile, STR0011 + "'RB_CIC'" + STR0013 ) //Campo #### deve ser preenchido
		lCic  := .T.
		lErro := .T.
	EndIf			
EndIf

If !lErro
	aLogFile := aClone(aLogClone) //Se nao existiu inconsistencias no funcionario, retorna array original
EndIf

Return Nil
