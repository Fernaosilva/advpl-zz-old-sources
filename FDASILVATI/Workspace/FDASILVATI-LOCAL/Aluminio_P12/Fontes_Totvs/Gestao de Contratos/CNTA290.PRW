#include "protheus.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "Topconn.ch"
#include "TbiCode.ch"
#include "CNTA290.ch"


#DEFINE DEF_SVIGE "05" //Vigente

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CNTA290  ³ Autor ³                       ³ Data ³24.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ JOB para apropriação do cronograma contábil                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CNTA290(cExp01,cExp02,cExp03)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Codigo da Empresa                                 ³±±
±±³          ³ cExp02 - Codigo da Filial                                  ³±±
±±³          ³ cExp03 - Horario da execicao HH:MM / Intervalo entre as    ³±±
±±³          ³          execucoes                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

// funcao apenas para SCHE() apenas para debugar o fonte SCHED010()
Function CNTA290(aParam)

Private lMsErroAuto := .F.
Private lFail       := .F.
Private cPerg       := "CNTA290"

ConOut("Executando")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a rotina e executada atraves de um JOB   ³
//³ ou pelo menu                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetRemoteType() == -1//Execucao por JOB
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a rotina e executada entre um intervalo  ³
	//³ ou em um horario estabelecido                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RpcSetType ( 3 )
	wfprepenv(aParam[1] , aParam[2] ,,{"SM0","CT2","CN9","CNW","CNV"})
	
	CHKFILE("SM0")
	DbGoTop()
	CN290Exc(.T.,SM0->M0_CODIGO,SM0->M0_CODFIL)
	RESET ENVIRONMENT
	
