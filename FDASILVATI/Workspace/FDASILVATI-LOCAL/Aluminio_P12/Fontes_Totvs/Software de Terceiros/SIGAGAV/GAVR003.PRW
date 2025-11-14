#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVR003.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GAVR003   º Autor ³ Fernando Salvatori º Data ³ 01/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Sumario de Despesas                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVR003

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1		:= STR0001//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2		:= STR0002//"de acordo com os parametros informados pelo usuario."
Local cDesc3		:= STR0003//"SUMARIO DE DESPESAS"
Local cPict			:= ""
Local titulo		:= STR0003//"SUMARIO DE DESPESAS"
Local nLin			:= 80
Local Cabec1		:= ""
Local Cabec2		:= ""
Local imprime		:= .T.
Local aOrd			:= {}
Local cArqTrb       := ""
Local lUsaQuery     := .F.
Local cPerg         := "GVR003"

If FunName() != "GAVT001"
	Private lEnd		:= .F.
	Private lAbortPrint	:= .F.
	Private CbTxt		:= ""
	Private limite		:= 220
	Private tamanho		:= "G"
	Private nomeprog	:= "GAVR003" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo		:= 18
	Private aReturn		:= { STR0004, 1, STR0005, 2, 2, 1, "", 1}//"Zebrado"//"Administracao"
	Private nLastKey	:= 0
	Private cbcont		:= 00
	Private CONTFL		:= 01
	Private m_pag		:= 01
	Private wnrel		:= "GAVR003" // Coloque aqui o nome do arquivo usado para impressao em disco
	
	#IFDEF TOP
		If TCSrvType() != "AS/400" // Não seta query para AS/400
			lUsaQuery := .T.
		EndIf
	#ENDIF
	
	Pergunte( cPerg , .F. )
	
	dbSelectArea("FSP")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	wnrel := SetPrint("FSP",NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,"FSP")
	
	If nLastKey == 27
		Return
	Endif
EndIf

