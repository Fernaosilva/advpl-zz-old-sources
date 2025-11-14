
#Include "PROTHEUS.CH"

//+------------------------------------------------------------------
/*/{Protheus.doc} PLSUA800
PTU LayOut A800  

@author  Thiago Machado Correa
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------ 
Function PLSUA800

Local oDlg
Local nOpcA
Local cFiltro           
Local cComFil
Local lInverte := .F.
Local cQuery   := ""
Local cQry     := ""
Local cPerg    := "PLSU08"
Local cDirNov
Local aStru810	:= {}
Local aStru811	:= {}

Private cCodInt := ""
Private cCodEmp := ""
Private cMatric := ""
Private cTipReg := ""
Private cDigito := ""
Private cNomUsr := ""
Private cNumTit := ""
Private cUniOri := ""
Private cUniDes := ""
Private cCompet := ""
Private cGraDep := ""
Private cPlaInt := ""
Private cChave  := ""
Private cAno    := ""
Private cMes    := ""
Private nVlrTot := 0
Private nVlrMen := 0
Private nVlrIns := 0
Private nTipEnv := 0
Private nEnviar := 0 
Private nValorM := 0
Private nValorI := 0  
Private dDatNas := stod("")
Private dDatIni := stod("")
Private dDatFim := stod("")
Private dDatBas := stod("")
Private dDatVen := stod("")
Private dDatEmi := stod("")
Private aStru   := {}
Private nQT_TOT_R802 := 0
Private nVL_TOT_MEN  := 0
Private nVL_TOT_INS  := 0   
Private nVL_TOT_MOR  := 0
Private nVL_TOT_IOR  := 0
Private nValIR		 := 0
Private Inclui		 := .t.
Private aDesTip		 := {}
Private cMarca 		 := ""

aadd(aStru810,{"Chave","C",017,0})
aadd(aStru810,{"R810" ,"C",267,0}) 

aadd(aStru811,{"Chave","C",017,0})
aadd(aStru811,{"R811" ,"C",267,0})

If Select("R10") > 0       
	R10->(dbCloseArea())
EndIf
If Select("R11") > 0 
	R11->(dbCloseArea())
EndIf

cNomArq	:= CriaTrab( aStru810,.T. )
dbUseArea( .T.,,cNomArq,"R10",.T. )
R10->(dbCreateInd(cNomArq, "Chave", {|| Chave }))

cNomArq	:= CriaTrab( aStru811,.T. )
dbUseArea( .T.,,cNomArq,"R11",.T. )
R11->(dbCreateInd(cNomArq, "Chave", {|| Chave }))


BM1->(DBSetOrder(4)) // Composicao da Cobranca
BBT->(DBSetOrder(7)) // Titulos Gerados pelo PLS
SE1->(DBSetOrder(1)) // Titulos Gerados pelo ERP
BRP->(DBSetOrder(1)) // Grau de Parentesco
BA1->(DBSetOrder(2)) // Usuario
BA3->(DBSetOrder(1)) // Familia
BI3->(DBSetOrder(1)) // Produto
R10->(DBSetOrder(1)) 
R11->(dbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara estrutura para arquivo temporario...		                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru,{"Chave","C",017,0})
aadd(aStru,{"R802" ,"C",158,0})

AjustaSX1(cPerg)

If Pergunte(cPerg,.T.)
    
	cUniOri := mv_par01
	cUniDes := mv_par02
	dDatIni := mv_par03
	dDatFim := mv_par04
	nTipEnv := mv_par05
	nEnviar := mv_par06
	cEmpInt := GetNewPar("MV_PLSGEIN","0050")
	dDatBas := dDatabase
    cDirNov := mv_par07

	cAno := substr(dtos(dDatIni),1,4)
	cMes := substr(dtos(dDatIni),5,2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida Pergunte...									                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If substr(dtos(dDatIni),1,6) <> substr(dtos(dDatFim),1,6)
		MsgAlert("Intervalo de datas devem pertencer ao mesmo mes!")
		Return
	Endif
	
    cCompet := substr(dtos(dDatIni),3,4)

	If nTipEnv == 1 //Demonstrativo
	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria filtro para listar somente os Titulos...	                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case nEnviar = 1
				cComFil := " AND BBT_ENV800 <> '1' "
			Case nEnviar = 2
				cComFil := " AND BBT_ENV800 = '1' "
			Case nEnviar = 3
				cComFil := ""
			Otherwise
				cComFil := ""
		Endcase
		
		cFiltro := "@BBT_FILIAL = '" + xFilial("BBT") + "' AND BBT_CODOPE = '" + cUniOri + "' AND "
		cFiltro += "BBT_ANOTIT >= '" + substr(dtos(dDatIni),1,4) + "' AND BBT_MESTIT >= '"+substr(dtos(dDatIni),5,2)+"' AND "
		cFiltro += "BBT_ANOTIT <= '" + substr(dtos(dDatFim),1,4) + "' AND BBT_MESTIT <= '"+substr(dtos(dDatFim),5,2)+"' AND "		
		cFiltro += "BBT_OPEDES = '" + cUniDes + "' AND BBT_INTERC = '1' AND (BBT_TIPINT = '02' OR BBT_TIPINT = '2') AND "
		cFiltro += "D_E_L_E_T_ <> '*' " + cComFil
		
		DbSelectArea("BBT")
		SET FILTER TO &cFiltro
		
		BBT->(DbSeek(xFilial("BBT")))
		 
		cMarca := GetMark( )
		
		DEFINE MSDIALOG oDlg TITLE "Titulos de faturamento de usuarios repassados em pre-pagamento" From 9,0 To 28,80 OF oMainWnd
		
		oMark := MsSelect():New("BBT","BBT_OK",,,@lInverte,@cMarca,{20,1,143,315})	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria tela para selecao das faturas...			                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 0,ODlg:End()})
		
		If nOpca == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona titulo no financeiro...					                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  SE1->(DbSeek(xFilial("SE1")+BBT->(BBT_PREFIX+BBT_NUMTIT+BBT_PARCEL+BBT_TIPTIT)))
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alimenta variaveis com informacoes do titulo...	                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNumTit := SE1->E1_NUM
				dDatVen := SE1->E1_VENCTO
				dDatEmi := SE1->E1_EMISSAO
			Endif	
	
			PTUBuscaA800(cDirNov)   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Limpa o filtro...								                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BBT->( dbClearFilter() )
			
		Endif	
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria filtro para listar somente os Titulos...	                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case nEnviar = 1
				cComFil := " AND BBT_ENV800 <> '1' "
			Case nEnviar = 2
				cComFil := " AND BBT_ENV800 = '1' "
			Case nEnviar = 3
				cComFil := ""
			Otherwise
				cComFil := ""
		Endcase
		
		cFiltro := "@BBT_FILIAL = '" + xFilial("BBT") + "' AND BBT_CODOPE = '" + cUniOri + "' AND "
		cFiltro += "BBT_ANOTIT >= '" + substr(dtos(dDatIni),1,4) + "' AND BBT_MESTIT >= '"+substr(dtos(dDatIni),5,2)+"' AND "
		cFiltro += "BBT_ANOTIT <= '" + substr(dtos(dDatFim),1,4) + "' AND BBT_MESTIT <= '"+substr(dtos(dDatFim),5,2)+"' AND "
		cFiltro += "BBT_OPEDES = '" + cUniDes + "' AND BBT_INTERC = '1' AND (BBT_TIPINT = '02' OR BBT_TIPINT = '2') AND "
		cFiltro += "D_E_L_E_T_ <> '*' " + cComFil
		
		DbSelectArea("BBT")
		SET FILTER TO &cFiltro
		
		BBT->(DbSeek(xFilial("BBT")))
		
		cMarca := GetMark( )
		
		DEFINE MSDIALOG oDlg TITLE "Titulos de faturamento de usuarios repassados em pre-pagamento" From 9,0 To 28,80 OF oMainWnd
		
		oMark := MsSelect():New("BBT","BBT_OK",,,@lInverte,@cMarca,{35,1,143,315})
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria tela para selecao das faturas...			                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 0,ODlg:End()})
		
		If nOpca == 1
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria query principal...							                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT DISTINCT BBT_PREFIX, BBT_NUMTIT, BBT_PARCEL, BBT_TIPTIT, BBT_ANOTIT, BBT_MESTIT FROM " + RetSqlName("BBT")
			cQuery += " WHERE BBT_OK = '" + cMarca + "'"
						
			PLSQuery(cQuery,"QRY")
			
			While ! QRY->(EOF())
			
				cChave  := QRY->(BBT_PREFIX+BBT_NUMTIT+BBT_PARCEL+BBT_TIPTIT)
			    
				cQry := " SELECT DISTINCT BM1_PREFIX, BM1_NUMTIT, BM1_PARCEL, BM1_TIPTIT, BM1_CODINT, BM1_CODEMP, BM1_MATRIC, BM1_TIPREG "
				cQry += " FROM " + RetSqlName("BM1")
				cQry += " WHERE BM1_FILIAL = '" + xFilial("BM1") + "' AND "
				cQry +=       "	BM1_PREFIX = '" + QRY->(BBT_PREFIX) + "' AND "
				cQry +=       "	BM1_NUMTIT = '" + QRY->(BBT_NUMTIT) + "' AND "
				cQry +=       "	BM1_PARCEL = '" + QRY->(BBT_PARCEL) + "' AND "
				cQry +=       "	BM1_TIPTIT = '" + QRY->(BBT_TIPTIT) + "' AND "
				cQry +=       "	D_E_L_E_T_ = ' ' AND "
				cQry += 	  "	BM1_CODTIP IN ('101','103') "
				cQry += " ORDER BY BM1_CODINT, BM1_CODEMP, BM1_MATRIC, BM1_TIPREG "
							
				PLSQuery(cQry,"TMP")
				GERAA800F(cDirNov)
				TMP->(dbCloseArea())
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava BBT como ja enviado...					                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PlsGrvA800()
	
				QRY->(DbSkip())
			Enddo
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha o temporario...							                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			QRY->(dbCloseArea())
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Limpa o filtro...								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BBT->( dbClearFilter() )

	Endif
Endif
	
Return

//+------------------------------------------------------------------
/*/{Protheus.doc} GERAA800F
Gera A800 - Faturas 