Else //Execucao por Menu
	AjustaSX1(cPerg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//³MV_PAR01 - Periodo De?     										     ³
	//³MV_PAR02 - Periodo Ate?       							           ³
	//³MV_PAR03 - Tipo de Movimento?	                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Pergunte("CNT290")
		//Adicionado a Contabilizacao dos reajustes e estornos dos Caucoes.
		Processa( {|| CN290Exc(.F.),CNTA290INCCTB(),CNTA290ESTCTB() } )
	Endif
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CN290Exc ³ Autor ³                       ³ Data ³24.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Executa JOB para apropriação do cronograma contábil        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CN290Exc(lExp01)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 - Executado pelo job                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CN290Exc(lJob)

Local cArqCtb       := ""
Local cLoteCtb      := ""
Local cNumCron
Local lContinua     :=.T.
Local lDigita       := If(lJob,.F.,If(MV_PAR04=1,.T.,.F.))
Local lAglutina     := If(lJob,.F.,If(MV_PAR05=1,.T.,.F.))
Local nTotalLCtb    := 0
Local dDataini      :=(dDatabase-SuperGetMv("MV_CNTDTIN"))

Private lMsErroAuto := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero do lote contabil                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
If MsSeek(xFilial()+"09GCT")
	cLoteCtb := AllTrim(X5Descri())
Else
	cLoteCtb := "GCT "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera historico                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cTxLog := STR0001+" - "+DTOC(dDataBase)+" - "+time()+CHR(13)+CHR(10)//"Log de execucao "
cTxLog += Replicate("-",128)+CHR(13)+CHR(10)
DbselectArea("CNW")
DbSetOrder(1)

If lContinua
	nStack := GetSX8Len()
	If lJob
		cTxLog +=STR0001+" - " + time()+CHR(13)+CHR(10) //"Gerando apropriação do Cronograma Contabil"
		cTxLog += Replicate("-",128)+CHR(13)+CHR(10)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra parcelas de contratos automaticos ³
	//³ pendentes para a data atual              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cArqTrb	:= CriaTrab( nil, .F. )
	cQuery := "SELECT DISTINCT CNV.*,CNW.* FROM " + RetSQLName("CN9")+ " CN9, "  + RetSQLName("CNV") + " CNV, " + RetSQLName("CNW") + " CNW "
	cQuery += "WHERE "
	cQuery += "CNV.CNV_FILIAL = '"+ xFilial("CNV") +"' AND "
	cQuery += "CNW.CNW_FILIAL = '"+ xFilial("CNW") +"' AND "
	cQuery += "CN9.CN9_FILIAL = '"+ xFilial("CN9") +"' AND "
	
	cQuery += "CNV.CNV_NUMERO = CNW.CNW_NUMERO AND "
	cQuery += "CNV.CNV_REVISA = CNW.CNW_REVISA AND "
   cQuery += "CNV.CNV_CONTRA = CNW.CNW_CONTRA AND "
	cQuery += "CN9.CN9_NUMERO = CNW.CNW_CONTRA AND "
	If lJob
		cQuery += "CNW.CNW_DTPREV >= '"+ dtos(dDataini)  +"' AND "
		cQuery += "CNW.CNW_DTPREV <= '"+ dtos(dDataBase) +"' AND "
	Else
		cQuery += "CNW.CNW_DTPREV >= '"+ dtos(MV_PAR01)  +"' AND "
		cQuery += "CNW.CNW_DTPREV <= '"+ dtos(MV_PAR02)  +"' AND "
	Endif
	cQuery += "CN9.CN9_SITUAC = '"+ DEF_SVIGE +"' AND "
	cQuery += "CNV.CNV_REVISA = CN9.CN9_REVISA  AND "
	cQuery += "CNW.CNW_REVISA = CN9.CN9_REVISA  AND "

	If lJob
		cQuery += "CNW.CNW_FLGAPR in (' ','2') AND "
	Else
		If MV_PAR03=1
			cQuery += "CNW.CNW_FLGAPR in (' ','2') AND "
		ElseIf MV_PAR03=2
			cQuery += "CNW.CNW_FLGAPR = '1' AND "
		Endif
	Endif
	cQuery += "CN9.D_E_L_E_T_ = ' ' AND "
	cQuery += "CNV.D_E_L_E_T_ = ' ' AND "
	cQuery += "CNW.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY CNW.CNW_NUMERO,CNW.CNW_PARCEL"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cabecalho da contabilizacao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cArqTrb)->(Eof())
		If lJob
		  cTxLog += STR0009 + " - "+STR0002 + " - " + time()+CHR(13)+CHR(10)
		Else
			If Aviso(OemToAnsi(STR0009),OemToAnsi(STR0002),{OemToAnsi(STR0010)}) == 1
				lFail:=.F.
			Endif
		Endif
		Return lFail
	Endif
	nHdlPrv :=HeadProva(cLoteCtb,"CNTA290",Subs(cUsuario,7,6),@cArqCtb)
	
	While !(cArqTrb)->(Eof())
		CN9->(dbSetOrder(1))
		CN9->(dbSeek(xFilial("CN9")+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA))

		CNA->(dbSetOrder(1))
		CNA->(dbSeek(xFilial("CNA")+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNV_PLANIL))
	
		lContinua := .T.    
		DbselectArea("CNW")
		DbSetOrder(1)
		If MsSeek(xFilial()+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNW_NUMERO+(cArqTrb)->CNW_PARCEL)
			nTotalLCtb	:= DetProva(nHdlPrv,"693","CNTA290",cLoteCtb)
		Endif
		DbselectArea(cArqTrb)
		cNumCron:=(cArqTrb)->CNW_NUMERO
      if lJob
	      cTxLog += STR0012 +" - "+(cArqTrb)->CNW_CONTRA+" - "+(cArqTrb)->CNW_REVISA+" - "+(cArqTrb)->CNW_NUMERO+" - "+(cArqTrb)->CNW_PARCEL+CHR(13)+CHR(10)
	   Endif 
	   If lJob
	   Endif
		(cArqTrb)->(dbSkip())
		IF nHdlPrv <= 0
		   if !lJob
 			   HELP(" ",1,"SEM_LANC")
 			Endif   
			lCtbOnLine := .F.
		EndIf
		If nHdlPrv > 0
			DbselectArea("CT2")
			// Rodape do lancamento gerando os totais.
			Rodaprova(nHdlPrv,nTotallCtb)
			
			If nTotalLCtb > 0
				cA100Incl(cArqCtb,nHdlPrv,1,cLoteCtb,lDigita,lAglutina)
			EndIf
			DbselectArea("CNW")
		EndIf
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravando os Flags e Data                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbselectArea("CNW") 
  	DbSetOrder(1)

	DbSelectArea(cArqTrb)
	DbGoTop()
	While !(cArqTrb)->(Eof())

  		DbselectArea("CNW") 
  		dbSetOrder(1)
		If MsSeek(xFilial()+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNW_NUMERO+(cArqTrb)->CNW_PARCEL)
			RecLock("CNW",.F.)
			CNW->CNW_FLGAPR := "1"
			CNW->CNW_DTLANC := DDatabase
			CNW->(MsUnLock())
		Endif
		DbSelectArea(cArqTrb)
		(cArqTrb)->(dbSkip())
	EndDo                

	(cArqTrb)->(dbCloseArea())

	If lJob
	  cTxLog += STR0005 +" - " + time()+CHR(13)+CHR(10)
	Else  
	   Aviso(OemToAnsi(STR0009),OemToAnsi(STR0005),{OemToAnsi(STR0010)})
	EndIf
	cTxLog += STR0005 + time()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa gravacao do arquivo de historico          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MemoWrite(Criatrab(,.f.)+".LOG",cTxLog)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite alerta com o log do processamento           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MEnviaMail("041",{cTxLog})

