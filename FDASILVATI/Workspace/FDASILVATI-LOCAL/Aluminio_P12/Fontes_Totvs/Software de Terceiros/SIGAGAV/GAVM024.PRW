#INCLUDE "GAVM024.ch"
#include "protheus.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

//Definicoes de tipo de sumarios
#DEFINE _NUMTPSUM			6

#DEFINE _TPSUMASSUNTO	'01' // Assunto
#DEFINE _TPSUMCONTRA	'02' // Contrato
#DEFINE _TPSUMTIMEK		'03' // Timekeeper
#DEFINE _TPSUMAREAPR	'04' // Area de pratica
#DEFINE _TPSUMCATEG		'05' // Categoria
#DEFINE _TPSUMLOCALI	'06' // Localidade

//Definicoes do array de sumarios

#DEFINE _SUMTAMARRAY 23

#DEFINE _SUMTIPSUM	1		// Tipo de sumario
#DEFINE _SUMCODIGO	2		// Codigo do sumarizador
#DEFINE _SUMTMKREV	3 		// Timekeeper revisor
#DEFINE _SUMQTRHON	4		// Quantidade real de horas
#DEFINE _SUMVLRHON	5		// Valor real de horas
#DEFINE _SUMQTSHON	6		// Saldo de horas
#DEFINE _SUMVLSHON	7		// Saldo de valor de horas
#DEFINE _SUMQTRDES	8		// Quantidade real de despesas
#DEFINE _SUMVLRDES	9		// Valor real de despesas
#DEFINE _SUMQTSDES	10		// Saldo de despesas
#DEFINE _SUMVLSDES	11		// Saldo de valor de despesas
#DEFINE _SUMQTEVHO	12		// Quantidade de eventos de honorarios
#DEFINE _SUMVLEVHO	13		// Valor de eventos de honorarios
#DEFINE _SUMQTEVDE	14		// Quantidade de eventos de despesas
#DEFINE _SUMVLEVDE	15		// Valor de eventos de despesas
#DEFINE _SUMQHRTAC	16		// Quantidade de retificacoes de acrescimo (horas)
#DEFINE _SUMVHRTAC	17		// Valor de retificacoes de acrescimo (horas)
#DEFINE _SUMQHRTDC	18		// Quantidade de retificacoes de decrescimo (horas)
#DEFINE _SUMVHRTDC	19		// Valor de retificacoes de acrescimo (horas)
#DEFINE _SUMQDRTAC	20		// Quantidade de retificacoes de acrescimo (despesas)
#DEFINE _SUMVDRTAC	21		// Valor de retificacoes de acrescimo (despesas)
#DEFINE _SUMQDRTDC	22		// Quantidade de retificacoes de decrescimo (despesas)
#DEFINE _SUMVDRTDC	23		// Valor de retificacoes de acrescimo (despesas)

// Defines de array de impostos SE1
#define _IMPTAMARRAY		6 // Tamanho do array

#define _IMPIRRF		1 // IRRF
#define _IMPPIS			2 // PIS
#define _IMPCOFINS		3 // COFINS
#define _IMPCSLL		4 // CSLL
#define _IMPISS			5 // ISS
#define _IMPINSS		6 // INSS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM024   ºAutor  ³Alexandre B. Silva  º Data ³  28/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao dos arquivos resumo para impressao de faturas      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAVM024(aPergunte)

Local lAuto		:= aPergunte != Nil
Local nLenPerg	:= 0
Local lBlind	:= IsBlind()

Local aSays    := {}
Local aButtons := {}
Local nOpcA    := 0
Local nX       := 0
Local cPerg    := "GVM24A    "
Local cMvPar   := ""
Local cString  := ""

Private aRotina   := { { STR0001 ,"AllwaysTrue", 0 , 3} }   //"Parametros"
Private cCadastro := STR0002 //"Geração de Dados para Template de Faturas"
Private INCLUI    := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Cliente De                                        ³
//³ mv_par02 - Loja De                                           ³
//³ mv_par03 - Cliente Ate                                       ³
//³ mv_par04 - Loja Ate                                          ³
//³ mv_par05 - Fatura De                                         ³
//³ mv_par06 - Fatura Ate                                        ³
//³ mv_par07 - Emissao De                                        ³
//³ mv_par08 - Emissao Ate                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


// Trata parametros, se houver
If ValType(aPergunte) != "A" // Não passou um array

	aPergunte := {}
	
EndIf

nLenPerg := Len(aPergunte)

If lAuto        	

	ConOut("-",80)
	ConOut(STR0002,80) //"Geração de Dados para Template de Faturas"

	If nLenPerg != 8

		ConOut(STR0003)  //"Número de parâmetros incorreto."
		
	Else

		ConOut("")
		ConOut(STR0004)  //"Parâmetros"
		ConOut("")	
		nOpcA := 1
		Pergunte(cPerg,.F.)
		SX1->(DbSetOrder(1))
		SX1->(MsSeek(cPerg))
		While !SX1->(Eof()) .And. SX1->X1_GRUPO == cPerg

			nX++		
			If nX <= nLenPerg
			
				cMvPar  := "M->MV_PAR"+StrZero(nX,2)
				&cMvPar := aPergunte[nX]
	
				Do Case
				Case SX1->X1_TIPO=="N"
					cString := AllTrim(Str(aPergunte[nX],SX1->X1_TAMANHO,SX1->X1_DECIMAL))
				Case SX1->X1_TIPO=="D"
					cString := Dtoc(aPergunte[nX])
				Case SX1->X1_TIPO=="C"
					cString := 	aPergunte[nX]
				OtherWise
					cString := "NULL"
				EndCase
				
			Else
			
				cString := "NULL"
				
			EndIf
			
			ConOut(X1Pergunt()+": "+cString)
			SX1->( dbSkip() )
			
		EndDo
		ConOut("")
	
	EndIf
	ConOut("-",80)
		