@author  Thiago Machado Correa
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------ 
Function GERAA800F(cDirNov)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o nome do arquivo...						                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqNom := "PF" + PadL(Right(QRY->BBT_NUMTIT,6),6) + "." + Substr(cUniOri,2,3)

	If A800FValid()
		PlsPTU(mv_par08,cArqNom,cDirNov)
	Else
		MsgAlert("Nenhum registro encontrado para os parametros informados!")
	Endif	

Return  

//+------------------------------------------------------------------
/*/{Protheus.doc} A800FValid

@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------ 
Function A800FValid()
	Local lRet    	:= .F.
	Local aRet    	:= {}
	Local nTotFat 	:= 0
	Local nValor 	:= 0
	Local nVlrMen 	:= 0    
	Local nVlrIns 	:= 0    
	Local nTotMen 	:= 0    
	Local nTotIns 	:= 0 

nQT_TOT_R802 := 0

	While ! TMP->(EOF())
		aRet    := A802Valid("2")
		nVlrMen := aRet[1][2]
		nVlrIns := aRet[1][3]
		nTotMen += nVlrMen
		nTotIns += nVlrIns

		If (nVlrMen+nVlrIns)>0
			nQT_TOT_R802++
		Endif	

		TMP->(DbSkip())
	Enddo	
                                              
	If (nTotMen+nTotIns) > 0 
		
		If nTotMen > 0
			nVL_TOT_MEN := nTotMen
		Endif
		
		If nTotIns > 0	
			nVL_TOT_INS := nTotIns
		Endif	

		If nTipEnv <> 1
			nVL_TOT_MOR := nTotMen
			nVL_TOT_IOR := nTotIns
		Endif

		nTotFat := (nVL_TOT_MEN+nVL_TOT_INS)
		lRet    := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona titulo no financeiro...					                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SE1->(DbSeek(xFilial("SE1")+QRY->(BBT_PREFIX+BBT_NUMTIT+BBT_PARCEL+BBT_TIPTIT)))
			lRet := .F.
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variaveis com informacoes do titulo...	                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNumTit := SE1->E1_NUM
		dDatVen := SE1->E1_VENCTO
		dDatEmi := SE1->E1_EMISSAO  
		nValor  := SE1->E1_VALOR
		nValIR  := SE1->E1_IRRF
		                                                    
		If nTipEnv <> 1
  			A810Valid()
			A811Valid()
	 	EndIf
		
		If nValor <> nTotFat
        	MsgAlert("Valor dos registros diferente do total da fatura!")
			lRet := .F.
		Endif
        
	Endif

	TMP->(DbGoTop())

Return lRet

//+------------------------------------------------------------------
/*/{Protheus.doc} A802Valid