Return lFail


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³Priscila Prado          ³Data³ 19/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cria o grupo de perguntas no SX1 caso o mesmo nao exista     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)
Local cAlias     := Alias()
Local aRegistros := {}
Local i          := 0
Local j          := 0
Local nTamSX1    := Len(SX1->X1_GRUPO)

aadd(aRegistros,{	"CNT290","01","Período De?"       ,"","","mv_ch1","D",8,0,0,"G","","mv_par01" ,"","","","","","","","","","","","","","","","","","","","","","","","","","","","","" ,""})
aadd(aRegistros,{	"CNT290","02","Período Até?"      ,"","","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","" ,"","","" ,""})
aadd(aRegistros,{	"CNT290","03","Tipo de Movimento?","","","mv_ch3",	"N",1,0,0,"C","","mv_par03","Abertos","","","","","Processados","","","","","Todos","","","","","","","","","","","","","","","","","","","" })
aadd(aRegistros,{	"CNT290","04","Mostra Lançamento?","","","mv_ch4",	"N",1,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","","" })
aadd(aRegistros,{	"CNT290","05","Aglutina Lancto. ?","","","mv_ch5",	"N",1,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","","" })

DbSelectArea("SX1")
For i:=1 to Len(aRegistros)
	If !dbSeek(PadR(aRegistros[i,1],nTamSX1)+aRegistros[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegistros[i,j])
		Next j
		MsUnlock()
	EndIf
Next I
dbSelectArea(cAlias)
Return

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CNTA290ESTCTB    ³Autor ³TOTVS S/A          ³Data³ 07/01/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Contabiliza caução    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
Static Function CNTA290INCCTB()

Local aArea		:= getArea()
Local aAreaCX9	:= getArea("CX9")
Local aFlagCTB	:= {}
Local cQuery 		:= ""
Local cAlias		:= getNextAlias()
Local cArqCtb 	:= ""
Local cLotCont	:= ""
Local cChaveBusca	:= ""
Local lHeader 	:= .F.
Local lDigita		:= iif(MV_PAR04 == 1,.T.,.F.)
Local lAglutina	:= iif(MV_PAR05 == 1,.T.,.F.)
Local nTotal		:= 0
Local nHdlPrv 	:= 0

	dbSelectArea("SX5")
		SX5->(msSeek(xFilial("SX5")+"09COM"))
		
	dbSelectArea("CX9")
		CX9->(dbGotop())
		
	if(ctbInUse())
		cLotCont := allTrim(SX5->X5_DESCRI)	
	else
		cLotCont := subStr(SX5->X5_DESCRI,1,4)		
	endif
		
	cQuery := ""
	cQuery += "SELECT CX9.R_E_C_N_O_ AS RECNO													" + CRLF
	cQuery += "FROM "+RetSqlName("CX9")+" CX9												" + CRLF
	cQuery += "WHERE  D_E_L_E_T_ = ' '														" + CRLF
	cQuery += "AND    CX9.CX9_FILIAL = '" + xFilial("CX9") + "'									" + CRLF
	cQuery += "AND    CX9.CX9_ITEM   <> '001'													" + CRLF
	cQuery += "AND    CX9.CX9_DTREAJ BETWEEN '" + dTos(MV_PAR01) + "' AND '" + dTos(MV_PAR02) + "'	" + CRLF
	cQuery += "AND    CX9.CX9_ESTORN <> '1'													" + CRLF
	do Case
		case(MV_PAR03 == 1)
			cQuery += "AND    CX9.CX9_LAINC  <> 'S'"
		case(MV_PAR03 == 2)
			cQuery += "AND    CX9.CX9_LAINC  = 'S'"
	endCase

	if(select(cAlias) > 0) ; (cAlias)->(dbCloseArea()) ; endIf

	tcQuery cQuery New Alias((cAlias))

	dbSelectArea((cAlias))
		(cAlias)->(dbGoTop())

	if((cAlias)->(!eof()))
		while((cAlias)->(!eof()))
	
			CX9->(dbGoTo((cAlias)->RECNO))
			
			aadd(aFlagCTB,{"CX9_LAINC","S","CX9",CX9->(Recno()),0,0,0})
			
			nHdlPrv := headProva(cLotCont,"CNTA290INCCTB",subStr(cUsuario,7,6),@cArqCtb)
			
			if(nHdlPrv <= 0)
				help(" ",1,"SEM_LANC")
			else
				lHeader := .T.
			endIf
		
			if(lHeader)
				nTotal += detProva(nHdlPrv,"69H","CNTA290INCCTB",cLotCont,,,,,@cChaveBusca,/*@aCT5*/,,@aFlagCTB,{"CX9",CX9->(Recno())})
		
				rodaProva(nHdlPrv,nTotal)
		
				cA100Incl(cArqCtb,;
					nHdlPrv,;
					3 /*nOpcx*/,;
					cLotCont,;
					lDigita,;
					lAglutina,;
					/*cOnLine*/,;
					/*dData*/,;
					/*dReproc*/,;
					@aFlagCTB,;
					/*aDadosProva*/,;
					/*aDiario*/)		
			endIf
			
			(cAlias)->(dbSkip())
		endDo
	endIf
	
	(cAlias)->(dbCloseArea())
	restArea(aArea)
	restArea(aAreaCX9)

Return()
/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CNTA290ESTCTB    ³Autor ³TOTVS S/A          ³Data³ 07/01/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Contabiliza caução    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
Static Function CNTA290ESTCTB()

Local aArea		:= getArea()
Local aAreaCX9	:= getArea("CX9")
Local aFlagCTB	:= {}
Local cQuery 		:= ""
Local cAlias		:= getNextAlias()
Local cArqCtb 	:= ""
Local cLotCont	:= ""
Local cChaveBusca	:= ""
Local lHeader 	:= .F.
Local lDigita		:= iif(MV_PAR04 == 1,.T.,.F.)
Local lAglutina	:= iif(MV_PAR05 == 1,.T.,.F.)
Local nTotal		:= 0
Local nHdlPrv 	:= 0

	dbSelectArea("SX5")
		SX5->(msSeek(xFilial("SX5")+"09COM"))
		
	dbSelectArea("CX9")
		CX9->(dbGotop())
		
	if(ctbInUse())
		cLotCont := allTrim(SX5->X5_DESCRI)	
	else
		cLotCont := subStr(SX5->X5_DESCRI,1,4)		
	endif
		
	cQuery := ""
	cQuery += "SELECT CX9.R_E_C_N_O_ AS RECNO													" + CRLF
	cQuery += "FROM "+RetSqlName("CX9")+" CX9												" + CRLF
	cQuery += "WHERE  D_E_L_E_T_ = ' '														" + CRLF
	cQuery += "AND    CX9.CX9_FILIAL = '" + xFilial("CX9") + "'									" + CRLF
	cQuery += "AND    CX9.CX9_ITEM   <> '001'													" + CRLF
	cQuery += "AND    CX9.CX9_DTREAJ BETWEEN '" + dTos(MV_PAR01) + "' AND '" + dTos(MV_PAR02) + "'	" + CRLF
	cQuery += "AND    CX9.CX9_ESTORN = '1'													" + CRLF
	do Case
		case(MV_PAR03 == 1)
			cQuery += "AND    CX9.CX9_LAEST  <> 'S'"
		case(MV_PAR03 == 2)
			cQuery += "AND    CX9.CX9_LAEST  = 'S'"
	endCase

	if(select(cAlias) > 0) ; (cAlias)->(dbCloseArea()) ; endIf

	tcQuery cQuery New Alias((cAlias))

	dbSelectArea((cAlias))
		(cAlias)->(dbGoTop())

	if((cAlias)->(!eof()))
		while((cAlias)->(!eof()))
	
			CX9->(dbGoTo((cAlias)->RECNO))
			
			aadd(aFlagCTB,{"CX9_LAEST","S","CX9",CX9->(Recno()),0,0,0})
			
			nHdlPrv := headProva(cLotCont,"CNTA290ESTCTB",subStr(cUsuario,7,6),@cArqCtb)
			
			if(nHdlPrv <= 0)
				help(" ",1,"SEM_LANC")
			else
				lHeader := .T.
			endIf
		
			if(lHeader)
				nTotal += detProva(nHdlPrv,"69I","CNTA290ESTCTB",cLotCont,,,,,@cChaveBusca,/*@aCT5*/,,@aFlagCTB,{"CX9",CX9->(Recno())})
		
				rodaProva(nHdlPrv,nTotal)
		
				cA100Incl(cArqCtb,;
					nHdlPrv,;
					3 /*nOpcx*/,;
					cLotCont,;
					lDigita,;
					lAglutina,;
					/*cOnLine*/,;
					/*dData*/,;
					/*dReproc*/,;
					@aFlagCTB,;
					/*aDadosProva*/,;
					/*aDiario*/)		
			endIf
			
			(cAlias)->(dbSkip())
		endDo
	endIf
	
	(cAlias)->(dbCloseArea())
	restArea(aArea)
	restArea(aAreaCX9)

Return()

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CN290ESTOR    ³Autor ³Andrews Egas          ³Data³ 25/08/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Estorna apropriação contabil por item da CNW    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/
Function CN290ESTOR(cContra)

Local cArqCtb       := ""
Local cLoteCtb      := ""
Local cNumCron
Local lContinua     :=.T.
Local nTotalLCtb    := 0
Local aArea		:= getArea()
//Local dDataini      :=(dDatabase-SuperGetMv("MV_CNTDTIN"))

Private lMsErroAuto := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero do lote contabil                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
If MsSeek(xFilial()+"09GCT")
	cLoteCtb := AllTrim(X5Descri())
Else
	cLoteCtb := "GCT "
EndIf


DbselectArea("CNW")
DbSetOrder(1)

If lContinua
	nStack := GetSX8Len()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra parcelas de contratos automaticos ³
	//³ pendentes para a data atual              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cArqTrb	:= CriaTrab( nil, .F. )
	cQuery := "SELECT DISTINCT CNV.*,CNW.* FROM " + RetSQLName("CN9")+ " CN9, "  + RetSQLName("CNV") + " CNV, " + RetSQLName("CNW") + " CNW "
	cQuery += "WHERE "
	cQuery += "CNV.CNV_FILIAL = '"+ xFilial("CNV") +"' AND "
	cQuery += "CNW.CNW_FILIAL = '"+ xFilial("CNW") +"' AND "
	cQuery += "CN9.CN9_FILIAL = '"+ xFilial("CN9") +"' AND "
	
	cQuery += "CNV.CNV_NUMERO = CNW.CNW_NUMERO AND "
	cQuery += "CNV.CNV_REVISA = CNW.CNW_REVISA AND "
	cQuery += "CN9_NUMERO = '" + cContra + "'  AND " //Pega o contrato atual para desfazer as apropriações
   	cQuery += "CNV.CNV_CONTRA = CNW.CNW_CONTRA AND "
	cQuery += "CN9.CN9_NUMERO = CNW.CNW_CONTRA AND "

	cQuery += "CN9.CN9_SITUAC = '"+ DEF_SVIGE +"' AND "
	cQuery += "CNV.CNV_REVISA = CN9.CN9_REVISA  AND "
	cQuery += "CNW.CNW_REVISA = CN9.CN9_REVISA  AND "

	cQuery += "CNW.CNW_FLGAPR = '1' AND " // só os que ja foram contabilizados

	cQuery += "CN9.D_E_L_E_T_ = ' ' AND "
	cQuery += "CNV.D_E_L_E_T_ = ' ' AND "
	cQuery += "CNW.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY CNW.CNW_NUMERO,CNW.CNW_PARCEL"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cabecalho da contabilizacao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(cArqTrb)->(Eof())

		nHdlPrv :=HeadProva(cLoteCtb,"CN290ESTOR",Subs(cUsuario,7,6),@cArqCtb)
		
		While !(cArqTrb)->(Eof())
			CN9->(dbSetOrder(1))
			CN9->(dbSeek(xFilial("CN9")+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA))
	
			CNA->(dbSetOrder(1))
			CNA->(dbSeek(xFilial("CNA")+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNV_PLANIL))
		
			lContinua := .T.    
			DbselectArea("CNW")
			DbSetOrder(1)
			If MsSeek(xFilial()+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNW_NUMERO+(cArqTrb)->CNW_PARCEL)
				nTotalLCtb	:= DetProva(nHdlPrv,"69J","CN290ESTOR",cLoteCtb)
			Endif
			DbselectArea(cArqTrb)
			cNumCron:=(cArqTrb)->CNW_NUMERO
	
			(cArqTrb)->(dbSkip())
			IF nHdlPrv <= 0
	 			   HELP(" ",1,"SEM_LANC")
				lCtbOnLine := .F.
			EndIf
			If nHdlPrv > 0
				DbselectArea("CT2")
				// Rodape do lancamento gerando os totais.
				Rodaprova(nHdlPrv,nTotallCtb)
				
				If nTotalLCtb > 0
					cA100Incl(cArqCtb,nHdlPrv,1,cLoteCtb,.F.,.F.)
				EndIf
				DbselectArea("CNW")
			EndIf
		EndDo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravando os Flags e Data                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		DbselectArea("CNW") 
	  	DbSetOrder(1)
	
		DbSelectArea(cArqTrb)
		DbGoTop()
		While !(cArqTrb)->(Eof())
	
	  		DbselectArea("CNW") 
	  		dbSetOrder(1)
			If MsSeek(xFilial()+(cArqTrb)->CNW_CONTRA+(cArqTrb)->CNW_REVISA+(cArqTrb)->CNW_NUMERO+(cArqTrb)->CNW_PARCEL)
				RecLock("CNW",.F.)
				CNW->CNW_FLGAPR := "2"
				CNW->CNW_DTLANC := CTOD("        ")
				CNW->(MsUnLock())
			Endif
			If MsSeek(xFilial()+(cArqTrb)->CNW_CONTRA+soma1((cArqTrb)->CNW_REVISA)+(cArqTrb)->CNW_NUMERO+(cArqTrb)->CNW_PARCEL)
				RecLock("CNW",.F.)
				CNW->CNW_FLGAPR := "2"
				CNW->CNW_DTLANC := CTOD("        ")
				CNW->(MsUnLock())
			Endif
			DbSelectArea(cArqTrb)
			(cArqTrb)->(dbSkip())
		EndDo                
	
		(cArqTrb)->(dbCloseArea())
	
	
	EndIf
EndIf
restArea(aArea)
Return