nTipo := If(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Processa({|| RunQuery(lUsaQuery,@cArqTrb) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(lUsaQuery,Cabec1,Cabec2,Titulo,nLin) },Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechando arquivo temporario.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

#IFNDEF TOP
	If File( cArqTrb + GetDBExtension() )
		FErase(cArqTrb + GetDBExtension())
	EndIf
	
	If File( cArqTrb + OrdBagExt() )
		FErase(cArqTrb + OrdBagExt())
	EndIf
#ENDIF

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNQUERY  º Autor ³ Fernando Salvatori º Data ³ 01/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Cria arquivo temporario com dados utilizados no relatorio. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR003                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunQuery(lUsaQuery,cArqTrb)
Local cQuery  := ""		//Filtro do Relatorio
Local aCampos := {}		//Campos do arquivo temporario
Local aTam    := {}		//Guarda estrutura dos campos que sao impressos
Local cIndFSP := ""     //Indice FSP
Local cIndFSI := ""     //Indice FSI
Local cWhile  := ""     //Cache para While

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso esteja usando TOP, roda query com dados filtrados.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaQuery
	cQuery := "SELECT DISTINCT "
	cQuery += "FSP.FSP_NUMPFA TRB_NUMPFA, "
	cQuery += "FSP.FSP_DATA   TRB_DATA,   "
	cQuery += "FSI.FSI_ASSUNT TRB_ASSUNT, "
	cQuery += "FSI.FSI_TIMEK  TRB_TIMEK,  "
	cQuery += "FSI.FSI_TIPOD  TRB_TIPOD,  "
	cQuery += "FSI.FSI_VLRUNI TRB_VLRUNI, "
	cQuery += "FSI.FSI_QUANT  TRB_QUANT , "
	cQuery += "FSI.FSI_CODRAT TRB_CODRAT, "
	cQuery += "FSI.FSI_MSIDEN TRB_MSIDEN  "
	
	cQuery += "FROM "+RetSQLName("FSP")+" FSP, "
	cQuery += "     "+RetSQLName("FSI")+" FSI  "
	cQuery += "WHERE FSP.FSP_FILIAL = '"+xFilial("FSP")+"' "
	cQuery += "  AND FSP.D_E_L_E_T_ = ' ' "	
	cQuery += "  AND FSI.FSI_FILIAL = '"+xFilial("FSI")+"' "
	cQuery += "  AND FSI.D_E_L_E_T_ = ' ' "
	cQuery += "  AND FSI.FSI_IDPFAT = FSP.FSP_IDPFAT "
	
	If FunName() != "GAVT001"
		cQuery += "  AND FSP_DATA   BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' "
		cQuery += "  AND FSP_NUMPFA BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		cQuery += "  AND FSI_ASSUNT BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
		cQuery += "  AND FSI_TIMEK  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
		cQuery += "  AND FSI_TIPOD  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
	Else
		cQuery += "  AND FSP.FSP_NUMPFA = '"+(cAliasTmp)->NUMPFA+"' "
	EndIf
	
	cQuery += "ORDER BY TRB_NUMPFA , TRB_ASSUNT , TRB_DATA , TRB_TIPOD , TRB_TIMEK"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comandos de execucao da query                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery( cQuery )
	
	If Select("TRB") > 0
		TRB->( dbCloseArea() )
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera tipos das variaveis, pois o padrao SQL eh sempre string      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetField("TRB", "TRB_VLRUNI", "N" , TamSX3("FSI_VLRUNI")[1] , TamSX3("FSI_VLRUNI")[2] )
	TCSetField("TRB", "TRB_QUANT" , "N" , TamSX3("FSI_QUANT")[1] , TamSX3("FSI_QUANT")[2] )
	TCSetField("TRB", "TRB_DATA"  , "D" , TamSX3("FSP_DATA")[1]   , TamSX3("FSP_DATA")[2]   )
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena tipagem das variaveis.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTam := TamSX3("FSP_NUMPFA")
	AAdd( aCampos,{"TRB_NUMPFA","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSP_DATA")
	AAdd( aCampos,{"TRB_DATA","D",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_ASSUNT")
	AAdd( aCampos,{"TRB_ASSUNT","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_TIMEK")
	AAdd( aCampos,{"TRB_TIMEK","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_TIPOD")
	AAdd( aCampos,{"TRB_TIPOD","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_CODRAT")
	AAdd( aCampos,{"TRB_CODRAT","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_MSIDEN")
	AAdd( aCampos,{"TRB_MSIDEN","C",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_VLRUNI")
	AAdd( aCampos,{"TRB_VLRUNI","N",aTam[1], aTam[2]} )
	
	aTam := TamSX3("FSI_QUANT")
	AAdd( aCampos,{"TRB_QUANT","N",aTam[1], aTam[2]} )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario para guardar dados para impressao.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTrb := CriaTrab( aCampos, .T. )
	dbUseArea (.T.,,cArqTrb,"TRB")
	
	FSA->( dbSetOrder(1) )
	
	cQuery := "FSI_FILIAL = '"+xFilial("FSI")+"'"
	If FunName() != "GAVT001"	
		cQuery += " .And. FSI_ASSUNT >= '"+MV_PAR05+"' .And. FSI_ASSUNT <=  '"+MV_PAR06+"'"
		cQuery += " .And. FSI_TIMEK  >= '"+MV_PAR07+"' .And. FSI_TIMEK  <= '"+MV_PAR08+"'"
		cQuery += " .And. FSI_TIPOD  >= '"+MV_PAR09+"' .And. FSI_TIPOD  <= '"+MV_PAR10+"'"
	EndIf
	
	dbSelectArea("FSI")
	dbSetOrder(7)
	cIndFSI := CriaTrab(Nil, .F.)
	IndRegua("FSI",cIndFSI,IndexKey(),,cQuery)
	
	cQuery := "FSP_FILIAL = '"+xFilial("FSP")+"'"
	If FunName() != "GAVT001"
		cQuery += " .And. DtoS(FSP_DATA) >= '"+DtoS(MV_PAR01)+"' .And. DtoS(FSP_DATA) <= '"+DtoS(MV_PAR02)+"'"
		cQuery += " .And. FSP_NUMPFA >= '"+MV_PAR03+"' .And. FSP_NUMPFA <= '"+MV_PAR04+"'"
	Else
		cQuery += " .And. FSP_NUMPFA == '"+(cAliasTmp)->NUMPFA+"'"
	EndIf
	
	dbSelectArea("FSP")
	dbSetOrder(1)
	cIndFSP := CriaTrab(Nil, .F.)
	IndRegua("FSP",cIndFSP,IndexKey(),,cQuery)
	
	dbGotop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do temporario.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While !Eof()
		If FSI->( dbSeek(cWhile := xFilial("FSI")+FSP->FSP_IDPFAT ) )
			Do While FSI->( !Eof() .And. cWhile == FSI_FILIAL+FSI_IDPFAT )
				If FSA->( dbSeek( xFilial("FSA") + FSI->FSI_TIMEK ) )
					TRB->( RecLock("TRB", .T.))
					TRB->TRB_NUMPFA := FSP->FSP_NUMPFA
					TRB->TRB_DATA   := FSP->FSP_DATA
					TRB->TRB_ASSUNT := FSI->FSI_ASSUNT
					TRB->TRB_TIMEK  := FSI->FSI_TIMEK
					TRB->TRB_TIPOD  := FSI->FSI_TIPOD
					TRB->TRB_VLRUNI := FSI->FSI_VLRUNI
					TRB->TRB_QUANT  := FSI->FSI_QUANT
					TRB->TRB_CODRAT := FSI->FSI_CODRAT
					TRB->TRB_MSIDEN := FSI->FSI_MSIDEN
					TRB->( MsUnlock() )
				EndIf
				
				FSI->( dbSkip() )
			EndDo
		EndIf
		
		dbSkip()
	EndDo
	
	dbSelectArea("TRB")
	IndRegua("TRB",cArqTrb,"TRB_NUMPFA+TRB_ASSUNT+DtoS(TRB_DATA)+TRB_TIPOD+TRB_TIMEK")
	
	//Limpeza dos indices temporarios
	FSI->( dbCloseArea() ); ChkFile( "FSI" ); RetIndex( "FSI" )
	FSP->( dbCloseArea() ); ChkFile( "FSP" ); RetIndex( "FSP" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta arquivo de indices fisicos (IndRegua)                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File( cIndFSI + OrdBagExt() )
		FErase( cIndFSI + OrdBagExt() )
	EndIf
	
	If File( cIndFSP + OrdBagExt() )
		FErase( cIndFSP + OrdBagExt() )
	EndIf
	
EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RUNREPORT º Autor ³ Fernando Salvatori º Data ³  01/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(lUsaQuery,Cabec1,Cabec2,Titulo,nLin)
Local nCount     := 0			//Contador do Relatori
Local cAssunt    := ""			//Assunto do Contrato
Local aCol       := Array(11)	//Colunas do relatorio (12 colunas)
Local aTextMemo  := {}			//Array com Texto Memo para impressao
Local mCompl     := ""			//Texto contendo a Narrativa
Local nLoop      := 0			//Var. auxiliar para loop
Local nQtdRet    := 0			//Quantidade Retificado
Local nValCob    := 0			//Valor Cobrado
Local cPreFat    := ""			//Pre-Fatura

Local nSubTVlUnit := 0 			//Sub Total valor unitario
Local nSubTQuant  := 0 			//Sub Total quantidade
Local nSubTQtdRe  := 0 			//Sub Total quantidade retificada
Local nSubTValCob := 0 			//Sub Total valor cobrado

Local nTotTQuant  := 0 			//Sub Total quantidade
Local nTotTQtdRe  := 0 			//Sub Total quantidade retificada
Local nTotTValCob := 0 			//Sub Total valor cobrado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configuracao das conulas do relatorio.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCol[01] := 010 //"Data"
aCol[02] := 020 //"Desp"
aCol[03] := 026 //"Descricao"
aCol[04] := 076 //"Timek."
aCol[05] := 086 //"Nome Timekeeper"
aCol[06] := 118 //"Complemento"
aCol[07] := 163 //"Vlr Unit"
aCol[08] := 176 //"Qtde"
aCol[09] := 189 //"Retific"
aCol[10] := 208 //"Valor Cobrado"

dbSelectArea("TRB")
dbGotop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contagem dos registros.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaQuery
	dbEval({|| nCount += 1 })
	dbGotop()
Else
	nCount := RecCount()
EndIf

FS8->( dbSetOrder(1))
SetRegua(nCount)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre arquivo temporario para impressao dos dados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While !Eof()
	
	If cPreFat != TRB->TRB_NUMPFAT
		cPreFat := TRB->TRB_NUMPFAT
		cAssunt := ""
		Titulo := STR0007 + cPreFat//"SUMARIO DE DESPESAS - Pre-Fatura: "
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	EndIf
	
	Do While !Eof() .And. cPreFat == TRB->TRB_NUMPFAT
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAbortPrint
			@nLin,00 PSAY STR0006//"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 55
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			cAssunt := ""
			nLin := 8
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para assuntos diferentes, faz a impressao.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAssunt != TRB->TRB_ASSUNT
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime cabecalho do relatorio.                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GVR003Cab(@nLin,aCol)
			
			cAssunt := TRB->TRB_ASSUNT
		EndIf
		
		Do While !Eof() .And. cAssunt == TRB->TRB_ASSUNT .And. cPreFat == TRB->TRB_NUMPFAT
			
			IncRegua()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do relatorio. . .                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 55
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime cabecalho do relatorio.                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				GVR003Cab(@nLin,aCol)
			Endif
			
			@nLin,aCol[01] PSAY DtoC(TRB->TRB_DATA)
			@nLin,aCol[02] PSAY TRB->TRB_TIPOD
			@nLin,aCol[03] PSAY GavIdioma ("FSG", TRB->TRB_TIPOD,Nil,TRB->TRB_ASSUNT)
			@nLin,aCol[04] PSAY TRB->TRB_TIMEK
			@nLin,aCol[05] PSAY Posicione("FSA",1,xFilial("FSA")+TRB->TRB_TIMEK,"FSA_APELID")
			
			mCompl   := MSMM( TRB->TRB_CODRAT,,,,,,,,,"FTZ")
			
			If !Empty( mCompl )
				aTextMemo := aClone( BMKMem2Arr(mCompl, 40) )
				
				If Len( aTextMemo ) > 1
					For nLoop := 1 to Len( aTextMemo )
						@nLin,aCol[06] PSAY aTextMemo[nLoop]
						nLin += 1
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Impressao do cabecalho do relatorio. . .                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nLin > 55
							Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
							nLin := 8
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Imprime cabecalho do relatorio.                                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							GVR003Cab(@nLin,aCol)
						Endif
						
					Next nLoop
					nLin -= 1
				Else
					@nLin,aCol[06] PSAY aTextMemo[1]
				EndIf
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao dos valores do relatorio.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@nLin,aCol[07] PSAY TransForm(TRB->TRB_VLRUNI,PesqPict("FSI","FSI_VLRUNI"))
			@nLin,aCol[08] PSAY TransForm(TRB->TRB_QUANT,PesqPict("FSI","FSI_QUANT"))
			
			If !Empty( TRB->TRB_MSIDEN ) .And. FS8->( MsSeek( xFilial("FS8") + "FSI" + TRB->TRB_MSIDEN  ))
				nQtdRet := FS8->FS8_VLROP
				nValCob := Abs(( TRB->TRB_VLRUNI * TRB->TRB_QUANT) - ( TRB->TRB_VLRUNI * nQtdRet))
			Else
				nQtdRet := 0
				nValCob := ( TRB->TRB_VLRUNI * TRB->TRB_QUANT)
			EndIf
			
			@nLin,aCol[09] PSAY TransForm( nQtdRet, PesqPict("FSI","FSI_QUANT") )
			@nLin,aCol[10] PSAY TransForm( nValCob, PesqPict("FSI","FSI_VLRUNI") )
			
			nLin += 1
			
			nSubTVlUnit += TRB->TRB_VLRUNI
			nSubTQuant  += TRB->TRB_QUANT
			nSubTQtdRe  += nQtdRet
			nSubTValCob += nValCob
			
			dbSkip()
		EndDo
		
		@nLin,00 PSAY __PrtThinLine()
		nLin += 1
		
		@nLin,139 PSAY STR0008//"Total do Assunto "
		@nLin,aCol[07] PSAY TransForm(nSubTVlUnit,PesqPict("FSI","FSI_VLRUNI"))
		@nLin,aCol[08] PSAY TransForm(nSubTQuant,PesqPict("FSI","FSI_QUANT"))
		@nLin,aCol[09] PSAY TransForm(nSubTQtdRe,PesqPict("FSI","FSI_QUANT") )
		@nLin,aCol[10] PSAY TransForm(nSubTValCob,PesqPict("FSI","FSI_VLRUNI") )
		nLin += 1
		
		nTotTQuant  += nSubTQuant
		nTotTQtdRe  += nSubTQtdRe
		nTotTValCob += nSubTValCob
		
		nSubTVlUnit := 0
		nSubTQuant  := 0
		nSubTQtdRe  := 0
		nSubTValCob := 0
	EndDo
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o total geral do relatorio.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCount > 0
	@nLin,00 PSAY __PrtThinLine()
	nLin += 1
	
	@nLin,157 PSAY STR0009//"Total das Despesas "
	@nLin,aCol[08]+1 PSAY TransForm(nTotTQuant,PesqPict("FSI","FSI_QUANT"))
	@nLin,aCol[09]+1 PSAY TransForm(nTotTQtdRe,PesqPict("FSI","FSI_QUANT") )
	@nLin,aCol[10]+1 PSAY TransForm(nTotTValCob,PesqPict("FSI","FSI_VLRUNI") )
	
	nLin+=1
	
	Roda(CbCont,cbtxt,Tamanho)
EndIf

If FunName() != "GAVT001"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a execucao do relatorio...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SET DEVICE TO SCREEN
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se impressao em disco, chama o gerenciador de impressao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVR003Cab ºAutor  ³Fernando Salvatori  º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime cabecalho no corpo do Relatorio                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVR003                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVR003Cab(nLin,aCol)

@nLin,00 PSAY STR0010//"Assunto: "
@nLin,10 PSAY TRB->TRB_ASSUNT + " - " + Posicione("FSB",1,xFilial("FSB")+TRB->TRB_ASSUNT,"FSB_DESCRI")
nLin += 2

@nLin,aCol[01] PSAY STR0011//"Data"
@nLin,aCol[02] PSAY STR0012//"Desp"
@nLin,aCol[03] PSAY STR0013//"Descricao"
@nLin,aCol[04] PSAY STR0014//"Timek."
@nLin,aCol[05] PSAY STR0015//"Nome Timekeeper"
@nLin,aCol[06] PSAY STR0016//"Complemento"
@nLin,aCol[07] PSAY PadL(STR0017,TamSX3("FSI_VLRUNI")[1]+TamSX3("FSI_VLRUNI")[2])//"Vlr Unit"
@nLin,aCol[08] PSAY PadL(STR0018,TamSX3("FSI_QUANT")[1]+TamSX3("FSI_QUANT")[2])//"Qtde"
@nLin,aCol[09] PSAY PadL(STR0019,TamSX3("FSI_QUANT")[1]+TamSX3("FSI_QUANT")[2])//"Retific"
@nLin,aCol[10] PSAY PadL(STR0020,TamSX3("FSI_VLRUNI")[1]+TamSX3("FSI_VLRUNI")[2])//"Valor Cobrado"

nLin += 1

Return Nil