ElseIf !lBlind

	Pergunte(cPerg,.F.)
	aadd(aSays,STR0005)  //"   Este programa tem como objetivo gerar automaticamente os"
	aadd(aSays,STR0006)   //"dados para templates de Faturas."

	aadd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aadd(aButtons, { 1,.T.,{|| nOpcA:= 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
		
Else

	Pergunte(cPerg,.F.)
	nOpcA := 1

EndIf

If nOpca == 1 // Vai gerar os dados

	Do Case     
	
	Case lBlind .And. !lAuto

		BatchProcess( 	cCadastro, ;
							STR0005	 + Chr(13) + Chr(10) +; //"   Este programa tem como objetivo gerar automaticamente os"
							STR0006,; //"dados para templates de Faturas."
							"GAVM024",;
							{ ||	GeraTempl(	MV_PAR01,;
													MV_PAR02,;
													MV_PAR03,;
													MV_PAR04,;
													MV_PAR05,;
													MV_PAR06,;
													MV_PAR07,;
													MV_PAR08,;
													.F.) },;
							{ || .F. })

	Case !lAuto

		Processa( {|| GeraTempl(	MV_PAR01,;
											MV_PAR02,;
											MV_PAR03,;
											MV_PAR04,;
											MV_PAR05,;
											MV_PAR06,;
											MV_PAR07,;
											MV_PAR08,;
											.T.) },;
					STR0007, STR0008)  //"Aguarde..."###"Processando Dados Para Templates"

	OtherWise

		GeraTempl(	MV_PAR01,;
						MV_PAR02,;
						MV_PAR03,;
						MV_PAR04,;
						MV_PAR05,;
						MV_PAR06,;
						MV_PAR07,;
						MV_PAR08,;
						.F.)
						
		ConOut("Finished: "+Time())					

	EndCase

EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GeraTempl   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 26/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera os arquivos de dados para template                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GeraTempl()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM024                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cCliDe		=> Cliente inicial
				cLojaDe		=> Loja inicial
				cCliAte		=> Cliente final
				cLojaAte	=> Loja final
				cFatDe		=> Fatura inicial
				cFatAte		=> Fatura final
				dIniEmi		=> Data de emissao inicial
				dIniFim		=> Data de emissao final
				lRegua		=> Objeto de controle de processamento
/*/
Static Function GeraTempl(cCliDe,cLojaDe,cCliAte,cLojaAte,cFatDe,cFatAte,dIniEmi, dFimEmi,lRegua)
	
Local cQuery		:= ''
Local aArea			:= GetArea()
Local cAliasQry		:= GetNextAlias()
Local nQtdQry		:= 0
Local aStruFTR		:= FTR->(DbStruct())
Local cSequen		:= ''
Local cAliasConf	:= ''
Local cChaveConf	:= ''
Local cModelo		:= ''
Local nTaxaConv		:= 0.00
Local dDTConv 		:= ctod("  /  /  ")           //M
Local aValDet		:= {}
Local nDecimais		:= TamSX3('FTS_TXCONV')[2]

Local cQueryFTP		:= ''
Local cAliasFTP		:= GetNextAlias()
Local aAreaFTP		:= {}
Local aRecnosFTP	:= {}
Local nLenRecFTP	:= 0
Local nLoop			:= 0

Local aPreFat		:= {}
Local aImpostos		:= {}

Local lGVM024GR 	:= ExistBlock("GVM024GR")
Local nVlrHon  		:= 0 //Variavel para verificacao de Distribuicao de Fatura
Local nVlrDesp 		:= 0 //Variavel para verificacao de Distribuicao de Fatura
Local nVlrEvco 		:= 0 //Variavel para verificacao de Distribuicao de Fatura
Local nVlrEvDe 		:= 0 //Variavel para verificacao de Distribuicao de Fatura

// Monta query para ler faturas
cQuery := "Select * "
cQuery += "  From " + RetSqlName("FTR") + " FTR "
cQuery += " Where FTR_FILIAL = '" + xFilial("FTR") + "' "
cQuery += "   And FTR_NUMFAT Between '" + cFatDe + "' And '" + cFatAte + "' "
cQuery += "   And FTR_CODCLI Between '" + cCliDe + "' And '" + cCliAte + "' "
cQuery += "   And FTR_LOJA Between '" + cLojaDe + "' And '" + cLojaAte + "' "
cQuery += "   And FTR_DATA Between '" + DtoS(dIniEmi) + "' And '" + DtoS(dFimEmi) + "' "
cQuery += "   And FTR_STATUS != '2' "
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

// Set propriedades dos campos da query
aEval(aStruFTR,{ | _Stru | If(_Stru[2] != "C",TcSetField(cAliasQry,_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
TcSetField(cAliasQry,'R_E_C_N_O_','N',12,0)

FSP->(DbOrderNickName("FSP_IDPFAT"))

If !(cAliasQry)->(Eof())

	If lRegua
	
		COUNT TO nQtdQry
		(cAliasQry)->(DbGoTop())
		
		ProcRegua(nQtdQry)

	EndIf
	
	// Processa query
	While !(cAliasQry)->(Eof())
	
		If lRegua
			IncProc()
		EndIf
	
		nVlrHon  		:= 0 //Variavel para verificacao de Distribuicao de Fatura
		nVlrDesp 		:= 0 //Variavel para verificacao de Distribuicao de Fatura
		nVlrEvco 		:= 0 //Variavel para verificacao de Distribuicao de Fatura
		nVlrEvDe 		:= 0 //Variavel para verificacao de Distribuicao de Fatura

		// Chama rotina para limpar dados de geracoes anteriores
		LimpaDados((cAliasQry)->FTR_NUMFAT)

		cAliasConf := ''
		cChaveConf := ''

		aPreFat := LePreFat((cAliasQry)->FTR_NUMFAT)

		FSP->(DbSeek(xFilial("FSP")+aPreFat[1]))

		// Verifica entidade de geracao da pre-fatura
		Do Case
		
			Case FSP->FSP_ENTIDA == '1' // Juncao de contrato
			
				cAliasConf	:= 'FTH'
				cChaveConf	:= xFilial('FTH')+PadR(FSP->FSP_CODENT,TamSX3('FTH_CODIGO')[1])
				
			Case FSP->FSP_ENTIDA == '2' .Or. FSP->FSP_ENTIDA == '5' // Contrato ou Juncao de assunto virtual
			
				cAliasConf	:= 'FSC'
				cChaveConf	:= xFilial('FSC')+PadR(FSP->FSP_CODENT,TamSX3('FSC_CODIGO')[1])
				
			Case FSP->FSP_ENTIDA == '3' // Juncao de assunto
			
				cAliasConf	:= 'FSC'

				FT7->(DbOrderNickName('FT7_CODIGO'))

				If FT7->(DbSeek(xFilial('FT7')+PadR(FSP->FSP_CODENT,TamSX3('FT7_CODIGO')[1])))
				
					cChaveConf	:= xFilial('FSC')+PadR(FT7->FT7_CONTRA,TamSX3('FSC_CODIGO')[1])
					
				Else
				
					FTP->(DbOrderNickName('FTP_IDPFAT'))
					FTP->(DbSeek(xFilial('FTP')+FSP->FSP_IDPFAT))
					
					cChaveConf	:= xFilial('FSC')+PadR(FTP->FTP_CONTRA,TamSX3('FSC_CODIGO')[1])
					
				EndIf
			
			Case FSP->FSP_ENTIDA == '4' // Assunto
			
/*				FSB->(DbGoTo(GavRecAssu(PadR(FSP->FSP_CODENT,TamSX3('FSB_CODIGO')[1]),FSP->FSP_DATA)[1]))
				
				
				cChaveConf	:= xFilial('FSC')+PadR(FSB->FSB_CONTRA,TamSX3('FSC_CODIGO')[1]) */
								
				cAliasConf	:= 'FSC'
				FTP->(DbOrderNickName('FTP_IDPFAT'))
				FTP->(DbSeek(xFilial('FTP')+FSP->FSP_IDPFAT))
				
				cChaveConf	:= xFilial('FSC')+PadR(FTP->FTP_CONTRA,TamSX3('FSC_CODIGO')[1])
			
		EndCase
		
		// Carrega dados do FTP para posterior atualização do FTS
		aRecnosFTP := {}

		If cAliasConf == 'FSC' // Nao foi gerada por juncao, utiliza so o contrato principal
		
			FTP->(DbOrderNickName('FTP_IDPFAT'))
			If FTP->(DbSeek(xFilial('FTP')+aPreFat[1]))
			
				aRecnosFTP := { FTP->(Recno()) }
			
			EndIf
			
		Else // por juncao, irá gerar mais de um FTS
		
			aAreaFTP := GetArea()
			
			cQueryFTP := "Select R_E_C_N_O_ NUMREC "
			cQueryFTP += "  From " + RetSqlName('FTP') + " FTP "
			cQueryFTP += " Where FTP_FILIAL = '" + xFilial('FTP') + "' "
			cQueryFTP += "   And FTP_IDPFAT In " + GavAInSQL(aClone(aPreFat)) + " " 
			cQueryFTP += "   And FTP_ASSUNT = ' ' "
			cQueryFTP += "   And D_E_L_E_T_ = ' ' "
			
			cQueryFTP := ChangeQuery(cQueryFTP)
			
			If Select(cAliasFTP) > 0
			
				(cAliasFTP)->(DbCloseArea())
				
			EndIf

			dbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryFTP ), cAliasFTP, .F., .T. )

			TcSetField(cAliasFTP,'R_E_C_N_O_','N',12,0)
			
			(cAliasFTP)->(DbEval( { || aAdd(aRecnosFTP,(cAliasFTP)->NUMREC ) } ) )

			(cAliasFTP)->(DbCloseArea())

			RestArea(aAreaFTP)
			
		EndIf
		
		FTR->(DbOrderNickName('FTR_NUMFAT'))
		If FTR->(DbSeek(xFilial('FTR')+(cAliasQry)->FTR_NUMFAT))
			
			If !Empty((cAliasQry)->FTR_DISTRI) .and. !(Alltrim((cAliasQry)->FTR_DISTRI)=='2') //Diferente de 2 devido as Faturas Pontuais.
				
				nVlrHon  := (cAliasQry)->FTR_VLRHON 
				nVlrDesp :=	(cAliasQry)->FTR_VLDESP	
				nVlrEvco := (cAliasQry)->FTR_VLEVCO
				nVlrEvDe := (cAliasQry)->FTR_VLEVDE
				
			EndIf
		
		EndIf
		cModelo := ''

		(cAliasConf)->(DbOrderNickName(cAliasConf+'_CODIGO'))
		(cAliasConf)->(DbSeek(cChaveConf))

		If Empty(cModelo := (cAliasConf)->&(cAliasConf+'_CFGFAT'))
		
			SA1->(DbSetOrder(1))
			SA1->(DbSeek(xFilial('SA1')+(cAliasConf)->&(cAliasConf+'_CODCLI')+(cAliasConf)->&(cAliasConf+'_LOJA')))
			
			cModelo := SA1->A1_CFGFAT
			
		EndIf
		
		nLenRecFTP := Len(aRecnosFTP)
		
		If !Empty(cModelo)
		
			FTV->(DbOrderNickName('FTV_CODIGO'))
			FTV->(DbSeek(xFilial('FTV')+cModelo))

			// Inicio da geracao de dados	
			Begin Transaction
	
				cSequen := '0001' // Detalhe tem quatro posicoes para sequencia

				aValDet := GravaDet(cAliasQry,cModelo,cSequen,FTV->FTV_SUMARY,FTV->FTV_MOEDA,(cAliasQry)->FTR_MOEDA,aPreFat)

				// Se a moeda for diferente, tem que calcular taxa de conversao para capa
				If FTV->FTV_MOEDA != (cAliasQry)->FTR_MOEDA
				
//M					If !Empty(aValDet[1]) .And. Empty((cAliasQry)->FTR_VLRCFI) // Tem saldo
//M
//M						nTaxaConv := aValDet[1] / (	(cAliasQry)->FTR_VLRHON + ;
//M																(cAliasQry)->FTR_VLDESP + ;
//M																(cAliasQry)->FTR_VLEVCO + ;
//M																(cAliasQry)->FTR_VLEVDE )
//M											
//M					ElseIf !Empty(aValDet[2]) .And. (FTV->(FieldPos("FTV_MEDREA")) == 0 .Or. FTV->FTV_MEDREA == "1") // Vlr Real (honorarios)
//M						
//M						nTaxaConv := aValDet[2] / aValDet[7]
//M						
//M					ElseIf !Empty((cAliasQry)->FTR_VLRCFI) // condicao financeira
//M
//M						nTaxaConv := xMoeda((cAliasQry)->FTR_VLRCFI,;
//M														Val((cAliasQry)->FTR_MOEDA),;
//M														Val(FTV->FTV_MOEDA),;
//M														(cAliasQry)->FTR_DATA,;
//M														nDecimais) /;
//M										 (cAliasQry)->FTR_VLRCFI
//M					
//M					EndIf
				
                    DDTCONV := (cAliasQry)->FTR_DATA-1                        //M
                    NTAXACONV := POSICIONE("SM2",1,dtos(DDTCONV),"M2_MOEDA2") //M

				Else
				
					nTaxaConv := 1
					
				EndIf

				aImpostos := LeImpostos(cAliasQry)

				cSequen := '01' // Duas posicoes para capa

				FTS->(RecLock('FTS',.T.))
	
				FTS->FTS_FILIAL	:= xFilial('FTS')
				FTS->FTS_TIPO	:= '2'
				FTS->FTS_NUMERO	:= (cAliasQry)->FTR_NUMFAT
				FTS->FTS_SEQ	:= cSequen
				FTS->FTS_MODELO	:= cModelo
				FTS->FTS_CODCLI	:= (cAliasQry)->FTR_CODCLI
				FTS->FTS_LOJA	:= (cAliasQry)->FTR_LOJA
				FTS->FTS_VLREAL	:= aValDet[2] //(cAliasQry)->FSP_VLREAL / nTaxaConv
				FTS->FTS_VLRHON	:= If ( nVlrHon > 0 , nVlrHon , aValDet[3]) //(cAliasQry)->FSP_VLRHON / nTaxaConv
				FTS->FTS_VLDESP	:= If ( nVlrDesp > 0, nVlrDesp, aValDet[4]) //(cAliasQry)->FTR_VLDESP / nTaxaConv
				FTS->FTS_VLEVCO	:= If ( nVlrEvco > 0, nVlrEvco, aValDet[5]) //(cAliasQry)->FTR_VLEVCO / nTaxaConv
				FTS->FTS_VLEVDE	:= If ( nVlrEvde > 0, nVlrEvde, aValDet[6]) //(cAliasQry)->FTR_VLEVDE / nTaxaConv
				FTS->FTS_VLRCFI	:= (cAliasQry)->FTR_VLRCFI * nTaxaConv
				FTS->FTS_ABATSU	:= (cAliasQry)->FTR_ABATSU * nTaxaConv
				FTS->FTS_IRRF	:= aImpostos[_IMPIRRF] * nTaxaConv
				FTS->FTS_ISS	:= aImpostos[_IMPISS] * nTaxaConv
				FTS->FTS_CSLL	:= aImpostos[_IMPCSLL] * nTaxaConv
				FTS->FTS_PIS	:= aImpostos[_IMPPIS] * nTaxaConv
				FTS->FTS_COFINS	:= aImpostos[_IMPCOFINS] * nTaxaConv
				FTS->FTS_INSS	:= aImpostos[_IMPINSS] * nTaxaConv
				FTS->FTS_TXCONV	:= nTaxaConv
				FTS->FTS_MOEDA	:= FTV->FTV_MOEDA
				
				// --> Antonio ***
				FTS->FTS_DTCONV := dDtConv                //M
				FTS->FTS_VLCONV := nTaxaConv              //M
//M				FTS->FTS_DTCONV := dDataBase - 1
//M				FTS->FTS_VLCONV := Posicione("SM2", 1, DtoS(FTS->FTS_DTCONV), "M2_MOEDA2" )

				If nLenRecFTP == 1 // So tem um contrato
				
					FTP->(DbGoTo(aRecnosFTP[1]))
					FTS->FTS_CONTRA := FTP->FTP_CONTRA
					FTS->FTS_CNDFIN := FTP->FTP_CNDFIN
					
				EndIf

				FTS->(MsUnlock())
				
				If nLenRecFTP > 1 // Mais de um contrato
				
					For nLoop := 1 To nLenRecFTP
					
						cSequen := Soma1(cSequen)
						
						FTP->(DbGoTo(aRecnosFTP[nLoop]))
					
						FTS->(RecLock('FTS',.T.))
			
						FTS->FTS_FILIAL	:= xFilial('FTS')
						FTS->FTS_TIPO	:= '2'
						FTS->FTS_NUMERO	:= (cAliasQry)->FTR_NUMFAT
						FTS->FTS_SEQ	:= cSequen
						FTS->FTS_MODELO	:= cModelo
						FTS->FTS_CODCLI	:= (cAliasQry)->FTR_CODCLI	//(cAliasQry)->FTP_CODCLI
						FTS->FTS_LOJA	:= (cAliasQry)->FTR_LOJA	//(cAliasQry)->FTP_LOJA
						FTS->FTS_VLREAL	:= FTP->FTP_VLREAL * nTaxaConv
						FTS->FTS_VLRHON	:= FTP->FTP_VLHONO * nTaxaConv
						FTS->FTS_VLDESP	:= FTP->FTP_VLDESP * nTaxaConv
						FTS->FTS_VLEVCO	:= FTP->FTP_VLEVCO * nTaxaConv
						FTS->FTS_VLEVDE	:= FTP->FTP_VLEVDE * nTaxaConv
						FTS->FTS_VLRCFI	:= (cAliasQry)->FTR_VLRCFI * nTaxaConv  //FTP->FTP_VLRCFI * nTaxaConv
						FTS->FTS_ABATSU	:= (cAliasQry)->FTR_ABATSU * nTaxaConv //FTP->FTP_ABATSU * nTaxaConv
						FTS->FTS_TXCONV	:= nTaxaConv 
						FTS->FTS_CONTRA	:= FTP->FTP_CONTRA
						FTS->FTS_CNDFIN	:= FTP->FTP_CNDFIN	 
						FTS->FTS_MOEDA	:= FTV->FTV_MOEDA
						
						FTS->(MsUnlock())
						
					Next nLoop
				
				EndIf

			End Transaction
			
			// Ponto de entrada para complementar a gravacao
			If lGVM024GR
			
				ExecBlock("GVM024GR",.F.,.F.,{xFilial('FTS')+'2'+(cAliasQry)->FTR_NUMFAT})
			
			EndIf		

		EndIf // !Empty(cModelo)

		(cAliasQry)->(DbSkip())
		
	EndDo

Else

	MsgStop(STR0009) //"Nao há Faturas para os parâmetros informados."

EndIf

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LimpaDados  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 27/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa os arquivos de dados de templates das pre-faturas selec.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LimpaDados()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM024                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cNumFat	=> Numero da fatura
/*/
Static Function LimpaDados(cNumFat)

Local aArea  := GetArea()
Local aRecs  := {}
Local cChave := ""

// Guarda registros de capa 
FTS->(DbOrderNickName("FTS_TIPNUM"))

If FTS->(DbSeek(cChave := xFilial("FTS")+'2'+cNumFat))

	FTS->(DbEval(	{ || aAdd(aRecs,{"FTS",FTS->(Recno())}) }, Nil, ;
						{ || FTS->FTS_FILIAL + FTS->FTS_TIPO + FTS->FTS_NUMERO == cChave },;
						Nil,Nil,.T.))

EndIf

// Guarda registros de sumarios
FS9->(DbOrderNickName("FS9_TIPNUM"))

If FS9->(DbSeek(cChave := xFilial("FS9")+'2'+cNumFat))

	FS9->(DbEval(	{ || aAdd(aRecs,{"FS9",FS9->(Recno())}) }, Nil, ;
						{ || FS9->FS9_FILIAL + FS9->FS9_TIPO + FS9->FS9_NUMERO == cChave },;
						Nil,Nil,.T.))

EndIf

// Guarda registros de apontamentos
FT9->(DbOrderNickName("FT9_TIPNUM"))

If FT9->(DbSeek(cChave := xFilial("FT9")+'2'+cNumFat))

	FT9->(DbEval(	{ || aAdd(aRecs,{"FT9",FT9->(Recno())}) }, Nil, ;
						{ || FT9->FT9_FILIAL + FT9->FT9_TIPO + FT9->FT9_NUMERO == cChave },;
						Nil,Nil,.T.))

EndIf

//Deleta registros selecionados
Begin Transaction

	aEval(aRecs, { | _aRec | 	(_aRec[1])->(DbGoTo(_aRec[2])),;
										(_aRec[1])->(RecLock(_aRec[1],.F.)),;
										(_aRec[1])->(DbDelete()),;
										(_aRec[1])->(MsUnlock()) } )

End Transaction

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LePreFat    ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna as pre-faturas que fazem parte da fatura              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LePreFat(cNumFat)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM024                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cNumFat => Numero da Fatura
/*/
Static Function LePreFat(cNumFat)

Local aRet 		:= {}
Local cQuery 	:= ''
Local aArea 	:= GetArea()
Local cAliasQry := GetNextAlias()

cQuery := " Select FSX_IDPFAT "
cQuery += "   From " + RetSqlName("FSX") + " FSX "
cQuery += "  Where FSX_FILIAL = '" + xFilial("FSX") + "' "
cQuery += "    And FSX_NUMFAT = '" + cNumFat + "' "
cQuery += "    And D_E_L_E_T_ = ' ' "
cQuery += "  Order by FSX_NUMPFA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )

(cAliasQry)->(DbEval( { || aAdd(aRet,(cAliasQry)->FSX_IDPFAT) } ) )

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LeImpostos  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna as pre-faturas que fazem parte da fatura              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LeImpostos(cAliasFTR)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM024                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAliasFTR => Alias da query principal
/*/
Static Function LeImpostos(cAliasFTR)

Local aRet		:= Array(_IMPTAMARRAY)
Local aArea 	:= BMKAREA("SE1")
Local cQuery	:= ""
Local cAliasQry	:= GetNextAlias()
Local cFilAtu   := FWCodFil()
Local cFilFat   := (cAliasFTR)->FTR_FILFAT
Local lRetFil   := .F.
                    
aFill(aRet,0.00)

//Verifica se a filial da Fatura é diferente da atual e está preenchida
If cFilAtu <> cFilFat .And. !Empty(cFilFat)
	lRetFil := .T.
	cFilAnt := cFilFat
Endif
                    
cQuery := "SELECT E1_VALOR VALOR, E1_TIPO TIPO "
cQuery += "  FROM " + RetSqlName("SE1") + " SE1 "     
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += " 	AND SE1.E1_NUM = '" + (cAliasFTR)->FTR_NUMFAT + "' "
cQuery += " 	AND SE1.E1_PREFIXO = '" + (cAliasFTR)->FTR_PREFIX + "' "
cQuery += " 	AND SE1.E1_TIPO IN ('IR-','PI-','CF-','CS-','IS-','IN-') "
cQuery += "		AND SE1.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER by E1_TIPO "

cQuery := ChangeQuery(cQuery)
If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf        

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAliasQry, .F., .F. )

TcSetField(cAliasQry,'VALOR','N',TamSX3('E1_VALOR')[1],TamSX3('E1_VALOR')[2])

(cAliasQry)->(DbGoTop())

While !(cAliasQry)->(Eof())

	Do Case
	
		Case (cAliasQry)->TIPO == 'IR-'
		
			aRet[_IMPIRRF] += (cAliasQry)->VALOR
			
		Case (cAliasQry)->TIPO == 'PI-'
		
			aRet[_IMPPIS] += (cAliasQry)->VALOR
			
		Case (cAliasQry)->TIPO == 'CF-'
		
			aRet[_IMPCOFINS] += (cAliasQry)->VALOR

		Case (cAliasQry)->TIPO == 'CS-'
		
			aRet[_IMPCSLL] += (cAliasQry)->VALOR

		Case (cAliasQry)->TIPO == 'IS-'
		
			aRet[_IMPISS] += (cAliasQry)->VALOR
			
		Case (cAliasQry)->TIPO == 'IN-'
		
			aRet[_IMPINSS] += (cAliasQry)->VALOR

	EndCase

	(cAliasQry)->(DbSkip())
	
EndDo

(cAliasQry)->(DbCloseArea())

//Verifica se retorna a filial correta
If lRetFil
	cFilAnt := cFilAtu
EndIf

BMKAREA( aArea )

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GravaDet    ³ Autor ³ Alexandre B. Silva    ³ Data ³ 05/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a gravacao da tabela de detalhes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GravaDet()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM024                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAliasFTR => Alias da Query principal (chamadora)
					cModelo => Codigo do modelo de pre-fatura
					cSequen => Sequencia inicial dos sumarios
/*/
Static Function GravaDet(cAliasFTR,cModelo,cSequen,cSumarios,cMoedaMod,cMoedaFat,aPreFat)

Local aArea			:= GetArea()
Local cQuery		:= ''
Local cAliasDet		:= GetNextAlias()
Local aSumarios		:= {}
Local nPosSum		:= 0
Local cTipSum		:= ''
Local cCodSum		:= ''
Local nLoop			:= 0
Local aRet			:= { 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00 }
Local nVlrUnit		:= 0.00
Local nVlrReal		:= 0.00
Local aTmp			:= {}
Local nDecimais		:= TamSX3('FT9_VLRUNI')[2]

Local cArea			:= ''
Local cLocal		:= ''
Local cCateg		:= ''

// Honorarios
cQuery := "Select 'FSL' ALIAS, "
cQuery += "       FSL.FSL_MSIDEN MSIDEN, "
cQuery += "       FSL.FSL_CONTRA CONTRATO, "
cQuery += "       FSL.FSL_ASSUNT ASSUNTO, "
cQuery += "       FSL.FSL_TIMEK TIMEK, "
cQuery += "       FSL.FSL_DATA DATAPON, "
cQuery += "       FSL.FSL_DTREVA DATAREV, "
cQuery += "       FSL.FSL_LOCALI LOCALI, "
cQuery += "       FSL.FSL_AREAPR AREAPR, "
cQuery += "       FSL.FSL_HRCENT QTREAL, " 
cQuery += "       FSL.FSL_VLRUNI VLRUNIT, "
//cQuery += "       FSL.FSL_HRCENT * FSL.FSL_VLRUNI VLRREAL, "
cQuery += "       FSL.FSL_VLUREA VLRREAL, "
cQuery += "       FSL.FSL_SALDO QTSALDO, "
cQuery += "       FSL.FSL_SALDO * FSL.FSL_VLRUNI VLRSALDO, "
cQuery += "       (Select Sum(FS8_VLROP) "
cQuery += "          From " + RetSqlName('FS8') + " FS8 "
cQuery += "         Where FS8_FILIAL = '" + xFilial('FS8') + "' "
cQuery += "           And FS8_ALIAS = 'FSL' "
cQuery += "           And FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "           And FS8_FATUR = '1' "
cQuery += "           And D_E_L_E_T_ = ' ') QTRETIAC, "
cQuery += "       (Select Sum(FS8_VLROP) "
cQuery += "          From " + RetSqlName('FS8') + " FS8 "
cQuery += "         Where FS8_FILIAL = '" + xFilial('FS8') + "' "
cQuery += "           And FS8_ALIAS = 'FSL' "
cQuery += "           And FS8_IDPAI = FSL.FSL_MSIDEN "
cQuery += "           And FS8_FATUR != '1' "
cQuery += "           And D_E_L_E_T_ = ' ') QTRETIDC, "
cQuery += "       FSL.FSL_MOEDA MOEDA "
cQuery += "  From " + RetSqlName('FSL') + " FSL "
cQuery += " Where FSL.FSL_FILIAL = '" + xFilial('FSL') + "' "
cQuery += "   And FSL.FSL_IDPFAT In " + GavAInSQL(aPreFat) + " "
cQuery += "   And FSL.FSL_APPRIM != '1' "
cQuery += "   And FSL.D_E_L_E_T_ = ' ' "

cQuery += " Union All "
// Despesas
cQuery += "Select 'FSI' ALIAS, "
cQuery += "       FSI.FSI_MSIDEN MSIDEN, "
cQuery += "       FSI.FSI_CONTRA CONTRATO, "
cQuery += "       FSI.FSI_ASSUNT ASSUNTO, "
cQuery += "       FSI.FSI_TIMEK TIMEK, "
cQuery += "       FSI.FSI_DATA DATAPON, "
cQuery += "       FSI.FSI_DATA DATAREV, "
cQuery += "       FSI.FSI_LOCALI LOCALI, "
cQuery += "       ' ' AREAPR, "
cQuery += "       FSI.FSI_QUANT QTREAL, " 
cQuery += "       FSI.FSI_VLRUNI VLRUNIT, "
//cQuery += "       FSI.FSI_VLUREA VLRREAL, "
cQuery += "       FSI.FSI_VLRUNI VLRREAL, "
cQuery += "       FSI.FSI_SALDO QTSALDO, "
cQuery += "       FSI.FSI_SALDO * FSI.FSI_VLRUNI VLRSALDO, "
cQuery += "       (Select Sum(FS8_VLROP) "
cQuery += "          From " + RetSqlName('FS8') + " FS8 "
cQuery += "         Where FS8_FILIAL = '" + xFilial('FS8') + "' "
cQuery += "           And FS8_ALIAS = 'FSI' "
cQuery += "           And FS8_IDPAI = FSI.FSI_MSIDEN "
cQuery += "           And FS8_FATUR = '1' "
cQuery += "           And D_E_L_E_T_ = ' ') QTRETIAC, "
cQuery += "       (Select Sum(FS8_VLROP) "
cQuery += "          From " + RetSqlName('FS8') + " FS8 "
cQuery += "         Where FS8_FILIAL = '" + xFilial('FS8') + "' "
cQuery += "           And FS8_ALIAS = 'FSI' "
cQuery += "           And FS8_IDPAI = FSI.FSI_MSIDEN "
cQuery += "           And FS8_FATUR != '1' "
cQuery += "           And D_E_L_E_T_ = ' ') QTRETIDC, "
cQuery += "       FSI.FSI_MOEDA MOEDA "
cQuery += "  From " + RetSqlName('FSI') + " FSI "
cQuery += " Where FSI.FSI_FILIAL = '" + xFilial('FSI') + "' "
cQuery += "   And FSI.FSI_IDPFAT In " + GavAInSQL(aPreFat) + " "
cQuery += "   And FSI.FSI_APPRIM != '1' "
cQuery += "   And FSI.D_E_L_E_T_ = ' ' "

cQuery += " Union All "
// Eventos Honorarios
cQuery += "Select 'FSRH' ALIAS, "
cQuery += "       FSR.FSR_MSIDEN MSIDEN, "
cQuery += "       FSR.FSR_CONTRA CONTRATO, "
cQuery += "       FSR.FSR_ASSUNT ASSUNTO, "
cQuery += "       FSR.FSR_TIMEK TIMEK, "
cQuery += "       FSR.FSR_DATA DATAPON, "
cQuery += "       FSR.FSR_DATA DATAREV, "
cQuery += "       ' ' LOCALI, "
cQuery += "       ' ' AREAPR, "
cQuery += "       1 QTREAL, " 
cQuery += "       FSR.FSR_VLREAL VLRUNIT, "
cQuery += "       FSR.FSR_VLREAL VLRREAL, "
cQuery += "       0 QTSALDO, "
cQuery += "       0 VLRSALDO, "
cQuery += "       0 QTRETIAC, "
cQuery += "       0 QTRETIDC, "
cQuery += "       FSR.FSR_MOEDA MOEDA "
cQuery += "  From " + RetSqlName('FSR') + " FSR "
cQuery += " Where FSR.FSR_FILIAL = '" + xFilial('FSR') + "' "
cQuery += "   And FSR.FSR_IDPFAT In " + GavAInSQL(aPreFat) + " "
cQuery += "   And FSR.FSR_TPAPON = '1' "
cQuery += "   And FSR.FSR_ANTREC = '2' "
cQuery += "   And FSR.D_E_L_E_T_ = ' ' "

cQuery += " Union All "
// Eventos Despesas
cQuery += "Select 'FSRD' ALIAS, "
cQuery += "       FSR.FSR_MSIDEN MSIDEN, "
cQuery += "       FSR.FSR_CONTRA CONTRATO, "
cQuery += "       FSR.FSR_ASSUNT ASSUNTO, "
cQuery += "       FSR.FSR_TIMEK TIMEK, "
cQuery += "       FSR.FSR_DATA DATAPON, "
cQuery += "       FSR.FSR_DATA DATAREV, "
cQuery += "       ' ' LOCALI, "
cQuery += "       ' ' AREAPR, "
cQuery += "       1 QTREAL, " 
cQuery += "       FSR.FSR_VLREAL VLRUNIT, "
cQuery += "       FSR.FSR_VLREAL VLRREAL, "
cQuery += "       0 QTSALDO, "
cQuery += "       0 VLRSALDO, "
cQuery += "       0 QTRETIAC, "
cQuery += "       0 QTRETIDC, "
cQuery += "       FSR.FSR_MOEDA MOEDA "
cQuery += "  From " + RetSqlName('FSR') + " FSR "
cQuery += " Where FSR.FSR_FILIAL = '" + xFilial('FSR') + "' "
cQuery += "   And FSR.FSR_IDPFAT In " + GavAInSQL(aPreFat) + " "
cQuery += "   And FSR.FSR_TPAPON = '2' "
cQuery += "   And FSR.FSR_ANTREC = '2' "
cQuery += "   And FSR.D_E_L_E_T_ = ' ' "

cQuery += " Order by ALIAS "

cQuery := ChangeQuery(cQuery)

If Select(cAliasDet) > 0
	(cAliasDet)->(DbCloseArea())
EndIf

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasDet, .F., .T. )