@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------ 
Function A802Valid(cRet)
Local lRet		:=	.T. 
Local cCodPla	:=	"" 
Local cVersao	:=	""
Local cChave	:=	"" 
Local nVlrMen	:=	0
Local nVlrIns	:=	0 
Local nPosSeek	:=	0
Local aRet		:=	{}


	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BM1...									                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BM1->(DbSeek(xFilial("BM1")+TMP->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
		lRet := .F.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona titulo no financeiro...					                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! SE1->(DbSeek(xFilial("SE1")+BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)))
		lRet := .F.
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona usuario...					                     			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA1->(DbSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_DIGITO)))
		lRet := .F.
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona familia...								                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA3->(DbSeek(xFilial("BA3")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)))
		lRet := .F.
	Endif
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona produto...								                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BI3->(DbSeek(xFilial("BI3")+BA1->BA1_CODINT+BA1->BA1_CODPLA+BA1->BA1_VERSAO))
		cCodPla := BA1->BA1_CODPLA
		cVersao := BA1->BA1_VERSAO
	Else
		If BI3->(DbSeek(xFilial("BI3")+BA1->BA1_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO))
			cCodPla := BA3->BA3_CODPLA
			cVersao := BA3->BA3_VERSAO
		Else
			lRet := .F.
		Endif
	Endif

	cChave := BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)

	If lRet
	
		While BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)==cChave .and. ! BM1->(Eof())

			//TIPOS 101= MENSALIDADE -118=MENSALIDADE RETROATIVA-103=(TAXA DE ADESAO).
			If BM1->BM1_CODTIP $ "101|103|118"
				
				nPosSeek := Ascan(aDesTip,{|aItens| Alltrim(aItens[3]) == BM1->BM1_CODTIP })
				If nPosSeek > 0
					aDesTip[nPosSeek,2]+= BM1->BM1_VALOR
				Else
					Aadd(aDesTip, {BM1->BM1_DESTIP,BM1->BM1_VALOR,BM1->BM1_CODTIP})															
				EndIf
				
					If BM1->BM1_CODTIP == "103" 
					nVlrIns += BM1->BM1_VALOR
				Else 
					nVlrMen += BM1->BM1_VALOR
				EndIf
			EndIf     
				
			BM1->(DbSkip())
		Enddo
        
    	If (nVLrMen+nVlrIns) = 0
			lRet := .F.
    	Else
			nValorM := nVlrMen
			nValorI := nVlrIns
    	Endif

    Endif
    
	Aadd(aRet,{lRet,nVlrMen,nVlrIns})
    