// Set propriedades dos campos da query
TcSetField(cAliasDet,'QTREAL','N',18,7)
TcSetField(cAliasDet,'VLRREAL','N',18,7)
TcSetField(cAliasDet,'QTSALDO','N',18,7)
TcSetField(cAliasDet,'VLRSALDO','N',18,7)
TcSetField(cAliasDet,'VLRUNIT','N',18,7)
TcSetField(cAliasDet,'DATAPON','D',8,0)
TcSetField(cAliasDet,'DATAREV','D',8,0)
TcSetField(cAliasDet,'QTRETIAC','N',18,7)
TcSetField(cAliasDet,'QTRETIDC','N',18,7)

If !(cAliasDet)->(Eof())

	FSA->(DbOrderNickName('FSA_CODIGO'))
	FSB->(DbOrderNickName('FSB_CONTRA'))

	While !(cAliasDet)->(Eof())

		// Posiciona tabela de timekeeper
		//FSA->(DbSeek(xFilial('FSA')+(cAliasDet)->TIMEK))
		cArea		:= ''
		cLocal		:= ''
		cCateg		:= ''

		If FSA->(MsSeek(xFilial("FSA")+(cAliasDet)->TIMEK+Space( TamSx3("FSA_SEQ")[1] )))
		
			If DToS((cAliasDet)->DATAPON) >= DToS(FSA->FSA_VIGINI) .And. ( ( DToS((cAliasDet)->DATAPON) <= DToS(FSA->FSA_VIGFIN) ) .Or. Empty(FSA->FSA_VIGFIN) )
		
				cCateg	:= FSA->FSA_CATEG
				cLocal	:= FSA->FSA_LOCAL
				cArea	:= FSA->FSA_ARPRPR
		
			Else    
		
				FSA->(DbSkip())
				While !FSA->(Eof()) .And. (FSA->FSA_CODIGO == (cAliasDet)->TIMEK)
				
					If ( DToS((cAliasDet)->DATAPON) >= DToS(FSA->FSA_VIGINI) ) .And. ( DToS((cAliasDet)->DATAPON) <= DToS(FSA->FSA_VIGFIN) )
					
						cCateg	:= FSA->FSA_CATEG
						cLocal	:= FSA->FSA_LOCAL
						cArea	:= FSA->FSA_ARPRPR
						Exit
						
					EndIf
				
					FSA->(dbSkip())
				
				EndDo
		
			EndIf
		
		EndIf               

		//Posiciona tabela de assunto (para revisor)
		FSB->(DbSeek(xFilial('FSB')+(cAliasDet)->CONTRATO+(cAliasDet)->ASSUNTO))

		/*
		//Tratamento para valor unitario de honorarios, quando houver conversao de moedas e a de destino for igual à da tabela de honorarios
		If cMoedaFat != cMoedaMod .And. ; // Moedas diferentes
			AllTrim((cAliasDet)->ALIAS) == 'FSL' .And. ; // Somente honorarios
			(cAliasDet)->VLRUNIT == (cAliasDet)->VLRREAL // E quando nao houve mudanca por excecao
		
			aTmp := GavCTabHon(	(cAliasDet)->ASSUNTO,;
										If(!Empty((cAliasDet)->DATAREV),(cAliasDet)->DATAREV,(cAliasDet)->DATAPON),;
										(cAliasDet)->TIMEK,;
										If(Empty((cAliasDet)->LOCALI),FSA->FSA_LOCAL,(cAliasDet)->LOCALI),;
										If(Empty((cAliasDet)->AREAPR),FSA->FSA_ARPRPR,(cAliasDet)->AREAPR),,,(cAliasDet)->DATAPON)
			
			If aTmp[5] == cMoedaMod //Mesma moeda de destino
			
				nVlrUnit := If((cAliasDet)->VLRUNIT == (cAliasDet)->VLRREAL,aTmp[6],aTmp[1]) //Editado para excecoes
				nVlrReal := If((cAliasDet)->VLRUNIT == (cAliasDet)->VLRREAL,aTmp[7],aTmp[1]) //Editado para excecoes
			
			Else
			
				nVlrUnit := xMoeda((cAliasDet)->VLRUNIT,Val(aTmp[5]),Val(cMoedaMod),(cAliasDet)->DATAPON,nDecimais)
				nVlrReal := xMoeda((cAliasDet)->VLRREAL,Val(aTmp[5]),Val(cMoedaMod),(cAliasDet)->DATAPON,nDecimais)

			EndIf
		
		Else
		*/
			nVlrUnit := If(	(cAliasDet)->MOEDA == cMoedaMod, ;
									(cAliasDet)->VLRUNIT, ;
									xMoeda((cAliasDet)->VLRUNIT,Val((cAliasDet)->MOEDA),Val(cMoedaMod),(cAliasDet)->DATAPON,nDecimais) )

			If AllTrim((cAliasDet)->ALIAS) == 'FSL'
			
				nVlrReal := nVlrUnit
				
			Else

				nVlrReal := If(	(cAliasDet)->MOEDA == cMoedaMod, ;
										(cAliasDet)->VLRREAL, ;
										xMoeda((cAliasDet)->VLRREAL,Val((cAliasDet)->MOEDA),Val(cMoedaMod),(cAliasDet)->DATAPON,nDecimais) )
										
			EndIf
			
		//EndIf

		FT9->(RecLock('FT9',.T.))
		
		// Grava registro de detalhe
		FT9->FT9_FILIAL	:= xFilial('FT9')
		FT9->FT9_TIPO	:= '2'
		FT9->FT9_NUMERO	:= (cAliasFTR)->FTR_NUMFAT
		FT9->FT9_SEQ	:= cSequen
		FT9->FT9_ALIAS	:= (cAliasDet)->ALIAS
		FT9->FT9_ID		:= (cAliasDet)->MSIDEN
		FT9->FT9_CONTRA	:= (cAliasDet)->CONTRATO
		FT9->FT9_ASSUNT	:= (cAliasDet)->ASSUNTO
		FT9->FT9_DATA	:= (cAliasDet)->DATAPON
		FT9->FT9_TIMEK	:= (cAliasDet)->TIMEK
		FT9->FT9_AREAPR	:= If(Empty((cAliasDet)->AREAPR),cArea/*FSA->FSA_ARPRPR*/,(cAliasDet)->AREAPR)
		FT9->FT9_LOCALI	:= If(Empty((cAliasDet)->LOCALI),cLocal/*FSA->FSA_LOCAL*/,(cAliasDet)->LOCALI)
		FT9->FT9_CATEG	:= cCateg //FSA->FSA_CATEG
		FT9->FT9_TMKREV	:= FSB->FSB_TMKREV
		FT9->FT9_VLRUNI	:= nVlrUnit
		FT9->FT9_QTREAL	:= (cAliasDet)->QTREAL
		FT9->FT9_VLREAL	:= (cAliasDet)->QTREAL * nVlrReal
		FT9->FT9_QTSALD	:= (cAliasDet)->QTSALDO
		FT9->FT9_VLSALD	:= (cAliasDet)->QTSALDO * nVlrUnit
		FT9->FT9_QTRTAC	:= (cAliasDet)->QTRETIAC
		FT9->FT9_VLRTAC	:= (cAliasDet)->QTRETIAC * nVlrUnit
		FT9->FT9_QTRTDC	:= (cAliasDet)->QTRETIDC
		FT9->FT9_VLRTDC	:= (cAliasDet)->QTRETIDC * nVlrUnit
		
		FT9->(MsUnlock())
		
		aRet[1] += If(Left((cAliasDet)->ALIAS,3)=='FSR',FT9->FT9_VLREAL,FT9->FT9_VLSALDO)
		aRet[2] += If(AllTrim((cAliasDet)->ALIAS)=='FSL',FT9->FT9_VLREAL,0)
		aRet[3] += If(AllTrim((cAliasDet)->ALIAS)=='FSL',FT9->FT9_VLSALDO,0)
		aRet[4] += If(AllTrim((cAliasDet)->ALIAS)=='FSI',FT9->FT9_VLSALDO,0)
		aRet[5] += If(AllTrim((cAliasDet)->ALIAS)=='FSRH',FT9->FT9_VLREAL,0)
		aRet[6] += If(AllTrim((cAliasDet)->ALIAS)=='FSRD',FT9->FT9_VLREAL,0)
		aRet[7] += (cAliasDet)->VLRREAL

		cTmkRev := FT9->FT9_TMKREV

		// Alimenta array de sumarios
		For nLoop := 1 to _NUMTPSUM
		
			cTipSum := StrZero(nLoop,2)

			If cTipSum$cSumarios // Verifica se existe o sumario no cadastro
			
				// Seleciona campo para busca no array
				Do Case
				
					Case cTipSum == _TPSUMASSUNTO
					
						cCodSum := FT9->FT9_ASSUNT
						
					Case cTipSum == _TPSUMCONTRA
					
						cCodSum := FT9->FT9_CONTRA
						
					Case cTipSum == _TPSUMTIMEK
					
						cCodSum := FT9->FT9_TIMEK
						
					Case cTipSum == _TPSUMAREAPR
					
						cCodSum := FT9->FT9_AREAPR
						
					Case cTipSum == _TPSUMCATEG
					
						cCodSum := FT9->FT9_CATEG 
					
					Case cTipSum == _TPSUMLOCALI
					
						cCodSum := FT9->FT9_LOCALI
					
				EndCase

				// Verifica se ja existe elemento no array com os dados
				If (nPosSum := aScan(aSumarios,;
											{ | _aSum | _aSum[_SUMTIPSUM]+_aSum[_SUMCODIGO]+_aSum[_SUMTMKREV] == ;
															cTipSum+cCodSum+cTmkRev }) ) == 0
				
					// Nao existe, cria novo 
					
					aAdd(aSumarios,Array(_SUMTAMARRAY)) // Adiciona novo elemento
					nPosSum := Len(aSumarios)
					
					aFill(aSumarios[nPosSum],0.00) // Preenche com zeros

					// Altera apenas os campos que nao sao numericos
					aSumarios[nPosSum][_SUMTIPSUM] := cTipSum
					aSumarios[nPosSum][_SUMCODIGO] := cCodSum
					aSumarios[nPosSum][_SUMTMKREV] := cTmkRev
								
				EndIf

				// Seleciona quais campos serao atualizados
				Do Case
				
					Case AllTrim((cAliasDet)->ALIAS) == 'FSL' // Honorarios
					
						aSumarios[nPosSum][_SUMQTRHON] += FT9->FT9_QTREAL // Quantidade real de horas
						aSumarios[nPosSum][_SUMVLRHON] += FT9->FT9_VLREAL // Valor real de horas
						aSumarios[nPosSum][_SUMQTSHON] += FT9->FT9_QTSALD // Saldo de horas
						aSumarios[nPosSum][_SUMVLSHON] += FT9->FT9_VLSALD // Saldo de valor de horas
						aSumarios[nPosSum][_SUMQHRTAC] += FT9->FT9_QTRTAC	// Quantidade de retificacoes de acrescimo (horas)
						aSumarios[nPosSum][_SUMVHRTAC] += FT9->FT9_VLRTAC	// Valor de retificacoes de acrescimo (horas)
						aSumarios[nPosSum][_SUMQHRTDC] += FT9->FT9_QTRTDC	// Quantidade de retificacoes de decrescimo (horas)
						aSumarios[nPosSum][_SUMVHRTDC] += FT9->FT9_VLRTDC	// Valor de retificacoes de acrescimo (horas)


					Case AllTrim((cAliasDet)->ALIAS) == 'FSI' // Despesas
					
						aSumarios[nPosSum][_SUMQTRDES] += FT9->FT9_QTREAL // Quantidade real de despesas
						aSumarios[nPosSum][_SUMVLRDES] += FT9->FT9_VLREAL // Valor real de despesas
						aSumarios[nPosSum][_SUMQTSDES] += FT9->FT9_QTSALD // Saldo de despesas
						aSumarios[nPosSum][_SUMVLSDES] += FT9->FT9_VLSALD // Saldo de valor de despesas
						aSumarios[nPosSum][_SUMQDRTAC] += FT9->FT9_QTRTAC	// Quantidade de retificacoes de acrescimo (despesas)
						aSumarios[nPosSum][_SUMVDRTAC] += FT9->FT9_VLRTAC	// Valor de retificacoes de acrescimo (despesas)
						aSumarios[nPosSum][_SUMQDRTDC] += FT9->FT9_QTRTDC	// Quantidade de retificacoes de decrescimo (despesas)
						aSumarios[nPosSum][_SUMVDRTDC] += FT9->FT9_VLRTDC	// Valor de retificacoes de acrescimo (despesas)

					Case AllTrim((cAliasDet)->ALIAS) == 'FSRH' // Eventos de Honorarios

						aSumarios[nPosSum][_SUMQTEVHO] += FT9->FT9_QTREAL // Quantidade de eventos de honorarios
						aSumarios[nPosSum][_SUMVLEVHO] += FT9->FT9_VLREAL // Valor de eventos de honorarios
					
					Case AllTrim((cAliasDet)->ALIAS) == 'FSRD' // Eventos de Despesas                     
					
						aSumarios[nPosSum][_SUMQTEVDE] += FT9->FT9_QTREAL // Quantidade de eventos de despesas
						aSumarios[nPosSum][_SUMVLEVDE] += FT9->FT9_VLREAL // Valor de eventos de despesas
					
				EndCase
				
			EndIf
			
		Next nLoop

		cSequen := Soma1(cSequen)

		(cAliasDet)->(DbSkip())
			
	EndDo
	
	// Se houver sumarios, faz a gravacao
	If Len(aSumarios) > 0
	
		// Ordena por tipo de sumario e codigo
		aSumarios := aSort(aSumarios,,,{ | _x, _y | _x[_SUMTIPSUM]+_x[_SUMCODIGO] < _y[_SUMTIPSUM]+_y[_SUMCODIGO]})
	
		cSequen := '001' // Sequencia recebe tres digitos para sumarios

		For nLoop := 1 to Len(aSumarios)
		
			FS9->(RecLock('FS9',.T.))
			
			FS9->FS9_FILIAL	:= xFilial('FS9')
			FS9->FS9_TIPO	:= '2'
			FS9->FS9_NUMERO	:= (cAliasFTR)->FTR_NUMFAT
			FS9->FS9_SEQ	:= cSequen
			FS9->FS9_TIPSUM	:= aSumarios[nLoop][_SUMTIPSUM]
			FS9->FS9_CODIGO	:= aSumarios[nLoop][_SUMCODIGO]
			FS9->FS9_TMKREV	:= aSumarios[nLoop][_SUMTMKREV]
			FS9->FS9_QTRHON	:= aSumarios[nLoop][_SUMQTRHON]
			FS9->FS9_VLRHON	:= aSumarios[nLoop][_SUMVLRHON]
			FS9->FS9_QTSHON	:= aSumarios[nLoop][_SUMQTSHON]
			FS9->FS9_VLSHON	:= aSumarios[nLoop][_SUMVLSHON]
			FS9->FS9_QTRDES	:= aSumarios[nLoop][_SUMQTRDES]
			FS9->FS9_VLRDES	:= aSumarios[nLoop][_SUMVLRDES]
			FS9->FS9_QTSDES	:= aSumarios[nLoop][_SUMQTSDES]
			FS9->FS9_VLSDES	:= aSumarios[nLoop][_SUMVLSDES]
			FS9->FS9_QTEVHO	:= aSumarios[nLoop][_SUMQTEVHO]
			FS9->FS9_VLEVHO	:= aSumarios[nLoop][_SUMVLEVHO]
			FS9->FS9_QTEVDE	:= aSumarios[nLoop][_SUMQTEVDE]
			FS9->FS9_VLEVDE	:= aSumarios[nLoop][_SUMVLEVDE]
			FS9->FS9_QHRTAC	:= aSumarios[nLoop][_SUMQHRTAC]
			FS9->FS9_VHRTAC	:= aSumarios[nLoop][_SUMVHRTAC]
			FS9->FS9_QHRTDC	:= aSumarios[nLoop][_SUMQHRTDC]
			FS9->FS9_VHRTDC	:= aSumarios[nLoop][_SUMVHRTDC]
			FS9->FS9_QDRTAC	:= aSumarios[nLoop][_SUMQDRTAC]
			FS9->FS9_VDRTAC	:= aSumarios[nLoop][_SUMVDRTAC]
			FS9->FS9_QDRTDC	:= aSumarios[nLoop][_SUMQDRTDC]
			FS9->FS9_VDRTDC	:= aSumarios[nLoop][_SUMVDRTDC]

			FS9->(MsUnlock())

			cSequen := Soma1(cSequen)

		Next nLoop
	
	EndIf
		
EndIf

(cAliasDet)->(DbCloseArea())

RestArea(aArea)

Return aRet