Return IIF(cRet=="1",lRet,aRet)

//+------------------------------------------------------------------
/*/{Protheus.doc} PLSTOTA800

@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------ 	
Function PLSTOTA800()

	nQT_TOT_R802++
	
	nVL_TOT_MEN += nVlrMen
	nVL_TOT_INS += nVlrIns

	If nTipEnv <> 1
		nVL_TOT_MOR += nVlrMen
		nVL_TOT_IOR += nVlrIns
	Endif
	
Return

//+------------------------------------------------------------------
/*/{Protheus.doc} PlsGrvA800

@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function PlsGrvA800()

	If cChave <> ""
	
		BBT->(DbGoTop())
		
		If BBT->(DbSeek(xFilial("BBT")+cChave))
		    BBT->(Reclock("BBT",.F.))
		    BBT->BBT_ENV800 := "1"
		    BBT->(MsUnlock())
		Else 
			MsgAlert("Erro ao marcar titulo como enviado. Titulo nao Encontrado! - "+cChave)
		Endif
		
	Endif	
	
Return

//+------------------------------------------------------------------
/*/{Protheus.doc} PTUBuscaA800

@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function PTUBuscaA800(cDirNov)

	cQry := " SELECT BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DIGITO, "
	cQry +=        " BA1_NOMUSR, BA1_DATNAS, BA1_GRAUPA, BA1_CODPLA, BA1_VERSAO "
	cQry += " FROM " + RetSqlName("BA1")
	cQry += " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND "
	cQry += 	  " BA1_OPEORI = '" + cUniOri + "' AND BA1_OPEDES = '" + cUniDes + "'"
	cQry += " ORDER BY BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG "
				
	PLSQuery(cQry,"TMP")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica valor total do demonstrativo...		                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTot := VeVlrTot800("S")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o nome do arquivo...						                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqNom := "PD" + cMes + cUniDes + "." + Substr(cUniOri,2,3) //Demonstrativo

	PlsPTU(mv_par08,cArqNom,cDirNov)
	
	TMP->(dbCloseArea())

Return       

//+------------------------------------------------------------------
/*/{Protheus.doc} A800DValid
Valida registro do demonstrativo  
@author  Thiago Machado Correa
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function A800DValid(cTot)
Local lRet, cCodPla, cVersao, nVlrMen, nVlrIns

	lRet    := .T. 
	nVlrMen := 0
	nVlrIns := 0
	cCodPla := ""
	cVersao := ""   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona usuario...								                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA1->(DbSeek(xFilial("BA1")+TMP->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
		lRet := .F.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona familia...								                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BA3->(DbSeek(xFilial("BA3")+TMP->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
		lRet := .F.
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca dados do Produto...						                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TMP->BA1_CODPLA == Space(4) .or. TMP->BA1_VERSAO == Space(3)
		cCodPla    := BA3->BA3_CODPLA
		cVersao    := BA3->BA3_VERSAO
	Else
		cCodPla    := TMP->BA1_CODPLA
		cVersao    := TMP->BA1_VERSAO
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona produto...								                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! BI3->(DbSeek(xFilial("BI3")+TMP->BA1_CODINT+cCodPla+cVersao))
		lRet := .F.
	Endif       
	
	nValorM := A800VlrMen()
	nValorI := A800VlrIns()
	
  	If (nValorM+nValorI) = 0
  		lRet := .F.
  	Endif
 	
 	If lRet .and. cTot == "S"
		nQT_TOT_R802++
		nVL_TOT_MEN += nValorM
		nVL_TOT_INS += nValorI
		nVL_TOT_MOR += nValorM
		nVL_TOT_IOR += nValorI
 	Endif

Return lRet

//+------------------------------------------------------------------
/*/{Protheus.doc} VeVlrTot800
 
@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function VeVlrTot800(cTot)

	While ! TMP->(Eof())

		 A800DValid(cTot)

		TMP->(DbSkip())
	Enddo

	TMP->(DbGoTop())
	
Return .T.

//+------------------------------------------------------------------
/*/{Protheus.doc} A800VlrMen
 
@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function A800VlrMen()
Local nVlr, cCodInt, cCodEmp, cMatric, cTipReg, cDigito, aVar, aMen

	nVlr := 0
	
	cCodInt := TMP->BA1_CODINT
	cCodEmp := TMP->BA1_CODEMP
	cMatric := TMP->BA1_MATRIC
	cTipReg := TMP->BA1_TIPREG    
	cDigito := TMP->BA1_DIGITO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta array com informacoes do usuario...	                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aVar := PLSLOADUSR(cCodInt,cCodEmp,cCodInt+cCodEmp+cMatric+cTipReg,cAno,cMes,cTipReg)
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna valor da mensalidade do usuario...	  		                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aMen := PLSVLRFAI(cCodInt+cCodEmp+cMatric+cTipReg,cAno,cMes,"101",aVar)
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta valor da mensalidade...			  		                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If len(aMen)>0 
		nVlr := aMen[1][2]
	Endif
		
Return nVlr

//+------------------------------------------------------------------
/*/{Protheus.doc} A800VlrIns
 
@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function A800VlrIns()
Local nVlr, cCodInt, cCodEmp, cMatric, cTipReg, cDigito, aIns, aVar,nConta

	nVlr := 0
	
	cCodInt := TMP->BA1_CODINT
	cCodEmp := TMP->BA1_CODEMP
	cMatric := TMP->BA1_MATRIC
	cTipReg := TMP->BA1_TIPREG    
	cDigito := TMP->BA1_DIGITO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta array com informacoes do usuario...	                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aVar := PLSLOADUSR(cCodInt,cCodEmp,cCodInt+cCodEmp+cMatric+cTipReg,cAno,cMes,cTipReg)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna valor da inscricao do usuario...	  		                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aIns := PLSVALADE(cCodInt+cCodEmp+cMatric+cTipReg,cAno,cMes,aVar,{})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta valor da inscricao...				  		                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If len(aIns)>0 
		For nConta:=1 to len(aIns)
			If aIns[nConta][1]==(cCodInt+cCodEmp+cMatric+cTipReg+cDigito)
				nVlr := aIns[1][2]
			Endif	
		Next	
	Endif
		
Return nVlr

//+------------------------------------------------------------------
/*/{Protheus.doc} Val802
 
@author  PLS TEAM
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Function Val802(nTipo)
Local lRet
	
	If nTipo = 1
		lRet := A800DValid("N")
	Else
		lRet := A802Valid("1")
	Endif	


Return lRet


//+------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Atualiza perguntas
@author  Angelo Sperandio
@version P11
@since   28/06/04
/*/
//+------------------------------------------------------------------
Static Function AjustaSX1(cPerg)
aRegs :=	{}
aadd(aRegs,{cPerg,"07","Diretorio de Gravacao?","","","mv_ch7","C",50,0,2,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"08","LayOut?"				,"","","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX1                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsVldPerg(aRegs)
	
Return

//+------------------------------------------------------------------
/*/{Protheus.doc} A810Valid
Valida o Registro 810 
@author  Diego Silva
@version P11
@since   14/01/09
/*/
//+------------------------------------------------------------------
Function A810Valid()      
Local cR810		:= ""  
Local aCodint	:= {cUniOri,cUniDes}
Local nFor		:= 0


dbSelectArea("BA0")
BA0->(dbSetOrder(1))    

If ! Empty(R10->R810)
	Return
EndIf


                    
For nFor := 1 to Len(aCodInt)      

	BA0->(dbSeek(xFilial("BA0") + aCodInt[nFor]))

	R10->(Reclock("R10", .T.))     		
		cR810	:= Space(11)
		cR810	+= AllTrim(Str(nFor))
		cR810	+= PadR(AllTrim(BA0->BA0_CODIDE) + AllTrim(BA0->BA0_CODINT),10)
		cR810	+= PadR(BA0->BA0_NOMINT,60)    		
		cR810	+= PadR(SubStr(BA0->BA0_END,1,34)+" "+AllTrim(BA0->BA0_NUMEND),40)   
		cR810	+= PadR(BA0->BA0_COMPEN,20)   
		cR810	+= PadR(BA0->BA0_BAIRRO,30)
		cR810	+= PadR(BA0->BA0_CEP,08)
		cR810	+= PadR(BA0->BA0_CIDADE,30)
		cR810	+= PadR(AllTrim(BA0->BA0_EST),02)  
		cR810 += Space(1) //RESERVADO
		cR810	+= PadR(BA0->BA0_CGC,14)
		
		If !Empty(BA0->BA0_INCEST)	
			cR810 += PadR(BA0->BA0_INCEST,20)
		Else
			cR810 += PadR("ISENTO",20)
		EndIf                         
		                                  
		aRet := FormatTel(BA0->BA0_TELEF1)      
		
		cR810	+= PadR(aRet[1],04)
		cR810	+= PadR(aRet[2],08)
		
		aRet := FormatTel(BA0->BA0_FAX1)		                                                                
		
		cR810	+= PadR(aRet[2],08)	
	
		R10->R810 := cR810
	R10->(MsUnlock())	
Next            
     
R10->(dbGoTop())

Return                                    

//+------------------------------------------------------------------
/*/{Protheus.doc} A811Valid
Valida o Registro 811 
@author  Diego Silva
@version P11
@since   14/01/09
/*/
//+------------------------------------------------------------------
Function A811Valid()                            
Local cR811		:= ""
Local nI 

If ! Empty(R11->R811)
	Return
EndIf

For nI := 1 to Len(aDesTip)
	R11->(Reclock("R11", .T.))     	                                   	
		cR811 := Space(11)
		cR811 += StrZero(nI,2)
		cR811 += PadR(aDesTip[nI,1],74) 
		cR811 += StrZero(aDesTip[nI,2]*100,14)
		
		R11->R811 := cR811
	R11->(MsUnlock())		
Next               
                          
If nValIR <> 0
	R11->(Reclock("R11", .T.))     	                                   
		cR811 := Space(11)
		cR811 += "33"
		cR811 += PadR("IR",74)
		cR811 += StrZero(nValIR*100,14)
			
		R11->R811 := cR811
	R11->(MsUnlock())
EndIf	


R11->(dbGoTop())

Return

//+------------------------------------------------------------------
/*/{Protheus.doc} A811Valid
Trata numeros de telefone que venham ja com o DDD na string e/ou com algum tipo de formatacao que contenha caracteres especiais
@author  Diego Silva
@version P11
@return  array, aRet[1](DDD)
@return  array, aRet[2](TELEFONE)
@since   14/01/09
/*/
//+------------------------------------------------------------------
Static Function FormatTel(cTelIni)
Local cTelTrat	:= ""
Local cDDD		:= ""

cTelIni := AllTrim(cTelIni)  

cTelIni	:= StrTran(cTelIni,"-","")
cTelIni	:= StrTran(cTelIni,"(","")
cTelIni	:= StrTran(cTelIni,")","")
cTelIni	:= StrTran(cTelIni," ","")

cTelTrat 	:= SubStr(cTelIni, Len(cTelIni) - 7, Len(cTelIni))	

If Len(cTelIni) <> Len(cTelTrat)
	cDDD := StrTran(cTelIni,cTelTrat, "")	
EndIf

cTelTrat 	:= Strzero(Val(cTelTrat),8)
cDDD		:= Strzero(Val(cDDD),4)
Return {cDDD,cTelTrat}
