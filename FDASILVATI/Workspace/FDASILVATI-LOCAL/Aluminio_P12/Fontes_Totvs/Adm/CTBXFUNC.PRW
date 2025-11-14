#INCLUDE "FileIO.CH"
#INCLUDE "PROTHEUS.CH"                                                                                                               
#INCLUDE "CTBXFUNC.CH"
#Include "TopConn.ch"

STATIC _baDtComp   		:= {|| CtbCacheIs(1) }
STATIC _baDtInUse  		:= {|| CtbCacheIs(2) }
Static _bCtbAmarra 		:= {|| CtbCacheIs(3) }
Static _bCtbPosic  		:= {|| CtbCacheIs(4) }
Static _baCtbMInUse		:= {|| CtbCacheIs(5) }
Static _baCtbDtInUse	:= {|| CtbCacheIs(6) }
Static _baCtbValidDt	:= {|| CtbCacheIs(7) }
Static _bEntdBloq 		:= {|| CtbCacheIs(8) }
Static _bPerCache 		:= {|| CtbCacheIs(9) }
Static _dFechDom // Variavel para arquivo 623 rep dominicana    

Static _aAtivCT1
Static _aAtivCTD
Static _aAtivCTH
Static _aAtivCTT

Static __lCacheIs
Static __lAtivComp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CtPlanoRef ³ Autor ³ Jose Lucas         	   		³ Data ³ 05.03.10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Arquivo Temporario para Plano de Contas Referencial.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtPlanoRef(oMeter,oText,oDlg,lEnd,cPlanoRef,cCtaRefIni,cCtaRefFin,  ³±±
±±³			 ³ dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,,lColunas,	   ³±±
±±³			 ³ nColunas,cEntCont,cCusto,cItem,cCLVL,c5Ent)						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Area de trabalho (FMT<1001>).                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Alias do arquivo de trabalho.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 01-oMeter      = Controle da regua                                  ³±±
±±³          ³ 02-oText       = Controle da regua                                  ³±±
±±³          ³ 03-oDlg        = Janela                                             ³±±
±±³          ³ 04-lEnd        = Controle da regua -> finalizar                     ³±±
±±³          ³ 05-cPlanoRef    = Codigo do Plano Referencial.                       ³±±
±±³          ³ 06-CtaRefIni   = Conta Referencial Inicial.                         ³±±
±±³          ³ 07-CtaRefFin   = Conta Referencial Final.                           ³±±
±±³          ³ 08-dDataIni    = Data Inicial de Processamento.                     ³±±
±±³          ³ 09-dDataFin    = Data Final de Processamento.                       ³±±
±±³          ³ 10-cMoeda      = Moeda			                                   ³±±
±±³          ³ 11-cTpSaldo    = Tipo de Saldo a serem processados                  ³±±
±±³          ³ 12-lImpAntLP   = Se imprime lancamentos Lucros e Perdas             ³±±
±±³          ³ 13-dDataLP     = Data da ultima Apuracao de Lucros e Perdas         ³±±
±±³          ³ 14-lColunas    = Identicador de mais de uma coluna.                 ³±±
±±³          ³ 15-nColunas    = Numero de Colunas de Saldo.                        ³±±
±±³          ³ 16-cEntCont    = Entidade Contabeis para Calculo de Saldo.          ³±±
±±³          ³ 17-cCusto      = Centro de Custos.                                  ³±±
±±³          ³ 18-cItem       = Item Contabil.                                     ³±±
±±³          ³ 19-cCLVL       = Classe de Valor.                                   ³±±
±±³          ³ 20-c5Ent       = Codigo da 5o. Entidade Contabil.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTPlanoRef(oMeter,oText,oDlg,lEnd,cPlanoRef,cCtaRefIni,cCtaRefFin,dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,lColunas,nColunas,cEntCont,cCusto,cItem,cCLVL,c5Ent)

Local aTamCodPla	:= TamSX3("CVD_CODPLA")  
Local aTamCtaRef    := TamSX3("CVD_CTAREF")
Local aTamDscCta    := TamSX3("CVN_DSCCTA")
Local aTamMoeda     := TamSX3("CTO_MOEDA")
Local aTamSldCrd	:= TamSX3("CVY_SLDCRD")
Local aTamConta     := TamSX3("CVD_CONTA")
Local aTamCusto     := TamSX3("CTT_CUSTO")
Local aTamItem  	:= TamSX3("CTD_ITEM")
Local aTamCLVL  	:= TamSX3("CTH_CLVL")
Local aTam5Ent      := TamSX3("CV0_CODIGO") 
Local aTamCol       := TamSX3("CVD_COLUNA")

Local aCtbMoeda		:= {}
Local aSaveArea 	:= GetArea()
Local aCampos       := {}
Local cChave        := ""
Local cArqTmp1		:= ""            
Local cAviso        := OemToAnsi(STR0002)	// Confirma configuração dos parâmetros?
Local cMensagem		:= OemToAnsi(STR0003)	// O plano gerencial ainda nao esta disponivel nesse relatorio. 
Local lTemQuery		:= .T.
Local cQryPlanRef   := ""
Local cQryTotal		:= ""		
Local nCount		:= 0
Local nCntCol       := 0
Local lCriaInd		:= .F.
Local lAtSldBase    := .T.

//Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) 

#IFDEF TOP
	Local aStruTmp		:= {}
	Local lTemQry		:= .F.  
	Local nTrb			:= 0	                              
#ENDIF

Local nDigitos		:= 0
Local nMeter		:= 0
Local nPosG			:= 0
Local nDigitosG		:= 0 
Local cArqAux		:= GetNextAlias()
Local cColuna       := "01"                                
                     
DEFAULT cCtaRefIni  := Space(TamSX3("CVD_CTAREF")[1])
DEFAULT cCtaRefFin  := Replicate("Z",TamSX3("CVD_CTAREF")[1])
DEFAULT cMoeda      := "01"
DEFAULT cCusto		:= ""
DEFAULT cItem 		:= ""
DEFAULT cCLVL		:= ""
DEFAULT c5Ent		:= ""

//Variaveis para atualizar a regua desde as rotinas de geracao do arquivo temporario
Private oMeter1 	:= oMeter
Private oText1 		:= oText

If FindFunction( "IsCtbJob" ) .And. IsCtbJob()
	DbSelectArea("CVO")
	CTBJobsStart()
	CheckCVO()
Endif
                
// Retorna Decimais
aCtbMoeda 	:= CTbMoeda(cMoeda)
nDecimais 	:= aCtbMoeda[5]
dMinData 	:= CTOD("")

If ExistBlock("ESPPLANREF")
	ExecBlock("ESPPLANREF",.F.,.F.,{oMeter,oText,oDlg,lEnd,cPlanoRef,cCtaRefIni,cCtaRefFin,;
									dDataIni,dDataFin,cMoeda,cToSaldo,lImpAntLP,dDataLP,;
									lColunas,nColunas,cEntCont,cCusto,cItem,cCLVL,c5Ent})
	Return(cArqTmp)
EndIf

AADD(aCampos,{ "PLANOREF"	, "C", aTamCodPla[1], 0 })  				// Codigo Plano Referencial
AADD(aCampos,{ "CTAREF"		, "C", aTamCtaRef[1], 0 })  				// Codigo da Conta Referencial 
AADD(aCampos,{ "DESCCTA"	, "C", aTamDscCta[1], 0 })  				// Descricao da Conta
AADD(aCampos,{ "DATAINI" 	, "D", 08			, 0 })					// Data Inicial do Movimento				 
AADD(aCampos,{ "DATAFIN"	, "D", 08			, 0 })					// Data Final do Movimento
AADD(aCampos,{ "MOEDA"		, "C", aTamMoeda[1]	, 0 }) 	 				// Numero da Moeda
AADD(aCampos,{ "TPSALDO"	, "C", 02			, 0 })  				// Tipo de Saldo
AADD(aCampos,{ "VLRATUDB01"	, "N", aTamSldCrd[1], aTamSldCrd[2] })  	// Saldo Debito Atual 1o. Período
AADD(aCampos,{ "VLRATUCR01"	, "N", aTamSldCrd[1], aTamSldCrd[2] })		// Saldo Credito Atual 1o. Período			 
AADD(aCampos,{ "VLRANTDB01"	, "N", aTamSldCrd[1], aTamSldCrd[2] })	 	// Saldo Debito Anterior 1o. Período
AADD(aCampos,{ "VLRANTCR01"	, "N", aTamSldCrd[1], aTamSldCrd[2] })		// Saldo Credito Anterior 1o. Período
		 		           
If lColunas 		 		
	For nCount := 2 To nColunas
		cCpoAtuDb := "VLRATUDB"+StrZero(nCount,2)
		cCpoAtuCr := "VLRATUCR"+StrZero(nCount,2)		    
		cCpoAntDb := "VLRANTDB"+StrZero(nCount,2)
		cCpoAntCr := "VLRANTCR"+StrZero(nCount,2)		    
		AADD(aCampos,{ cCpoAtuDb	, "N", aTamSldCrd[1], aTamSldCrd[2] })
		AADD(aCampos,{ cCpoAtuCr	, "N", aTamSldCrd[1], aTamSldCrd[2] })
		AADD(aCampos,{ cCpoAntDb	, "N", aTamSldCrd[1], aTamSldCrd[2] })
		AADD(aCampos,{ cCpoAntCr	, "N", aTamSldCrd[1], aTamSldCrd[2] })
	Next nCount
EndIf 		
AADD(aCampos,{ "CONTACTB"	, "C", aTamConta[1] , 0 }) 			 		// Saldo Anterior
AADD(aCampos,{ "CCUSTO"		, "C", aTamCusto[1]	, 0 })  				// Saldo Anterior Debito
AADD(aCampos,{ "ITEMCTB"	, "C", aTamItem[1] 	, 0 })  				// Saldo Anterior Credito
AADD(aCampos,{ "CLVALOR"	, "C", aTamCLVL[1] 	, 0 })   				// Debito
AADD(aCampos,{ "ENTCTB"		, "C", aTam5Ent[1] 	, 0 })  				// eh de nivel 1 -> usado como
AADD(aCampos,{ "COLUNA"		, "C", aTamCol[1]	, 0 })  				// 
  
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
	dIniRep := ctod("")
  	If Need2Reproc(dDataFin,cMoeda,cSaldos,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFin,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

If Empty( aCampos )
	ConOut(OemToAnsi(STR0004))	//"Erro na criacao da tabela temporaria"
	Return .F.
EndIf

lColunas := .F.		

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cChave  := "PLANOREF+CTAREF+CONTACTB+CCUSTO+ITEMCTB+CLVALOR+ENTCTB"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."

	dbSelectArea(cArqAux)
	dbClearIndex()
	dbSetIndex(cArqInd+OrdBagExt())
Endif
#IFDEF TOP
	If FunName() <> "CTBR195" .or. (FunName() == "CTBR195" .and. !lImpAntLP)
		If TcSrvType() != "AS/400" .and. lTemQuery  	
		
			If Select("QRYTOT") > 0
				QRYTOT->(dbCloseArea())
			Endif

            cQryTotal := ""
            cQryTotal += "SELECT COUNT(*) TOTALREC "
			cQryTotal += "FROM "
			cQryTotal += RetSqlName("CVD") + " CVD "
			cQryTotal += " WHERE CVD_FILIAL = '"+xFilial("CVD")+"' "
			cQryTotal += "  AND CVD_CODPLA = '" + cPlanoRef + "' "
			cQryTotal += "  AND CVD_CTAREF BETWEEN '" + cCtaRefIni + "' AND '" + cCtaRefFin + "' "
			cQryTotal += "  AND D_E_L_E_T_ = ' ' "                        
				
			cQryTotal := ChangeQuery(cQryTotal)
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryTotal),"QRYTOT",.T.,.F.)
			TcSetField("QRYTOT","TOTALREC",	"N", 08, 0)
			
			QRYTOT->(DbGoTop())                     
			nTotalRec := QRYTOT->TOTALREC
			If ValType(oMeter) == "O"				
				oMeter:SetTotal( nTotalRec )
				oMeter:Set(0)                                
			EndIf
			QRYTOT->(DbCloseArea())

			If Select("PLANREF") > 0
				PLANREF->(dbCloseArea())
			Endif
            
            cQryPlanRef := ""
            cQryPlanRef += "SELECT CVD_CODPLA, CVD_CTAREF, CVD_ENTREF, CVD_CONTA, CVD_CUSTO, CVD_COLUNA "
			cQryPlanRef += "FROM "
			cQryPlanRef += RetSqlName("CVD") + " CVD "
			cQryPlanRef += " WHERE CVD_FILIAL = '"+xFilial("CVD")+"' "
			cQryPlanRef += "  AND CVD_CODPLA = '" + cPlanoRef + "' "
			cQryPlanRef += "  AND CVD_CTAREF BETWEEN '" + cCtaRefIni + "' AND '" + cCtaRefFin + "' "
			cQryPlanRef += "  AND D_E_L_E_T_ = ' ' "                        
			cQryPlanRef += "  AND D_E_L_E_T_ = ' ' "     
			cQryPlanRef += " ORDER BY CVD_CODPLA+CVD_CTAREF "

			cQryPlanRef := ChangeQuery(cQryPlanRef)
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPlanRef),"PLANREF",.T.,.F.)

			DbSelectArea("PLANREF")
			PLANREF->(dbGoTop())

			While PLANREF->(!Eof())

				CVD->(DbSetOrder(2))
				If CVD->(DbSeek(xFilial("CVD")+PLANREF->CVD_CODPLA+PLANREF->CVD_CTAREF+PLANREF->CVD_CONTA))
                   cColuna := CVD->CVD_COLUNA
                EndIf
                   
				CVN->(DbSetOrder(2))
				CVN->(DbSeek(xFilial("CVN")+PLANREF->CVD_CODPLA+PLANREF->CVD_CTAREF+PLANREF->CVD_CONTA))
				
				cConta  := PLANREF->CVD_CONTA      

				aSaldos := CTSaldEnt(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)

                If Len(aSaldos) > 0 
                	For nCount := 1 To Len(aSaldos)
                		If aSaldos[nCount][7] $ cEntCont
			   				RecLock(cArqAux,.T.)
							(cArqAux)->PLANOREF		:= PLANREF->CVD_CODPLA
							(cArqAux)->CTAREF		:= PLANREF->CVD_CTAREF 
							(cArqAux)->DESCCTA		:= CVN->CVN_DSCCTA                                                       
							(cArqAux)->DATAINI		:= dDataIni				 
							(cArqAux)->DATAFIN		:= dDataFin
							(cArqAux)->MOEDA		:= cMoeda                					
							(cArqAux)->TPSALDO		:= cTpSaldo           
							(cArqAux)->VLRATUDB01	:= aSaldos[nCount][1][4]		//nSldAtuDeb
							(cArqAux)->VLRATUCR01	:= aSaldos[nCount][1][5]	  	//nSldAtuCrd
							(cArqAux)->VLRANTDB01	:= aSaldos[nCount][1][7]    	//nSldAntDeb
							(cArqAux)->VLRANTCR01	:= aSaldos[nCount][1][8]  		//nSldAntCrd
		 		    		If lColunas
								For nCntCol := 2 To nColunas
									cCpoAtuDb := "VLRATUDB"+StrZero(nCntCol,2)
									cCpoAtuCr := "VLRATUCR"+StrZero(nCntCol,2)
									cCpoAntDb := "VLRANTDB"+StrZero(nCntCol,2)
									cCpoAntCr := "VLRANTCR"+StrZero(nCntCol,2)
									FieldPut(FieldPos(cCpoAtuDb),aSaldos[nCount][nCntCol][4])		//nSldAtuDeb
									FieldPut(FieldPos(cCpoAtuCr),aSaldos[nCount][nCntCol][5]) 		//nSldAtuCrd
									FieldPut(FieldPos(cCpoAntDb),aSaldos[nCount][nCntCol][7])    	//nSldAntDeb
									FieldPut(FieldPos(cCpoAntCr),aSaldos[nCounT][nCntCol][8])		//nSldAntCrd
								Next nCntCol
							EndIf
							(cArqAux)->CONTACTB	:= PLANREF->CVD_CONTA
							(cArqAux)->CCUSTO   := If(Empty(cCusto),aSaldos[nCount][3],cCusto)
							(cArqAux)->ITEMCTB  := If(Empty(cItem) ,aSaldos[nCount][4],cItem)
							(cArqAux)->CLVALOR  := If(Empty(cCLVL) ,aSaldos[nCount][5],cCLVL)
							(cArqAux)->ENTCTB   := If(Empty(c5Ent) ,aSaldos[nCount][6],c5Ent)
							(cArqAux)->COLUNA   := cColuna
						EndIf
						(cArqAux)->(MsUnLock())
					Next nCount
				EndIf
                PLANREF->(dbSkip())
            End
			PLANREF->(dbCloseArea())
			lTemQry := .T.
		Endif
	EndIf
#ELSE

	CVD->(DbSetOrder(2))
	CVD->(DbSeek(xFilial("CVD")+cPlanoRef+cCtaRefIni,.T.))
	While ! CVD->(Eof()) .and. CVD->CVD_FILIAL == xFilial("CVD") .and. CVD->CVD_CODPLA == cPlanoRef .and. CVD->CVD_CTAREF <= cCtaRefFin

	    CVN->(DbSetOrder(2))
		CVN->(DbSeek(xFilial("CVN")+CVD->CVD_CONTA+CVD->CVD_CTAREF))
		
		aSaldos := CTSaldoEnt(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,CVD->CVD_CONTA,cCusto,cItem,cCLVL,c5Ent)

        If Len(aSaldos) > 0
           	For nCount := 1 To Len(aSaldos)
           		If aSaldos[nCount][7] $ cEntCont
					RecLock(cArqTmp,.T.)
					(cArqTmp)->PLANOREF		:= PLANREF->CVD_CODPLA
					(cArqTmp)->CTAREF		:= PLANREF->CVD_CTAREF 
					(cArqTmp)->DESCCTA		:= CVN->CVN_DSCCTA                                                       
					(cArqTmp)->DATAINI		:= dDataIni				 
					(cArqTmp)->DATAFIN		:= dDataFin
					(cArqTmp)->MOEDA		:= cMoeda
					(cArqTmp)->TPSALDO		:= cTpSaldo                
					(cArqTmp)->VLRATUDB01	:= aSaldos[nCount][1][4]		//nSldAtuDeb                   
					(cArqTmp)->VLRATUCR01	:= aSaldos[nCount][1][5]	  	//nSldAtuCrd	 
					(cArqTmp)->VLRANTDB01	:= aSaldos[nCount][1][7]    	//nSldAntDeb
					(cArqTmp)->VLRANTCR01	:= aSaldos[nCount][1][8]  		//nSldAntCrd 		    
    				If lColunas 		 		
						For nCntCol := 2 To nColunas
							cCpoAtuDb := "VLRATUDB"+StrZero(nCntCol,2)
							cCpoAtuCr := "VLRATUCR"+StrZero(nCntCol,2)		    
							cCpoAntDb := "VLRANTDB"+StrZero(nCntCol,2)
							cCpoAntCr := "VLRANTCR"+StrZero(nCntCol,2)	
							FieldPut(FieldPos(cCpoAtuDb),aSaldos[nCount][nCntCol][4])		//nSldAtuDeb
							FieldPut(FieldPos(cCpoAtuCr),aSaldos[nCount][nCntCol][5]) 		//nSldAtuCrd
							FieldPut(FieldPos(cCpoAntDb),aSaldos[nCount][nCntCol][7])    	//nSldAntDeb
							FieldPut(FieldPos(cCpoAntCr),aSaldos[nCounT][nCntCol][8])		//nSldAntCrd 						    
						Next nCntCol
					EndIf								
					(cArqTmp)->CONTACTB	:= PLANREF->CVD_CONTA
					(cArqTmp)->CCUSTO   := cCusto
					(cArqTmp)->ITEMCTB  := cItem
					(cArqTmp)->CLVALOR  := cCLVL
					(cArqTmp)->ENTCTB   := c5Ent
					(cArqTmp)->(MsUnLock())
				EndIf
			Next nCount		
        EndIf
        CVD->(DbSkip())
    End    
#ENDIF

dbSelectArea(cArqAux)
dbSetOrder(1)

RestArea(aSaveArea)
Return cArqAux

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTSaldEnt()	³ Autor ³ José Lucas 				  ³ Data ³ 04.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve saldos diarios e mensais correpondente as tabelas		    ³±±
±±³          ³ CVX e CVY.                                                 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTSaldEnt(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,		³±±
±±³			 ³ cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aSaldosRet[nQualSaldo]									  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial	                                    		    ³±±
±±³          ³ ExpD2 = Data Final                                          			³±±
±±³          ³ ExpC1 = Moeda                                             		    ³±±
±±³          ³ ExpC2 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpL1 = lImpAntLP	                                     		    ³±±
±±³          ³ ExpD3 = dDataLP		                                     		    ³±±  
±±³          ³ ExpC3 = cEntCont		                                     		    ³±±  
±±³          ³ ExpC4 = cConta Contabil                                     		    ³±±  
±±³          ³ ExpC5 = cCusto		                                     		    ³±±  
±±³          ³ ExpC6 = cItem		                                     		    ³±±  
±±³          ³ ExpC7 = cCLVL		                                     		    ³±±  
±±³          ³ ExpC8 = c5Ent		                                     		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTSaldEnt(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)

Local aSaveArea	  := GetArea()
Local aSaldos	  := {}
Local nQualSaldo  := 1                                                         
//Local nCount	  := 0
                          
DEFAULT cEntCont  := "1"
DEFAULT cConta    := ""
DEFAULT cCusto    := ""
DEFAULT cItem     := ""
DEFAULT cCLVL     := ""
DEFAULT lImpAntLP := .F.                     
DEFAULT dDataLP   := CTOD("  /  /  ")
               
cTpSaldo 	:= Iif(cTpSaldo == Nil,"1",cTpSaldo)   

If nQualSaldo > 0
	If Month(dDataFin) - Month(dDataIni) > 0    
		//Calcular o Saldo de CVY
		//aSaldoCVY := CtSaldoCVY(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)			
	    //aSaldos := aSaldoCVY

	    //Calcular o Saldo de CVX
		aSaldoCVX := CtSaldoCVX(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)
	    aSaldos := aSaldoCVX
	Else	
		//Calcular o Saldo de CVX
		aSaldoCVX := CtSaldoCVX(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)
	    aSaldos := aSaldoCVX		
    EndIf	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1][1] Saldo do Período (com sinal).                 ³
//³ [1][2] Debito no Período.                            ³
//³ [1][3] Credito no Período.                           ³
//³ [1][4] Saldo Atual Devedor.                          ³
//³ [1][5] Saldo Atual Credor.                           ³
//³ [1][6] Saldo Anterior (com sinal).                   ³
//³ [1][7] Saldo Anterior Devedor.                       ³
//³ [1][8] Saldo Anterior Credor.                        ³
//³ [2]	   Conta Contábil.				                 ³
//³ [3]	   Centro de Custos.				             ³
//³ [4]	   Item Contabil.		            		     ³
//³ [5]	   Codigo da Conta Contábil.	                 ³
//³ [6]	   5 Entidade Contabil (N.I.T.)    				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//    [1][1]    [1][2]    [1][3]    [1][4]      [1][5]   [1][6]     [1][7]     [1][8]      [2]   [3]   [4]    [5]   [6]    [7]
//{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cConta,cCusto,cItem,cCLVL,c5Ent,IdNivel}
RestArea(aSaveArea)                              
Return aSaldos

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTSaldoCVX  ³ Autor ³ José Lucas		              ³ Data ³ 05.03.10	³±±                

±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Saldos Diários - CVX.	                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTSaldoCVX(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont ³±±
±±³			 |,cConta,cCusto,cItem,cCLVL,c5Ent)										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,       ³±±
±±³			 ³ nSldAntDeb,nSldAntCrd}                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial	                                    		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpC1 = Moeda                                             		    ³±±
±±³          ³ ExpC2 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpL1 = lImpAntLP	                                     		    ³±±
±±³          ³ ExpD3 = dDataLP		                                     		    ³±±  
±±³          ³ ExpC3 = cEntCont		                                     		    ³±±  
±±³          ³ ExpC4 = cConta Contabil                                     		    ³±±  
±±³          ³ ExpC5 = cCusto		                                     		    ³±±  
±±³          ³ ExpC6 = cItem		                                     		    ³±±  
±±³          ³ ExpC7 = cCLVL		                                     		    ³±±  
±±³          ³ ExpC8 = c5Ent		                                     		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTSaldoCVX(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)

Local aSaveArea	 := CVX->(GetArea())
Local aSaveAnt	 := GetArea()
Local lNaoAchei	 := .F.         
Local nSaldoAtu	 := 0.00		
Local nSaldoAnt  := 0.00		
Local nSaldoDeb	 := 0.00	
Local nSaldoCrd	 := 0.00	
Local nSldAntDeb := 0.00
Local nSldAntCrd := 0.00		
Local nSldAtuDeb := 0.00
Local nSldAtuCrd := 0.00
Local aSaldoAtu	 := {0,0,0,0,0}		
Local aSaldoAnt  := {0,0,0,0,0}		
Local aSaldoDeb	 := {0,0,0,0,0}	
Local aSaldoCrd	 := {0,0,0,0,0}	
Local aSldAntDeb := {0,0,0,0,0}
Local aSldAntCrd := {0,0,0,0,0}		
Local aSldAtuDeb := {0,0,0,0,0}
Local aSldAtuCrd := {0,0,0,0,0}
Local bCondicao	 := {||.F.}
Local bCondLP	 := {||.F.}
Local cChaveLP	 := ""
Local aSldLP	 := {0,0}
Local lSeek		 :=	.T.
Local cQrySaldo	 := ""
Local cQryPerAnt := ""                          
Local aTamSaldo  := TamSX3("CVX_SLDDEB")
Local cFilEsp    := xFilial("CVX")      
Local cContaLP   := ""
Local cChave     := ""  
Local cCodConta  := ""
Local cCodCusto  := ""
Local cCodItem   := ""
Local cCodCLVL   := ""
Local cCod5Ent   := ""
Local aSaldos    := {}
                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Não pode haver filial nula ou diferente de caracter
If cFilEsp == nil .Or. Empty( cFilEsp ) .Or. ValType(cFilEsp) <> "C"
	cFilEsp	:= xFilial( "CVX" )
Else
	cFilEsp := Alltrim( cFilEsp )
Endif

cQryFil := " CVX_FILIAL = '" + cFilEsp + "' "

#IFDEF TOP
	lSeek	:= ( TcSrvType() == "AS/400" )
#ENDIF 

cTpSaldo	:= Iif( Empty( cTpSaldo),"1",cTpSaldo)                   
dDataLp		:= Iif( dDataLP ==Nil,CTOD("  /  /  "),dDataLP)              
//cRotina		:= Iif( cRotina ==Nil,"",cRotina)
lImpAntLP	:= Iif( lImpAntLP == Nil,.F.,lImpAntLP)
cChave		:= Left(AllTrim(cChave) + Space(Len(CVX->CVX_CHAVE)), Len(CVX->CVX_CHAVE))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar a existencia de CT1_CTALP e processar saldos de deduções.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                             
CT1->(DbSetOrder(1))
If CT1->(DbSeek(xFilial("CT1")+cConta))
   	cContaLP  := CT1->CT1_CTALP
	lImpAntLP := .T.
EndIf	

DbSelectArea("CVX")
Dbsetorder(2)

If lSeek
	MsSeek( cFilEsp + cChave + cMoeda + cTpSald + Dtos(dData) ,.T.)
Endif

bCondicao	:= { || (CVX->CVX_FILIAL == cFilEsp .And. CVX->CVX_CHAVE == cChave .And. CVX->CVX_MOEDA == cMoeda .And. CVX->CVX_TPSALD == cTpSaldo .And. CVX->CVX_DATA  <= dData) }
cChaveLP	:= ( cFilEsp + "Z" + cConta + cMoeda + cTpSaldo )
bCondLP  	:= { || (CVX->CVX_FILIAL == cFilEsp .And. CVX->CVX_CHAVE == cChave .And. CVX->CVX_MOEDA == cMoeda .And. CVX->CVX_TPSALD == cTpSaldo .And.  CVX->CVX_LP == "Z" .And.	dDataLP <= dData) }	

#IFDEF TOP
If TcSrvType() <> "AS/400"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter a data anterior, qdo não houver saldo no intervalo.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If Select("SLDANT") > 0
			SLDANT->(dbCloseArea())
		Endif

		cQryPerAnt := "SELECT MAX(CVX_DATA) CVX_DATA "
		cQryPerAnt += "FROM "
		cQryPerAnt += RetSqlName("CVX") + " CVX "
		cQryPerAnt += " WHERE "
		cQryPerAnt += "	CVX_FILIAL = '"+xFilial("CVX")+"' "
		cQryPerAnt += "  AND CVX_DATA < '"+DTOS(dDataIni)+"' "
		cQryPerAnt += " AND CVX_NIV01 = '" + cConta + "' "
		If "2" $ cEntCont .and. !Empty(cCusto)
			cQryPerAnt += " AND CVX_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If "3" $ cEntCont .and. !Empty(cItem)
			cQryPerAnt += " AND CVX_NIV03 = '" + cItem + "' "
		EndIf	
		If "4" $ cEntCont .and. !Empty(cCLVL)
			cQryPerAnt += " AND CVX_NIV04 = '" + cCLVL + "' "
		EndIf	
		If "5" $ cEntCont .and. !Empty(c5Ent)
			cQryPerAnt += " AND CVX_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQryPerAnt += " AND CVX_MOEDA = '" + cMoeda + "' "
		cQryPerAnt += " AND CVX_TPSALD = '" + cTpSaldo + "' "
		cQryPerAnt += " AND D_E_L_E_T_ = ' ' "

		cQryPerAnt := ChangeQuery(cQryPerAnt)
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPerAnt),"SLDANT",.T.,.F.)

		TcSetField("SLDANT","CVX_DATA" 	  ,"D",08,0)	
			
		DbSelectArea("SLDANT")
        SLDANT->(DbGoTop())
		dDatIniAnt := SLDANT->CVX_DATA
        SLDANT->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter os Saldos da tabela CVX.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		If Select("SLDCVX") > 0
			SLDCVX->(dbCloseArea())
		Endif
		                      
		cQrySaldo := "SELECT "
		cQrySaldo += "CVX_DATA, "
		cQrySaldo += "CVX_NIV01, "
		cQrySaldo += "CVX_NIV02, "
		cQrySaldo += "CVX_NIV03, "
		cQrySaldo += "CVX_NIV04, "
		cQrySaldo += "CVX_NIV05, "
		cQrySaldo += "CVX_SLDDEB, "
		cQrySaldo += "CVX_SLDCRD  "
		cQrySaldo += "FROM "
		cQrySaldo += RetSqlName("CVX") + " CVX "
		cQrySaldo += "	WHERE "
		cQrySaldo += "	CVX_FILIAL = '"+xFilial("CVX")+"' "
		If Empty(dDatIniAnt)
			cQrySaldo += " AND CVX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "	
		Else
			cQrySaldo += " AND CVX_DATA BETWEEN '"+DTOS(dDatIniAnt)+"' AND '"+DTOS(dDataFin)+"' "	
		EndIf		        
		cQrySaldo += " AND CVX_NIV01 = '" + cConta + "' "
		If !Empty(cCusto)
			cQrySaldo += " AND CVX_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If !Empty(cItem)
			cQrySaldo += " AND CVX_NIV03 = '" + cItem + "' "
		EndIf	
		If !Empty(cCLVL)
			cQrySaldo += " AND CVX_NIV04 = '" + cCLVL + "' "
		EndIf	
		If !Empty(c5Ent)
			cQrySaldo += " AND CVX_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQrySaldo += " AND CVX_MOEDA = '" + cMoeda + "' "
		cQrySaldo += " AND CVX_TPSALD = '" + cTpSaldo + "' "
		cQrySaldo += " AND D_E_L_E_T_ = ' ' "                        
		cQrySaldo += " ORDER BY CVX_NIV01,CVX_NIV02,CVX_NIV03,CVX_NIV04,CVX_NIV05 "
		
		cQrySaldo := ChangeQuery(cQrySaldo)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySaldo),"SLDCVX",.T.,.F.)

		TcSetField("SLDCVX","CVX_DATA" 	  ,"D",08,0)	
		TcSetField("SLDCVX","CVX_SLDDEB"  ,"N",aTamSaldo[1],aTamSaldo[2])	
		TcSetField("SLDCVX","CVX_SLDCRD"  ,"N",aTamSaldo[1],aTamSaldo[2])			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorrer arquivo resultado da Query e totalizar valores em aSaldo.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		DbSelectArea("SLDCVX")                                                                         
		SLDCVX->(dbGoTop())

		While SLDCVX->(!Eof())                

            aSaldoAtu[1] := 0.00
            aSaldoDeb[1] := 0.00
		    aSldAtuDeb[1] := 0.00
			aSldAtuCrd[1] := 0.00
			aSldAntDeb[1] := 0.00
			aSldAntCrd[1] := 0.00	
		
			cCodConta := SLDCVX->CVX_NIV01

       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processar registros e inicializar os saldos para a 1a. Entidade, Conta Contábil.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
			While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta

                aSaldoAtu[2] := 0.00
                aSaldoDeb[2] := 0.00
				aSldAtuDeb[2] := 0.00
				aSldAtuCrd[2] := 0.00
				aSldAntDeb[2] := 0.00
				aSldAntCrd[2] := 0.00	

				cCodCusto := SLDCVX->CVX_NIV02

           		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Processar registros e inicializar os saldos para a 2a. Entidade, Centro de Custo. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
				While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto
					
                    aSaldoAtu[3] := 0.00
                    aSaldoDeb[3] := 0.00
					aSldAtuDeb[3] := 0.00
					aSldAtuCrd[3] := 0.00
					aSldAntDeb[3] := 0.00
					aSldAntCrd[3] := 0.00	
					
					cCodItem := SLDCVX->CVX_NIV03

               		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Processar registros e inicializar os saldos para a 3a. Entidade, Item Contabil.   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     				
					While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND. SLDCVX->CVX_NIV03 == cCodItem
						
                        aSaldoAtu[4]  := 0.00
                        aSaldoDeb[4]  := 0.00
						aSldAtuDeb[4] := 0.00
						aSldAtuCrd[4] := 0.00
						aSldAntDeb[4] := 0.00
						aSldAntCrd[4] := 0.00	
						
						cCodCLVL := SLDCVX->CVX_NIV04

                      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Processar registros e inicializar os saldos para a 4a. Entidade, Classe de Valor. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
						While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND.;
						      SLDCVX->CVX_NIV03 == cCodItem .AND. SLDCVX->CVX_NIV04 == cCodCLVL
	 
                            aSaldoAtu[5]  := 0.00
                            aSaldoDeb[5]  := 0.00
							aSldAtuDeb[5] := 0.00
							aSldAtuCrd[5] := 0.00
							aSldAntDeb[5] := 0.00
							aSldAntCrd[5] := 0.00	
									
                            cCod5Ent := SLDCVX->CVX_NIV05
                                 
                       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Processar registros e inicializar os saldos para a 5 Entidade Contabil(N.I.T.).   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
							While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND.;
							      SLDCVX->CVX_NIV03 == cCodItem .AND. SLDCVX->CVX_NIV04 == cCodCLVL .AND. SLDCVX->CVX_NIV05 == cCod5Ent
								//Compor o Saldo Nivel 05 -> 5a. Entidade Contabil
								If SLDCVX->CVX_DATA < dDataIni
									
									aSldAntDeb[5] += SLDCVX->CVX_SLDDEB
									aSldAntCrd[5] += SLDCVX->CVX_SLDCRD
									
									nSldAntDeb += SLDCVX->CVX_SLDDEB
									nSldAntCrd += SLDCVX->CVX_SLDCRD

								Else
									aSaldoDeb[5] += SLDCVX->CVX_SLDDEB		
									aSaldoCrd[5] += SLDCVX->CVX_SLDCRD 		    
									aSldAtuDeb[5] += SLDCVX->CVX_SLDDEB
									aSldAtuCrd[5] += SLDCVX->CVX_SLDCRD

									nSaldoDeb += SLDCVX->CVX_SLDDEB			
									nSaldoCrd += SLDCVX->CVX_SLDCRD 		    
									nSldAtuDeb += SLDCVX->CVX_SLDDEB
									nSldAtuCrd += SLDCVX->CVX_SLDCRD
									
								EndIf         					
                            	SLDCVX->(dbSkip())
                            End
                            If "5" $ cEntCont
						        aSaldoAtu[5] := aSaldoDeb[5] - aSaldoCrd[5]
    	    					aSaldoAnt[5] := aSldAntDeb[5] - aSldAntCrd[5]	
											
										   //{{nSaldoAtu   ,nSaldoDeb   ,nSaldoCrd   ,nSldAtuDeb   ,nSldAtuCrd   ,nSaldoAnt   ,nSldAntDeb   ,nSldAntCrd},cConta,cCusto,cItem,cCLVL,c5Ent}
        	                    AADD(aSaldos,{{aSaldoAtu[5],aSaldoDeb[5],aSaldoCrd[5],aSldAtuDeb[5],aSldAtuCrd[5],aSaldoAnt[5],aSldAntDeb[5],aSldAntCrd[5]},;
            	                               cCodConta,cCodCusto,cCodItem,cCodCLVL,cCod5Ent,"5","DC"})
            	            EndIf                   
                        End 
                        
 						//Compor o Saldo do Nivel 04 -> Classe de Valor
						aSaldoDeb[4] += nSaldoDeb 
						aSaldoCrd[4] += nSaldoCrd     
						aSldAntDeb[4] += nSldAntDeb        
						aSldAntCrd[4] += nSldAntCrd         		
						aSldAtuDeb[4] += nSldAtuDeb          
						aSldAtuCrd[4] += nSldAtuCrd          
						
						If "4" $ cEntCont 
			        		aSaldoAtu[4] := aSaldoDeb[4] - aSaldoCrd[4]
   					 		aSaldoAnt[4] := aSldAntDeb[4] - aSldAntCrd[4]                     	
                     		AADD(aSaldos,{{aSaldoAtu[4],aSaldoDeb[4],aSaldoCrd[4],aSldAtuDeb[4],aSldAtuCrd[4],aSaldoAnt[4],aSldAntDeb[4],aSldAntCrd[4]},;
			                           	   cCodConta,cCodCusto,cCodItem,cCodCLVL,"","4","DC"})
      					EndIf
                    End                   

 					//Compor o Saldo do Nivel 03 -> Item Contabil
					aSaldoDeb[3] += nSaldoDeb
					aSaldoCrd[3] += nSaldoCrd    
					aSldAntDeb[3] += nSldAntDeb        
					aSldAntCrd[3] += nSldAntCrd         		
					aSldAtuDeb[3] += nSldAtuDeb          
					aSldAtuCrd[3] += nSldAtuCrd          
						 
					If "3" $ cEntCont 
				        aSaldoAtu[3] := aSaldoDeb[3] - aSaldoCrd[3]
   						aSaldoAnt[3] := aSldAntDeb[3] - aSldAntCrd[3]	                    	
        	            AADD(aSaldos,{{aSaldoAtu[3],aSaldoDeb[3],aSaldoCrd[3],aSldAtuDeb[3],aSldAtuCrd[3],aSaldoAnt[3],aSldAntDeb[3],aSldAntCrd[3]},;
                    	   	           cCodConta,cCodCusto,cCodItem,"","","3","DC"})
                    EndIf
                End
                                                                               
				//Compor o Saldo do Nivel 02 -> Centro de Custos
				aSaldoDeb[2] += nSaldoDeb
				aSaldoCrd[2] += nSaldoCrd    
				aSldAntDeb[2] += nSldAntDeb        
				aSldAntCrd[2] += nSldAntCrd         		
				aSldAtuDeb[2] += nSldAtuDeb          
				aSldAtuCrd[2] += nSldAtuCrd          

				If "2" $ cEntCont 
		        	aSaldoAtu[2] := aSaldoDeb[2] - aSaldoCrd[2]
					aSaldoAnt[2] := aSldAntDeb[2] - aSldAntCrd[2]	                    	
                	AADD(aSaldos,{{aSaldoAtu[2],aSaldoDeb[2],aSaldoCrd[2],aSldAtuDeb[2],aSldAtuCrd[2],aSaldoAnt[2],aSldAntDeb[2],aSldAntCrd[2]},;
                   		           cCodConta,cCodCusto,"","","","2","DC"})
                EndIf   		           
 			End	
 			
			//Compor o Saldo do Nivel 01 -> Conta Contábil
			aSaldoDeb[1] += nSaldoDeb
			aSaldoCrd[1] += nSaldoCrd    
			aSldAntDeb[1] += nSldAntDeb        
			aSldAntCrd[1] += nSldAntCrd         		
			aSldAtuDeb[1] += nSldAtuDeb          
			aSldAtuCrd[1] += nSldAtuCrd          
					 
	        aSaldoAtu[1] := aSaldoDeb[1] - aSaldoCrd[1]
			aSaldoAnt[1] := aSldAntDeb[1] - aSldAntCrd[1]	                   	
            AADD(aSaldos,{{aSaldoAtu[1],aSaldoDeb[1],aSaldoCrd[1],aSldAtuDeb[1],aSldAtuCrd[1],aSaldoAnt[1],aSldAntDeb[1],aSldAntCrd[1]},;
               	           cCodConta,"","","","","1","DC"})
		End
		SLDCVX->(dbCloseArea())                          

        //If ! Empty(cContaLP) .and. lImpAntLP
        //	aSaldos := CVXSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)
        //EndIf
	Else
#ENDIF
	DbSetOrder(1)	
	If ! Eval(bCondicao)
		dbSkip(-1)               
		lNaoAchei := .T.
	Else	//Verificar se existe algum registro de zeramento na mesma data 
		dbSkip()
		If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
			dbSkip(-1)
		EndIf
	EndIf
	
	If Eval(bCondicao)
		// Movimentacoes na data
		If CVX->CVX_DATA < dData
			nSldAntDeb += CVX->CVX_SLDDEB
			nSldAntCrd += CVX->CVX_SLDCRD			
		Else
			nSaldoDeb += CVX->CVX_SLDDEB
			nSaldoCrd += CVX->CVX_SLDCRD 
			nSldAtuDeb += CVX->CVX_SLDDEB
			nSldAtuCrd += CVX->CVX_SLDCRD
		EndIf
	EndIf
	nSaldoAtu := nSaldoDeb - nSaldoCrd
	nSaldoAnt := nSldAntDeb - nSldAntCrd
#IFDEF TOP
EndIf
#ENDIF                                                              

If Select( "SLDCVX" ) > 0
	DbSelectArea( "SLDCVX" )
	SLDCVX->( dbCloseArea() )
Endif

CVX->(RestArea(aSaveArea))

RestArea(aSaveAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]      [3]       [4]         [5]       [6]       [7]         [8]                    
//{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cConta,cCusto,cItem,cCLVL,c5Ent}
Return aSaldos

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTSaldoCVY  ³ Autor ³ José Lucas		              ³ Data ³ 05.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Saldos Mensais Acumulados - CVY                          			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTSaldoCVY(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont ³±±
±±³			 |,cConta,cCusto,cItem,cCLVL,c5Ent)										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,       ³±±
±±³			 ³ nSldAntDeb,nSldAntCrd}                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial	                                    		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpC1 = Moeda                                             		    ³±±
±±³          ³ ExpC2 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpL1 = lImpAntLP	                                     		    ³±±
±±³          ³ ExpD3 = dDataLP		                                     		    ³±±  
±±³          ³ ExpC3 = cEntCont		                                     		    ³±±  
±±³          ³ ExpC4 = cConta Contabil                                     		    ³±±  
±±³          ³ ExpC5 = cCusto		                                     		    ³±±  
±±³          ³ ExpC6 = cItem		                                     		    ³±±  
±±³          ³ ExpC7 = cCLVL		                                     		    ³±±  
±±³          ³ ExpC8 = c5Ent		                                     		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTSaldoCVY(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cConta,cCusto,cItem,cCLVL,c5Ent)

Local aSaveArea	 := CVY->(GetArea())
Local aSaveAnt	 := GetArea()
Local lNaoAchei	 := .F.         
Local nSaldoAtu	 := 0.00		
Local nSaldoAnt  := 0.00		
Local nSaldoDeb	 := 0.00	
Local nSaldoCrd	 := 0.00	
Local nSldAntDeb := 0.00
Local nSldAntCrd := 0.00		
Local nSldAtuDeb := 0.00
Local nSldAtuCrd := 0.00
Local aSaldoAtu	 := {0,0,0,0,0}		
Local aSaldoAnt  := {0,0,0,0,0}		
Local aSaldoDeb	 := {0,0,0,0,0}	
Local aSaldoCrd	 := {0,0,0,0,0}	
Local aSldAntDeb := {0,0,0,0,0}
Local aSldAntCrd := {0,0,0,0,0}		
Local aSldAtuDeb := {0,0,0,0,0}
Local aSldAtuCrd := {0,0,0,0,0}
Local bCondicao	 := {||.F.}
Local bCondLP	 := {||.F.}
Local cChaveLP	 := ""
Local aSldLP	 := {0,0}
Local lSeek		 :=	.T.
Local cQrySaldo	 := ""
Local cQryPerAnt := ""                          
Local aTamSaldo  := TamSX3("CVY_SLDDEB")
Local cFilEsp    := xFilial("CVY")      
Local cContaLP   := ""
Local cChave     := ""  
Local cCodConta  := ""
Local cCodCusto  := ""
Local cCodItem   := ""
Local cCodCLVL   := ""
Local cCod5Ent   := ""
Local aSaldos    := {}
                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Não pode haver filial nula ou diferente de caracter
If cFilEsp == nil .Or. Empty( cFilEsp ) .Or. ValType(cFilEsp) <> "C"
	cFilEsp	:= xFilial( "CVY" )
Else
	cFilEsp := Alltrim( cFilEsp )
Endif

cQryFil := " CVY_FILIAL = '" + cFilEsp + "' "

#IFDEF TOP
	lSeek	:= ( TcSrvType() == "AS/400" )
#ENDIF 

cTpSaldo	:= Iif( Empty( cTpSaldo),"1",cTpSaldo)                   
dDataLp		:= Iif( dDataLP ==Nil,CTOD("  /  /  "),dDataLP)              
//cRotina		:= Iif( cRotina ==Nil,"",cRotina)
lImpAntLP	:= Iif( lImpAntLP == Nil,.F.,lImpAntLP)
cChave		:= Left(AllTrim(cChave) + Space(Len(CVY->CVY_CHAVE)), Len(CVY->CVY_CHAVE))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar a existencia de CT1_CTALP e processar saldos de deduções.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                             
CT1->(DbSetOrder(1))
If CT1->(DbSeek(xFilial("CT1")+cConta))
   	cContaLP  := CT1->CT1_CTALP
	lImpAntLP := .T.
EndIf	

DbSelectArea("CVY")
Dbsetorder(2)

If lSeek
	MsSeek( cFilEsp + cChave + cMoeda + cTpSald + Dtos(dData) ,.T.)
Endif

bCondicao	:= { || (CVY->CVY_FILIAL == cFilEsp .And. CVY->CVY_CHAVE == cChave .And. CVY->CVY_MOEDA == cMoeda .And. CVY->CVY_TPSALD == cTpSaldo .And. CVY->CVY_DATA  <= dData) }
cChaveLP	:= ( cFilEsp + "Z" + cConta + cMoeda + cTpSaldo )
bCondLP  	:= { || (CVY->CVY_FILIAL == cFilEsp .And. CVY->CVY_CHAVE == cChave .And. CVY->CVY_MOEDA == cMoeda .And. CVY->CVY_TPSALD == cTpSaldo .And.  CVY->CVY_LP == "Z" .And.	dDataLP <= dData) }	

#IFDEF TOP
If TcSrvType() <> "AS/400"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter a data anterior, qdo não houver saldo no intervalo.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If Select("SLDANT") > 0
			SLDANT->(dbCloseArea())
		Endif

		cQryPerAnt := "SELECT MAX(CVY_DATA) CVY_DATA "
		cQryPerAnt += "FROM "
		cQryPerAnt += RetSqlName("CVY") + " CVY "
		cQryPerAnt += " WHERE "
		cQryPerAnt += "	CVY_FILIAL = '"+xFilial("CVY")+"' "
		cQryPerAnt += "  AND CVY_DATA < '"+DTOS(dDataIni)+"' "
		cQryPerAnt += " AND CVY_NIV01 = '" + cConta + "' "
		If "2" $ cEntCont .and. !Empty(cCusto)
			cQryPerAnt += " AND CVY_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If "3" $ cEntCont .and. !Empty(cItem)
			cQryPerAnt += " AND CVY_NIV03 = '" + cItem + "' "
		EndIf	
		If "4" $ cEntCont .and. !Empty(cCLVL)
			cQryPerAnt += " AND CVY_NIV04 = '" + cCLVL + "' "
		EndIf	
		If "5" $ cEntCont .and. !Empty(c5Ent)
			cQryPerAnt += " AND CVY_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQryPerAnt += " AND CVY_MOEDA = '" + cMoeda + "' "
		cQryPerAnt += " AND CVY_TPSALD = '" + cTpSaldo + "' "
		cQryPerAnt += " AND D_E_L_E_T_ = ' ' "

		cQryPerAnt := ChangeQuery(cQryPerAnt)
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPerAnt),"SLDANT",.T.,.F.)

		TcSetField("SLDANT","CVY_DATA" 	  ,"D",08,0)	
			
		DbSelectArea("SLDANT")
        SLDANT->(DbGoTop())
		dDatIniAnt := SLDANT->CVY_DATA
        SLDANT->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter os Saldos da tabela CVY.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		If Select("SLDCVY") > 0
			SLDCVY->(dbCloseArea())
		Endif
		                      
		cQrySaldo := "SELECT "
		cQrySaldo += "CVY_DATA, "
		cQrySaldo += "CVY_NIV01, "
		cQrySaldo += "CVY_NIV02, "
		cQrySaldo += "CVY_NIV03, "
		cQrySaldo += "CVY_NIV04, "
		cQrySaldo += "CVY_NIV05, "
		cQrySaldo += "CVY_SLDDEB, "
		cQrySaldo += "CVY_SLDCRD  "
		cQrySaldo += "FROM "
		cQrySaldo += RetSqlName("CVY") + " CVY "
		cQrySaldo += "	WHERE "
		cQrySaldo += "	CVY_FILIAL = '"+xFilial("CVY")+"' "
		If Empty(dDatIniAnt)
			cQrySaldo += " AND CVY_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "	
		Else
			cQrySaldo += " AND CVY_DATA BETWEEN '"+DTOS(dDatIniAnt)+"' AND '"+DTOS(dDataFin)+"' "	
		EndIf		        
		cQrySaldo += " AND CVY_NIV01 = '" + cConta + "' "
		If !Empty(cCusto)
			cQrySaldo += " AND CVY_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If !Empty(cItem)
			cQrySaldo += " AND CVY_NIV03 = '" + cItem + "' "
		EndIf	
		If !Empty(cCLVL)
			cQrySaldo += " AND CVY_NIV04 = '" + cCLVL + "' "
		EndIf	
		If !Empty(c5Ent)
			cQrySaldo += " AND CVY_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQrySaldo += " AND CVY_MOEDA = '" + cMoeda + "' "
		cQrySaldo += " AND CVY_TPSALD = '" + cTpSaldo + "' "
		cQrySaldo += " AND D_E_L_E_T_ = ' ' "                        
		cQrySaldo += " ORDER BY CVY_NIV01,CVY_NIV02,CVY_NIV03,CVY_NIV04,CVY_NIV05 "
		
		cQrySaldo := ChangeQuery(cQrySaldo)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySaldo),"SLDCVY",.T.,.F.)

		TcSetField("SLDCVY","CVY_DATA" 	  ,"D",08,0)	
		TcSetField("SLDCVY","CVY_SLDDEB"  ,"N",aTamSaldo[1],aTamSaldo[2])	
		TcSetField("SLDCVY","CVY_SLDCRD"  ,"N",aTamSaldo[1],aTamSaldo[2])			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorrer arquivo resultado da Query e totalizar valores em aSaldo.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		DbSelectArea("SLDCVY")                                                                         
		SLDCVY->(dbGoTop())

		While SLDCVY->(!Eof())                

            aSaldoAtu[1] := 0.00
            aSaldoDeb[1] := 0.00
		    aSldAtuDeb[1] := 0.00
			aSldAtuCrd[1] := 0.00
			aSldAntDeb[1] := 0.00
			aSldAntCrd[1] := 0.00	
		
			cCodConta := SLDCVY->CVY_NIV01

       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processar registros e inicializar os saldos para a 1a. Entidade, Conta Contábil.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
			While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta

                aSaldoAtu[2] := 0.00
                aSaldoDeb[2] := 0.00
				aSldAtuDeb[2] := 0.00
				aSldAtuCrd[2] := 0.00
				aSldAntDeb[2] := 0.00
				aSldAntCrd[2] := 0.00	

				cCodCusto := SLDCVY->CVY_NIV02

           		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Processar registros e inicializar os saldos para a 2a. Entidade, Centro de Custo. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
				While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto
					
                    aSaldoAtu[3] := 0.00
                    aSaldoDeb[3] := 0.00
					aSldAtuDeb[3] := 0.00
					aSldAtuCrd[3] := 0.00
					aSldAntDeb[3] := 0.00
					aSldAntCrd[3] := 0.00	
					
					cCodItem := SLDCVY->CVY_NIV03

               		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Processar registros e inicializar os saldos para a 3a. Entidade, Item Contabil.   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     				
					While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND. SLDCVY->CVY_NIV03 == cCodItem
						
                        aSaldoAtu[4]  := 0.00
                        aSaldoDeb[4]  := 0.00
						aSldAtuDeb[4] := 0.00
						aSldAtuCrd[4] := 0.00
						aSldAntDeb[4] := 0.00
						aSldAntCrd[4] := 0.00	
						
						cCodCLVL := SLDCVY->CVY_NIV04

                      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Processar registros e inicializar os saldos para a 4a. Entidade, Classe de Valor. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
						While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND.;
						      SLDCVY->CVY_NIV03 == cCodItem .AND. SLDCVY->CVY_NIV04 == cCodCLVL
	 
                            aSaldoAtu[5]  := 0.00
                            aSaldoDeb[5]  := 0.00
							aSldAtuDeb[5] := 0.00
							aSldAtuCrd[5] := 0.00
							aSldAntDeb[5] := 0.00
							aSldAntCrd[5] := 0.00	
									
                            cCod5Ent := SLDCVY->CVY_NIV05
                                 
                       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Processar registros e inicializar os saldos para a 5 Entidade Contabil(N.I.T.).   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
							While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND.;
							      SLDCVY->CVY_NIV03 == cCodItem .AND. SLDCVY->CVY_NIV04 == cCodCLVL .AND. SLDCVY->CVY_NIV05 == cCod5Ent
								//Compor o Saldo Nivel 05 -> 5a. Entidade Contabil
								If SLDCVY->CVY_DATA < dDataIni
									
									aSldAntDeb[5] += SLDCVY->CVY_SLDDEB
									aSldAntCrd[5] += SLDCVY->CVY_SLDCRD
									
									nSldAntDeb += SLDCVY->CVY_SLDDEB
									nSldAntCrd += SLDCVY->CVY_SLDCRD

								Else
									aSaldoDeb[5] += SLDCVY->CVY_SLDDEB		
									aSaldoCrd[5] += SLDCVY->CVY_SLDCRD 		    
									aSldAtuDeb[5] += SLDCVY->CVY_SLDDEB
									aSldAtuCrd[5] += SLDCVY->CVY_SLDCRD

									nSaldoDeb += SLDCVY->CVY_SLDDEB			
									nSaldoCrd += SLDCVY->CVY_SLDCRD 		    
									nSldAtuDeb += SLDCVY->CVY_SLDDEB
									nSldAtuCrd += SLDCVY->CVY_SLDCRD
									
								EndIf         					
                            	SLDCVY->(dbSkip())
                            End
                            If "5" $ cEntCont
						        aSaldoAtu[5] := aSaldoDeb[5] - aSaldoCrd[5]
    	    					aSaldoAnt[5] := aSldAntDeb[5] - aSldAntCrd[5]	
											
										   //{{nSaldoAtu   ,nSaldoDeb   ,nSaldoCrd   ,nSldAtuDeb   ,nSldAtuCrd   ,nSaldoAnt   ,nSldAntDeb   ,nSldAntCrd},cConta,cCusto,cItem,cCLVL,c5Ent}
        	                    AADD(aSaldos,{{aSaldoAtu[5],aSaldoDeb[5],aSaldoCrd[5],aSldAtuDeb[5],aSldAtuCrd[5],aSaldoAnt[5],aSldAntDeb[5],aSldAntCrd[5]},;
            	                               cCodConta,cCodCusto,cCodItem,cCodCLVL,cCod5Ent,"5","DC"})
            	            EndIf                   
                        End 
                        
 						//Compor o Saldo do Nivel 04 -> Classe de Valor
						aSaldoDeb[4] += nSaldoDeb 
						aSaldoCrd[4] += nSaldoCrd     
						aSldAntDeb[4] += nSldAntDeb        
						aSldAntCrd[4] += nSldAntCrd         		
						aSldAtuDeb[4] += nSldAtuDeb          
						aSldAtuCrd[4] += nSldAtuCrd          
						
						If "4" $ cEntCont 
			        		aSaldoAtu[4] := aSaldoDeb[4] - aSaldoCrd[4]
   					 		aSaldoAnt[4] := aSldAntDeb[4] - aSldAntCrd[4]                     	
                     		AADD(aSaldos,{{aSaldoAtu[4],aSaldoDeb[4],aSaldoCrd[4],aSldAtuDeb[4],aSldAtuCrd[4],aSaldoAnt[4],aSldAntDeb[4],aSldAntCrd[4]},;
			                           	   cCodConta,cCodCusto,cCodItem,cCodCLVL,"","4","DC"})
      					EndIf
                    End                   

 					//Compor o Saldo do Nivel 03 -> Item Contabil
					aSaldoDeb[3] += nSaldoDeb
					aSaldoCrd[3] += nSaldoCrd    
					aSldAntDeb[3] += nSldAntDeb        
					aSldAntCrd[3] += nSldAntCrd         		
					aSldAtuDeb[3] += nSldAtuDeb          
					aSldAtuCrd[3] += nSldAtuCrd          
						 
					If "3" $ cEntCont 
				        aSaldoAtu[3] := aSaldoDeb[3] - aSaldoCrd[3]
   						aSaldoAnt[3] := aSldAntDeb[3] - aSldAntCrd[3]	                    	
        	            AADD(aSaldos,{{aSaldoAtu[3],aSaldoDeb[3],aSaldoCrd[3],aSldAtuDeb[3],aSldAtuCrd[3],aSaldoAnt[3],aSldAntDeb[3],aSldAntCrd[3]},;
                    	   	           cCodConta,cCodCusto,cCodItem,"","","3","DC"})
                    EndIf
                End
                                                                               
				//Compor o Saldo do Nivel 02 -> Centro de Custos
				aSaldoDeb[2] += nSaldoDeb
				aSaldoCrd[2] += nSaldoCrd    
				aSldAntDeb[2] += nSldAntDeb        
				aSldAntCrd[2] += nSldAntCrd         		
				aSldAtuDeb[2] += nSldAtuDeb          
				aSldAtuCrd[2] += nSldAtuCrd          

				If "2" $ cEntCont 
		        	aSaldoAtu[2] := aSaldoDeb[2] - aSaldoCrd[2]
					aSaldoAnt[2] := aSldAntDeb[2] - aSldAntCrd[2]	                    	
                	AADD(aSaldos,{{aSaldoAtu[2],aSaldoDeb[2],aSaldoCrd[2],aSldAtuDeb[2],aSldAtuCrd[2],aSaldoAnt[2],aSldAntDeb[2],aSldAntCrd[2]},;
                   		           cCodConta,cCodCusto,"","","","2","DC"})
                EndIf   		           
 			End	
 			
			//Compor o Saldo do Nivel 01 -> Conta Contábil
			aSaldoDeb[1] += nSaldoDeb
			aSaldoCrd[1] += nSaldoCrd    
			aSldAntDeb[1] += nSldAntDeb        
			aSldAntCrd[1] += nSldAntCrd         		
			aSldAtuDeb[1] += nSldAtuDeb          
			aSldAtuCrd[1] += nSldAtuCrd          
					 
	        aSaldoAtu[1] := aSaldoDeb[1] - aSaldoCrd[1]
			aSaldoAnt[1] := aSldAntDeb[1] - aSldAntCrd[1]	                   	
            AADD(aSaldos,{{aSaldoAtu[1],aSaldoDeb[1],aSaldoCrd[1],aSldAtuDeb[1],aSldAtuCrd[1],aSaldoAnt[1],aSldAntDeb[1],aSldAntCrd[1]},;
               	           cCodConta,"","","","","1","DC"})
		End
		SLDCVY->(dbCloseArea())                          

        //If ! Empty(cContaLP) .and. lImpAntLP
        //	aSaldos := CtCVYSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)
        //EndIf
	Else
#ENDIF
	DbSetOrder(1)	
	If ! Eval(bCondicao)
		dbSkip(-1)
		lNaoAchei := .T.
	Else	//Verificar se existe algum registro de zeramento na mesma data 
		dbSkip()
		If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
			dbSkip(-1)
		EndIf
	EndIf
	
	If Eval(bCondicao)
		// Movimentacoes na data
		If CVY->CVY_DATA < dData
			nSldAntDeb += CVY->CVY_SLDDEB
			nSldAntCrd += CVY->CVY_SLDCRD			
		Else
			nSaldoDeb += CVY->CVY_SLDDEB
			nSaldoCrd += CVY->CVY_SLDCRD 
			nSldAtuDeb += CVY->CVY_SLDDEB
			nSldAtuCrd += CVY->CVY_SLDCRD
		EndIf
	EndIf
	nSaldoAtu := nSaldoDeb - nSaldoCrd
	nSaldoAnt := nSldAntDeb - nSldAntCrd
#IFDEF TOP
EndIf
#ENDIF                                                              

If Select( "SLDCVY" ) > 0
	DbSelectArea( "SLDCVY" )
	SLDCVY->( dbCloseArea() )
Endif

CVY->(RestArea(aSaveArea))

RestArea(aSaveAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]      [3]       [4]         [5]       [6]       [7]         [8]                    
//{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cConta,cCusto,cItem,cCLVL,c5Ent}
Return aSaldos


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CtCVXSldLP ³ Autor ³ José Lucas		              ³ Data ³ 05.03.10	³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Saldos Diários de Lucros e Perdas - CVX.	                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtCVXSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont³±±
±±³			 ³,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,       ³±±
±±³			 ³ nSldAntDeb,nSldAntCrd,cTipoEnt,cLctoDCLP}                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial	                                    		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpC1 = Moeda                                             		    ³±±
±±³          ³ ExpC2 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpL1 = lImpAntLP	                                     		    ³±±
±±³          ³ ExpD3 = dDataLP		                                     		    ³±±  
±±³          ³ ExpC3 = cEntCont		                                     		    ³±±  
±±³          ³ ExpC4 = cConta Contabil para LP.                            		    ³±±  
±±³          ³ ExpC5 = cCusto		                                     		    ³±±  
±±³          ³ ExpC6 = cItem		                                     		    ³±±  
±±³          ³ ExpC7 = cCLVL		                                     		    ³±±  
±±³          ³ ExpC8 = c5Ent		                                     		    ³±±  
±±³          ³ ExpA9 = aSaldos		                                     		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtCVXSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)

Local aSaveArea	 := CVX->(GetArea())
Local aSaveAnt	 := GetArea()
Local lNaoAchei	 := .F.         
Local nSaldoAtu	 := 0.00		
Local nSaldoAnt  := 0.00		
Local nSaldoDeb	 := 0.00	
Local nSaldoCrd	 := 0.00	
Local nSldAntDeb := 0.00
Local nSldAntCrd := 0.00		
Local nSldAtuDeb := 0.00
Local nSldAtuCrd := 0.00
Local aSaldoAtu	 := {0,0,0,0,0}		
Local aSaldoAnt  := {0,0,0,0,0}		
Local aSaldoDeb	 := {0,0,0,0,0}	
Local aSaldoCrd	 := {0,0,0,0,0}	
Local aSldAntDeb := {0,0,0,0,0}
Local aSldAntCrd := {0,0,0,0,0}		
Local aSldAtuDeb := {0,0,0,0,0}
Local aSldAtuCrd := {0,0,0,0,0}
Local bCondicao	 := {||.F.}
Local bCondLP	 := {||.F.}
Local cChaveLP	 := ""
Local aSldLP	 := {0,0}
Local lSeek		 :=	.T.
Local cQrySaldo	 := ""
Local cQryPerAnt := ""                          
Local aTamSaldo  := TamSX3("CVX_SLDDEB")
Local cFilEsp    := xFilial("CVX")      
Local cContaLPLP   := ""
Local cChave     := ""  
Local cCodConta  := ""
Local cCodCusto  := ""
Local cCodItem   := ""
Local cCodCLVL   := ""
Local cCod5Ent   := ""

                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Não pode haver filial nula ou diferente de caracter
If cFilEsp == nil .Or. Empty( cFilEsp ) .Or. ValType(cFilEsp) <> "C"
	cFilEsp	:= xFilial( "CVX" )
Else
	cFilEsp := Alltrim( cFilEsp )
Endif

cQryFil := " CVX_FILIAL = '" + cFilEsp + "' "

#IFDEF TOP
	lSeek	:= ( TcSrvType() == "AS/400" )
#ENDIF 

cTpSaldo	:= Iif( Empty( cTpSaldo),"1",cTpSaldo)                   
dDataLp		:= Iif( dDataLP ==Nil,CTOD("  /  /  "),dDataLP)              
//cRotina		:= Iif( cRotina ==Nil,"",cRotina)
lImpAntLP	:= Iif( lImpAntLP == Nil,.F.,lImpAntLP)
cChave		:= Left(AllTrim(cChave) + Space(Len(CVX->CVX_CHAVE)), Len(CVX->CVX_CHAVE))

DbSelectArea("CVX")
Dbsetorder(2)

If lSeek
	MsSeek( cFilEsp + cChave + cMoeda + cTpSald + Dtos(dData) ,.T.)
Endif

bCondicao	:= { || (CVX->CVX_FILIAL == cFilEsp .And. CVX->CVX_CHAVE == cChave .And. CVX->CVX_MOEDA == cMoeda .And. CVX->CVX_TPSALD == cTpSaldo .And. CVX->CVX_DATA  <= dData) }
cChaveLP	:= ( cFilEsp + "Z" + cContaLP + cMoeda + cTpSaldo )
bCondLP  	:= { || (CVX->CVX_FILIAL == cFilEsp .And. CVX->CVX_CHAVE == cChave .And. CVX->CVX_MOEDA == cMoeda .And. CVX->CVX_TPSALD == cTpSaldo .And.  CVX->CVX_LP == "Z" .And.	dDataLP <= dData) }	

#IFDEF TOP
If TcSrvType() <> "AS/400"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter a data anterior, qdo não houver saldo no intervalo.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If Select("SLDANT") > 0
			SLDANT->(dbCloseArea())
		Endif

		cQryPerAnt := "SELECT MAX(CVX_DATA) CVX_DATA "
		cQryPerAnt += "FROM "
		cQryPerAnt += RetSqlName("CVX") + " CVX "
		cQryPerAnt += " WHERE "
		cQryPerAnt += "	CVX_FILIAL = '"+xFilial("CVX")+"' "
		cQryPerAnt += "  AND CVX_DATA < '"+DTOS(dDataIni)+"' "
		cQryPerAnt += " AND CVX_NIV01 = '" + cContaLP + "' "
		If "2" $ cEntCont .and. !Empty(cCusto)
			cQryPerAnt += " AND CVX_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If "3" $ cEntCont .and. !Empty(cItem)
			cQryPerAnt += " AND CVX_NIV03 = '" + cItem + "' "
		EndIf	
		If "4" $ cEntCont .and. !Empty(cCLVL)
			cQryPerAnt += " AND CVX_NIV04 = '" + cCLVL + "' "
		EndIf	
		If "5" $ cEntCont .and. !Empty(c5Ent)
			cQryPerAnt += " AND CVX_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQryPerAnt += " AND CVX_MOEDA = '" + cMoeda + "' "
		cQryPerAnt += " AND CVX_TPSALD = '" + cTpSaldo + "' "
		cQryPerAnt += " AND D_E_L_E_T_ = ' ' "

		cQryPerAnt := ChangeQuery(cQryPerAnt)
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPerAnt),"SLDANT",.T.,.F.)

		TcSetField("SLDANT","CVX_DATA" 	  ,"D",08,0)	
			
		DbSelectArea("SLDANT")
        SLDANT->(DbGoTop())
		dDatIniAnt := SLDANT->CVX_DATA
        SLDANT->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter os Saldos da tabela CVX.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		If Select("SLDCVX") > 0
			SLDCVX->(dbCloseArea())
		Endif
		                      
		cQrySaldo := "SELECT "
		cQrySaldo += "CVX_DATA, "
		cQrySaldo += "CVX_NIV01, "
		cQrySaldo += "CVX_NIV02, "
		cQrySaldo += "CVX_NIV03, "
		cQrySaldo += "CVX_NIV04, "
		cQrySaldo += "CVX_NIV05, "
		cQrySaldo += "CVX_SLDDEB, "
		cQrySaldo += "CVX_SLDCRD  "
		cQrySaldo += "FROM "
		cQrySaldo += RetSqlName("CVX") + " CVX "
		cQrySaldo += "	WHERE "
		cQrySaldo += "	CVX_FILIAL = '"+xFilial("CVX")+"' "
		If Empty(dDatIniAnt)
			cQrySaldo += " AND CVX_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "	
		Else
			cQrySaldo += " AND CVX_DATA BETWEEN '"+DTOS(dDatIniAnt)+"' AND '"+DTOS(dDataFin)+"' "	
		EndIf		        
		cQrySaldo += " AND CVX_NIV01 = '" + cContaLP + "' "
		If !Empty(cCusto)
			cQrySaldo += " AND CVX_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If !Empty(cItem)
			cQrySaldo += " AND CVX_NIV03 = '" + cItem + "' "
		EndIf	
		If !Empty(cCLVL)
			cQrySaldo += " AND CVX_NIV04 = '" + cCLVL + "' "
		EndIf	
		If !Empty(c5Ent)
			cQrySaldo += " AND CVX_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQrySaldo += " AND CVX_MOEDA = '" + cMoeda + "' "
		cQrySaldo += " AND CVX_TPSALD = '" + cTpSaldo + "' "
		cQrySaldo += " AND D_E_L_E_T_ = ' ' "                        
		cQrySaldo += " ORDER BY CVX_NIV01,CVX_NIV02,CVX_NIV03,CVX_NIV04,CVX_NIV05 "
		
		cQrySaldo := ChangeQuery(cQrySaldo)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySaldo),"SLDCVX",.T.,.F.)

		TcSetField("SLDCVX","CVX_DATA" 	  ,"D",08,0)	
		TcSetField("SLDCVX","CVX_SLDDEB"  ,"N",aTamSaldo[1],aTamSaldo[2])	
		TcSetField("SLDCVX","CVX_SLDCRD"  ,"N",aTamSaldo[1],aTamSaldo[2])			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorrer arquivo resultado da Query e totalizar valores em aSaldo.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		DbSelectArea("SLDCVX")                                                                         
		SLDCVX->(dbGoTop())

		While SLDCVX->(!Eof())                

            aSaldoAtu[1] := 0.00
            aSaldoDeb[1] := 0.00
		    aSldAtuDeb[1] := 0.00
			aSldAtuCrd[1] := 0.00
			aSldAntDeb[1] := 0.00
			aSldAntCrd[1] := 0.00	
		
			cCodConta := SLDCVX->CVX_NIV01

       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processar registros e inicializar os saldos para a 1a. Entidade, Conta Contábil.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
			While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta

                aSaldoAtu[2] := 0.00
                aSaldoDeb[2] := 0.00
				aSldAtuDeb[2] := 0.00
				aSldAtuCrd[2] := 0.00
				aSldAntDeb[2] := 0.00
				aSldAntCrd[2] := 0.00	

				cCodCusto := SLDCVX->CVX_NIV02

           		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Processar registros e inicializar os saldos para a 2a. Entidade, Centro de Custo. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
				While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto
					
                    aSaldoAtu[3] := 0.00
                    aSaldoDeb[3] := 0.00
					aSldAtuDeb[3] := 0.00
					aSldAtuCrd[3] := 0.00
					aSldAntDeb[3] := 0.00
					aSldAntCrd[3] := 0.00	
					
					cCodItem := SLDCVX->CVX_NIV03

               		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Processar registros e inicializar os saldos para a 3a. Entidade, Item Contabil.   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     				
					While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND. SLDCVX->CVX_NIV03 == cCodItem
						
                        aSaldoAtu[4]  := 0.00
                        aSaldoDeb[4]  := 0.00
						aSldAtuDeb[4] := 0.00
						aSldAtuCrd[4] := 0.00
						aSldAntDeb[4] := 0.00
						aSldAntCrd[4] := 0.00	
						
						cCodCLVL := SLDCVX->CVX_NIV04

                      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Processar registros e inicializar os saldos para a 4a. Entidade, Classe de Valor. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
						While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND.;
						      SLDCVX->CVX_NIV03 == cCodItem .AND. SLDCVX->CVX_NIV04 == cCodCLVL
	 
                            aSaldoAtu[5]  := 0.00
                            aSaldoDeb[5]  := 0.00
							aSldAtuDeb[5] := 0.00
							aSldAtuCrd[5] := 0.00
							aSldAntDeb[5] := 0.00
							aSldAntCrd[5] := 0.00	
									
                            cCod5Ent := SLDCVX->CVX_NIV05
                                 
                       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Processar registros e inicializar os saldos para a 5 Entidade Contabil(N.I.T.).   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
							While SLDCVX->(!Eof()) .AND. SLDCVX->CVX_NIV01 == cCodConta .AND. SLDCVX->CVX_NIV02 == cCodCusto .AND.;
							      SLDCVX->CVX_NIV03 == cCodItem .AND. SLDCVX->CVX_NIV04 == cCodCLVL .AND. SLDCVX->CVX_NIV05 == cCod5Ent
								//Compor o Saldo Nivel 05 -> 5a. Entidade Contabil
								If SLDCVX->CVX_DATA < dDataIni
									
									aSldAntDeb[5] += SLDCVX->CVX_SLDDEB
									aSldAntCrd[5] += SLDCVX->CVX_SLDCRD
									
									nSldAntDeb += SLDCVX->CVX_SLDDEB
									nSldAntCrd += SLDCVX->CVX_SLDCRD

								Else
									aSaldoDeb[5] += SLDCVX->CVX_SLDDEB		
									aSaldoCrd[5] += SLDCVX->CVX_SLDCRD 		    
									aSldAtuDeb[5] += SLDCVX->CVX_SLDDEB
									aSldAtuCrd[5] += SLDCVX->CVX_SLDCRD

									nSaldoDeb += SLDCVX->CVX_SLDDEB			
									nSaldoCrd += SLDCVX->CVX_SLDCRD 		    
									nSldAtuDeb += SLDCVX->CVX_SLDDEB
									nSldAtuCrd += SLDCVX->CVX_SLDCRD
									
								EndIf         					
                            	SLDCVX->(dbSkip())
                            End
                            If "5" $ cEntCont
						        aSaldoAtu[5] := aSaldoDeb[5] - aSaldoCrd[5]
    	    					aSaldoAnt[5] := aSldAntDeb[5] - aSldAntCrd[5]	
											
										   //{{nSaldoAtu   ,nSaldoDeb   ,nSaldoCrd   ,nSldAtuDeb   ,nSldAtuCrd   ,nSaldoAnt   ,nSldAntDeb   ,nSldAntCrd},cContaLP,cCusto,cItem,cCLVL,c5Ent}
        	                    AADD(aSaldos,{{aSaldoAtu[5],aSaldoDeb[5],aSaldoCrd[5],aSldAtuDeb[5],aSldAtuCrd[5],aSaldoAnt[5],aSldAntDeb[5],aSldAntCrd[5]},;
            	                               cCodConta,cCodCusto,cCodItem,cCodCLVL,cCod5Ent,"5","LP"})
            	            EndIf                   
                        End 
                        
 						//Compor o Saldo do Nivel 04 -> Classe de Valor
						aSaldoDeb[4] += nSaldoDeb 
						aSaldoCrd[4] += nSaldoCrd     
						aSldAntDeb[4] += nSldAntDeb        
						aSldAntCrd[4] += nSldAntCrd         		
						aSldAtuDeb[4] += nSldAtuDeb          
						aSldAtuCrd[4] += nSldAtuCrd          
						
						If "4" $ cEntCont 
			        		aSaldoAtu[4] := aSaldoDeb[4] - aSaldoCrd[4]
   					 		aSaldoAnt[4] := aSldAntDeb[4] - aSldAntCrd[4]                     	
                     		AADD(aSaldos,{{aSaldoAtu[4],aSaldoDeb[4],aSaldoCrd[4],aSldAtuDeb[4],aSldAtuCrd[4],aSaldoAnt[4],aSldAntDeb[4],aSldAntCrd[4]},;
			                           	   cCodConta,cCodCusto,cCodItem,cCodCLVL,"","4","LP"})
      					EndIf
                    End                   

 					//Compor o Saldo do Nivel 03 -> Item Contabil
					aSaldoDeb[3] += nSaldoDeb
					aSaldoCrd[3] += nSaldoCrd    
					aSldAntDeb[3] += nSldAntDeb        
					aSldAntCrd[3] += nSldAntCrd         		
					aSldAtuDeb[3] += nSldAtuDeb          
					aSldAtuCrd[3] += nSldAtuCrd          
						 
					If "3" $ cEntCont 
				        aSaldoAtu[3] := aSaldoDeb[3] - aSaldoCrd[3]
   						aSaldoAnt[3] := aSldAntDeb[3] - aSldAntCrd[3]	                    	
        	            AADD(aSaldos,{{aSaldoAtu[3],aSaldoDeb[3],aSaldoCrd[3],aSldAtuDeb[3],aSldAtuCrd[3],aSaldoAnt[3],aSldAntDeb[3],aSldAntCrd[3]},;
                    	   	           cCodConta,cCodCusto,cCodItem,"","","3","LP"})
                    EndIf
                End
                                                                               
				//Compor o Saldo do Nivel 02 -> Centro de Custos
				aSaldoDeb[2] += nSaldoDeb
				aSaldoCrd[2] += nSaldoCrd    
				aSldAntDeb[2] += nSldAntDeb        
				aSldAntCrd[2] += nSldAntCrd         		
				aSldAtuDeb[2] += nSldAtuDeb          
				aSldAtuCrd[2] += nSldAtuCrd          

				If "2" $ cEntCont 
		        	aSaldoAtu[2] := aSaldoDeb[2] - aSaldoCrd[2]
					aSaldoAnt[2] := aSldAntDeb[2] - aSldAntCrd[2]	                    	
                	AADD(aSaldos,{{aSaldoAtu[2],aSaldoDeb[2],aSaldoCrd[2],aSldAtuDeb[2],aSldAtuCrd[2],aSaldoAnt[2],aSldAntDeb[2],aSldAntCrd[2]},;
                   		           cCodConta,cCodCusto,"","","","2","LP"})
                EndIf   		           
 			End	
 			
			//Compor o Saldo do Nivel 01 -> Conta Contábil
			aSaldoDeb[1] += nSaldoDeb
			aSaldoCrd[1] += nSaldoCrd    
			aSldAntDeb[1] += nSldAntDeb        
			aSldAntCrd[1] += nSldAntCrd         		
			aSldAtuDeb[1] += nSldAtuDeb          
			aSldAtuCrd[1] += nSldAtuCrd          
					 
	        aSaldoAtu[1] := aSaldoDeb[1] - aSaldoCrd[1]
			aSaldoAnt[1] := aSldAntDeb[1] - aSldAntCrd[1]	                   	
            AADD(aSaldos,{{aSaldoAtu[1],aSaldoDeb[1],aSaldoCrd[1],aSldAtuDeb[1],aSldAtuCrd[1],aSaldoAnt[1],aSldAntDeb[1],aSldAntCrd[1]},;
               	           cCodConta,"","","","","1","LP"})
		End
		SLDCVX->(dbCloseArea())                          
        	
Else
#ENDIF
	DbSetOrder(1)	
	If ! Eval(bCondicao)
		dbSkip(-1)
		lNaoAchei := .T.
	Else	//Verificar se existe algum registro de zeramento na mesma data 
		dbSkip()
		If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
			dbSkip(-1)
		EndIf
	EndIf
	
	If Eval(bCondicao)
		// Movimentacoes na data
		If CVX->CVX_DATA < dData
			nSldAntDeb += CVX->CVX_SLDDEB
			nSldAntCrd += CVX->CVX_SLLPRD			
		Else
			nSaldoDeb += CVX->CVX_SLDDEB
			nSaldoCrd += CVX->CVX_SLLPRD 
			nSldAtuDeb += CVX->CVX_SLDDEB
			nSldAtuCrd += CVX->CVX_SLLPRD
		EndIf
	EndIf
	nSaldoAtu := nSaldoDeb - nSaldoCrd
	nSaldoAnt := nSldAntDeb - nSldAntCrd
    AADD(aSaldos,{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cContaLP,"","","","","1","LP"})
#IFDEF TOP
EndIf
#ENDIF                                                              

If Select( "SLDCVX" ) > 0
	DbSelectArea( "SLDCVX" )
	SLDCVX->( dbCloseArea() )
Endif

CVX->(RestArea(aSaveArea))

RestArea(aSaveAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]      [3]       [4]         [5]       [6]       [7]         [8]                    
//{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cContaLP,cCusto,cItem,cCLVL,c5Ent}
Return aSaldos

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CtCVYSldLP ³ Autor ³ José Lucas		              ³ Data ³ 05.03.10	³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Saldos Mensais para Lucros e Perdas - CVY	               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtCVYSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont³±±
±±³			 ³,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,       ³±±
±±³			 ³ nSldAntDeb,nSldAntCrd,cTipoEnt,cLctoDCLP}                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial	                                    		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpC1 = Moeda                                             		    ³±±
±±³          ³ ExpC2 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpL1 = lImpAntLP	                                     		    ³±±
±±³          ³ ExpD3 = dDataLP		                                     		    ³±±  
±±³          ³ ExpC3 = cEntCont		                                     		    ³±±  
±±³          ³ ExpC4 = cConta Contabil para LP.                            		    ³±±  
±±³          ³ ExpC5 = cCusto		                                     		    ³±±  
±±³          ³ ExpC6 = cItem		                                     		    ³±±  
±±³          ³ ExpC7 = cCLVL		                                     		    ³±±  
±±³          ³ ExpC8 = c5Ent		                                     		    ³±±  
±±³          ³ ExpA9 = aSaldos		                                     		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtCVYSldLP(dDataIni,dDataFin,cMoeda,cTpSaldo,lImpAntLP,dDataLP,cEntCont,cContaLP,cCusto,cItem,cCLVL,c5Ent,aSaldos)

Local aSaveArea	 := CVY->(GetArea())
Local aSaveAnt	 := GetArea()
Local lNaoAchei	 := .F.         
Local nSaldoAtu	 := 0.00		
Local nSaldoAnt  := 0.00		
Local nSaldoDeb	 := 0.00	
Local nSaldoCrd	 := 0.00	
Local nSldAntDeb := 0.00
Local nSldAntCrd := 0.00		
Local nSldAtuDeb := 0.00
Local nSldAtuCrd := 0.00 
Local aSaldoAtu	 := {0,0,0,0,0}		
Local aSaldoAnt  := {0,0,0,0,0}		
Local aSaldoDeb	 := {0,0,0,0,0}	
Local aSaldoCrd	 := {0,0,0,0,0}	
Local aSldAntDeb := {0,0,0,0,0}
Local aSldAntCrd := {0,0,0,0,0}		
Local aSldAtuDeb := {0,0,0,0,0}
Local aSldAtuCrd := {0,0,0,0,0}
Local bCondicao	 := {||.F.}
Local bCondLP	 := {||.F.}
Local cChaveLP	 := ""
Local aSldLP	 := {0,0}
Local lSeek		 :=	.T.
Local cQrySaldo	 := ""
Local cQryPerAnt := ""                          
Local aTamSaldo  := TamSX3("CVY_SLDDEB")
Local cFilEsp    := xFilial("CVY")      
Local cContaLPLP   := ""
Local cChave     := ""  
Local cCodConta  := ""
Local cCodCusto  := ""
Local cCodItem   := ""
Local cCodCLVL   := ""
Local cCod5Ent   := ""

                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratativa para o filtro de filiais           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Não pode haver filial nula ou diferente de caracter
If cFilEsp == nil .Or. Empty( cFilEsp ) .Or. ValType(cFilEsp) <> "C"
	cFilEsp	:= xFilial( "CVY" )
Else
	cFilEsp := Alltrim( cFilEsp )
Endif

cQryFil := " CVY_FILIAL = '" + cFilEsp + "' "

#IFDEF TOP
	lSeek	:= ( TcSrvType() == "AS/400" )
#ENDIF 

cTpSaldo	:= Iif( Empty( cTpSaldo),"1",cTpSaldo)                   
dDataLp		:= Iif( dDataLP ==Nil,CTOD("  /  /  "),dDataLP)              
//cRotina		:= Iif( cRotina ==Nil,"",cRotina)
lImpAntLP	:= Iif( lImpAntLP == Nil,.F.,lImpAntLP)
cChave		:= Left(AllTrim(cChave) + Space(Len(CVY->CVY_CHAVE)), Len(CVY->CVY_CHAVE))

DbSelectArea("CVY")
Dbsetorder(2)

If lSeek
	MsSeek( cFilEsp + cChave + cMoeda + cTpSald + Dtos(dData) ,.T.)
Endif

bCondicao	:= { || (CVY->CVY_FILIAL == cFilEsp .And. CVY->CVY_CHAVE == cChave .And. CVY->CVY_MOEDA == cMoeda .And. CVY->CVY_TPSALD == cTpSaldo .And. CVY->CVY_DATA  <= dData) }
cChaveLP	:= ( cFilEsp + "Z" + cContaLP + cMoeda + cTpSaldo )
bCondLP  	:= { || (CVY->CVY_FILIAL == cFilEsp .And. CVY->CVY_CHAVE == cChave .And. CVY->CVY_MOEDA == cMoeda .And. CVY->CVY_TPSALD == cTpSaldo .And.  CVY->CVY_LP == "Z" .And.	dDataLP <= dData) }	

#IFDEF TOP
If TcSrvType() <> "AS/400"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter a data anterior, qdo não houver saldo no intervalo.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If Select("SLDANT") > 0
			SLDANT->(dbCloseArea())
		Endif

		cQryPerAnt := "SELECT MAX(CVY_DATA) CVY_DATA "
		cQryPerAnt += "FROM "
		cQryPerAnt += RetSqlName("CVY") + " CVY "
		cQryPerAnt += " WHERE "
		cQryPerAnt += "	CVY_FILIAL = '"+xFilial("CVY")+"' "
		cQryPerAnt += "  AND CVY_DATA < '"+DTOS(dDataIni)+"' "
		cQryPerAnt += " AND CVY_NIV01 = '" + cContaLP + "' "
		If "2" $ cEntCont .and. !Empty(cCusto)
			cQryPerAnt += " AND CVY_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If "3" $ cEntCont .and. !Empty(cItem)
			cQryPerAnt += " AND CVY_NIV03 = '" + cItem + "' "
		EndIf	
		If "4" $ cEntCont .and. !Empty(cCLVL)
			cQryPerAnt += " AND CVY_NIV04 = '" + cCLVL + "' "
		EndIf	
		If "5" $ cEntCont .and. !Empty(c5Ent)
			cQryPerAnt += " AND CVY_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQryPerAnt += " AND CVY_MOEDA = '" + cMoeda + "' "
		cQryPerAnt += " AND CVY_TPSALD = '" + cTpSaldo + "' "
		cQryPerAnt += " AND D_E_L_E_T_ = ' ' "

		cQryPerAnt := ChangeQuery(cQryPerAnt)
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPerAnt),"SLDANT",.T.,.F.)

		TcSetField("SLDANT","CVY_DATA" 	  ,"D",08,0)	
			
		DbSelectArea("SLDANT")
        SLDANT->(DbGoTop())
		dDatIniAnt := SLDANT->CVY_DATA
        SLDANT->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processar Query para obter os Saldos da tabela CVY.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		If Select("SLDCVY") > 0
			SLDCVY->(dbCloseArea())
		Endif
		                      
		cQrySaldo := "SELECT "
		cQrySaldo += "CVY_DATA, "
		cQrySaldo += "CVY_NIV01, "
		cQrySaldo += "CVY_NIV02, "
		cQrySaldo += "CVY_NIV03, "
		cQrySaldo += "CVY_NIV04, "
		cQrySaldo += "CVY_NIV05, "
		cQrySaldo += "CVY_SLDDEB, "
		cQrySaldo += "CVY_SLDCRD  "
		cQrySaldo += "FROM "
		cQrySaldo += RetSqlName("CVY") + " CVY "
		cQrySaldo += "	WHERE "
		cQrySaldo += "	CVY_FILIAL = '"+xFilial("CVY")+"' "
		If Empty(dDatIniAnt)
			cQrySaldo += " AND CVY_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "	
		Else
			cQrySaldo += " AND CVY_DATA BETWEEN '"+DTOS(dDatIniAnt)+"' AND '"+DTOS(dDataFin)+"' "	
		EndIf		        
		cQrySaldo += " AND CVY_NIV01 = '" + cContaLP + "' "
		If !Empty(cCusto)
			cQrySaldo += " AND CVY_NIV02 = '" + cCusto + "' "
		EndIf	                     
		If !Empty(cItem)
			cQrySaldo += " AND CVY_NIV03 = '" + cItem + "' "
		EndIf	
		If !Empty(cCLVL)
			cQrySaldo += " AND CVY_NIV04 = '" + cCLVL + "' "
		EndIf	
		If !Empty(c5Ent)
			cQrySaldo += " AND CVY_NIV05 = '" + c5Ent + "' "
		EndIf	
		cQrySaldo += " AND CVY_MOEDA = '" + cMoeda + "' "
		cQrySaldo += " AND CVY_TPSALD = '" + cTpSaldo + "' "
		cQrySaldo += " AND D_E_L_E_T_ = ' ' "                        
		cQrySaldo += " ORDER BY CVY_NIV01,CVY_NIV02,CVY_NIV03,CVY_NIV04,CVY_NIV05 "
		
		cQrySaldo := ChangeQuery(cQrySaldo)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySaldo),"SLDCVY",.T.,.F.)

		TcSetField("SLDCVY","CVY_DATA" 	  ,"D",08,0)	
		TcSetField("SLDCVY","CVY_SLDDEB"  ,"N",aTamSaldo[1],aTamSaldo[2])	
		TcSetField("SLDCVY","CVY_SLDCRD"  ,"N",aTamSaldo[1],aTamSaldo[2])			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorrer arquivo resultado da Query e totalizar valores em aSaldo.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
		DbSelectArea("SLDCVY")                                                                         
		SLDCVY->(dbGoTop())

		While SLDCVY->(!Eof())                

            aSaldoAtu[1] := 0.00
            aSaldoDeb[1] := 0.00
		    aSldAtuDeb[1] := 0.00
			aSldAtuCrd[1] := 0.00
			aSldAntDeb[1] := 0.00
			aSldAntCrd[1] := 0.00	
		
			cCodConta := SLDCVY->CVY_NIV01

       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processar registros e inicializar os saldos para a 1a. Entidade, Conta Contábil.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
			While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta

                aSaldoAtu[2] := 0.00
                aSaldoDeb[2] := 0.00
				aSldAtuDeb[2] := 0.00
				aSldAtuCrd[2] := 0.00
				aSldAntDeb[2] := 0.00
				aSldAntCrd[2] := 0.00	

				cCodCusto := SLDCVY->CVY_NIV02

           		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Processar registros e inicializar os saldos para a 2a. Entidade, Centro de Custo. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
				While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto
					
                    aSaldoAtu[3] := 0.00
                    aSaldoDeb[3] := 0.00
					aSldAtuDeb[3] := 0.00
					aSldAtuCrd[3] := 0.00
					aSldAntDeb[3] := 0.00
					aSldAntCrd[3] := 0.00	
					
					cCodItem := SLDCVY->CVY_NIV03

               		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Processar registros e inicializar os saldos para a 3a. Entidade, Item Contabil.   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     				
					While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND. SLDCVY->CVY_NIV03 == cCodItem
						
                        aSaldoAtu[4]  := 0.00
                        aSaldoDeb[4]  := 0.00
						aSldAtuDeb[4] := 0.00
						aSldAtuCrd[4] := 0.00
						aSldAntDeb[4] := 0.00
						aSldAntCrd[4] := 0.00	
						
						cCodCLVL := SLDCVY->CVY_NIV04

                      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Processar registros e inicializar os saldos para a 4a. Entidade, Classe de Valor. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
						While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND.;
						      SLDCVY->CVY_NIV03 == cCodItem .AND. SLDCVY->CVY_NIV04 == cCodCLVL
	 
                            aSaldoAtu[5]  := 0.00
                            aSaldoDeb[5]  := 0.00
							aSldAtuDeb[5] := 0.00
							aSldAtuCrd[5] := 0.00
							aSldAntDeb[5] := 0.00
							aSldAntCrd[5] := 0.00	
									
                            cCod5Ent := SLDCVY->CVY_NIV05
                                 
                       		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Processar registros e inicializar os saldos para a 5 Entidade Contabil(N.I.T.).   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
							While SLDCVY->(!Eof()) .AND. SLDCVY->CVY_NIV01 == cCodConta .AND. SLDCVY->CVY_NIV02 == cCodCusto .AND.;
							      SLDCVY->CVY_NIV03 == cCodItem .AND. SLDCVY->CVY_NIV04 == cCodCLVL .AND. SLDCVY->CVY_NIV05 == cCod5Ent
								//Compor o Saldo Nivel 05 -> 5a. Entidade Contabil
								If SLDCVY->CVY_DATA < dDataIni
									
									aSldAntDeb[5] += SLDCVY->CVY_SLDDEB
									aSldAntCrd[5] += SLDCVY->CVY_SLDCRD
									
									nSldAntDeb += SLDCVY->CVY_SLDDEB
									nSldAntCrd += SLDCVY->CVY_SLDCRD

								Else
									aSaldoDeb[5] += SLDCVY->CVY_SLDDEB		
									aSaldoCrd[5] += SLDCVY->CVY_SLDCRD 		    
									aSldAtuDeb[5] += SLDCVY->CVY_SLDDEB
									aSldAtuCrd[5] += SLDCVY->CVY_SLDCRD

									nSaldoDeb += SLDCVY->CVY_SLDDEB			
									nSaldoCrd += SLDCVY->CVY_SLDCRD 		    
									nSldAtuDeb += SLDCVY->CVY_SLDDEB
									nSldAtuCrd += SLDCVY->CVY_SLDCRD
									
								EndIf         					
                            	SLDCVY->(dbSkip())
                            End
                            If "5" $ cEntCont
						        aSaldoAtu[5] := aSaldoDeb[5] - aSaldoCrd[5]
    	    					aSaldoAnt[5] := aSldAntDeb[5] - aSldAntCrd[5]	
											
										   //{{nSaldoAtu   ,nSaldoDeb   ,nSaldoCrd   ,nSldAtuDeb   ,nSldAtuCrd   ,nSaldoAnt   ,nSldAntDeb   ,nSldAntCrd},cContaLP,cCusto,cItem,cCLVL,c5Ent}
        	                    AADD(aSaldos,{{aSaldoAtu[5],aSaldoDeb[5],aSaldoCrd[5],aSldAtuDeb[5],aSldAtuCrd[5],aSaldoAnt[5],aSldAntDeb[5],aSldAntCrd[5]},;
            	                               cCodConta,cCodCusto,cCodItem,cCodCLVL,cCod5Ent,"5","LP"})
            	            EndIf                   
                        End 
                        
 						//Compor o Saldo do Nivel 04 -> Classe de Valor
						aSaldoDeb[4] += nSaldoDeb 
						aSaldoCrd[4] += nSaldoCrd     
						aSldAntDeb[4] += nSldAntDeb        
						aSldAntCrd[4] += nSldAntCrd         		
						aSldAtuDeb[4] += nSldAtuDeb          
						aSldAtuCrd[4] += nSldAtuCrd          
						
						If "4" $ cEntCont 
			        		aSaldoAtu[4] := aSaldoDeb[4] - aSaldoCrd[4]
   					 		aSaldoAnt[4] := aSldAntDeb[4] - aSldAntCrd[4]                     	
                     		AADD(aSaldos,{{aSaldoAtu[4],aSaldoDeb[4],aSaldoCrd[4],aSldAtuDeb[4],aSldAtuCrd[4],aSaldoAnt[4],aSldAntDeb[4],aSldAntCrd[4]},;
			                           	   cCodConta,cCodCusto,cCodItem,cCodCLVL,"","4","LP"})
      					EndIf
                    End                   

 					//Compor o Saldo do Nivel 03 -> Item Contabil
					aSaldoDeb[3] += nSaldoDeb
					aSaldoCrd[3] += nSaldoCrd    
					aSldAntDeb[3] += nSldAntDeb        
					aSldAntCrd[3] += nSldAntCrd         		
					aSldAtuDeb[3] += nSldAtuDeb          
					aSldAtuCrd[3] += nSldAtuCrd          
						 
					If "3" $ cEntCont 
				        aSaldoAtu[3] := aSaldoDeb[3] - aSaldoCrd[3]
   						aSaldoAnt[3] := aSldAntDeb[3] - aSldAntCrd[3]	                    	
        	            AADD(aSaldos,{{aSaldoAtu[3],aSaldoDeb[3],aSaldoCrd[3],aSldAtuDeb[3],aSldAtuCrd[3],aSaldoAnt[3],aSldAntDeb[3],aSldAntCrd[3]},;
                    	   	           cCodConta,cCodCusto,cCodItem,"","","3","LP"})
                    EndIf
                End
                                                                               
				//Compor o Saldo do Nivel 02 -> Centro de Custos
				aSaldoDeb[2] += nSaldoDeb
				aSaldoCrd[2] += nSaldoCrd    
				aSldAntDeb[2] += nSldAntDeb        
				aSldAntCrd[2] += nSldAntCrd         		
				aSldAtuDeb[2] += nSldAtuDeb          
				aSldAtuCrd[2] += nSldAtuCrd          

				If "2" $ cEntCont 
		        	aSaldoAtu[2] := aSaldoDeb[2] - aSaldoCrd[2]
					aSaldoAnt[2] := aSldAntDeb[2] - aSldAntCrd[2]	                    	
                	AADD(aSaldos,{{aSaldoAtu[2],aSaldoDeb[2],aSaldoCrd[2],aSldAtuDeb[2],aSldAtuCrd[2],aSaldoAnt[2],aSldAntDeb[2],aSldAntCrd[2]},;
                   		           cCodConta,cCodCusto,"","","","2","LP"})
                EndIf   		           
 			End	
 			
			//Compor o Saldo do Nivel 01 -> Conta Contábil
			aSaldoDeb[1] += nSaldoDeb
			aSaldoCrd[1] += nSaldoCrd    
			aSldAntDeb[1] += nSldAntDeb        
			aSldAntCrd[1] += nSldAntCrd         		
			aSldAtuDeb[1] += nSldAtuDeb          
			aSldAtuCrd[1] += nSldAtuCrd          
					 
	        aSaldoAtu[1] := aSaldoDeb[1] - aSaldoCrd[1]
			aSaldoAnt[1] := aSldAntDeb[1] - aSldAntCrd[1]	                   	
            AADD(aSaldos,{{aSaldoAtu[1],aSaldoDeb[1],aSaldoCrd[1],aSldAtuDeb[1],aSldAtuCrd[1],aSaldoAnt[1],aSldAntDeb[1],aSldAntCrd[1]},;
               	           cCodConta,"","","","","1","LP"})
		End
		SLDCVY->(dbCloseArea())                          
        	
Else
#ENDIF
	DbSetOrder(1)	
	If ! Eval(bCondicao)
		dbSkip(-1)
		lNaoAchei := .T.
	Else	//Verificar se existe algum registro de zeramento na mesma data 
		dbSkip()
		If !Eval(bCondicao) //Se nao existir registro na mesma data, volto para o registro anterior. 
			dbSkip(-1)
		EndIf
	EndIf
	
	If Eval(bCondicao)
		// Movimentacoes na data
		If CVY->CVY_DATA < dData
			nSldAntDeb += CVY->CVY_SLDDEB
			nSldAntCrd += CVY->CVY_SLLPRD			
		Else
			nSaldoDeb += CVY->CVY_SLDDEB
			nSaldoCrd += CVY->CVY_SLLPRD 
			nSldAtuDeb += CVY->CVY_SLDDEB
			nSldAtuCrd += CVY->CVY_SLLPRD
		EndIf
	EndIf
	nSaldoAtu := nSaldoDeb - nSaldoCrd
	nSaldoAnt := nSldAntDeb - nSldAntCrd
    AADD(aSaldos,{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cContaLP,"","","","","1","LP"})
#IFDEF TOP
EndIf
#ENDIF                                                              

If Select( "SLDCVY" ) > 0
	DbSelectArea( "SLDCVY" )
	SLDCVY->( dbCloseArea() )
Endif

CVY->(RestArea(aSaveArea))

RestArea(aSaveAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]      [3]       [4]         [5]       [6]       [7]         [8]                    
//{{nSaldoAtu,nSaldoDeb,nSaldoCrd,nSldAtuDeb,nSldAtuCrd,nSaldoAnt,nSldAntDeb,nSldAntCrd},cContaLP,cCusto,cItem,cCLVL,c5Ent}
Return aSaldos


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerInfoA2()  ³ Autor ³ José Lucas			      ³ Data ³ 16.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivo de trabalho para geração e preparação dos dados para os ³±±
±±³          ³ Relatórios Distritales Artigo 02, Artigo 04 e Artigo 06.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GerInfoA2(dDataIni,dDataFin,nLimite)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Lógico .T. = Se gerado com Sucesso ou .F. Se houve falha no processo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial                                        		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpN3 = Valor Limite Inferior.                              		    ³±±           
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GerInfoA2(dDataIni,dDataFin,nLimite)

Local aSaveArea   := GetArea()
Local aTamFornece := TamSX3("A2_COD")	 
Local aTamLoja	  := TamSX3("A2_LOJA")		
Local aTamTipoDoc := TamSX3("A2_TIPDOC")				 
Local aTamNrDoc   := TamSX3("A2_CGC")	
Local aTamNome	  := TamSX3("A2_NOME")		
Local aTamEnde    := TamSX3("A2_END")	
Local aTamTel	  := TamSX3("A2_TEL")		
Local aTamCodMun  := TamSX3("A2_COD_MUN")			 
Local aTamCid	  := TamSX3("A2_MUN")	
Local aTamEstado  := TamSX3("A2_ESTADO")
Local aTamTTlCom  := TamSX3("F3_VALCONT")
Local aTamCtaPag  := TamSX3("E2_VALOR")	
Local cCpoImp		:= ""
Local cFornece    := ""
Local cLoja       := ""                  
/*-*/
Local cAuxFORNECE	:= ""
Local cAuxLOJA		:= ""
Local cAuxTIPODOC	:= ""
Local cAuxNRDOC		:= ""
Local cAuxDV		:= ""
Local cAuxNOME		:= ""
Local cAuxENDER		:= ""
Local cAuxFONE		:= ""
Local cAuxMUN		:= ""
Local cAuxESTADO	:= ""
Local dAuxDTMOVTO	:= Ctod("//")
Local dAuxDTBAIXA	:= Ctod("//")
Local nTotalPago  := 0.00
Local nTotalAber  := 0.00
Local nTotalComp	:= 0
Local aTipoDoc    := {{"13","CC"},{"23","CE"},{"12","TI"},{"31","NIT"},{"11","RC"},{"41","PA"}}
Local nPosTipo    := 0
Local cArqAux     := "ARTIGO2"
Local aCampos     := {}
Local cMunicipio  := ""
     	   
DEFAULT dDataIni  := CTOD("  /  /  ")
DEFAULT dDataFim  := CTOD("31/12/10")
DEFAULT nLimite   := If(Empty(nLimite),500000,Val(nLimite))
                
If ExistBlock("ESPINFOA02")
	ExecBlock("ESPINFOA02",.F.,.F.,{dDataIni,dDataFin,nLimite})
	Return(cArqAux)
EndIf
                               
cCpoImp := "1"
SFB->(dbSetOrder(1))
If SFB->(dbSeek(xFilial("SFB")+"IVA"))
    cCpoImp := AllTrim(SFB->FB_CPOLVRO)
EndIf

If Select(cArqAux) > 0 
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf	                                                                  

AADD(aCampos,{ "FORNECE"	, "C", aTamFornece[1], 0 })  				// Codigo do Fornecedor
AADD(aCampos,{ "LOJA"		, "C", aTamLoja[1]	 , 0 })  				// Loja 
AADD(aCampos,{ "TIPODOC" 	, "C", aTamTipoDoc[1], 0 })					// Tipo do Documneto				 
AADD(aCampos,{ "NRDOC"		, "C", aTamNrDoc[1]	 , 0 })					// Numero do Documento
AADD(aCampos,{ "DV"         , "C", 01            , 0 })                 // Digito Verificador do Documento
AADD(aCampos,{ "NOME"		, "C", aTamNome[1]	 , 0 }) 	 			// Nome
AADD(aCampos,{ "ENDERECO"	, "C", aTamEnde[1]	 , 0 })  				// Endereco
AADD(aCampos,{ "TELEFONE"	, "C", aTamTel[1]	 , 0 })  				// Telefone
AADD(aCampos,{ "COD_MUN"	, "C", aTamCodMun[1] , 0 })					// Codigo Oficial do Municipio			 
AADD(aCampos,{ "MUNICIPIO"	, "C", aTamCid[1]    , 0 })	 				// Nome do Municipio
AADD(aCampos,{ "ESTADO"		, "C", aTamEstado[1] , 0 })					// Estado
AADD(aCampos,{ "TTLCOMPRAS"	, "N", aTamTTlCom[1] , aTamTTlCom[2] })		// Valor Fiscal
AADD(aCampos,{ "CTAPAGAR"	, "N", aTamCtaPag[1] , aTamCtaPag[2] })		// Valor Pago
AADD(aCampos,{ "DTMOVTO"	, "D", 08,0 })		// Valor Fiscal
AADD(aCampos,{ "DTBAIXA"	, "D", 08,0 })		// Valor Pago
                                                
cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cChave  := "FORNECE+LOJA+TIPODOC+NRDOC"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."
EndIf

If Select("QRYA02") > 0 
	dbSelectArea("QRYA02")
	dbCloseArea()
EndIf	                                                                  
                          
cQryArt02 := ""
cQryArt02 += "SELECT "
cQryArt02 += "F3_ENTRADA DTMOVTO, "
cQryArt02 += "F3_CLIEFOR FORNECE, "
cQryArt02 += "F3_LOJA LOJA, "
cQryArt02 += "F3_ESPECIE NFESPEC, "
cQryArt02 += "A2_TIPDOC TIPODOC, " 
cQryArt02 += "A2_PFISICA NRDOC2, " 
cQryArt02 += "A2_CGC NRDOC, "
cQryArt02 += "A2_NOME NOME, "        
cQryArt02 += "A2_END ENDERECO, "  
cQryArt02 += "A2_TEL TELEFONE, "
cQryArt02 += "A2_COD_MUN COD_MUN, "
cQryArt02 += "A2_MUN MUNICIPIO, "
cQryArt02 += "A2_EST ESTADO, "
cQryArt02 += "F3_BASIMP" + cCpoImp + "  TTLCOMPRAS, "
cQryArt02 += "0.00 CTAPAGAR, "   
cQryArt02 += "0.00 SLDPAGAR, "   
cQryArt02 += "' ' DTBAIXA " 
cQryArt02 += " FROM "
cQryArt02 += RetSqlName("SF3") + " SF3, "
cQryArt02 += RetSqlName("SA2") + " SA2 "
cQryArt02 += " WHERE "
cQryArt02 += "  SF3.F3_FILIAL = '"+xFilial("SF3")+"' "
cQryArt02 += "  AND F3_TIPOMOV = 'C' "
cQryArt02 += "  AND SF3.F3_ENTRADA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "
cQryArt02 += "  AND SF3.D_E_L_E_T_ = ' ' "                        
cQryArt02 += "  AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
cQryArt02 += "  AND SA2.A2_COD = SF3.F3_CLIEFOR "
cQryArt02 += "  AND SA2.A2_LOJA = SF3.F3_LOJA "
cQryArt02 += "  AND SA2.D_E_L_E_T_ = ' ' "

cQryArt02 += " UNION "

cQryArt02 += "SELECT "
cQryArt02 += "E2_VENCTO DTMOVTO, "
cQryArt02 += "E2_FORNECE FORNECE, "
cQryArt02 += "E2_LOJA LOJA, "
cQryArt02 += "E2_TIPO NFESPEC, "
cQryArt02 += "A2_TIPDOC TIPODOC, " 
cQryArt02 += "A2_PFISICA NRDOC2, " 
cQryArt02 += "A2_CGC NRDOC, "
cQryArt02 += "A2_NOME NOME, "
cQryArt02 += "A2_END ENDERECO, "  
cQryArt02 += "A2_TEL TELEFONE, "
cQryArt02 += "A2_COD_MUN COD_MUN, "
cQryArt02 += "A2_MUN MUNICIPIO, "
cQryArt02 += "A2_EST ESTADO, "
cQryArt02 += "0.00 TTLCOMPRAS, "
cQryArt02 += "E2_VALOR CTAPAGAR, " 
cQryArt02 += "E2_SALDO SLDPAGAR, " 
cQryArt02 += "E2_BAIXA DTBAIXA " 
cQryArt02 += " FROM "
cQryArt02 += RetSqlName("SE2") + " SE2, "
cQryArt02 += RetSqlName("SA2") + " SA2 "
cQryArt02 += " WHERE "
cQryArt02 += "  SE2.E2_FILIAL = '"+xFilial("SE2")+"' "
cQryArt02 += "  AND SE2.E2_VENCTO BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "
cQryArt02 += "  AND SE2.D_E_L_E_T_ = ' ' "                        
cQryArt02 += "  AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
cQryArt02 += "  AND SA2.A2_COD = SE2.E2_FORNECE "
cQryArt02 += "  AND SA2.A2_LOJA = SE2.E2_LOJA "
cQryArt02 += "  AND SA2.D_E_L_E_T_ = ' ' "
cQryArt02 += " ORDER BY FORNECE,LOJA " 

cQryArt02 := ChangeQuery(cQryArt02)
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryArt02),"QRYA02",.T.,.F.)

TcSetField("QRYA02","DTMOVTO" 	  ,"D",08,0)	
TcSetField("QRYA02","DTBAIXA" 	  ,"D",08,0)	
TcSetField("QRYA02","TTLCOMPRAS"  ,"N",aTamTTlCom[1],aTamTTlCom[2])	
TcSetField("QRYA02","CTAPAGAR"    ,"N",aTamCtaPag[1],aTamCtaPag[2])			
                                  
SA2->(dbSetOrder(1))    //Fornecedores
SF3->(dbSetOrder(1))    //Livros Fiscais

//dbSelectArea(cArqPlan)
QRYA02->(dbGoTop())

While QRYA02->(!Eof())
    
    cFornece := QRYA02->FORNECE
    cLoja    := QRYA02->LOJA
                   
    nTotalPago := 0.00
    nTotalAber := 0.00
    nTotalComp := 0.00
    /*
    dados do fornecedor */
	cAuxFORNECE	:= QRYA02->FORNECE
	cAuxLOJA	:= QRYA02->LOJA
	nPosTipo := Ascan(aTipoDoc,{|tipo| tipo[1] == AllTrim(QRYA02->TIPODOC)})
	cAuxTIPODOC	:= If(nPosTipo>0,aTipoDoc[nPosTipo][2],"NA")
	If QRYA02->TIPODOC == "31"		//NIT
		cAuxNRDOC	:= QRYA02->NRDOC
		cAuxDV		:= Subs(QRYA02->NRDOC,10,1)			
	Else
		cAuxNRDOC	:= QRYA02->NRDOC2
		cAuxDV		:= " "
	Endif
	cAuxNOME	:= QRYA02->NOME         
	cAuxENDER	:= QRYA02->ENDERECO         			
	cAuxFONE	:= QRYA02->TELEFONE
	cAuxMUN		:= QRYA02->COD_MUN
	SX5->(DbSetOrder(1))
	If 	SX5->(DbSeek(xFilial("SX5")+"12"+QRYA02->ESTADO))
		cAuxESTADO:=Alltrim(X5Descri())
	EndIf 
	dAuxDTMOVTO	:= QRYA02->DTMOVTO
	dAuxDTBAIXA	:= QRYA02->DTBAIXA
    
	While QRYA02->(!Eof()) .AND. QRYA02->FORNECE == cFornece .AND. QRYA02->LOJA == cLoja
	    If Empty(QRYA02->DTBAIXA)
			nTotalPago += QRYA02->CTAPAGAR
		Endif
		If AllTrim(QRYA02->NFESPEC) $ "NCP|NDI"
			nTotalComp -= QRYA02->TTLCOMPRAS
			nTotalAber -= QRYA02->SLDPAGAR
		Else
			nTotalComp += QRYA02->TTLCOMPRAS
			nTotalAber += QRYA02->SLDPAGAR
		Endif
		QRYA02->(dbSkip())
	Enddo
	
	If nTotalComp >= nLimite 
		cMunicipio := ""
		CC2->(dbSetOrder(3))
		If CC2->(dbSeek(xFilial("CC2")+cAuxMUN)) 
			cMunicipio := CC2->CC2_MUN
		EndIf
 		RecLock(cArqAux,.T.)
		(cArqAux)->FORNECE    := cAuxFORNECE
		(cArqAux)->LOJA	      := cAuxLOJA
		(cArqAux)->TIPODOC    := cAuxTIPODOC
		(cArqAux)->NRDOC	  := cAuxNRDOC
		(cArqAux)->DV		  := Subs(cAuxNRDOC,10,1)			
		(cArqAux)->NOME		  := cAuxNOME         
		(cArqAux)->ENDERECO	  := cAuxENDER
		(cArqAux)->TELEFONE   := cAuxFONE
		(cArqAux)->COD_MUN    := Subs(cAuxMUN,3,3)
		(cArqAux)->MUNICIPIO  := cMunicipio
		(cArqAux)->ESTADO     := cAuxESTADO
		(cArqAux)->DTMOVTO    := dAuxDTMOVTO
		(cArqAux)->DTBAIXA    := dAuxDTBAIXA
		(cArqAux)->TTLCOMPRAS := nTotalComp
		(cArqAux)->CTAPAGAR   := nTotalAber
		(cArqAux)->(MsUnLock())
	End
End	           
//COPY TO "BOGOTA.DBF"
RestArea(aSaveArea)
Return(cArqAux)	
		
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerInfoA4() ³ Autor ³ José Lucas			       ³ Data ³ 16.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivo de trabalho para geração e preparação dos dados para os ³±±
±±³          ³ Relatórios Distritales Artigo 04.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GerInfoA4(dDataIni,dDataFin,nLimite)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Lógico .T. = Se gerado com Sucesso ou .F. Se houve falha no processo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial                                        		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpN3 = Valor Limite Inferior.                              		    ³±±           
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GerInfoA4(dDataIni,dDataFin) 
 
Local aSaveArea   := GetArea()
Local aTamFornece := TamSX3("A2_COD")	 
Local aTamLoja	  := TamSX3("A2_LOJA")		
Local aTamTipoDoc := TamSX3("A2_TIPDOC")				 
Local aTamNrDoc   := TamSX3("A2_CGC")	
Local aTamNome	  := TamSX3("A2_NOME")		
Local aTamEnde    := TamSX3("A2_END")	
Local aTamTel	  := TamSX3("A2_TEL")		
Local aTamCodMun  := TamSX3("A2_COD_MUN")			 
Local aTamCid	  := TamSX3("A2_MUN")	
Local aTamEstado  := TamSX3("A2_ESTADO")
Local aTamVConta  := TamSX3("F3_VALCONT")
Local aTamBasImp  := TamSX3("F3_BASIMP1")
Local aTamAlqImp  := TamSX3("F3_ALQIMP1")
Local aTamVALIMP  := TamSX3("F3_VALIMP1")	
Local cFornece    := ""
Local cLoja       := ""                  
Local cAliq       := ""  
Local nTotalPago  := 0.00
Local nTotalAber  := 0.00
Local aTipoDoc    := {{"13","CC"},{"23","CE"},{"12","TI"},{"31","NIT"},{"11","RC"},{"41","PA"}}
Local nPosTipo    := 0
Local cCpoBase    := "F3_BASIMP"
Local cCpoAlq     := "F3_ALQIMP"
Local cCpoRet     := "F3_VALIMP"
Local cArqAux     := "ARTIGO4"
Local aCampos     := {}
Local cMunicipio  := ""
         	   
DEFAULT dDataIni  := CTOD("01/01/01")
DEFAULT dDataFim  := CTOD("31/12/49")
                
If ExistBlock("ESPINFOA04")
	ExecBlock("ESPINFOA04",.F.,.F.,{dDataIni,dDataFin,nLimite})
	Return(cArqAux)
EndIf
                               
SFB->(dbSetOrder(1))
If SFB->(dbSeek(xFilial("SFB")+"RC0"))
    cColImp := SFB->FB_CPOLVRO       
    
    cCpoBase += SFB->FB_CPOLVRO
	cCpoAlq += SFB->FB_CPOLVRO
	cCpoRet += SFB->FB_CPOLVRO
	aTamBasImp := TamSX3(cCpoBase)
	aTamAlqImp := TamSX3(cCpoAlq)
	aTamVALIMP := TamSX3(cCpoRet)	                            
	If Len(aTamBasImp) == 0 .or. Len(aTamAlqImp) == 0 .or. Len(aTamVALImp) == 0
		aTamBasImp := TamSX3("F3_BASIMP1")
		aTamAlqImp := TamSX3("F3_ALQIMP1")
		aTamVALIMP := TamSX3("F3_VALIMP1")	                            
	EndIf			
Else
	Help(" ",1,"F3ICA",,STR0006,1,0)//"Fijar la configuracion de la retención de ICA en la tabla de impuestos."
	Return .F.
EndIf   
   
If Select(cArqAux) > 0 
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf	                                                                  

AADD(aCampos,{ "DTMOVTO"	, "D", 08			 , 0 })  				// Data do Movimento                                              
AADD(aCampos,{ "FORNECE"	, "C", aTamFornece[1], 0 })  				// Codigo do Fornecedor                                               
AADD(aCampos,{ "LOJA"		, "C", aTamLoja[1]	 , 0 })  				// Loja 
AADD(aCampos,{ "TIPODOC" 	, "C", aTamTipoDoc[1], 0 })					// Tipo do Documneto				 
AADD(aCampos,{ "NRDOC"		, "C", aTamNrDoc[1]	 , 0 })					// Numero do Documento
AADD(aCampos,{ "DV"         , "C", 01            , 0 })                 // Digito Verificador do Documento
AADD(aCampos,{ "NOME"		, "C", aTamNome[1]	 , 0 }) 	 			// Nome
AADD(aCampos,{ "ENDERECO"	, "C", aTamEnde[1]	 , 0 })  				// Endereco
AADD(aCampos,{ "TELEFONE"	, "C", aTamTel[1]	 , 0 })  				// Telefone
AADD(aCampos,{ "COD_MUN"	, "C", aTamCodMun[1] , 0 })					// Codigo Oficial do Municipio			 
AADD(aCampos,{ "MUNICIPIO"	, "C", aTamCid[1]    , 0 })	 				// Nome do Municipio
AADD(aCampos,{ "ESTADO"		, "C", aTamEstado[1] , 0 })					// Estado
AADD(aCampos,{ "VALORCONT"	, "N", aTamVConta[1] , aTamVConta[2] })		// Valor Contabil
AADD(aCampos,{ "BASIMP"     , "N", aTamBasImp[1] , aTamBasImp[2] })		// Base do Imposto
AADD(aCampos,{ "ALQIMP"		, "N", aTamAlqImp[1] , aTamAlqImp[2] })		// Alicuota do Imposto
AADD(aCampos,{ "ALQIDX"		, "C", aTamAlqImp[1] , 0 })					// Alicuota do Imposto usada para indexar o arquivo
AADD(aCampos,{ "VALIMP"		, "N", aTamVALIMP[1] , aTamVALIMP[2] })		// Valor da Retenção
                                                
cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cChave  := "FORNECE+LOJA+ALQIDX"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."
EndIf

If Select("QRYA04") > 0 
	dbSelectArea("QRYA04")
	dbCloseArea()
EndIf	         
                          
cQryArt04 := ""
cQryArt04 += "SELECT "
cQryArt04 += "F3_ENTRADA DTMOVTO, "
cQryArt04 += "F3_CLIEFOR FORNECE, "
cQryArt04 += "F3_LOJA LOJA, "
cQryArt04 += "F3_ESPECIE NFESPEC, "
cQryArt04 += "A2_TIPDOC TIPODOC, " 
cQryArt04 += "A2_PFISICA NRDOC2, " 
cQryArt04 += "A2_CGC NRDOC, "
cQryArt04 += "A2_NOME NOME, "
cQryArt04 += "A2_END ENDERECO, "
cQryArt04 += "A2_TEL TELEFONE, "
cQryArt04 += "A2_COD_MUN COD_MUN, "
cQryArt04 += "A2_MUN MUNICIPIO, "
cQryArt04 += "A2_EST ESTADO, "
cQryArt04 += "F3_VALCONT VALORCONT, "
If !Empty(cColImp)
	cQryArt04 += "F3_BASIMP"+cColImp+" BASIMP, "
	cQryArt04 += "F3_ALQIMP"+cColImp+" ALQIMP, "
	cQryArt04 += "F3_VALIMP"+cColImp+" VALIMP "
EndIf		   
cQryArt04 += " FROM "
cQryArt04 += RetSqlName("SF3") + " SF3, "
cQryArt04 += RetSqlName("SA2") + " SA2 "
cQryArt04 += " WHERE "
cQryArt04 += "  SF3.F3_FILIAL = '"+xFilial("SF3")+"' "
cQryArt04 += "  AND SF3.F3_TIPOMOV = 'C' "
cQryArt04 += "  AND SF3.F3_BASIMP" + cColImp + " <> 0"
cQryArt04 += "  AND SF3.F3_ENTRADA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "
cQryArt04 += "  AND SF3.D_E_L_E_T_ = ' ' "                        
cQryArt04 += "  AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' "
cQryArt04 += "  AND SA2.A2_COD = SF3.F3_CLIEFOR "
cQryArt04 += "  AND SA2.A2_LOJA = SF3.F3_LOJA "
cQryArt04 += "  AND SA2.D_E_L_E_T_ = ' ' " 
cQryArt04 += " ORDER BY FORNECE,LOJA,NRDOC" 

cQryArt04 := ChangeQuery(cQryArt04)
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryArt04),"QRYA04",.T.,.F.)

TcSetField("QRYA04","DTMOVTO" 	  ,"D",08,0)	
TcSetField("QRYA04","VALORCONT"   ,"N",aTamVConta[1],aTamVConta[2])	
TcSetField("QRYA04","BASIMP"      ,"N",aTamBasImp[1],aTamBasImp[2])			
TcSetField("QRYA04","ALQIMP"	  ,"N",aTamAlqImp[1],aTamAlqImp[2])	
TcSetField("QRYA04","VALIMP" 	  ,"N",aTamVALIMP[1],aTamVALIMP[2])	
                                  
SA2->(dbSetOrder(1))    //Fornecedores
SF3->(dbSetOrder(1))    //Livros Fiscais
CC2->(dbSetOrder(3))

//dbSelectArea(cArqPlan)
QRYA04->(dbGoTop())

While QRYA04->(!Eof())
 
    cFornece := QRYA04->FORNECE
    cLoja    := QRYA04->LOJA                  
                   
    nTotalPago := 0.00
    nTotalAber := 0.00
    
	While QRYA04->(!Eof()) .AND. QRYA04->FORNECE == cFornece .AND. QRYA04->LOJA == cLoja
		cAliq := StrZero(QRYA04->ALQIMP,aTamAlqImp[1],aTamAlqImp[2])
   		cSeek := cFornece + cLoja + cAliq
   		If ! (cArqAux)->(dbSeek(cSeek))
			cMunicipio := ""
			If CC2->(dbSeek(xFilial("CC2")+QRYA04->COD_MUN)) 
				cMunicipio := CC2->CC2_MUN
			EndIf	
	 		RecLock(cArqAux,.T.)
	   		nPosTipo := Ascan(aTipoDoc,{|x| AllTrim(x[1]) == AllTrim(QRYA04->TIPODOC)})
			(cArqAux)->FORNECE    := QRYA04->FORNECE
			(cArqAux)->LOJA	      := QRYA04->LOJA
			(cArqAux)->TIPODOC    := If(nPosTipo>0,aTipoDoc[nPosTipo][2],"NA")
			If AllTrim(QRYA04->TIPODOC) == "31"		//NIT
				(cArqAux)->NRDOC	  := QRYA04->NRDOC
			Else
				(cArqAux)->NRDOC	  := QRYA04->NRDOC2
			Endif
			(cArqAux)->NOME		  := QRYA04->NOME
			(cArqAux)->ENDERECO   := QRYA04->ENDERECO
			(cArqAux)->TELEFONE   := QRYA04->TELEFONE			
			(cArqAux)->COD_MUN    := Subs(QRYA04->COD_MUN,3,3)
			(cArqAux)->MUNICIPIO  := cMunicipio
			
			SX5->(DbSetOrder(1))			
			If 	SX5->(DbSeek(xFilial("SX5")+"12"+QRYA04->ESTADO))
				(cArqAux)->ESTADO :=Alltrim(X5Descri())
			EndIf 
			
			(cArqAux)->VALORCONT  := QRYA04->VALORCONT
			(cArqAux)->DTMOVTO    := QRYA04->DTMOVTO         
			(cArqAux)->ALQIMP     := QRYA04->ALQIMP
			(cArqAux)->ALQIDX     := cAliq
		Else
	 		RecLock(cArqAux,.F.)                              	 
		Endif		
		If AllTrim(QRYA04->NFESPEC) $ "NCP|NDI"
			(cArqAux)->BASIMP     -= QRYA04->BASIMP		                
			(cArqAux)->VALIMP     -= QRYA04->VALIMP
		Else
			(cArqAux)->BASIMP     += QRYA04->BASIMP		                
			(cArqAux)->VALIMP     += QRYA04->VALIMP
		Endif
		(cArqAux)->(MsUnLock())
		QRYA04->(dbSkip())
	EndDo
EndDo
//COPY TO "BOGOTA.DBF"
RestArea(aSaveArea)
Return(cArqAux)			

                                 
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerInfoA6() ³ Autor ³ José Lucas 			      ³ Data ³ 16.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivo de trabalho para geração e preparação dos dados para os ³±±
±±³          ³ Relatórios Distritales Artigo 06, Retençao de ICA;	 	            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GerInfoA06(dDataIni,dDataFin,nLimite)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Lógico .T. = Se gerado com Sucesso ou .F. Se houve falha no processo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data Inicial                                        		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpN3 = Valor Limite Inferior.                              		    ³±±           
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GerInfoA6(dDataIni,dDataFin,nLimite) 
 
Local aSaveArea   := GetArea()
Local aTamFornece := TamSX3("A1_COD")	 
Local aTamLoja	  := TamSX3("A1_LOJA")		
Local aTamTipoDoc := TamSX3("A1_TIPDOC")				 
Local aTamNrDoc   := TamSX3("A1_CGC")	
Local aTamNome	  := TamSX3("A1_NOME")		
Local aTamEnde    := TamSX3("A1_END")	
Local aTamTel	  := TamSX3("A1_TEL")		
Local aTamCodMun  := TamSX3("A1_COD_MUN")			 
Local aTamCid	  := TamSX3("A1_MUN")	
Local aTamEstado  := TamSX3("A1_ESTADO")
Local aTamVConta  := TamSX3("F3_VALCONT")
Local aTamBasImp  := TamSX3("F3_BASIMP1")
Local aTamAlqImp  := TamSX3("F3_ALQIMP1")
Local aTamVALIMP  := TamSX3("F3_VALIMP1")	
Local cCliente    := ""
Local cLoja       := ""                  
/*
dados do cliente */
Local cAuxCLIENTE	:= ""
Local cAuxLOJA		:= ""
Local cAuxTIPODOC	:= ""
Local cAuxNRDOC		:= ""
Local cAuxNOME		:= ""
Local cAuxENDER		:= ""
Local cAuxFONE		:= ""
Local cAuxMUN		:= ""
Local cAuxESTADO	:= ""
Local nAuxVALORCONT	:= 0
Local nAuxALQIMP	:= 0
Local dAuxDTMOVTO	:= Ctod("//")
/*-*/
Local nTotalPago  := 0.00
Local nTotalRet   := 0.00
Local aTipoDoc    := {{"13","CC"},{"23","CE"},{"12","TI"},{"31","NIT"},{"11","RC"},{"41","PA"}}
Local nPosTipo    := 0
Local cCpoBase    := "F3_BASIMP"
Local cCpoAlq     := "F3_ALQIMP"
Local cCpoRet     := "F3_VALIMP"
Local cArqAux     := "ARTIGO6"
Local aCampos     := {}
Local cMunicipio  := ""
         	   
DEFAULT dDataIni  := CTOD("  /  /  ")
DEFAULT dDataFim  := CTOD("31/12/10")
DEFAULT nLimite   := If(Empty(nLimite),1000000,Val(nLimite))
                
If ExistBlock("ESPINFOA6")
	ExecBlock("ESPINFOA6",.F.,.F.,{dDataIni,dDataFin,nLimite})
	Return(cArqAux)
EndIf
                               
SFB->(dbSetOrder(1))
If SFB->(dbSeek(xFilial("SFB")+"RC0"))
    cColImp := SFB->FB_CPOLVRO
    cCpoBase += SFB->FB_CPOLVRO
	cCpoAlq += SFB->FB_CPOLVRO
	cCpoRet += SFB->FB_CPOLVRO
	aTamBasImp := TamSX3(cCpoBase)
	aTamAlqImp := TamSX3(cCpoAlq)
	aTamVALIMP := TamSX3(cCpoRet)	
	If Len(aTamBasImp) == 0 .or. Len(aTamAlqImp) == 0 .or. Len(aTamVALImp) == 0
		aTamBasImp := TamSX3("F3_BASIMP1")
		aTamAlqImp := TamSX3("F3_ALQIMP1")
		aTamVALIMP := TamSX3("F3_VALIMP1")	                            
	EndIf			
Else
	Help(" ",1,"F3ICA",,STR0006,1,0)//"Fijar la configuracion de la retención de ICA en la tabla de impuestos."
	Return .F.
EndIf   
   
If Select(cArqAux) > 0 
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf	                                                                  

AADD(aCampos,{ "DTMOVTO"	, "D", 08			 , 0 })  				// Data do Movimento       
AADD(aCampos,{ "CLIENTE"	, "C", aTamFornece[1], 0 })  				// Codigo do Cliente   
AADD(aCampos,{ "LOJA"		, "C", aTamLoja[1]	 , 0 })  				// Loja 
AADD(aCampos,{ "TIPODOC" 	, "C", aTamTipoDoc[1], 0 })					// Tipo do Documneto				 
AADD(aCampos,{ "NRDOC"		, "C", aTamNrDoc[1]	 , 0 })					// Numero do Documento
AADD(aCampos,{ "DV"         , "C", 01            , 0 })                 // Digito Verificador do Documento
AADD(aCampos,{ "NOME"		, "C", aTamNome[1]	 , 0 }) 	 			// Nome
AADD(aCampos,{ "ENDERECO"	, "C", aTamEnde[1]	 , 0 })  				// Endereco
AADD(aCampos,{ "TELEFONE"	, "C", aTamTel[1]	 , 0 })  				// Telefone
AADD(aCampos,{ "COD_MUN"	, "C", aTamCodMun[1] , 0 })					// Codigo Oficial do Municipio			 
AADD(aCampos,{ "MUNICIPIO"	, "C", aTamCid[1]    , 0 })	 				// Nome do Municipio
AADD(aCampos,{ "ESTADO"		, "C", aTamEstado[1] , 0 })					// Estado
AADD(aCampos,{ "VALORCONT"	, "N", aTamVConta[1] , aTamVConta[2] })		// Valor Contabil
AADD(aCampos,{ "BASIMP"	    , "N", aTamBasImp[1] , aTamBasImp[2] })		// Base do Imposto
AADD(aCampos,{ "ALQIMP"		, "N", aTamAlqImp[1] , aTamAlqImp[2] })		// Alicuota do Imposto
AADD(aCampos,{ "VALIMP"		, "N", aTamVALIMP[1] , aTamVALIMP[2] })		// Valor da Retenção
                                                
cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cChave  := "CLIENTE+LOJA"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."
EndIf

If Select("QRYA06") > 0 
	dbSelectArea("QRYA06")
	dbCloseArea()
EndIf	         
                          
cQryArt06 := ""
cQryArt06 += "SELECT "
cQryArt06 += "F3_ENTRADA DTMOVTO, "
cQryArt06 += "F3_CLIEFOR CLIENTE, "
cQryArt06 += "F3_LOJA LOJA, "
cQryArt06 += "F3_ESPECIE NFESPEC, "
cQryArt06 += "A1_TIPDOC TIPODOC, " 
cQryArt06 += "A1_PFISICA NRDOC2, " 
cQryArt06 += "A1_CGC NRDOC, "
cQryArt06 += "A1_NOME NOME, "
cQryArt06 += "A1_END ENDERECO, "
cQryArt06 += "A1_TEL TELEFONE, "
cQryArt06 += "A1_COD_MUN COD_MUN, "
cQryArt06 += "A1_MUN MUNICIPIO, "
cQryArt06 += "A1_EST ESTADO, "
cQryArt06 += "F3_VALCONT VALORCONT, "
If !Empty(cColImp)
	cQryArt06 += "F3_BASIMP"+cColImp+" BASIMP, "
	cQryArt06 += "F3_ALQIMP"+cColImp+" ALQIMP, "
	cQryArt06 += "F3_VALIMP"+cColImp+" VALIMP "
EndIf		   
cQryArt06 += " FROM "
cQryArt06 += RetSqlName("SF3") + " SF3, "
cQryArt06 += RetSqlName("SA1") + " SA1 "  
cQryArt06 += " WHERE "
cQryArt06 += "  SF3.F3_FILIAL = '"+xFilial("SF3")+"' "
cQryArt06 += "  AND SF3.F3_TIPOMOV = 'V' "
cQryArt06 += "  AND SF3.F3_BASIMP" + cColImp + " <> 0"
cQryArt06 += "  AND SF3.F3_ENTRADA BETWEEN '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFin)+"' "
cQryArt06 += "  AND SF3.D_E_L_E_T_ = ' ' "                        
cQryArt06 += "  AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
cQryArt06 += "  AND SA1.A1_COD = SF3.F3_CLIEFOR "
cQryArt06 += "  AND SA1.A1_LOJA = SF3.F3_LOJA "
cQryArt06 += "  AND SA1.D_E_L_E_T_ = ' ' "
cQryArt06 += " ORDER BY CLIENTE,LOJA"
 
cQryArt06 := ChangeQuery(cQryArt06)
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryArt06),"QRYA06",.T.,.F.)

TcSetField("QRYA06","DTMOVTO" 	  ,"D",08,0)	
TcSetField("QRYA06","VALORCONT"   ,"N",aTamVConta[1],aTamVConta[2])	
TcSetField("QRYA06","BASIMP"      ,"N",aTamBasImp[1],aTamBasImp[2])			
TcSetField("QRYA06","ALQIMP"	  ,"N",aTamAlqImp[1],aTamAlqImp[2])	
TcSetField("QRYA06","VALIMP" 	  ,"N",aTamVALIMP[1],aTamVALIMP[2])	
                                  
SA2->(dbSetOrder(1))    //Fornecedores
SF3->(dbSetOrder(1))    //Livros Fiscais
CC2->(dbSetOrder(3))

//dbSelectArea(cArqPlan)
QRYA06->(dbGoTop())

While QRYA06->(!Eof())
    
    cCliente := QRYA06->CLIENTE
    cLoja    := QRYA06->LOJA                  

    nTotalPago := 0.00
    nTotalRet  := 0.00
    /*
    dados do cliente */
	cAuxCLIENTE		:= QRYA06->CLIENTE
	cAuxLOJA		:= QRYA06->LOJA		
	nPosTipo 		:= Ascan(aTipoDoc,{|x| AllTrim(x[1]) == AllTrim(QRYA06->TIPODOC)}) 
	cAuxTIPODOC		:= If(nPosTipo>0,aTipoDoc[nPosTipo][2],"NA")
	If AllTrim(QRYA06->TIPODOC) == "31"		//NIT
		cAuxNRDOC		:= QRYA06->NRDOC
	Else
		cAuxNRDOC		:= QRYA06->NRDOC2
	Endif
	cAuxNOME		:= QRYA06->NOME
	cAuxENDER		:= QRYA06->ENDERECO
	cAuxFONE		:= QRYA06->TELEFONE
	cAuxMUN			:= QRYA06->COD_MUN
	
	SX5->(DbSetOrder(1))
	If 	SX5->(DbSeek(xFilial("SX5")+"12"+QRYA06->ESTADO))
		cAuxESTADO:=Alltrim(X5Descri())
	EndIf 

	nAuxVALORCONT	:= QRYA06->VALORCONT
	nAuxALQIMP		:= QRYA06->ALQIMP
	dAuxDTMOVTO		:= QRYA06->DTMOVTO
    
	While QRYA06->(!Eof()) .AND. QRYA06->CLIENTE == cCliente .AND. QRYA06->LOJA == cLoja
		If QRYA06->NFESPEC $ "NCC,NDE"
			nTotalPago -= QRYA06->BASIMP   
			nTotalRet  -= QRYA06->VALIMP
		Else
			nTotalPago += QRYA06->BASIMP   
			nTotalRet  += QRYA06->VALIMP  
		Endif
		QRYA06->(dbSkip())
	End	
	If nTotalRet >= nLimite
		cMunicipio := ""
		If CC2->(dbSeek(xFilial("CC2")+cAuxMUN)) 
			cMunicipio := CC2->CC2_MUN
		EndIf
   		nPosTipo := Ascan(aTipoDoc,{|x| AllTrim(x[1]) == AllTrim(QRYA06->TIPODOC)})
		RecLock(cArqAux,.T.)
		(cArqAux)->CLIENTE    := cAuxCLIENTE
		(cArqAux)->LOJA	      := cAuxLOJA 
		(cArqAux)->TIPODOC    := cAuxTIPODOC
		(cArqAux)->NRDOC	  := cAuxNRDOC
		(cArqAux)->NOME		  := cAuxNOME
		(cArqAux)->ENDERECO   := cAuxENDER
		(cArqAux)->TELEFONE	  := cAuxFONE
		(cArqAux)->COD_MUN    := Subs(cAuxMUN,3,3)
		(cArqAux)->MUNICIPIO  := cMunicipio
		(cArqAux)->ESTADO     := cAuxESTADO
		(cArqAux)->VALORCONT  := nAuxVALORCONT
		(cArqAux)->ALQIMP     := nAuxALQIMP
		(cArqAux)->DTMOVTO    := dAuxDTMOVTO         
		(cArqAux)->BASIMP     := nTotalPago
		(cArqAux)->VALIMP     := nTotalRet
		(cArqAux)->(MsUnLock())
	Endif
End	           
//COPY TO "BOGOTA.DBF"
RestArea(aSaveArea)
Return(cArqAux)			

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerInfFMT() ³ Autor ³ José Lucas		          ³ Data ³ 09.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivo de trabalho para geração e preparação dos dados para os ³±±
±±³          ³ relatórios em meio magnéticos no Formato 1001...5002.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GerInfFMT(cPlanoRef,dDataIni,dDataFin,cMoeda,nLimite,nColuna,       ³±±
±±³			 ³ ,cEntCont,cTipDoc,cDocumen,cDocEst,cCodDoc,aLimSec)					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Area de trabalho (FMT<1001>).                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Pano Referencial                                   		    ³±±
±±³          ³ ExpD1 = Data Inicial                                        		    ³±±
±±³          ³ ExpD2 = Data Final                                          		    ³±±
±±³          ³ ExpC2 = Moeda		                                     		    ³±±
±±³          ³ ExpN1 = Valor Limite Inferior.                              		    ³±±           
±±³          ³ ExpN2 = Quantidade de Colunas dos saldos a imprimir.        		    ³±±  
±±³          ³ ExpC3 = Entidade Contabeis para processamento.		       		    ³±± 
±±³          ³ ExpC4 = Tipo Documento para valores abaixo do limite.       		    ³±± 
±±³          ³ ExpC5 = Documento para valores abaixo do limite.            		    ³±±  
±±³          ³ ExpC6 = Tipo de Documento para estrangeiros.                		    ³±±  
±±³          ³ ExpC7 = Documento para estrageiros.	                       		    ³±±  
±±³          ³ ExpA1 = Limite Secundarios.                                		    ³±±    
±±³          ³ ExpL1 = Flag para filtrar registros ja gerados.             		    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GerInfFMT(cPlanoRef,dDataIni,dDataFin,cMoeda,nLimite,nColunas,cEntCont,cTipDoc,cDocumen,cDocEst,cCodDoc,aLimSec,lFirst)

Local aSaveArea 	:= GetArea()
Local aTamCodPla	:= TamSX3("CVD_CODPLA")
Local aTamCtaRef    := TamSX3("CVD_CTAREF")
Local aTamTipo00    := TamSX3("CV0_TIPO00")
Local aTamTipDoc    := TamSX3("A1_TIPDOC")		 
Local aTamNrDoc    	:= TamSX3("CV0_CODIGO")                                         

Local aTamPNome    	:= TamSX3("A1_NOME")  
Local aTamSNome    	:= TamSX3("A1_NOMEPES")
Local aTamPSobr    	:= TamSX3("A1_NOMEMAT")
Local aTamSSobr    	:= TamSX3("A1_NOMEMAT")
Local aTamRazao    	:= TamSX3("A1_NOME")
Local aTamEnder    	:= TamSX3("A1_END")
Local aTamMunic    	:= TamSX3("A1_COD_MUN")
Local aTamEstad    	:= TamSX3("A1_EST")
Local aTamPais    	:= TamSX3("A1_PAIS")
Local aTamSldCrd    := TamSX3("CVY_SLDCRD")
Local aTamPart      := TamSX3("CVC_PARTIC")

Local cPriNome := ""
Local cSegNome := ""
Local cPriSobr := ""
Local cSegSobr := "" 
Local cRazao   := ""
Local cEnd     := ""
Local cCod_Mun := ""
Local cEstado  := ""
Local cPais    := ""
Local cNrDoc   := ""     	      	   
Local cCpoVal  := ""
Local cCpoDB   := ""
Local cCpoCR   := ""

Local aCtbMoeda		:= {}
Local aCampos       := {}
Local lCriaInd		:= .F. 
Local lImpAntLP 	:= .F.                     
Local dDataLP   	:= CTOD("  /  /  ")
Local nCntEstran 	:= 0
Local cNrDocEstra   := ""
Local nPercPart     := 0.00
Local nI			:= 0

DEFAULT cTipDoc     := ""
DEFAULT cDocumen    := ""
DEFAULT cDocEst     := ""
DEFAULT cCodDoc     := ""
DEFAULT cEntCont    := "1"
DEFAULT cMoeda      := ""                                     
DEFAULT lFirst      := .T.

// Retorna Decimais
aCtbMoeda 	:= CTbMoeda(cMoeda)
nDecimais 	:= aCtbMoeda[5]
dMinData 	:= CTOD("")  
cArqAux     := "FMT"+AllTrim(cPlanoRef)   

If !lFirst 
	RestArea(aSaveArea)
	Return(cArqAux)	
EndIf       

// Verifica passagem de parametros     
cNrDocEstra := If(Empty(cCodDoc),"444444001",cCodDoc)   
cMoeda      := If(Empty(cMoeda),"01",cMoeda)

If ExistBlock("ESPINFOFMT")
	ExecBlock("ESPINFOFMT",.F.,.F.,{cPlanoRef,dDataIni,dDataFin,cMoeda,nLimite,nColunas,cTipDoc,cDocumen,cDocEst,cCodDoc,aLimSec})
	Return(cArqAux)
EndIf

If Select(cArqAux) > 0 
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf	                                                                  

AADD(aCampos,{ "PLANOREF"	, "C", aTamCodPla[1], 0 })  				// Codigo Plano Referencial
AADD(aCampos,{ "CTAREF"		, "C", aTamCtaRef[1], 0 })  				// Codigo da Conta Referencial 
AADD(aCampos,{ "TIPO3"		, "C", aTamTipo00[1], 0 })  				// Tipo do Documento
AADD(aCampos,{ "TIPODOC" 	, "C", aTamTipDoc[1], 0 })					// Tipo do Documneto				 
AADD(aCampos,{ "NRDOC"		, "C", aTamNrDoc[1]	, 0 })					// Numero do Documento
AADD(aCampos,{ "DV"         , "C", 01           , 0 })                  // Digito Verificador do Documento
AADD(aCampos,{ "PRINOME"	, "C", aTamPNome[1]	, 0 }) 	 				// Primeiro Nome
AADD(aCampos,{ "SEGNOME"	, "C", aTamPSobr[1]	, 0 })  				// Segundo Nome
AADD(aCampos,{ "PRISNOME"	, "C", aTamSSobr[1]	, 0 })  				// Primeiro Sobrenome
AADD(aCampos,{ "SEGSNOME"	, "C", aTamSNome[1]	, 0 })					// Segundo Sobrenome			 
AADD(aCampos,{ "RAZAO"		, "C", aTamRazao[1]+10 , 0 })	 				// Nome ou Razao Social
AADD(aCampos,{ "ENDERECO"	, "C", aTamEnder[1] , 0 })					// Endereco
AADD(aCampos,{ "MUNICIPIO"	, "C", aTamMunic[1] , 0 })					// Municipio
AADD(aCampos,{ "ESTADO"		, "C", aTamEstad[1] , 0 })					// Estado
AADD(aCampos,{ "PAIS"		, "C", aTamPais[1]  , 0 })					// Pais
AADD(aCampos,{ "VALORPAG"	, "N", aTamSldCrd[1], aTamSldCrd[2]+2 })	// Valor Pago
AADD(aCampos,{ "VALORDED"	, "N", aTamSldCrd[1], aTamSldCrd[2]+2 })	// Valor Dedução
AADD(aCampos,{ "PERCPART"	, "N", aTamPart[1]  , aTamPart[2] })		// Percentual de Participação.
AADD(aCampos,{ "NOMARQ"		, "C", 08		    , 0 })					// Nome do Arquivo.
For nI := 3 To nColunas
	AADD(aCampos,{ "VALOR"+StrZero(nI,2)	, "N", aTamSldCrd[1], aTamSldCrd[2]+2 })	// Valor colunas 03 a n  (conf. CVD_COLUNA)
Next

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaInd
	cChave  := "PLANOREF+CTAREF+TIPODOC+NRDOC+PRINOME+SEGNOME+PRISNOME+SEGSNOME"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."
EndIf

cArqPlan := CtPlanoRef(,,,,cPlanoRef,,,dDataIni,dDataFin,cMoeda,"1",lImpAntLP,dDataLP,.T.,nColunas,cEntCont,,,,,,)
                                    
CV0->(dbSetOrder(2))    //Entidades
SA1->(dbSetOrder(3))    //Clientes
SA2->(dbSetOrder(3))    //Fornecedores
SRA->(dbSetOrder(5))    //Assalariados
CVC->(dbSetOrder(2))	//Participantes

//dbSelectArea(cArqPlan)
(cArqPlan)->(dbGoTop())

While (cArqPlan)->(!Eof())

    cPriNome  := ""
    cSegNome  := ""
    cPriSobr  := ""
    cSegSobr  := ""
    cRazao    := ""
    cEnd      := ""
    cCod_Mun  := ""
    cEstado   := ""
    cPais     := ""
    cTipoDoc  := ""
    cNrDoc    := ""    	      	    
    nPercPart := 0.00
    
	If ! AllTrim((cArqPlan)->PLANOREF) $ "1004|1011"    

	 	If CV0->(dbSeek(xFilial("CV0")+AllTrim((cArqPlan)->ENTCTB)))
    	   If CV0->CV0_TIPO00 == "01"
    			If SA1->(dbSeek(xFilial("SA1")+AllTrim((cArqPlan)->ENTCTB)))
    	   			cPriNome := SA1->A1_NOME
    	  	 		cSegNome := SA1->A1_NOMEPES
    	   			cPriSobr := SA1->A1_NOMEMAT
 		   	   		cSegSobr := SA1->A1_NOMEPAT 
    		   		cRazao   := SA1->A1_NOME
    		   		cEnd     := SA1->A1_END
    	   			cCod_Mun := SA1->A1_COD_MUN
    	  	 		cEstado  := SA1->A1_EST
    	   			cPais    := SA1->A1_PAIS
    	   			cTipoDoc := SA1->A1_TIPDOC 
    	   			cNrDoc   := SA1->A1_CGC    	      	   
    			EndIf
       		ElseIf CV0->CV0_TIPO00 == "02"
       			If SA2->(dbSeek(xFilial("SA2")+AllTrim((cArqPlan)->ENTCTB)))
    	   			cPriNome := SA2->A2_NOME
	    	   		cSegNome := SA2->A2_NOMEPES
    		   		cPriSobr := SA2->A2_NOMEMAT
    		   		cSegSobr := SA2->A2_NOMEPAT 
    	   			cRazao   := SA2->A2_NOME
	    	   		cEnd     := SA2->A2_END
    		   		cCod_Mun := SA2->A2_COD_MUN
    		   		cEstado  := SA2->A2_EST
    	   			cPais    := SA2->A2_PAIS     	      	   
    	   			cTipoDoc := SA2->A2_TIPDOC   
	    	   		cNrDoc   := SA2->A2_CGC    
    		   	EndIf
       		ElseIf CV0->CV0_TIPO00 == "03"
    			If SRA->(dbSeek(xFilial("SRA")+AllTrim((cArqPlan)->ENTCTB)))
 	 	   			cPriNome := SRA->RA_PRINOME
	    	   		cSegNome := SRA->RA_SECNOME
    		   		cPriSobr := SRA->RA_PRISOBR
    		   		cSegSobr := SRA->RA_SECSOBR 
    	   			cRazao   := SRA->RA_NOME
	    	   		cEnd	 := SRA->RA_ENDEREC
    		   		cCod_Mun := SRA->RA_MUNICIP
    		   		cEstado  := SRA->RA_ESTADO
    	   			cPais    := ""//SRA->RA_PAIS Verificar Código do Pais...
   	   				cTipoDoc := SRA->RA_TPCIC 
	    	   		cNrDoc   := SRA->RA_CIC           	      	   
    			EndIf
       		ElseIf CV0->CV0_TIPO00 == "04"
    			If CVC->(dbSeek(xFilial("CVC")+AllTrim((cArqPlan)->ENTCTB)))
 	 	   			cPriNome := CVC->CVC_NOME
	    	   		cSegNome := CVC->CVC_2NOME
    		   		cPriSobr := CVC->CVC_1SNOME
    		   		cSegSobr := CVC->CVC_2SNOME 
    	   			cRazao   := CVC->CVC_NOME
    	   			cEnd	 := CVC->CVC_END
	    	   		cCod_Mun := CVC->CVC_CODMUN
    		   		cEstado  := CVC->CVC_UF
    		   		cPais    := ""//SRA->RA_PAIS Verificar Código do Pais...
   	   				cTipoDoc := CVC->CVC_TIPDOC
    	   			cNrDoc   := CVC->CVC_CGC
	    	   	    nPercPart := CVC->CVC_PARTIC	           	      	   
    			EndIf
       		EndIf
        EndIf
    EndIf
                                                   
  	nValorPago := ((cArqPlan)->VLRATUDB01 - (cArqPlan)->VLRATUCR01)
    
	If AllTrim((cArqPlan)->PLANOREF) == "1001"
		//Avaliar Limite Principal.                                                
		
    	If AllTrim((cArqPlan)->CTAREF) <> "5001" .and. nValorPago < 500000
    		cRazao   := "Cuantías menores"
	       	cNrDoc   := cDocumen   
        	cTipoDoc := cTipDoc     
		ElseIf AllTrim((cArqPlan)->CTAREF) == "5001" .and. nValorPago < 10000000
    		cRazao   := "Cuantías menores"
       		cNrDoc   := cDocumen
	       	cTipoDoc := cTipDoc     
		EndIf                      
				//Avaliar Limite Secundario.
		If Len(aLimSec) > 0           
			If ( aLimSec[1] == cTipoDoc .AND. nValorPago < aLimSec[2] ) 
	  			cRazao := "Cuantías menores"  
	       		cNrDoc   := cDocumen
    	    	cTipoDoc := cTipDoc     
	   		EndIf
		EndIf
	EndIf

	If AllTrim((cArqPlan)->PLANOREF) $ "1006|1007|1008|1009"    
		//Verificar Limite Mínimo.
		If nValorPago < nLimite
    		cRazao   := "Cuantías menores"
       		cNrDoc   := cDocumen
	       	cTipoDoc := cTipDoc                            	        	
		EndIf                                              
	EndIf	
			
	If AllTrim((cArqPlan)->PLANOREF) $ "1001|1002|1006|1007|1008|1009|1010"    

		//Registro para Beneficiarios Estrangerios, Documento não identificado.
		If cTipoDoc == "42"
			If nCntEstran > 0
		    	If AllTrim((cArqPlan)->PLANOREF) $ "1004|1011"
    			   cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF
    			Else                           
    			   cNrDocEstra := cNrDocEstra += Space(aTamNrDoc[1])                                                                             
    			   cPriNome := cPriNome + Space(aTamPNome[1])
    			   cSegNome := cSegNome + Space(aTamSNome[1])
    			   cPriSobr := cPriSobr + Space(aTamPSobr[1])
    			   cSegSobr := cSegSobr + Space(aTamSSobr[1])
    			       			   
	       		   cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF+cDocEst+Subs(cNrDocEstra,1,aTamNrDoc[1])+Subs(cPriNome,1,aTamPNome[1])
	       		   cSeek += Subs(cSegNome,1,aTamSNome[1])+Subs(cPriSobr,1,aTamPSobr[1])+Subs(cSegSobr,1,aTamSSobr[1])
	    		EndIf	
		    	If ! (cArqAux)->(dbSeek(cSeek))
		   			cNrDocEstra := Soma1(cNrDocEstra) 
				EndIf
	   		EndIf
			cNrDoc   := cNrDocEstra     
	   		cTipoDoc := cDocEst
	   		nCntEstran ++
		EndIf                                                            
	EndIf

	//Acumular Valores para um Unico Beneficiario.
	lAppend := .T.
    If cNrDoc == cNrDocEstra .and. cTipoDoc == cDocEst
    	If AllTrim((cArqPlan)->PLANOREF) $ "1004|1011"
    	   cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF
    	Else
		   cNrDocEstra := cNrDocEstra += Space(aTamNrDoc[1])
		   cPriNome := cPriNome + Space(aTamPNome[1])
		   cSegNome := cSegNome + Space(aTamSNome[1])
		   cPriSobr := cPriSobr + Space(aTamPSobr[1])
		   cSegSobr := cSegSobr + Space(aTamSSobr[1])
   		   cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF+cDocEst+Subs(cNrDocEstra,1,aTamNrDoc[1])+Subs(cPriNome,1,aTamPNome[1])
   		   cSeek += Subs(cSegNome,1,aTamSNome[1])+Subs(cPriSobr,1,aTamPSobr[1])+Subs(cSegSobr,1,aTamSSobr[1])
	    EndIf
    	If ! (cArqAux)->(dbSeek(cSeek))
    		lAppend := .T.
    	Else
    		lAppend := .F.
    	EndIf
    Else
    	If AllTrim((cArqPlan)->PLANOREF) $ "1004|1011"
    	   cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF
    	Else
	       cSeek := (cArqPlan)->PLANOREF+(cArqPlan)->CTAREF+cTipoDoc+cNrDoc
	    EndIf
    	If ! (cArqAux)->(dbSeek(cSeek))
    		lAppend := .T.
    	Else
    		lAppend := .F.
    	EndIf
	EndIf

	cCpoVal:= "VALOR"+(cArqPlan)->COLUNA
	cCpoDB := "VLRATUDB"+(cArqPlan)->COLUNA
	cCpoCR := "VLRATUCR"+(cArqPlan)->COLUNA

   	If lAppend
   		RecLock(cArqAux,lAppend)
		(cArqAux)->PLANOREF	 := (cArqPlan)->PLANOREF
		(cArqAux)->CTAREF	 := (cArqPlan)->CTAREF
		(cArqAux)->TIPO3	 := CV0->CV0_TIPO00
		(cArqAux)->TIPODOC	 := cTipoDoc
		(cArqAux)->NRDOC	 := cNrDoc
		(cArqAux)->DV		 := If(!Empty(cNrDoc) .and. Empty(Subs(cNrDoc,10,01)),"1",Subs(cNrDoc,10,01))
		If (cArqAux)->TIPODOC $ "11|12|13|21|22|41"
			(cArqAux)->RAZAO	 := ""
		Else
			(cArqAux)->RAZAO	 := cRazao
		EndIf
		(cArqAux)->ENDERECO	 := cEnd
		(cArqAux)->PRINOME	 := cPriNome
		(cArqAux)->SEGNOME	 := cSegNome
		(cArqAux)->PRISNOME	 := cPriSobr
		(cArqAux)->SEGSNOME	 := cSegSobr
		(cArqAux)->MUNICIPIO := Subs(cCod_Mun,3,3)
		(cArqAux)->ESTADO	 := If(Empty(cEstado),Subs(cCod_Mun,1,2),cCod_Mun)
		(cArqAux)->PAIS		 := If(Empty(cPais),"169",cPais)

		If (cArqPlan)->COLUNA == "01"
			(cArqAux)->VALORPAG	 := NoRound(((cArqPlan)->VLRATUDB01-(cArqPlan)->VLRATUCR01),2)
		ElseIf (cArqPlan)->COLUNA == "02"
			(cArqAux)->VALORDED	 := NoRound(((cArqPlan)->VLRATUDB01-(cArqPlan)->VLRATUCR01),2)
		Else
			(cArqAux)->(cCpoVal):= NoRound(( (cArqPlan)->(&cCpoDB - &cCpoCR) ),2)
		EndIf
		If (cArqAux)->(FieldPos("VLRATUDB02")) > 0
			If (cArqPlan)->COLUNA == "01"
				(cArqAux)->VALORPAG	 := NoRound(((cArqPlan)->VLRATUDB02-(cArqPlan)->VLRATUCR02),2)
			ElseIf (cArqPlan)->COLUNA == "02"
				(cArqAux)->VALORDED	 := NoRound(((cArqPlan)->VLRATUDB02-(cArqPlan)->VLRATUCR02),2)
			EndIf
		EndIf
		If AllTrim((cArqPlan)->PLANOREF) $ "1002|1003"
			(cArqAux)->VALORDED	 := NoRound((cArqAux)->VALORPAG,2)
		EndIf
		(cArqAux)->PERCPART  := nPercPart
		(cArqAux)->(MsUnLock())
	Else
   		RecLock(cArqAux,.F.)
		(cArqAux)->ENDERECO	 := cEnd
		(cArqAux)->MUNICIPIO := Subs(cCod_Mun,3,3)
		(cArqAux)->ESTADO	 := If(Empty(cEstado),Subs(cCod_Mun,1,2),cCod_Mun)
		(cArqAux)->PAIS		 := If(Empty(cPais),"169",cPais)
		If (cArqPlan)->COLUNA == "01"
			(cArqAux)->VALORPAG	+= NoRound(((cArqPlan)->VLRATUDB01-(cArqPlan)->VLRATUCR01),2)
		ElseIf (cArqPlan)->COLUNA == "02"
			(cArqAux)->VALORDED	+= NoRound(((cArqPlan)->VLRATUDB01-(cArqPlan)->VLRATUCR01),2)
		Else
			(cArqAux)->(cCpoVal)+= NoRound(( (cArqPlan)->(&cCpoDB - &cCpoCR) ),2)
		EndIf				   
		If (cArqAux)->(FieldPos("VLRATUDB02")) > 0
			If (cArqPlan)->COLUNA == "01"
				(cArqAux)->VALORPAG	+= NoRound(((cArqPlan)->VLRATUDB02-(cArqPlan)->VLRATUCR02),2)  
			ElseIf (cArqPlan)->COLUNA == "02"
				(cArqAux)->VALORDED	+= NoRound(((cArqPlan)->VLRATUDB02-(cArqPlan)->VLRATUCR02),2)  				
			EndIf
		EndIf			
		If AllTrim((cArqPlan)->PLANOREF) $ "1002|1003"
			(cArqAux)->VALORDED	 += NoRound((cArqAux)->VALORPAG,2)
		EndIf			
		(cArqAux)->(MsUnLock())
	EndIf	
	(cArqPlan)->(dbSkip())
End	    

nCntRec   := 0.00
nTotalRec := mv_par07 
cNomFile  := cNomArq   
AADD(aNomArq,cNomFile)
                                                                                                                                                  
(cArqAux)->(dbGoTop())
While (cArqAux)->(!Eof())
	nCntRec++
	If nCntRec > nTotalRec
		nCntRec  := 1
		cNomFile := Soma1(cNomFile)
        AADD(aNomArq,cNomFile)
		EncInfFMT(cPlanoRef,"MV_FMTCONS",cNomFile,.F.)
    EndIf
	RecLock(cArqAux,.F.)
	(cArqAux)->NOMARQ := cNomFile
	MsUnLock()
	(cArqAux)->(dbSkip())	
End
//COPY TO "DIAN.DBF"
If lCriaInd
	cChave  := "NOMARQ+PLANOREF+CTAREF+TIPODOC+NRDOC+PRINOME+SEGNOME+PRISNOME+SEGSNOME"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."
EndIf
RestArea(aSaveArea)
Return(cArqAux)	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ EncInfFMT() ³ Autor ³ José Lucas		          ³ Data ³ 09.03.10	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fecha as areas abertas através da GerInfoFMT e atualiza o conteudo do³±±
±±³          ³ parametro MV_FMTCONS.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EncInfFMT(cPlanoRef,cParametro,cConteudo).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Nome do Parametro.                                 		    ³±±
±±³          ³ ExpC2 = Conteudo atualizado.                                		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EncInfFMT(cPlanoRef,cParam,cConteudo,lClose)
Local aSaveArea := GetArea()
Local cArqAux   := "FMT"+cPlanoRef
                               
DEFAULT cConteudo := ""
DEFAULT lClose    := .F.
                           
If lClose
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf	
   
SX6->(dbSetOrder(1))                                            

If SX6->(dbSeek(xFilial("SX6")+cParam))
	If Empty(cConteudo)  
		RecLock("SX6",.F.)
		X6_CONTEUD := Soma1(AllTrim(X6_CONTEUD))
		X6_CONTSPA := Soma1(AllTrim(X6_CONTSPA))
		X6_CONTENG := Soma1(AllTrim(X6_CONTENG))
		MsUnLock()
	Else
		RecLock("SX6",.F.)
		X6_CONTEUD := cConteudo               
		X6_CONTSPA := cConteudo               
		X6_CONTENG := cConteudo  
		MsUnLock() 
	EndIf
EndIf		
RestArea(aSaveArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLCUSO  ºAutor  ³Marcello            ºFecha ³ 23/04/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o sistema utiliza o conceito de lancamentos     º±±
±±º          ³complementares.                                             º±±
±±º          ³Retorno:    lRet (L) - .T. usa lancamentos complementares   º±±
±±º          ³                       .F. nao usa                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTB - Lacamentos complementares                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLCUso()
Local lRet	:= .T.
	
lRet := .T.
lRet := (lRet .And. (CT1->(FieldPos("CT1_LCCMPL")) > 0))
lRet := (lRet .And. (CT1->(FieldPos("CT1_CTPART")) > 0))
lRet := (lRet .And. (CT1->(FieldPos("CT1_CTCPAR")) > 0))
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLCADCT2ºAutor  ³Marcello            ºFecha ³ 23/04/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o array com os lancamentos contabeis para a        º±±
±±º          ³geracao dos lancamentos complementares.                     º±±
±±º          ³                                                            º±±
±±º          ³Parametros: nRegCT2 (N) - numero do registro do lancamento  º±±
±±º          ³            contabil no arquivo CT2.                        º±±
±±º          ³Retorno:    lRet (L) - .T. operacao feita com sucesso       º±±
±±º          ³                       .F. falha na operacao                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTB - Lancamentos complementares                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLCAdCT2(nRegCT2,cHist)
Local lRet		:= .F.
Local nRegAnt	:= 0
Local nPos		:= 0

Default nRegCT2	:= 0
Default cHist	:= ""

If nRegCT2 <> 0
	If Type("__aCT2LC") <> "A"
		__aCT2LC := {}
	Endif
	nRegAnt := CT2->(Recno())
	If nRegAnt <> nRegCT2
		CT2->(DbGoto(nRegCT2))
	Endif
	nPos := Ascan(__aCT2LC,{|alanc| alanc[1] == nRegCT2})
	If nPos == 0
		Aadd(__aCT2LC,{nRegCT2,cHist})
	Else
		__aCT2LC[nPos,2] := cHist
	Endif
	If nRegAnt <> nRegCT2
		CT2->(DbGoto(nRegAnt))
	Endif
	lRet := .T.
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLCDELLCºAutor  ³Marcello            ºFecha ³ 23/04/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apaga os lancamentos complementares, referentes ao          º±±
±±º          ³lancamento principal na tabela CT2.                         º±±
±±º          ³                                                            º±±
±±º          ³Parametros: nRegCT2 (N) - numero do registro do lancamento  º±±
±±º          ³            contabil no arquivo CT2.                        º±±
±±º          ³            lDelCV3CTK (L) - indica se os registros das     º±±
±±º          ³            tabelas CV3 e CTK tambem devem ser apagados     º±±
±±º          ³Retorno:    lRet (L) - .T. operacao feita com sucesso       º±±
±±º          ³                       .F. falha na operacao                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTB - Lancamentos complementares                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLCDelLC(nRegCT2,lDelCV3CTK)
Local cChave	:= ""
Local cSequ		:= ""
Local dDtSeq	:= Ctod("//")
Local cFilCT2	:= ""
Local cFilCV3	:= ""
Local cFilCTK	:= ""
Local lRet		:= .F.
Local aArea		:= {}
Local aCT2		:= {}
Local aCV3		:= {}
Local aCTK		:= {}
Local aEnts		:= {}
Local lClVl		:=	.F.
Local lItem		:=	.F.
Local lCusto	:= 	.F.
/**/
Local dData		:= Ctod("//")
Local dDTLP		:= Ctod("//")
Local nValor	:= 0
Local cLote		:= ""
Local cMoeda	:= ""
Local cSbLote	:= ""
Local cDoc		:= ""
Local cDC		:= ""
Local cHP		:= ""
Local cCtasDB	:= ""
Local cCtasCR	:= ""
Local cCCD		:= ""
Local cCCC		:= ""
Local cItemDB	:= ""
Local cItemCR	:= ""
Local cCLVLDB	:= ""
Local cCLVLCR	:= ""
Local cTpSald	:= ""
/***/
Local aTravas 	:= {}
Local lSldBase	:= .T.
Local lSldCT7	:= .T.
Local lSldCT3	:= .T.
Local lSldCT4	:= .T.
Local lSldCTI	:= .T.

Default nRegCT2		:= 0
Default lDelCV3CTK	:= .F.

If nRegCT2 > 0
	lClVl	:=	CtbMovSaldo("CTH")
	lItem	:=	CtbMovSaldo("CTD")
	lCusto	:= 	CtbMovSaldo("CTT")
	aArea := GetArea()
	If lDelCV3CTK
		DbSelectArea("CV3")
		aCV3 := GetArea()
		cFilCV3 := xFilial("CV3")
		CV3->(DbSetOrder(1))
		DbSelectArea("CTK")
		aCTK := GetArea()
		cFilCTK := xFilial("CTK")
		DbSetOrder(1)
	Endif
	DbSelectArea("CT2")
	aCT2 := GetArea()
	cChave := PadR("__CTBLC__" + StrZero(nRegCT2,10),TamSX3("CT2_ORIGEM")[1])
	CT2->(DbSetORder(13))
	cfilCT2 := xFilial("CT2")
	If CT2->(DbSeek(cFilCT2 + cChave))
		While !(CT2->(Eof())) .And. CT2->CT2_FILIAL == cFilCT2 .And. CT2->CT2_ORIGEM == cChave
			RecLock("CT2",.F.)
			If lDelCV3CTK
				cChv := PadR(AllTrim(Str(CT2->(Recno()))),TamSX3("CV3_RECDES")[1])
				cSequ := PadR(AllTrim(CT2->CT2_SEQUEN),TamSX3("CV3_SEQUEN")[1])
				dDTSeq := CV3->CV3_DTSEQ
				If CV3->(DbSeek(cFilCV3 + Dtos(dDtSeq) + cSequ))
					While !(CV3->(Eof())) .And. CV3->CV3_FILIAL == cFilCV3 .And. CV3->CV3_SEQUEN == cSequ .And. CV3->CV3_DTSEQ == dDtSeq
						RecLock("CV3",.F.)
						CV3->(DbDelete())
						CV3->(DbSkip())
					Enddo
				Endif
				cSequ := PadR(AllTrim(CT2->CT2_SEQUEN),TamSX3("CTK_SEQUEN")[1])
				If CTK->(DbSeek(cFilCTK + cSequ))
					While !(CTK->(Eof())) .And. CTK->CTK_FILIAL == cFilCTK .And. CTK->CTK_SEQUEN == cSequ
						RecLock("CTK",.F.)
						CTK->(DbDelete())
						CTK->(DbSkip())
					Enddo
				Endif
			Endif
			DbSelectArea("CT2")
			dData	:= CT2->CT2_DATA
			dDTLP	:= CT2->CT2_DTLP
			cLote	:= CT2->CT2_LOTE
			cMoeda	:= CT2->CT2_MOEDLC
			cSbLote	:= CT2->CT2_SBLOTE
			cDoc	:= CT2->CT2_DOC
			cDC		:= CT2->CT2_DC
			cLinha	:= CT2->CT2_LINHA
			cSeqLan	:= CT2->CT2_SEQLAN
			cHP		:= CT2->CT2_HP
			cCtasDB	:= CT2->CT2_DEBITO
			cCtasCR	:= CT2->CT2_CREDIT
			cCCD	:= CT2->CT2_CCD
			cCCC	:= CT2->CT2_CCC
			cItemDB	:= CT2->CT2_ITEMD
			cItemCR	:= CT2->CT2_ITEMC
			cCLVLDB	:= CT2->CT2_CLVLDB
			cCLVLCR	:= CT2->CT2_CLVLCR
			nValor	:= CT2->CT2_VALOR
			cTpSald	:= CT2->CT2_TPSALD
			aEnts	:= Aclone(CtbOutrEnt(.F.,"CT2"))
			/**/
			aTravas := {cCtasDB,cCtasCR}
			CtbCanGrv(aTravas,@lSldBase,@lSldCT7,@lSldCT3,@lSldCT4,@lSldCTI)
			If cDC <> "4"
				CtbGravSaldo(cLote,cSbLote,cDoc,dData,cDC,cMoeda,cCtasDB,cCtasCR,cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVlCR,;
							nValor,cTpSald,5,cCtasDB,cCtasCR,cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVlCR,nValor,cDC,cTpSald,cMoeda,;
							lCusto,lItem,lClVL,,lSldBase,.F.,dDTLP,,,,,lSldCT7,lSldCT3,lSldCT4,lSldCTI,,"-",aEnts[1],aEnts[1])
			Endif
			GravaLanc(dData,cLote,cSbLote,cDoc,cLinha,cDC,cMoeda,cHP,cCtasDB,cCtasCR,cCCD,cCCC,cItemDB,cItemCR,CClVlDB,cClVlCR,;
						nValor,"",cTpSald,cSeqLan,5,.T.,{},cEmpAnt,cFilAnt,,,,,,,.F.,"",{},,,,,)
			CT2->(DbSkip())
		Enddo
	Endif
	If lDelCV3CTK
		DbSelectArea("CV3")
		RestArea(aCV3)
		DbSelectArea("CTK")
		RestArea(aCTK)
	Endif
	DbSelectArea("CT2")
	CT2->(RestArea(aCT2))
	RestArea(aArea)
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLCGERLCºAutor  ³Marcello            ºFecha ³ 23/04/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera os lancamentos complementares, atraves de um lancamentoº±±
±±º          ³de intregracao "000".                                       º±±
±±º          ³                                                            º±±
±±º          ³Retorno:    lRet (L) - .T. operacao feita com sucesso       º±±
±±º          ³                       .F. falha na operacao                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTB - Lancamentos complementares                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLCGerLC(nRegCT2,cHistor)
Local lCTKSXE	:= .F.
Local lAtuCorr	:= .F. 
Local lSeqCorr  := .F.
Local cChave	:= ""
Local cHist		:= "" 
Local cSeqCorr  := ""
Local cCodSeq	:= ""
Local cLinha	:= ""
Local cSeqLan	:= ""
Local cFilCTO	:= "" 
Local cFilCT2	:= ""
Local cOutro	:= ""
Local cSequen	:= ""
Local nLenCT2	:= 0
Local nLanc		:= 0
Local nMoedas	:= 0
Local nRegLC	:= 0
Local nOutros 	:= 0
Local aEntes	:= {}
Local aOutros	:= {}
Local aOutAnt	:= {}
Local aMoedas	:= {}
Local aMoedLan	:= {}
Local aCtasDB	:= {}
Local aCtasCR	:= {}
Local aAreaCT2	:= {}
Local aAreaCT1	:= {}
Local aAreaCTO	:= {}
Local aArea		:= {}
/**/
Local lClVl		:=	CtbMovSaldo("CTH")
Local lItem		:=	CtbMovSaldo("CTD")
Local lCusto	:= 	CtbMovSaldo("CTT")
/**/
Local aTravas 	:= {}
Local lSldBase	:= .T.
Local lSldCT7	:= .T.
Local lSldCT3	:= .T.
Local lSldCT4	:= .T.
Local lSldCTI	:= .T.
/**/
Local aValores	:= {}  
Local aPeriodos	:= {}
Local dData		:= Ctod("//")
Local dDataAnt	:= Ctod("//")
Local nValor	:= 0
Local cLote		:= ""
Local cLoteAnt	:= ""
Local cSLoteAnt	:= ""
Local cDocAnt	:= ""
Local cLoteCT2	:= ""
Local cSbLote	:= ""
Local cSbLCT2	:= ""
Local cDoc 		:= ""
Local CTF_LOCK	:= ""
Local cHP		:= ""
Local cCCD		:= ""
Local cCCC		:= ""
Local cItemDB	:= ""
Local cItemCR	:= ""
Local cCLVLDB	:= ""
Local cCLVLCR	:= ""
Local cTpSald	:= "" 
Local cRotina	:= ""
Local cOrigem	:= ""
Local cCriter	:= ""
Local cDocCT2	:= ""
Local cSeqLCT2	:= ""
Local cEmpOri	:= ""
Local cFilOri	:= ""

Default nRegCT2		:= 0
Default cHistor		:= ""

If Type("__aCT2LC") <> "A"
	__aCT2LC := {}
Endif

If nRegCT2 > 0
	__aCT2LC := {{nRegCT2,cHistor}}
Endif

nLenCT2 := Len(__aCT2LC)

If nLenCT2 > 0
	aArea := GetArea()
	lCTKSXE	:= FindFunction('HASCTKSXE')
	lSeqCorr  := ( FindFunction( "UsaSeqCor" ) .And. UsaSeqCor() )
	If lSeqCorr
		cSeqCorr := space(TamSx3("CT2_NODIA")[1])
		cCodSeq  := CtbRdia()
		lAtuCorr := .T.
	EndIf
	aAreaCT1 := CT1->(GetArea())
	CT1->(DbSetOrder(1))
	aAreaCT2 := CT2->(GetArea())
	cFilCT2 := xFilial("CT2")
	/**/
	aOutros := {}
	aOutros := Aclone(Ct101Outr({}))
	If (nOutros := Ascan(aOutros,{|cpo| AllTrim(cpo) == "CT2_SEQUEN"})) == 0
		Aadd(aOutros,"CT2_SEQUEN")
	Endif
	If (nOutros := Ascan(aOutros,{|cpo| AllTrim(cpo) == "CT2_ORIGEM"})) == 0
		Aadd(aOutros,"CT2_ORIGEM")
	Endif
	If (nOutros := Ascan(aOutros,{|cpo| AllTrim(cpo) == "CT2_LP"})) == 0
		Aadd(aOutros,"CT2_LP")
	Endif
	If (nOutros := Ascan(aOutros,{|cpo| AllTrim(cpo) == "CT2_KEY"})) == 0
		Aadd(aOutros,"CT2_KEY")
	Endif
	If (nOutros := Ascan(aOutros,{|cpo| AllTrim(cpo) == "CT2_MANUAL"})) == 0
		Aadd(aOutros,"CT2_MANUAL")
	Endif
	aOutAnt	:= {}
	For nOutros := 1 To Len(aOutros)
		cOutro := "M->" + aOutros[nOutros]
		If Type(cOutro) <> "U"
			Aadd(aOutAnt,{cOutro,&(cOutro)})
		Endif
	Next
	For nLanc := 1 To nLenCT2
		cHist := __aCT2LC[nLanc,2]
		CT2->(DbGoTo(__aCT2LC[nLanc,1]))
		aCtasDB := {}
		aCtasCR := {}
		If !Empty(CT2->CT2_DEBITO)
			CT1->(DbSeek(xFilial("CT1") + CT2->CT2_DEBITO))
			If CT1->CT1_LCCMPL == "1"
				aCtasDB := {CT1->CT1_CTPART,CT1->CT1_CTCPAR}
			Endif
		Endif
		If !Empty(CT2->CT2_CREDIT)
			CT1->(DbSeek(xFilial("CT1") + CT2->CT2_CREDIT))
			If CT1->CT1_LCCMPL == "1"
				aCtasCR := {CT1->CT1_CTPART,CT1->CT1_CTCPAR}
			Endif
		Endif
		If !Empty(aCtasDB) .Or. !Empty(aCtasCR)
			If Empty(aMoedas)
				aAreaCTO := CTO->(GetArea())
				CTO->(DbSetOrder(1))
				cFilCTO := xFilial("CTO")
				CTO->(DBSeek(cFilCTO))
				While CTO->CTO_FILIAL == cFilCTO .And. !(CTO->(Eof()))
					If (CTO->CTO_BLOQ <> "1")
						Aadd(aMoedas,CTO->CTO_MOEDA)
					Endif
					CTO->(DbSkip())
				Enddo
			Endif
			dData	:= CT2->CT2_DATA
			cLote	:= CT2->CT2_LOTE
			cSbLote	:= CT2->CT2_SBLOTE
			If (dData <> dDataAnt) .Or. (cLote <> cLoteAnt) .Or. (cSbLote <> cSLoteAnt)
				ProxDoc(dData,cLote,cSbLote,@cDoc)
				cDocAnt		:= cDoc
				cLoteAnt	:= cLote
				cSLoteAnt	:= cSbLote
				dDataAnt	:= dData
				lAtuCorr := .T.
				cSeqLan	:= StrZero(0,TamSX3("CT2_SEQLAN")[1])
			Else
				cDoc := cDocAnt
				lAtuCorr := .F.
			Endif
			cHP		:= CT2->CT2_HP
			cCCD	:= CT2->CT2_CCD
			cCCC	:= CT2->CT2_CCC
			cItemDB	:= CT2->CT2_ITEMD
			cItemCR	:= CT2->CT2_ITEMC
			cCLVLDB	:= CT2->CT2_CLVLDB
			cCLVLCR	:= CT2->CT2_CLVLCR
			nValor	:= CT2->CT2_VALOR
			cTpSald	:= CT2->CT2_TPSALD
			cCriter := CT2->CT2_CRCONV
			cRotina	:= "__CTBLC__"
			cOrigem := "__CTBLC__" + StrZero(__aCT2LC[nLanc,1],10)
			For nOutros := 1 To Len(aOutros)
				&("M->"+(aoutros[nOutros])) := &("CT2->"+(aoutros[nOutros]))
			Next
			M->CT2_ORIGEM	:= cOrigem
			M->CT2_LP	 	:= "000"
			M->CT2_MANUAL	:= "2"
			cChave 			:= "CT2->(" + CT2->(IndexKey(1)) + ")"
			M->CT2_KEY		:= &(cChave)
			aEnts := Aclone(CtbOutrEnt(.F.,"CT2"))
			aValores := {}
			For nMoedas := 1 To Len(aMoedas)
				aPeriodos := CtbPeriodos(aMoedas[nMoedas],dData,dData,.F.,.F.)
				If Empty(aPeriodos[1,1])
					Aadd(aValores,0)
				Else
					Aadd(aValores,CTBConv("9",dData,aMoedas[nMoedas],nValor))
				Endif
			Next 
			/**/
			If Empty(cHist)
				CT2->(DbSetOrder(10))
				cDocCT2  := CT2->CT2_DOC
				cSeqLCT2 := CT2->CT2_SEQLAN
				cEmpOri  := CT2->CT2_EMPORI
				cFilOri  := CT2->CT2_FILORI
				If CT2->(MsSeek(cFilCT2+dtos(dData)+cLote+cSbLote+cDocCT2+cSeqLCT2+cEmpOri+cFilOri+'01'))
					While !(CT2->(Eof())) .And. CT2->CT2_FILIAL == cFilCT2	.And.;
								CT2->CT2_DATA == dData 			.And.;
								CT2->CT2_LOTE == cLote 			.And.;
								CT2->CT2_SBLOTE == cSbLote 		.And.;
								CT2->CT2_DOC == cDocCT2			.And.;
								CT2->CT2_SEQLAN == cSeqLCT2		.And.; 
								CT2->CT2_TPSALD	==cTpSald		.And.;
								CT2->CT2_MOEDLC == '01'			.And.;
								CT2->CT2_EMPORI == cEmpOri		.And.;
								CT2->CT2_FILORI	== cFilOri						
						cHist += (CT2->CT2_HIST + CHR(13) + CHR(10))
						CT2->(DbSkip())
					EndDo
				Endif
			Endif
			If !Empty(aCtasDB)
				CtbProxLin(dData,cLote,cSbLote,cDoc,@cLinha)
				If !lCTKSXE
					cSequen := GetSx8Num("CTK","CTK_SEQUEN",,1)	
				Else
					cSequen := GetSx8Num("_CT")	
				EndIf
				M->CT2_SEQUEN := cSequen
				cSeqLan := Soma1(cSeqLan)
				aTravas := {aCtasDB[1],aCtasDB[2]}
				CtbCanGrv(aTravas,@lSldBase,@lSldCT7,@lSldCT3,@lSldCT4,@lSldCTI)
				For nMoedas := 1 To Len(aMoedas)
					aMoedLan := {{aMoedas[nMoedas]," ",aValores[nMoedas],"2",dData,aValores[nMoedas]}}
					If aValores[nMoedas] <> 0
						nRegLC := 0
						GravaLanc(dData,cLote,cSbLote,cDoc,cLinha,"3",aMoedas[nMoedas],cHP,aCtasDB[1],aCtasDB[2],cCCD,cCCC,cItemDB,cItemCR,CClVlDB,cClVlCR,;
								aValores[nMoedas],cHist,cTpSald,@cSeqLan,3,.T.,aMoedLan,cEmpAnt,cFilAnt,Val(aMoedas[nMoedas])-1,,,,,cRotina,.F.,"",aOutros,,@nRegLC,@cCodSeq,lSeqCorr,@cSeqCorr,lAtuCorr)
						lAtuCorr := .F.
						If nMoedas == 1
							CTBLCGrCV3(nRegLC,__aCT2LC[nLanc,1])
						Endif
						/**/
						CtbGravSaldo(cLote,cSbLote,cDoc,dData,"3",aMoedas[nMoedas],aCtasDB[1],aCtasDB[2],cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVlCR,aValores[nMoedas],;
									cTpSald,5,aCtasDB[1],aCtasDB[2],cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVLCR,aValores[nMoedas],"3",cTpSald,aMoedas[nMoedas],lCusto,;
									lItem,lClVL,,.T.,.F.,CT2->CT2_DTLP,,,,,lSldCT7,lSldCT3,lSldCT4,lSldCTI,,"+"/*cOperacao*/,aEnts[1],aEnts[1])
					Endif
				Next
				ConfirmSX8()
			Endif
			If !Empty(aCtasCR)
				CtbProxLin(dData,cLote,cSbLote,cDoc,@cLinha)
				If !lCTKSXE
					cSequen := GetSx8Num("CTK","CTK_SEQUEN",,1)	
				Else
					cSequen := GetSx8Num("_CT")	
				EndIf
				M->CT2_SEQUEN := cSequen
				cSeqLan := Soma1(cSeqLan)
				aTravas := {aCtasCR[2],aCtasCR[1]}
				CtbCanGrv(aTravas,@lSldBase,@lSldCT7,@lSldCT3,@lSldCT4,@lSldCTI)
				For nMoedas := 1 To Len(aMoedas)
					aMoedLan := {{aMoedas[nMoedas]," ",aValores[nMoedas],"2",dData,aValores[nMoedas]}}
					If aValores[nMoedas] <> 0
						nRegLC := 0
						GravaLanc(dData,cLote,cSbLote,cDoc,cLinha,"3",aMoedas[nMoedas],cHP,aCtasCR[2],aCtasCR[1],cCCD,cCCC,cItemDB,cItemCR,CClVlDB,cClVlCR,;
								aValores[nMoedas],cHist,cTpSald,@cSeqLan,3,.T.,aMoedLan,cEmpAnt,cFilAnt,Val(aMoedas[nMoedas])-1,,,,,cRotina,.F.,"",aOutros,,@nRegLC,@cCodSeq,lSeqCorr,@cSeqCorr,lAtuCorr)
						lAtuCorr := .F.
						If nMoedas == 1
							CTBLCGrCV3(nRegLC,__aCT2LC[nLanc,1])
						Endif
						/**/
						CtbGravSaldo(cLote,cSbLote,cDoc,dData,"3",aMoedas[nMoedas],aCtasCR[2],aCtasCR[1],cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVlCR,aValores[nMoedas],;
									cTpSald,5,aCtasCR[2],aCtasCR[1],cCCD,cCCC,cItemDB,cItemCR,cClVlDB,cClVLCR,aValores[nMoedas],"3",cTpSald,aMoedas[nMoedas],lCusto,;
									lItem,lClVL,,.T.,.F.,CT2->CT2_DTLP,,,,,lSldCT7,lSldCT3,lSldCT4,lSldCTI,,"+"/*cOperacao*/,aEnts[1],aEnts[1])
					Endif
				Next
				ConfirmSX8()
			Endif
		Endif
	Next
	For nOutros := 1 To Len(aOutAnt)
		cOutro := aOutAnt[nOutros,1]
		&(cOutro) := aOutAnt[nOutros,2]
	Next
	CT2->(RestArea(aAreaCT2))
	CT1->(RestArea(aAreaCT1))
	RestArea(aArea)
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBLCGRCV3ºAutor  ³                    ºFecha ³ 05/08/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os registros na tabela CV3 referentes aos lancamentos  º±±
±±º          ³complementares.                                             º±±
±±º          ³                                                            º±±
±±º          ³Retorno:    lRet (L) - .T. operacao feita com sucesso       º±±
±±º          ³                       .F. falha na operacao                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CTB - Lancamentos complementares                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBLCGrCV3(nRegCT2,nRegOri)
Local nCT2		:= 0
Local lRet		:= .F.

Default nRegCT2	:= 0
Default nRegOri	:= 0

If nRegCT2 <> 0
	nCT2 := CT2->(Recno())
	If nRegCT2 <> nCT2
		CT2->(dbGoTo(nRegCT2))
	Endif
	RecLock("CV3",.T.)
	CV3->CV3_FILIAL	:= xFilial("CV3")
	CV3->CV3_DTSEQ	:= CT2->CT2_DATA
	CV3->CV3_SEQUEN	:= CT2->CT2_SEQUEN      
	CV3->CV3_DC		:= CT2->CT2_DC
	CV3->CV3_LP		:= CT2->CT2_LP
	CV3->CV3_LPSEQ	:= CT2->CT2_LINHA
	CV3->CV3_KEY	:= CT2->CT2_KEY	
	CV3->CV3_DEBITO	:= CT2->CT2_DEBITO
	CV3->CV3_CREDIT	:= CT2->CT2_CREDIT
	CV3->CV3_VLR01	:= CT2->CT2_VLR01
	CV3->CV3_VLR02	:= CT2->CT2_VLR02
	CV3->CV3_VLR03	:= CT2->CT2_VLR03
	CV3->CV3_VLR04	:= CT2->CT2_VLR04
	CV3->CV3_VLR05	:= CT2->CT2_VLR05
	CV3->CV3_HIST	:= CT2->CT2_HIST
	CV3->CV3_CCC	:= CT2->CT2_CCC
	CV3->CV3_CCD	:= CT2->CT2_CCD
	CV3->CV3_ITEMC	:= CT2->CT2_ITEMC
	CV3->CV3_ITEMD	:= CT2->CT2_ITEMD
	CV3->CV3_CLVLDB	:= CT2->CT2_CLVLDB
	CV3->CV3_CLVLCR	:= CT2->CT2_CLVLCR
	CV3->CV3_MOEDLC	:= CT2->CT2_MOEDLC
	CV3->CV3_TABORI	:= "CT2"
	CV3->CV3_RECORI	:= Alltrim(Str(nRegOri))
	CV3->CV3_RECDES := Alltrim(Str(nRegCT2))
	CV3->(MsUnlock())
	If nRegCT2 <> nCT2
		CT2->(dbGoTo(nCT2))
	Endif
Endif
Return(lRet)

/*/               
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBGrvHist() ³Autor  ³ José Lucas        ³ Data ³ 13/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Históirco de alterações das Entidades e Grupo de 	  ³±±
±±³          ³ Natureza Contabil.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBGrvHist(cFilTabela,cEntidade,cCodigo,cGrupo,cTipoCampo, ³±±
±±³          ³            cCampo,cValorAnt,cValorNovo,nOpcao)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBXFUN						            				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGrvHist(cFilTabela,cEntidade,cCodigo,cGrupo,cTipoCampo,cCampo,cValorAnt,cValorNovo,nOpc)
LOCAL aArea 	 := GetArea()
LOCAL cHistorico := Space(80)                                                                                                                           
LOCAL cSequencia := ""                                    
LOCAL cTitulo    := ""                
LOCAL lGravaLog  := GetNewpar( "MV_CTBLGET" , .F. )                        

DEFAULT cGrupo   := Space(TamSX3("CTT_CUSTO")[1])                       
DEFAULT cCodigo  := Space(TamSX3("CTT_CUSTO")[1]) 
DEFAULT nOpc	 := 0

If lGravaLog                                  
	If AliasInDic("CW8")	//Verifica a existencia da tabela no Dicionario de Dados
		cSequencia := CriaVar("CW8_SEQ") 
		SX3->(DbSetOrder(2))
		SX3->(DbSeek(cCampo))
		cTitulo    := X3Titulo()                 
		cTipoCampo := SX3->X3_TIPO
		SX3->(DbSetOrder(1))
                                      
   		If cTipoCampo == "N"
			cValorAnt  := Str(cValorAnt,TamSX3(cCampo)[1],TamSX3(cCampo)[2])
			cValorNovo := Str(cValorNovo,TamSX3(cCampo)[1],TamSX3(cCampo)[2])
		ElseIf cTipoCampo == "D"
			cValorAnt  := DTOC(cValorAnt)
			cValorNovo := DTOC(cValorNovo)
		ElseIf cTipoCampo == "L"
			cValorAnt  := If(cValorAnt,".T.",".F.")
			cValorNovo := If(cValorNovo,".T.",".F.")	
		EndIf
	 
		DbSelectArea("CW8")
              
		cSequencia := CW8GetSeq(cFilTabela, cEntidade, cCodigo, cGrupo, cCampo)
        
		CW8->(DbSetOrder(1))
		If ! CW8->(DbSeek(xFilial("CW8")+cFilTabela+cEntidade+cCodigo+cGrupo+cCampo+DTOS(dDataBase)+cSequencia) )
			RecLock("CW8",.T.)
			CW8->CW8_FILIAL := xFilial("CW8")
			CW8->CW8_FILTAB := cFilTabela
			CW8->CW8_TABELA := cEntidade
			CW8->CW8_CODIGO	:= cCodigo
			CW8->CW8_GRUPO  := cGrupo
			CW8->CW8_CAMPO	:= cCampo            
			CW8->CW8_SEQ    := cSequencia
			CW8->CW8_TIPCPO := cTipoCampo                                                  
			CW8->CW8_TITULO := cTitulo
			CW8->CW8_VALANT := cValorAnt
			CW8->CW8_VALNOV := cValorNovo
			CW8->CW8_DATA   := dDataBase                    
			CW8->CW8_HORA	:= Substr(Time(),1,5)	
   		 	CW8->CW8_OPC	:= Str(nOpc,1)	
			cHistorico := __CUSERID + " - " + cUserName + " -  " + Dtoc(dDatabase) + " / " + Substr(Time(),1,5)
			cHistorico += If(nOpc==3," - Inclusão", If(nOpc==4," - Alteração",If(nOpc==0," - Indefinido"," - Exclusão") ))	//If(nOpc==3,STR0240, If(nOpc==4,STR0241,STR0242) ) 	//" - Inclusao " ### " - Alteracao " ### - Exclusao
			MSMM(CW8_HISTOR,,,cHistorico,1,,,"CW8","CW8_HISTOR")
			CW8->(MsUnLock())
		EndIf
	EndIf
EndIf			

Restarea(aArea)
Return	                            


/*/               
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CW8GetSeq() ³Autor  ³ José Lucas         ³ Data ³ 13/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obter a proxima sequencia para gravação.				 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpC:=CW8GetSeq(cFilTabela,cEntidade,cCodigo,cGrupo,cCampo)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBXFUN						            				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CW8GetSeq(cFilTabela,cEntidade,cCodigo,cGrupo,cCampo)
LOCAL aArea 		:= GetArea()
LOCAL cQuery 		:= ""
LOCAL cSequencia 	:= "000000"
Local cAlias        := ""

If Select("QRYCW8") > 0
	QRYCW8->(DbCloseArea())
EndIf      

cQuery := ""
cAlias := ""

#IFDEF TOP
	          
	cQuery := "SELECT MAX(CW8_SEQ) MAXSEQ FROM " 
	cQuery += RetSqlName("CW8") + " CW8 "
	cQuery += " WHERE"
	cQuery += " CW8_FILIAL = '" + xFilial("CW8") + "' "
	cQuery += " AND CW8_FILTAB = '" + cFilTabela + "' "
	cQuery += " AND CW8_TABELA = '" + cEntidade + "' "
	cQuery += " AND CW8_CODIGO = '" + cCodigo + "' "
	cQuery += " AND CW8_GRUPO = '" + cGrupo + "' "
	cQuery += " AND CW8_CAMPO = '" + cCampo + "' "
	cQuery += " AND CW8_DATA = '" + DTOS(dDataBase) + "' " 
	cQuery += " AND D_E_L_E_T_ = ' ' "
	 
	cQuery := ChangeQuery(cQuery)                                    
	 
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'QRYCW8', .F., .T.)
	 
	QRYCW8->(DbGoTop())                     
	IF QRYCW8->(!EOF())
	   cSequencia := QRYCW8->MAXSEQ
	ENDIF   

	QRYCW8->(DbCloseArea())
	
#ELSE
    
    cAlias := "CW8"      
    cCodigo := PadR(cCodigo,TamSX3("CW8_CODIGO")[1])
    
	dbSelectArea( cAlias )
	(cAlias)->(dbSetOrder(1)) // CW8_FILIAL + CW8_FILTAB + CW8_TABELA + CW8_CODIGO + CW8_GRUPO + CW8_CAMPO + CW8_DATA + CW8_SEQ 
   	If (cAlias)->(dbSeek( xFilial(cAlias) + cFilTabela + cEntidade + cCodigo + cGrupo + cCampo + DtoS( dDataBase )))
		Do While (cAlias)->(!Eof()) .And. (cAlias)->(CW8_FILIAL + CW8_FILTAB + CW8_TABELA + CW8_CODIGO + CW8_GRUPO + CW8_CAMPO + DtoS(CW8_DATA) ) == xFilial(cAlias) + cFilTabela + cEntidade + cCodigo + cGrupo + cCampo + DtoS(dDataBase)
    		cSequencia := (cAlias)->CW8_SEQ 
    		(cAlias)->(dbSkip())
		EndDo
	EndIf
	
#ENDIF
      
cSequencia := Soma1(cSequencia)                           

RestArea(aArea)
Return( cSequencia )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTGERAISRLºAutor  ³Marcos Hirakawa     º Data ³  05/17/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ SELECIONAR REGISTROS DE RETENÇÃO DE IMPOSTO DE RENDA       º±±
±±º          ³ DA TABELA SFE, CAMPO FE_TIPO = "R", Para gerar o arquivo   º±±
±±º          ³ XML.                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ VENEZUELA                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtGeraISRL(dDataIni,dDataFim, aA_002_1_3,lFirst)
LOCAL aSavArea   := {}
LOCAL cArqTmp    := "ISRL"
LOCAL cQuery1    := ""
LOCAL aStrQRY1   :={}
Local cRIFAGENTE := ""
LOCAL cArqtrb    := ""
LOCAL cNomIND    := ""
LOCAL cORDPAGO   := ""
LOCAL nORDPAGO   := 0
LOCAL cORDPAGO1  := ""
LOCAL nI 		 := 1         
LOCAL nPERCENT   := 0.00
LOCAL cNFISCAL   := ""
LOCAL cPERIODO   := Alltrim(aA_002_1_3[2][3]) + Alltrim(aA_002_1_3[6][3])  // ANO_MES
LOCAL nCntRec    := 0.00
LOCAL nTotalRec  := mv_par07 
LOCAL cNomFile   := ""   
LOCAL lCriaSIX   := .T.
LOCAL lCloseArq  := .T.
LOCAL cKeyTrb    := ""

DEFAULT lFirst      := .T.

If lFirst   
	If ExistBlock("ESPISRL")
		cArqTmp := ExecBlock("ESPISRL",.F.,.F.,{cArqtmp, dDataIni, dDataFim ,cPERIODO,lFirst})
		Return(cArqTmp)
	EndIf                                        

	dbSelectArea("SM0")
	cRIFAGENTE := Alltrim(M0_CGC)
	cRIFAGENTE := If(Empty(cRIFAGENTE),"00000000000",cRIFAGENTE)

	aadd(aStrQRY1,{ "RIFAGENTE" , "C", 14, 0 })
	aadd(aStrQRY1,{ "EMISSAO"   , "C", 06, 0 })
	aadd(aStrQRY1,{ "RIFSUJEITO", "C", 14, 0 })
	aadd(aStrQRY1,{ "NUMFATURA" , "C", 10, 0 })
	aadd(aStrQRY1,{ "ORDEMPAGO" , "C", 08, 0 })
	aadd(aStrQRY1,{ "CONCEITO"  , "C", 03, 0 })
	aadd(aStrQRY1,{ "VALORBASE" , "C", 17, 0 })
	aadd(aStrQRY1,{ "PERCENT"   , "C", 06, 0 })                                  
	aadd(aStrQRY1,{ "NOMARQ"	, "C", 08, 0 })					// Nome do Arquivo.

	If Select("ISRL") > 0
   		dbSelectArea("ISRL")
   		dbCloseArea()
	EndIf
	//Criar a abrir arquivo de trabalho e indice - alias ISRL
	cArqTrb := CriaTrab( aStrQRY1, .T. )
	cNomInd := ALLTRIM(cArqTrb)
	cKeyTrb := "NOMARQ + EMISSAO + RIFSUJEITO + NUMFATURA + ORDEMPAGO"

	dbUseArea( .T., "DBFCDX", cArqTrb, "ISRL", .T. ,.F. )
	If lCriaSIX                      
		cNomInd += OrdBagExt()
		dbCreateIndex(cNomInd,cKeyTRB,{|| cKeyTRB})
	EndIf	

	//Montar query e arquivo de trabalho para receber resultado da Query.
	If Select("TOPISRL") > 0
   		dbSelectArea("TOPISRL")
   		dbCloseArea()
	EndIf

	cQuery1 := "SELECT DISTINCT '" + cRIFAGENTE + "'RIFAGENTE, "
	cQuery1 += "FE_EMISSAO EMISSAO, "
	cQuery1 += "FE_ORDPAGO, "
	cQuery1 += "FE_NFISCAL, "
	cQuery1 += "FE_SERIE, "
	cQuery1 += "FE_VALBASE VALORBASE, "
	cQuery1 += "FE_ALIQ, "
	cQuery1 += "FE_CONCEPT, "
	cQuery1 += "FE_FORNECE, "
	cQuery1 += "FE_LOJA "
	cQuery1 += " FROM " + RetSqlName("SFE") + " SFE"
	cQuery1 += " WHERE SFE.FE_FILIAL = '" + xFilial("SFE") + "'"
	cQuery1 +=   " AND SFE.D_E_L_E_T_ = ' '"
	cQuery1 +=   " AND SFE.FE_TIPO='R'"
	cQuery1 +=   " AND SFE.FE_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
	cQuery1 +=   " ORDER BY SFE.FE_EMISSAO, SFE.FE_NFISCAL, SFE.FE_ORDPAGO"

	cQuery1 := ChangeQuery(cQuery1)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),"TOPISRL",.T.,.T.)
           
	TCSetField("TOPISRL","EMISSAO","D",8,0)         

	TOPISRL->(dbGoTop())

	If (Eof() .or. Bof())
   		Help(" ",1,"F3ICA3",,STR0008,1,0)//Não existe retenções geradas!
   		TOPISRL->(dbCloseArea())		//Fechar o arquivo resultado da Query
   		Return
	EndIf             

	TOPISRL->(dbGoTop())

	While ! TOPISRL->(Eof())
	
   		cNFISCAL := (AllTrim(TOPISRL->FE_SERIE) + AllTrim(TOPISRL->FE_NFISCAL) )
   	
   		If "" == cNFISCAL .or. Empty(cNFISCAL)
    		cNFISCAL:= "0"
   		Else
      		If Len(cNFISCAL) > 10
         		cNFISCAL := RIGHT(cNFISCAL,10)
      		EndIf   
   		EndIf

		cORDPAGO1:=  ALLTRIM(TOPISRL->FE_ORDPAGO)
		cORDPAGO := ""

   		If "" == cORDPAGO1 .OR. Empty(cORDPAGO1)
			cORDPAGO := "NA"
		Else	
			nORDPAGO := Len(cORDPAGO1)
			For nI := 1 To nORDPAGO
		   		If subs(cORDPAGO1, nI,1) $ "0123456789"
			   		cORDPAGO += subs(cORDPAGO1, nI,1)
		   		Endif
			Next nI
		EndIf

   		nPERCENT := STR(FE_ALIQ,6,2)
   		If SUBS( nPERCENT , 4, 3) == ".00" // 010.00
	   		nPERCENT := STR(FE_ALIQ,3,0)
   		EndIf                                                 

		SA2->(dbSetOrder(1))
		SA2->(dbSeek(xFilial("SA2")+TOPISRL->FE_FORNECE+TOPISRL->FE_LOJA))
		dbSelectArea("ISRL")
		RecLock("ISRL", .T.)
		ISRL->RIFAGENTE := ALLTRIM(TOPISRL->RIFAGENTE)
		ISRL->EMISSAO   := cPERIODO // SUBS(TOPISRL->EMISSAO,1,6)
		ISRL->RIFSUJEITO:= SA2->A2_CGC
		ISRL->NUMFATURA := cNFISCAL
		ISRL->ORDEMPAGO := cORDPAGO
		ISRL->CONCEITO  := TOPISRL->FE_CONCEPT
		ISRL->VALORBASE := alltrim(STR(TOPISRL->VALORBASE,17,2))
		ISRL->PERCENT   := ALLTRIM(nPERCENT)
		MsUnLock()

		dbSelectArea("TOPISRL")
		TOPISRL->(dbSkip())
	
	End	

	dbSelectArea("ISRL")
	ISRL->(dbGoTop())   

	nCntRec   := 0.00
	nTotalRec := mv_par07 
	cNomFile  := cNomArq   
	AADD(aNomArq,cNomFile)
                                                                                                                                                  
	ISRL->(dbSetOrder(0))                                                                                                                                                  
	ISRL->(dbGoTop())
	While ISRL->(!Eof())
		nCntRec++
		If nCntRec > nTotalRec
			nCntRec  := 1
			cNomFile := Soma1(cNomFile)
        	AADD(aNomArq,cNomFile)
        	cAliasISRL := "ISRL"
 		EndIf	
		RecLock("ISRL",.F.)
		ISRL->NOMARQ := cNomFile
		MsUnLock()
		ISRL->(dbSkip())	
	End
	//COPY TO "SENIAT.DBF"
	ISRL->(dbSetOrder(1))
	ISRL->(dbGoTop())
EndIf
Return("ISRL")        

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTCloseArq() ³ Autor ³ José Lucas		          ³ Data ³ 05.05.11	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fecha a area aberta através da função CtGeraISRL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtCloseArq(cAliasISRL,lClose)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Nome do Alias definido para area de trabalho        		    ³±±
±±³          ³ ExpL1 = Variavel de controle para fechamento da area.       		    ³±±
±±³          ³ ExpC2 = Nome do Arquivo (cNomArq).				        		    ³±±
±±³          ³ ExpL2 = Variavel de controle para apagar o arquivo de trabalho.	    ³±±
±±³          ³         Exemplo: ISRL001.xml										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTCloseArq(cAlias,lClose,cNomArq,lApaga)
Local aSaveArea := GetArea()
                               
DEFAULT lClose    := .F.
                           
If lClose
	dbSelectArea(cAlias)
	If !Empty(cNomArq) .and. lApaga .and. RecCount() == 0
		dbCloseArea()
		FErase(cNomArq)
	EndIf			
EndIf
RestArea(aSaveArea)
Return


/*/
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Fun‡„o    ³CTBOPRCND ³ Autor ³ MARCOS HIRAKAWA       ³ Data ³ 09.03.10	³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descri‡„o ³ REALIZA UMA OPERACAO ENTRE DUAS ENTIDADES DA MESMA VISAO GERENCIAL   ³±±
// ±±³          ³ E RETORNA O RESULTADO SE A CONDICAO FOR VERDADEIRA.                  ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³CTBOPRCND(cEntidade1,  cEntidade2,  cOperacao, cCondicao)             ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ array[1] Saldo Atual (com sinal)                                     ³±±
// ±±³          ³ array[2] Debito na Data                                              ³±±
// ±±³          ³ array[3] Credito na Data                                             ³±±
// ±±³          ³ array[4] Saldo Atual Devedor                                         ³±±
// ±±³          ³ array[5] Saldo Atual Credor                                          ³±±
// ±±³          ³ array[6] Saldo Anterior (com sinal)                                  ³±±
// ±±³          ³ array[7] Saldo Anterior Devedor                                      ³±±
// ±±³          ³ array[8] Saldo Anterior Credor                                       ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ Uso      ³ dentro do CTGERPLAN:                                          			³±±
// ±±³          ³ SALDO=CTBOPRCND("699","799","-",">=0")                        			³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ ExpC1, cEntidade1 = CODIGO DA 1a. ENTIDADE DA VISAO GERENCIAL.       ³±±
// ±±³          ³ ExpC2, cEntidade2 = CODIGO DA 2a. ENTIDADE DA VISAO GERENCIAL.       ³±±
// ±±³          ³ ExpC3, cOperacao   = Sintaxe da operacao:                    		   ³±±
// ±±³          ³                      Soma, subtracao, multiplicacao e divisao 		   ³±±
// ±±³          ³ ExpC4, cCondicao   = Sintaxe da condicao , referente ao resultado    ³±±
// ±±³          ³                      da cOperacao.                                	³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ exemplo  ³ CTGERPLAN          SALDO=CTBOPRCND(699,799,"-",">=0")                ³±±
// ±±³          ³ CTGERPLAN          SALDO=CTBOPRCND(699,799,"-","<0")                 ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

FUNCTION CTBOPRCND(cEntidade1, cEntidade2, cOperacao, cCondicao)
Local aSaldo    := {0,0,0,0,0,0,0,0}
Local aSaldoE01 := {0,0,0,0,0,0,0,0}
Local aSaldoE02 := {0,0,0,0,0,0,0,0}
Local nX := 0
Local cEnt01 := upper(valtype(cEntidade1))
Local cEnt02 := upper(valtype(cEntidade2))
Local cOperP := { "-", "+" , "*" , "/" , "%" }
Local lT := .T.  
Local lT1:= .T.  
Local nROper := 0
Local nLena  := 0

// ATENCAO: VARIAVEIS DE MEMORIA DEVEM SER TIPIFICADAS COMO PRIVATE PARA O FUNCIONAMENTO DA MACRO SUBSTITUICAO.
private cExpressao := ""
private aCTGERPL := {}
PRIVATE NJ := 1
PRIVATE cCond0 := ""


// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao dos parametros cCondicao!                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

cCond0 := Test_cond( alltrim(cCondicao), @lT )

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao dos parametros cOperacao!                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

if (! (empty( alltrim(cOperacao) ) )) .and. (! lT)
	if aScan(cOperP , cOperacao, 1) > 0
	   lT := .F.
	endif
endif

if lT
	Return aSaldo
endif

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao dos parametros cEntidade1 e cEntidade2 para serem caratecteres  !³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/
if cEnt01 == "N"
	cEnt01 := alltrim(str(cEntidade1,18,0))
elseif cEnt01 == "C"
	cEnt01 := alltrim(cEntidade1)
else
	cEnt01 := "" // cEntidade1 // ?
Endif	

if "" == cEnt01
	Return aSaldo
endif

if cEnt02 == "N"
	cEnt02 := alltrim(str(cEntidade2,18,0))
elseif cEnt02 == "C"
	cEnt02 := alltrim(cEntidade2)
else
	cEnt02 := "" // cEntidade2 // ? 
Endif	

if "" == cEnt02
	Return aSaldo
endif


// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Na FUNCAO GetSldEnt, retornar o array! nTpSaldo = 0 .   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

// CARREGA SALDOS DA ENTIDADE 01 cEntidade1 - cEnt01
IF !Empty(cEnt01)
	aSaldoE01 := GetSldEnt(cEnt01 , /* cCodVis */ , /* cOrdVis*/ , 0 /* nTpSaldo: 0-> Retornar o array */ , /* cArqTmp*/  )
ENDIF

// CARREGA SALDOS DA ENTIDADE 02 cEntidade2 - cEnt02
IF !Empty(cEnt02)
	aSaldoE02 := GetSldEnt(cEnt02 , /* cCodVis */ , /* cOrdVis*/ , 0 /* nTpSaldo: 0-> Retornar o array */ , /* cArqTmp*/  )
ENDIF


// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REALIZA OPERACAO cOperacao ENTRE SALDOS DAS ENTIDADES 01 E 02³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

nLena  := Len(aSaldo)

For nX :=1 to nLena
   nROper := 0
   do case
   case cOperacao == "-"
	   nROper := round( aSaldoE01[nX] - aSaldoE02[nX] ,2)
   case cOperacao == "+"
	   nROper := round( aSaldoE01[nX] + aSaldoE02[nX] ,2)
   case cOperacao == "*"
	   nROper := round( aSaldoE01[nX] * aSaldoE02[nX] ,2)
   case cOperacao == "/"
      if aSaldoE02[nX] <> 0
		   nROper := round( aSaldoE01[nX] / aSaldoE02[nX] ,2)
		endif   
   case cOperacao == "%"
      if aSaldoE02[nX] <> 0
		   nROper := round( aSaldoE01[nX] / aSaldoE02[nX] * 100 ,2)
		endif   
	endcase   
 	aSaldo[nX] := nROper
Next nX

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATUALIZADO VALOR DE RETORNO EM FUNCAO DO ATENDIMENTO DA CONDICAO  cCond0 / cCondicao                          ³
//³ATENCAO: VARIAVEIS DE MEMORIA DEVEM SER TIPIFICADAS COMO PRIVATE PARA O FUNCIONAMENTO DA MACRO & SUBSTITUICAO.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/
nLena  := Len(aSaldo)
aCTGERPL:= Aclone(aSaldo)
NJ := 1 
DO WHILE NJ <= nLena
	cExpressao := "aCTGERPL[NJ] " + cCond0 
	aCTGERPL[nJ] := IIF(&cExpressao, (aCTGERPL[nJ]), 0)
   NJ++
ENDDO

Return (aCTGERPL)

// /*/
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Fun‡„o    ³CTBVLRCND ³ Autor ³ MARCOS HIRAKAWA       ³ Data ³ 09.03.10	³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descri‡„o ³ RETORNA O VALOR DE UMA ENTIDADE EM FUNCAO DO TESTE LOGICO APLICADO   ³±±
// ±±³          ³ AO VALOR DE UMA SEGUNDA ENTIDADE.                                    ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³CTBVLRCND(cEntidade1, cCondicao, cEntidade2)                          ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ array[1] Saldo Atual (com sinal)                                     ³±±
// ±±³          ³ array[2] Debito na Data                                              ³±±
// ±±³          ³ array[3] Credito na Data                                             ³±±
// ±±³          ³ array[4] Saldo Atual Devedor                                         ³±±
// ±±³          ³ array[5] Saldo Atual Credor                                          ³±±
// ±±³          ³ array[6] Saldo Anterior (com sinal)                                  ³±±
// ±±³          ³ array[7] Saldo Anterior Devedor                                      ³±±
// ±±³          ³ array[8] Saldo Anterior Credor                                       ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ Uso      ³ dentro do CTGERPLAN:                                          			³±±
// ±±³          ³ SALDO=CTBVLRCND(801,">=0",828)                               			³±±
// ±±³          ³ se o saldo da celula "801" (cEntidade1)  da visao gerencial          ³±±
// ±±³          ³ e' ">=0" (cCondicao) , entao o saldo da celula "828" (cEntidade2)    ³±±
// ±±³          ³ da visao gerencial recebera' o saldo do "801", senao 0 (Zero).    	³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ ExpC1, cEntidade1 = CODIGO DA 1a. ENTIDADE DA VISAO GERENCIAL.       ³±±
// ±±³          ³ ExpC2, cCondicao  = Sintaxe da condicao.                             ³±±
// ±±³          ³ ExpC3, cEntidade2 = CODIGO DA 2a. ENTIDADE DA VISAO GERENCIAL,       ³±±
// ±±³          ³                      QUE PODERA'RECEBER O VALOR DA 1a. ENTIDADE.     ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³ exemplo  ³ CTGERPLAN          SALDO=CTBVLRCND(801,">=0",828)                    ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
// /*/

FUNCTION CTBVLRCND(cEntidade1, cCondicao, cEntidade2)
Local aSaldo	 := {0,0,0,0,0,0,0,0}
Local aSaldoE01 := {0,0,0,0,0,0,0,0}
Local aSaldoE02 := {0,0,0,0,0,0,0,0}
Local nX		:= 0
Local cEnt01 := upper(valtype(cEntidade1))
Local cEnt02 := upper(valtype(cEntidade2))
Local lT := .T.  
Local nROper := 0
Local nLena  := 0


// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATENCAO: VARIAVEIS DE MEMORIA DEVEM SER TIPIFICADAS COMO PRIVATE PARA O FUNCIONAMENTO DA MACRO SUBSTITUICAO.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/
private cExpressao := ""
private aCTGERVL := {}
PRIVATE NJ:=1
private cCond0 := ""

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao dos parametros cCondicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

cCond0 :=  Test_cond( alltrim(cCondicao) , @lT )

if lT
	Return aSaldo
endif

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificacao dos parametros cEntidade1 e cEntidade2 para serem caratecteres!³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

if cEnt01 == "N"
	cEnt01 := alltrim(str(cEntidade1,18,0))
elseif cEnt01 == "C"
	cEnt01 := alltrim(cEntidade1)
else
	cEnt01 := "" // cEntidade1 // ?
Endif	

if ( ("" == cEnt01) .OR. (empty(cEnt01)) )
	Return aSaldo
endif

if cEnt02 == "N"
	cEnt02 := alltrim(str(cEntidade2,18,0))
elseif cEnt02 == "C"
	cEnt02 := alltrim(cEntidade2)
else
	cEnt02 := "" // cEntidade2 // ? 
Endif	

if ( ("" == cEnt02) .OR. (empty(cEnt02)) )
	Return aSaldo
endif

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Na GetSldEnt, retornar o array! nTpSaldo = 0 .   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

// CARREGA SALDOS DA ENTIDADE 01 cEntidade1 - cEnt01
IF !Empty(cEnt01)
	aSaldoE01 := GetSldEnt(cEnt01, /* cCodVis */ , /* cOrdVis*/ , 0 /* nTpSaldo Retornar o array */ , /* cArqTmp*/  )
ENDIF

// CARREGA SALDOS DA ENTIDADE 02 cEntidade2 - cEnt02
IF !Empty(cEnt02)
	aSaldoE02 := GetSldEnt(cEnt02, /* cCodVis */ , /* cOrdVis*/ , 0 /* nTpSaldo Retornar o array */ , /* cArqTmp*/  )
ENDIF

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DEFINE O VALOR DO RETORNO EM FUNCAO DA CONDICAO                                                               ³
//³ ATENCAO: VARIAVEIS DE MEMORIA DEVEM SER TIPIFICADAS COMO PRIVATE PARA O FUNCIONAMENTO DA MACRO SUBSTITUICAO.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/
nLena  := Len(aSaldoE01)
aCTGERVL:= Aclone(aSaldoE01)
NJ:=1
Do while NJ <= nLena
	//	aSaldo[nX] := IIF(aSaldoE01[nX] <|CONDICAO|>,aSaldoE02[nX],0)
	cExpressao := "aCTGERVL[NJ] " + cCond0
	aCTGERVL[nJ] := IIF(&cExpressao, aSaldoE02[nJ], 0)
	NJ++
Enddo

Return (aCTGERVL)


// /*/
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
// ±±³Fun‡„o    ³Test_cond ³ Autor ³ MARCOS HIRAKAWA       ³ Data ³ 09.03.10	         ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Descri‡„o ³ Verifica o conteudo e sintaxe da condicao cCond0.                    ³±±
// ±±³          ³ Se for condicao valida, retorna .F. no parametro lT                  ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Sintaxe   ³Test_cond( cCond0, @lT )                                              ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Retorno   ³ cCond2 : Sintaxe da condicao SEM ESPACOS                             ³±±
// ±±³          ³ @lT : .T. se cCond2 e' vazio                                         ³±±
// ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
// ±±³Parametros³ ExpC1, cCond0 = Sintaxe da condicao.                                 ³±±
// ±±³          ³ ExpL2, @lT    = variavel logica para indicar que cCond0 e' vazio.    ³±±
// ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
// ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
// */

static Function Test_cond( cCond0, lVazio )
local nLena
local nX
local lT1
local cCond1 := ""
local cCond2 := ""

Default lVazio := .T.

// /*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retirar espacos do cCondicao e concatenar caratere por caractere.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// ENDDOC*/

if (! ( empty( cCond0 ) )) .and. ( "" <> cCond0 )
   nLena := len( cCond0 )
   for nX := 1 to nLena
     cCond1 :=  upper(alltrim(subs(cCond0,nX,1)))
     lT1:= .F.
     if (!empty ( cCond1) ) .and. ( cCond1 <> " " )
        if cCond1 $ "<>=!#.()"
           lT1:= .T.
        elseif cCond1 $ "0123456789"
	        lT1:= .T.
        elseif cCond1 $ "|.AND.|.OR.|" 
				lT1:= .T.        
        else
				lT1:= .F.
        endif   
	  endif   
     cCond2 += iif( lT1 , cCond1, "")
   Next nX
   lVazio := .F. 
endif
return ( cCond2 )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtEQUF101 ºAutor  ³Marcos Hirakawa     º Data ³  06/23/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gerador XML do Formulario 101 de Equador .                 º±±
±±º          ³ Declaracao de Imposto de Renda                             º±±
±±º          ³ Trabalha com o arquivo EQU_F101.INI                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ dDataIni = Data Inicial para CTGERPLAN.                    º±±
±±º          ³ dDataFim = Data Final   para CTGERPLAN.                    º±±
±±º          ³ aArr4 = Array com a respostas do EQU_F101.INI, que         º±±
±±º          ³         e' o aArrT[4] /_atotal[4] do EQU_F101.INI          º±±
±±º          ³ aArr4[01] = ano da declaracao do Imposto de Renda. 102     º±±
±±º          ³ aArr4[02] = Número de Formulario que Substituye. 104       º±±
±±º          ³ aArr4[03] = RUC del Identificacion del Sujeto Pasivo. 201  º±±
±±º          ³ aArr4[04] = Razao o Denominacion Social. 202               º±±
±±º          ³ aArr4[05] = Expediente                 . 203               º±±
±±º          ³ aArr4[06] = CEDULA IDENTIDADE / 198                        º±±
±±º          ³             PASAPORTE REPRESETANTE LEGAL 198               º±±
±±º          ³ aArr4[07] = RUC CONTADOR - 199                             º±±
±±º          ³ aArr4[08] = Codigo Visao Contabil                          º±±
±±º          ³ aArr4[09] = Moneda                                         º±±
±±º          ³ aArr4[10] = Tipo de Saldo                                  º±±
±±º          ³ aArr4[11] = Codigo Quadro Contabil                         º±±
±±º          ³                                                            º±±
±±º          ³ aArrT = Array _atotal do EQU_F101.INI                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION CtEQUF101( dDataIni, dDataFim,  aArr4 , aArrT) // 
Local aArea0  := GetArea()
Local cArqTmp := "" 
Local cALIASTmp := "F101"
Local cCont := ""
Local cContA:= ""
LOCAL cArqtrb
LOCAL cNomIND
LOCAL nI := 1         
LOCAL nJ := 1
LOCAL lEnd := .F.
LOCAL CSALDOS := aArr4[10]  // aArr4[8] 
LOCAL aSetOfBook
Local cFL101 := ( cALIASTmp + GetDbExtension() )
/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³// VETORES COM CONTEUDO DE CARACTERES DO FORMULARIO 101                                                   ³
//³// {PAINEL001} = aArr4 /  aArrT[4] / _atotal[4]                                                           ³
//³// {OBJ001;004}2010 // 102 ano da declaracao do Imposto de Renda                                          ³
//³// {OBJ002;060}     // 104 NUMERO FORMULARIO SUBSTITUTO                                                   ³
//³// {OBJ003;060}     // 201 RUC SUJETO PASSIVO //                                                          ³
//³// {OBJ004;060}     // 202 RAZAO TESTE SOCIAL // Razao o Denominacion Social                              ³
//³// {OBJ005;060}     // 203 Expediente                                                                     ³
//³// {OBJ006/09;060}     // 198 CEDULA IDENTIDADE / PASAPORTE REPRESETANTE LEGAL                               ³
//³// {OBJ007/10;060}     // 199 RUC CONTADOR //                                                                ³
//³// {OBJ008/06;003}011  // Codigo Visao Contabil                                                              ³
//³// {OBJ009/07;002}01   // Moneda                                                                             ³
//³// {OBJ010/08;002}1    // Tipo de Saldo                                                                      ³
//³// {OBJ011/11;002}1    // Codigo Quadro Contabil                                                                      ³
//³//  ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³// (PRE) aAdd(_aTotal[17],"102")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"104")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"198")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"199")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"201")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"202")                                                                          ³
//³// (PRE) aAdd(_aTotal[17],"203")                                                                          ³
//³//  ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³//                                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

aSetOfBook	:= CTBSetOf( aArr4[08] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario com o  CTGerPlan         		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
	CTGerPlan(oMeter,oText,oDlg,@lEnd,@cArqTmp,;
			dDataIni,; // dDataIni
			dDataFim,; // dDataFim
			"",; // 08-cAlias
			"",; // 09-cIdent
			"",; // 10-cContaIni
			Repl( "Z", Len( CT1->CT1_CONTA )),; // 11-cContaFim
			"",; // 12-cCCIni
			Repl( "Z", Len(CTT->CTT_CUSTO)),; // 13-cCCFim
			"",; // 14-cItemIni 
			Repl("Z", Len(CTD->CTD_ITEM)),; // 15-cItemFim
			"",; // 16-cClvlIni
			Repl("Z", Len(CTH->CTH_CLVL)),; // 17-cClvlFim
			aArr4[09],;  // 18- MOEDA 
			cSaldos,; // 19-cSaldos 
			aSetOfBook,; // 20-aSetOfBook
			Space(2),; // 21-cSegmento 
			Space(20),; // 22-cSegIni
			Repl("Z", 20),; // 23-cSegFim
			Space(30) /* 24-cFiltSegm */ ,;
			/*25 lNImpMov */,;
			/*26 lImpConta */,;
			/*27 nGrupo */,;
			/*28 cHeader */,;
			/*29 lImpAntLP */,;
			dDataFim /*30 dDataLP */,;
			/*31 nDivide */,;
			.T. /*32-lVlrZerado */ ,; // 
			/*33 cFiltroEnt */,;
			/*34 cCodFilEnt */,;
			/*35 cSegmentoG */,;
			/*36 cSegIniG */,;
			/*37 cSegFimG */,;
			/*38 cFiltSegmG */,;
			/*39 lUsGaap */,;
			/*40 cMoedConv */,;
			/*41 cConsCrit */,;
			/*42 dDataConv */,;
			/*43 nTaxaConv */,;
			/*44 aGeren */,;
			/*45 lImpMov */,;
			/*46 lImpSint */,;
			/*47 cFilUSU */,;
			/*48 lRecDesp0 */,;
			/*49 cRecDesp */,;
			/*50 dDtZeraRD */,;
			/*51 lImp3Ent */,;
			/*52 lImp4Ent */,;
			/*53 lImpEntGer */,;
			/*54 lFiltraCC */,;
			/*55 lFiltraIt */,;
			/*56  lFiltraCV */,;
			aArr4[09],;  // /*57 - cMoedaDsc*/
			lMovPeriodo:=.F.,; // 58-lMovPeriodo
			/*59 aSelFil */,;
			/*60 dDtCorte */,;
			.T.,; // 61-lPlGerSint
			.F.,; // 62-lConsSaldo  = Consolida saldo ? Padrao .F.
			/* 63-lCompEnt    = Consolida saldo entre entidades? Padrao .F. */,; 
			/*64 cArqAux = Arquivo auxiliar permitindo a recursividade */,;
			/*65-lUsaNmVis = Usa nome da visao gerencial ? Padrao .F. */,;
			/*66-cNomeVis = Nome da visao gerencial (retorno, passar por ref.)*/,;
			/*67-lCttSint = Indica se imprime ou não C.Custo Sintéticos */,;       
			.F.,; // 68-lTodasFil  = Todas Filiais ? Padrao .F.			
			aArr4[11] /*69 Codigo quadro Contabil. */ )},; // Codigo quadro Contabil.
			 STR0010,;//"Criando Arquivo Temporario"
			STR0011)//"DEMONSTRACAO DE RESULTADOS"

dbSelectArea("cArqTmp")
if 'ORD' $ UPPER(INDEXKEY())
   DBSETORDER(1) // ORDEM POR CONTA
ENDIF
dbGoTop()
DO WHILE .NOT. ("cArqTmp")->(EOF())
   nI := 1
   cContA := subs( (alltrim( ("cArqTmp")->CONTA ) + space(3)), 1, 3)
   cCont  := ""
   IF cContA == "102" // ano 
      nJ := 01
   ELSEIF cContA == "104" // NUMERO FORMULARIO SUBSTITUTO
      nJ := 02
   ELSEIF cContA == "198" // CEDULA IDENTIDADE / PASAPORTE REPRESETANTE LEGAL
      nJ := 06
   ELSEIF cContA == "199" // RUC CONTADOR 
      nJ := 07
   ELSEIF cContA == "201" // RUC SUJETO PASSIVO
      nJ := 03
   ELSEIF cContA == "202" // Razao o Denominacion Social
      nJ := 04
   ELSEIF cContA == "203" // Expediente
      nJ := 05
   ELSEIF cContA == "828" // Auxiliar do calculo
      nJ := -2
   ELSEIF cContA $ "|100|200|800|920|928|" // Auxiliar do calculo
      nJ := -1
   Else   
      nJ := 0
   endif

   IF nJ > 0
   	cCont := IiF( "" == ALLTRIM(aArr4[nJ]), "" , ALLTRIM(aArr4[nJ]) )
		/*BEGINDOC
   	if nJ == 4   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cuidado com o preenchimento do campo 202, aArr4[4], razao social!              ³
			//³Pois sera' a unica linha XML que tem o conteudo com tags"<>" iniciais e finais.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	cCont := ('<' + cCont + '>') 
	   endif	
		ENDDOC*/
   elseIF nJ == 0
      cCont := alltrim(str( ( ("cArqTmp")->SALDOATU ) , 18,2))
   endif	

	DO WHILE .T. .AND. nI <= 1000
      IF RecLock( "cArqTmp", .f. )
	      IF nJ >= 0 .and. "" <> cCont
	         ("cArqTmp")->DESCCTA := cCont
	      ELSE 
	         DBDELETE()
	      ENDIF   
         EXIT
      ENDIF   
      INKEY(.5)
      nI++ 
   ENDDO
	("cArqTmp")->(dbCommit())
	("cArqTmp")->(MsUnlock())
   IF nI > 1000
      // ERRO!
      __Quit()
   ENDIF
   ("cArqTmp")->(DBSKIP())
ENDDO
dbSelectArea("cArqTmp")
// If flock()
//		__DBPack()
// Endif	
dbGoTop()

IF Select("F101") > 0
   DbSelectArea("F101")
   dbCloseArea()   
Endif
IF FILE( cFL101 ) // FILE("F101.DBF")
   FErase( cFL101 )
ENDIF

COPY TO (cFL101)

DbSelectArea("cArqTmp")
dbCloseArea()

If Select("cArqTmp") == 0
 	FErase(cArqTmp+GetDBExtension())
 	FErase(cArqTmp+OrdBagExt())
EndIF

// dbUseArea ( .T. /*[ lNew]*/, "LOCAL" /*[ cRdd]*/, "F101" /*[ cArq]*/, cALIASTmp /*[ cAlias]*/, .T. /*[ lShare]*/, .F. /*[ lReadOnly]*/ )
dbUseArea ( .T. /*[ lNew]*/, __LocalDriver /*[ cRdd]*/, (cFL101) /*[ cArq]*/, cALIASTmp /*[ cAlias]*/, .T. /*[ lShare]*/, .F. /*[ lReadOnly]*/ )

DbSelectArea(cALIASTmp)
dbGoTop()

RETURN (cALIASTmp)     

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBValidAt ³ Autor ³ WAGNER MONTENEGRO     ³ Data ³ 28.04.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida as Atividades Complementares                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTBValidAt(cDBCR,nRotina)             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aAtivCT1,aAtivCTD,aAtivCTH,aAtivCTT         				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Debito ou Credito "DB" / "CR"                      ³±±
±±³          ³ ExpC2 = 1 ou 2 (1=Chamada por CTBA101)                     ³±±
±±³          ³                (2=Chamada por CTBA105)                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ANALISTA          * ALTERAÇÕES                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±± Danilo Dias    * Incluido Parâmetros:                                  ³±±
±± 			      *    cConta  = Número da Conta Contábil (CT1)           ³±±
±± 			      *    cCusto  = Número da Centro de Custo (CTT)          ³±±
±± 			      *    cItem   = Número do Item Contábil (CTD)            ³±±
±± 			      *    cClasse = Número da Classe de Valor (CTH)          ³±±
±± 			      * Tratamento para validar se existe Atividade ativada   ³±±
±± 			      * e obrigatória sem preenchimento no lançamento.        ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBValidAT( cDBCR, nRotina, cConta, cCusto, cItem, cClasse )    

Local cAliasCT2 := If( nRotina == 1, "M->", "TMP->" ) //SE ROTINA 1=CTBA101 2=CTBA105
Local lRet      := .T.
Local cEntidade := ""
Local cAlias    := ""
Local aGenerico := {}

//Controle de Loop
Local ni
Local nj
Local nf

aSaveArea:= GetArea()
       
If __lAtivComp == NIL
	// Carrega os campos de atividade complementar do SX3
	CtbLoadAcAt(cAliasCT2,cDBCR)
EndIf

//RESETA ARRAY RECEBIDO DAS ROTINAS E PREENCHE COM O CACHE JÁ CARREGADO
aAtivCT1  := Iif( _aAtivCT1==NIL, {}, _aAtivCT1 ) 
aAtivCTT  := Iif( _aAtivCTT==NIL, {}, _aAtivCTT )
aAtivCTD  := Iif( _aAtivCTD==NIL, {}, _aAtivCTD )
aAtivCTH  := Iif( _aAtivCTH==NIL, {}, _aAtivCTH )

//Valida preenchimento de informações complementares obrigatórias    
If ( lRet )
	For nj := 1 To 4
		If ( nj == 1 )
			cAlias    := "CT1"
	   		nf        := Len( aAtivCT1 )
	   		cEntidade := cConta   
	   		aGenerico := AClone( aAtivCT1 )
	  	ElseIf ( nj == 2 )
	  		cAlias    := "CTD"
	   		nf        := Len( aAtivCTD )
	   		cEntidade := cItem
	   		aGenerico := AClone( aAtivCTD )		
		ElseIf ( nj == 3 )
			cAlias    := "CTH"
	   		nf        := Len( aAtivCTH )
	   		cEntidade := cClasse         
	   		aGenerico := AClone( aAtivCTH )
	 	ElseIf ( nj == 4 )   
	 		cAlias    := "CTT"
	   		nf        := Len( aAtivCTT ) 
	   		cEntidade := cCusto          
	   		aGenerico := AClone( aAtivCTT )
	   	Else
	   		cEntidade := ""
	   		aGenerico := {}
	   		nf        := 0
	  	EndIf
	  	
	  	If ( lRet ) .And. ( !Empty( cEntidade ) )
	  		(cAlias)->(dbSetOrder(1))
		  	If ( cAlias )->( dbSeek( xFilial(cAlias) + cEntidade ) )		  	
				For ni := 1 To nf
					If ( Val(&(aGenerico[ni][1])) == 1 ) .And. ( Val(&(aGenerico[ni][2])) == 1 )
						If ( Empty( &(aGenerico[ni][3]) ) )
							Help( " ", 1, "P" + aGenerico[ni][3] )
							lRet := .F.
							Exit
						EndIf
					EndIf
				Next
			EndIf
		EndIf
	Next
EndIf

RestArea(aSaveArea) 

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbCache  ºAutor  ³Microsiga           º Data ³  06/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CtbCache(nCache)

Local lRet := .F.    

If 		nCache == 1
	lRet := Eval(_baDtComp)
ElseIf nCache == 2
	lRet := Eval(_baDtInUse)
ElseIf nCache == 3
	lRet := Eval(_bCtbAmarra)
ElseIf nCache == 4
	lRet := Eval(_bCtbPosic)
ElseIf nCache == 5
	lRet := Eval(_baCtbMInUse)
ElseIf nCache == 6
	lRet := Eval(_baCtbDtInUse)
ElseIf nCache == 7
	lRet := Eval(_baCtbValidDt)
ElseIf nCache == 8
	lRet := Eval(_bEntdBloq)
ElseIf nCache == 9
	lRet := Eval(_bPerCache)
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbCacheIsºAutor  ³Microsiga           º Data ³  06/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CtbCacheIs(nCache)
If __lCacheIs == Nil
	__lCacheIs := ( GetNewPar( "MV_CTBCACH" , "1" ) == "1" )   //"0"=Nao Trabalha com Cache "1"=Trabalha com Cache
EndIf
Return(__lCacheIs)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTDom623  ºAutor  ³Alvaro Camillo Neto º Data ³  17/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona registro para o arquivo magnetico da Republica   º±±
±±º          ³ Dominicana ISR623.INI                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rep Dominicana                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function CTDom623(cConceito,cTipoRet,lFirst,dDataFech)
Local cArqTmp := ""
Local cQuery  := "" 
Local cArqQry := GetNextAlias()
Local aCampos := {}
Local aArea   := GetArea() 
Local aAreaSM0:= SM0->(GetArea())
Local dDataIni:= Stod("")
Local dDataFim:= Stod("")
Local nNumMax := 0 
Local nContReg:= 0  
Local cArqAux := "ISR623" 
Local cDest	  := ""
Local cExt	  := ""	
Local nContArq:= 1


Default cConceito := "00000007"
Default cTipoRet  := "R" 
Default lFirst    := .T.

lArqXML := .F.  

If lFirst
	_dFechDom := dDataFech	 
Else
	dDataFech := _dFechDom
	Return(cArqAux) 
EndIf 

Pergunte("CTBA950",.F.)

dDataIni:= MV_PAR01
dDataFim:= MV_PAR02
nNumMax := MV_PAR07

aadd(aCampos,{ "RNCENTIDAD", "C", Len(SM0->M0_CGC), 0 })
aadd(aCampos,{ "PERIODRET" , "C", 06, 0 })
aadd(aCampos,{ "DATARET"   , "D", 08, 0 })
aadd(aCampos,{ "VALOR"     , "N", 14, 2 })
aadd(aCampos,{ "NUMREF"    , "C", 20, 0 })
aadd(aCampos,{ "TIPREF"    , "C", 19 , 0 })
aadd(aCampos,{ "NOM_BANCO" , "C", TamSX3("A6_NOME")[1], 0 })   
AADD(aCampos,{ "NOMARQ"		, "C",30, 0 }) // Nome do Arquivo.   
AADD(aCampos,{ "DATFECH"   , "D",08, 0 }) // Nome do Arquivo.   

cQuery  += " SELECT " + CRLF 
cQuery  += "     FE_EMISSAO, " + CRLF 
cQuery  += "     A2_CGC, " + CRLF 
cQuery  += "     A6_NOME, " + CRLF 
cQuery  += "     FE_NUMREF, " + CRLF 
cQuery  += "     FE_TIPREF, " + CRLF 
cQuery  += "     FE_RETENC " + CRLF 
cQuery  += "  FROM "+RetSQLName("SFE")+" SFE " + CRLF 
cQuery  += " LEFT JOIN "+RetSQLName("SA2")+" SA2 ON " + CRLF 
cQuery  += "     A2_FILIAL = '"+xFilial("SA2")+"' AND " + CRLF 
cQuery  += "     A2_COD = FE_FORNECE AND " + CRLF 
cQuery  += "     A2_LOJA = FE_LOJA AND " + CRLF 
cQuery  += "     SA2.D_E_L_E_T_ = '' " + CRLF 
cQuery  += " LEFT JOIN "+RetSQLName("SA6")+" SA6 ON " + CRLF 
cQuery  += "     A6_FILIAL = '"+xFilial("SA6")+"' AND " + CRLF 
cQuery  += "     A6_COD = FE_BANCO AND " + CRLF 
cQuery  += "     A6_AGENCIA = FE_AGENCIA AND " + CRLF 
cQuery  += "     A6_NUMCON = FE_NUMCON AND " + CRLF 
cQuery  += "     SA6.D_E_L_E_T_ = '' " + CRLF 
cQuery  += " WHERE " + CRLF
cQuery  += "    FE_FILIAL = '"+xFilial("SFE")+"' AND  " + CRLF  
cQuery  += "    FE_EMISSAO >= '"+DtoS(dDataIni)+"' AND  " + CRLF 
cQuery  += "    FE_EMISSAO <= '"+DtoS(dDataFim)+"' AND " + CRLF 
cQuery  += "    FE_TIPO = '"+cTipoRet+"' AND " + CRLF 
cQuery  += "    FE_CONCEPT = '"+cConceito+"' AND  " + CRLF 
cQuery  += "    SFE.D_E_L_E_T_ = '' " + CRLF 
cQuery  += " ORDER BY FE_EMISSAO "  + CRLF 
cQuery := ChangeQuery(cQuery )

If Select(cArqQry) > 0
	(cArqQry)->(dbCloseArea())
EndIf

dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cArqQry , .T. , .F.) 

TCSetField( cArqQry, "FE_RETENC", "N", TamSX3("FE_RETENC")[1], TamSX3("FE_RETENC")[2] )
TCSetField( cArqQry, "FE_EMISSAO", "D" )

DbSelectArea(cArqQry)
(cArqQry)->(dbGoTop())

SM0->(dbSetOrder(1))
SM0->(dbSeek( cEmpAnt + cFilAnt ))
SplitPath(cNomArq,,,@cDest,@cExt)
cNomArq  := Alltrim(cDest + "_" + Alltrim(SM0->M0_CGC) + cExt)
cNomFile := cNomArq   
AADD(aNomArq,cNomArq)

If (cArqQry)->(!EOF()) 
	
	If Select(cArqAux) > 0 
		dbSelectArea(cArqAux)
		dbCloseArea()
	EndIf 
	
	cArqTmp := CriaTrab(aCampos, .T.)
	dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
	DbSelectarea(cArqAux)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave  := "NOMARQ+DTOS(DATARET)"
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0009))//"Selecionando Registros..."
	 
	While (cArqQry)->(!EOF())
		nContReg++
		If nContReg > nNumMax
			nContReg  := 1
			nContArq++
			SplitPath(cNomArq,,,@cDest,@cExt)
			cNomFile := Alltrim(cDest)+"_"+cValToChar(nContArq)+cExt
			AADD(aNomArq,cNomFile)
	    EndIf
		RecLock(cArqAux,.T.)
		(cArqAux)->RNCENTIDAD	:= (cArqQry)->A2_CGC
		(cArqAux)->PERIODRET	:= StrZero(Month((cArqQry)->FE_EMISSAO),2) + cValToChar(Year((cArqQry)->FE_EMISSAO))
		(cArqAux)->DATARET		:= (cArqQry)->FE_EMISSAO
		(cArqAux)->VALOR		:= (cArqQry)->FE_RETENC
		(cArqAux)->NUMREF		:= (cArqQry)->FE_NUMREF
		(cArqAux)->TIPREF		:= IIF( (cArqQry)->FE_TIPREF == '1',"Cheque","Transferencia" )
		(cArqAux)->NOM_BANCO	:= (cArqQry)->A6_NOME 
		(cArqAux)->NOMARQ 		:= cNomFile
		MsUnlock()
		(cArqQry)->(dbSkip())
	EndDo
	(cArqAux)->(DBGOTOP())
Else
	cArqAux := ""
EndIf

RestArea(aAreaSM0)
RestArea(aArea)
Return (cArqAux)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTGera609  ³ Autor ³ Pequim					   ³ Data ³ 29.04.11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para gerar o arquivo de trabalho das retencoes de ISR³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTGera609(dDtIni,dDtFin)             					  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cArqTmp										        				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Republica Dominicana                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data inicial do periodo para selecao de dados      ³±±
±±³          ³ ExpC2 = Data final do periodo para selecao de dados        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtGera609(cConceito,cTipoRet,lFirst,dDataFech)
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea())
Local cArqAux	:= "ISR609"
Local cArqTmp	:= ""
Local cQuery	:= ""
Local cAliasQry:= GetNextAlias()     
Local aCampos	:= {}
Local nTamFor	:= TAMSX3("FE_FORNECE")[1]
Local nTamLoj	:= TAMSX3("FE_LOJA")[1]
Local nTamRNC	:= Len(SM0->M0_CGC)
Local cDest		:= ""
Local cExt		:= ""	
Local nContArq	:= 1
Local nNumMax	:= 0 
Local nContReg	:= 0  
//Local cNomeArq := ""  
Local cAnoMes	:= ""

Default cConceito := "00000001"
Default cTipoRet  := "R" 
Default lFirst    := .T.

lArqXML := .F.  

If lFirst
	_dFechDom := dDataFech	 
Else
	dDataFech := _dFechDom
	Return(cArqAux) 
EndIf 

Pergunte("CTBA950",.F.)

dDataIni:= MV_PAR01
dDataFim:= MV_PAR02
nNumMax := MV_PAR07

//---------------------------------------------------------------------------------------------------
//Estrutura do TRB
aadd(aCampos, { "RNCAGENT  ", "C", nTamRnc, 0 } )
aadd(aCampos, { "PERIODO   ", "C", 06     , 0 } )
aadd(aCampos, { "FORNECE   ", "C", nTamFor, 0 } )
aadd(aCampos, { "LOJA      ", "C", nTamLoj, 0 } )
aadd(aCampos, { "RAZAOSOC  ", "C", 30     , 0 } )
aadd(aCampos, { "TIPOSERV  ", "C", 02     , 0 } )
aadd(aCampos, { "DATAFACT  ", "D", 08     , 0 } )
aadd(aCampos, { "DATACERT  ", "D", 08     , 0 } )
aadd(aCampos, { "VALISR    ", "N", 12     , 2 } )
aadd(aCampos, { "VALNOTA   ", "N", 12     , 2 } )
aadd(aCampos, { "NOMARQ    ", "C", 50     , 0 } ) 

//---------------------------------------------------------------------------------------------------
//Criar TRB
If Select(cArqAux) > 0 
	dbSelectArea(cArqAux)
	dbCloseArea()
EndIf

cChave  := "NOMARQ+DTOS(DATACERT)+FORNECE+LOJA"
cArqTmp :=CriaTrab(aCampos)
dbUseArea( .T.,, cArqTmp, cArqAux, NIL, .F. )

cIndex := CriaTrab(nil,.f.)
IndRegua(cArqAux,cIndex,cChave,,,"Selecionando Registros...")


//---------------------------------------------------------------------------------------------------
//Selecao das informacoes
If ExistBlock("ESP609")

	cArqAux := ExecBlock("ESP609",.F.,.F.,{oMeter,oText,oDlg,lEnd,cArqtmp,dDataIni,dDataFim})

Else
	
	
	cQuery := " SELECT "
	//Campos SFE
	cQuery += 		" SFE.FE_FILIAL,SFE.FE_TIPO,SFE.FE_FORNECE,SFE.FE_LOJA,SFE.FE_RETENC, "
	cQuery += 		" SFE.FE_VALBASE, SFE.FE_VALIMP, SFE.FE_EMISSAO, "
	
	//Campos SA2
	cQuery += 		" SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, "
	
	//Campos SE2
	cQuery += 		" SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_TIPO, "
	cQuery += 		" SE2.E2_FORNECE, SE2.E2_LOJA, SE2.E2_NATUREZ, SE2.E2_EMISSAO, "
	
	//Campos SED
	cQuery += 		" SED.ED_CODIGO, SED.ED_CLASFIS "
	
	cQuery += " FROM " + RetSQLTab('SFE') 
	//Relacao SFE/SE2
	cQuery += "INNER JOIN "+RetSQLTab('SE2')+ " ON "
	cQuery += " 	SE2.E2_FILIAL = '"+xFilial("SE2")+"' AND "
	cQuery += "    SFE.FE_SERIE = SE2.E2_PREFIXO AND "
	cQuery += "    SFE.FE_NFISCAL = SE2.E2_NUM AND "
	cQuery += "    SFE.FE_PARCELA = SE2.E2_PARCELA AND "
//	cQuery += "    SFE.FE_ESPECIE = SE2.E2_TIPO AND "
	cQuery += "    SFE.FE_FORNECE = SE2.E2_FORNECE AND "
	cQuery += "    SFE.FE_LOJA = SE2.E2_LOJA AND "
	cQuery += "    SE2.D_E_L_E_T_ = ' ' "
	//Relacao SFE/SA2
	cQuery += "INNER JOIN "+RetSQLTab('SA2')+ " ON "
	cQuery += " 	SA2.A2_FILIAL = '"+xFilial("SA2")+"' AND "
	cQuery += "    SFE.FE_FORNECE = SA2.A2_COD AND "
	cQuery += "    SFE.FE_LOJA = SA2.A2_LOJA AND "
	cQuery += "    SA2.D_E_L_E_T_ = ' ' "
	//Relacao SE2/SED
	cQuery += "INNER JOIN "+RetSQLTab('SED')+ " ON "
	cQuery += " 	SED.ED_FILIAL = '"+xFilial("SED")+"' AND "
	cQuery += "    SE2.E2_NATUREZ = SED.ED_CODIGO AND "
	cQuery += "    SED.D_E_L_E_T_ = ' ' "
	
	cQuery += " WHERE "
	cQuery += " 	SFE.FE_FILIAL =   '"+xFilial("SFE")+"' AND "
	cQuery += "    SFE.FE_EMISSAO >= '"+DTOS(dDataIni)+"' AND "
	cQuery += "    SFE.FE_EMISSAO <= '"+DTOS(dDataFim)+"' AND "
	cQuery += "    SFE.FE_TIPO =     '"+cTipoRet+"' AND "
	cQuery += "    SFE.FE_CONCEPT =  '"+cConceito+"' AND  "
	cQuery += "    SFE.D_E_L_E_T_ = ' ' "
	
	cQuery += "ORDER BY SFE.FE_EMISSAO,SFE.FE_FORNECE,SFE.FE_LOJA"
	
	cQuery := ChangeQuery(cQuery)  
	
	If Select(cAliasQry) > 0
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

	TCSetField(cAliasQry,"FE_RETENC" ,"N",TamSX3("FE_RETENC")[1] ,TamSX3("FE_RETENC")[2] )
	TcSetField(cAliasQry,"FE_EMISSAO","D",TamSX3("FE_EMISSAO")[1],TamSX3("FE_EMISSAO")[2])
	TcSetField(cAliasQry,"E2_EMISSAO","D",TamSX3("E2_EMISSAO")[1],TamSX3("E2_EMISSAO")[2])
	
	DbSelectArea(cAliasQry)
	(cAliasQry)->(dbGoTop())

	//Define nome do primeiro arquivo
	SM0->(dbSetOrder(1))
	SM0->(dbSeek( cEmpAnt + cFilAnt ))
	SplitPath(cNomArq,,,@cDest,@cExt)
	cAnoMes  := Substr(dtos(dDataFech),1,6)
	cNomArq  := PADR(Alltrim(cDest + "_" + Alltrim(SM0->M0_CGC)+ "_" + cAnoMes + cExt),50)
	cNomFile := cNomArq   
	AADD(aNomArq,cNomArq)
	
	//---------------------------------------------------------------------------------------------------	
	// Verifica se encontrou registros para exportar.
	If !((cAliasQry)->(BOF()) .and. (cAliasQry)->(EOF()))
	
		//---------------------------------------------------------------------------------------------------
		//Gravar dados no TRB    
		While !(cAliasQry)->(EOF())

			//Temporario - RETIRAR NO FONTE FINAL
			If !( (cAliasQry)->E2_TIPO $ "ISR/IR-/IS-" )
				(cAliasQry)->(DBSKIP())
				LOOP
			Endif				

			nContReg++
			//Define nome dos demais arquivos (se existirem mais registros do que o numero maximo 
			//de registros definidos para cada arquivo)
			If nContReg > nNumMax
				nContReg  := 1
				nContArq++
				SplitPath(cNomArq,,,@cDest,@cExt)
				cNomFile := PADR(Alltrim(cDest)+"_"+cValToChar(nContArq)+cExt,50)
				AADD(aNomArq,cNomFile)
			EndIf

			RecLock(cArqAux,.T.)
			
			(cArqAux)->RNCAGENT	:= PADR(SM0->M0_CGC,14)
			(cArqAux)->PERIODO	:= StrZero(Month((cAliasQry)->FE_EMISSAO),2) + cValToChar(Year((cAliasQry)->FE_EMISSAO))
			(cArqAux)->FORNECE	:= (cAliasQry)->FE_FORNECE 
			(cArqAux)->LOJA		:= (cAliasQry)->FE_LOJA
			(cArqAux)->RAZAOSOC	:= (cAliasQry)->A2_NOME
			(cArqAux)->TIPOSERV	:= StrZero(VAL((cAliasQry)->ED_CLASFIS),2)
			(cArqAux)->DATAFACT	:= (cAliasQry)->E2_EMISSAO
			(cArqAux)->DATACERT	:= (cAliasQry)->FE_EMISSAO
			(cArqAux)->VALNOTA	:= (cAliasQry)->FE_VALBASE
			(cArqAux)->VALISR		:= (cAliasQry)->FE_RETENC
			(cArqAux)->NOMARQ 	:= cNomFile
			MSUnlock() 
			
			(cAliasQry)->(DBSKIP())			

		Enddo				
		(cArqAux)->(DBGOTOP())
	Else
		cArqAux := ""
	EndIf
Endif

RestArea(aAreaSM0)
RestArea(aArea)

Return (cArqAux)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbMod22PtºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa visao para utilizacao no arquivo modelo22.ini para  º±±
±±º          ³gerar declaracao modelo 22 para Portugal                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CtbMod22Pt(aParam, aVisao, cAliasQ12, cAlias396, cAlias397)

Local aQuadro12 := {}
Local aParQdo12 := { 0,0.00 }
Local bAddQ12 := {|oLstBox|	CtbQ12Add(NIL, aParQdo12, oLstBox, aQuadro12) }
Local bDelQ12 := {|oLstBox|	CtbQ12Del(oLstBox, aQuadro12) }

Local aQ9_396 := {}
Local aParQ9396 := { 0.00,0 }
Local bAddQ9_396 := {|oLstBox|	CtQ9396Add(NIL, aParQ9396, oLstBox, aQ9_396) }
Local bDelQ9_396 := {|oLstBox|	CtQ9396Del(oLstBox, aQ9_396) }

Local aQ9_397 := {}
Local aParQ9397 := { 0.00,0 }
Local bAddQ9_397 := {|oLstBox|	CtQ9397Add(NIL, aParQ9397, oLstBox, aQ9_397) }
Local bDelQ9_397 := {|oLstBox|	CtQ9397Del(oLstBox, aQ9_397) }
Local aStruct

aVisao := GetSldPlGer( aParam[10][1]/*cSetOfBook*/, STOD(aParam[1][1])/*dDataIni*/, STOD(aParam[1][2])/*dDataFim*/, "01"/*cMoeda*/, 4000/*nTamArray*/, .T./*lAbs*/, .T./*lTdsRgs*/, "1"/*cSaldos*/, /*lNImpMov*/,;
                      /*cHeader*/, /*lImpAntLP*/, /*dDataLP*/, /*lVlrZerado*/, /*cMoedaDesc*/, /*lMovPeriodo*/, /*lPlGerSint*/, /*lConsSaldo*/)

//criacao dos arquivos temporarios
	//Quadro 12
	aStruct := {}
	aAdd(aStruct,{"LINHA",			"N",	5,	0})
	aAdd(aStruct,{"NIPC",			"N",	9,	0})	
	aAdd(aStruct,{"RETFTE",			"N",	13,	2})	
	CtbCriaTrb(aStruct, cAliasQ12)

	//Quadro 09 - Campo 396
	aStruct := {}
	aAdd(aStruct,{"LINHA",			"N",	5,	0})
	aAdd(aStruct,{"PREJUIZOS",		"N",	13,	2})	
	aAdd(aStruct,{"NIF",			"N",	9,	0})	
	CtbCriaTrb(aStruct, cAlias396)

	//Quadro 09 - Campo 397
	aStruct := {}
	aAdd(aStruct,{"LINHA",			"N",	5,	0})
	aAdd(aStruct,{"VLRUTILIZ",		"N",	13,	2})	
	aAdd(aStruct,{"NIF",			"N",	9,	0})	
	CtbCriaTrb(aStruct, cAlias397)

If aParam[12][1]=="T" 
	If File(Alltrim(mv_par05)+Alltrim(mv_par04))
		CtbCarrega(aQuadro12, "23")
	EndIf
	If Len(aQuadro12) > 0
		CtbLstBM22( /*oDlg*/, "Quadro 12",{"Linha","Num.Identificacao","Retencao na Fonte"}, aQuadro12, bAddQ12, bDelQ12)
	Else
		CtbLstBM22( /*oDlg*/, "Quadro 12",{"Linha","Num.Identificacao","Retencao na Fonte"}, {{0,0,0}}, bAddQ12, bDelQ12)
	EndIf
	CtbPopTrb(cAliasQ12, aQuadro12)
EndIf

If aParam[12][2]=="T"  
	If File(Alltrim(mv_par05)+Alltrim(mv_par04))
		CtbCarrega(aQ9_396, "24")
	EndIf
	If Len(aQ9_396) > 0
		CtbLstBM22( /*oDlg*/, "Quadro 09 - Campo 396",{"Linha","Prejuizos","NIF"}, aQ9_396, bAddQ9_396, bDelQ9_396)		
	Else
		CtbLstBM22( /*oDlg*/, "Quadro 09 - Campo 396",{"Linha","Prejuizos","NIF"}, {{0,0,0}}, bAddQ9_396, bDelQ9_396)
	EndIf
	CtbPopTrb(cAlias396, aQ9_396)
EndIf

If aParam[12][3]=="T" 
	If File(Alltrim(mv_par05)+Alltrim(mv_par04))
		CtbCarrega(aQ9_397, "25")
	EndIf
	If Len(aQ9_397) > 0
		CtbLstBM22( /*oDlg*/, "Quadro 09 - Campo 397",{"Linha","Valor Utilizado no Periodo","NIF"}, aQ9_397, bAddQ9_397, bDelQ9_397)
	Else
		CtbLstBM22( /*oDlg*/, "Quadro 09 - Campo 397",{"Linha","Valor Utilizado no Periodo","NIF"}, {{0,0.00,0}}, bAddQ9_397, bDelQ9_397)
	EndIf
	CtbPopTrb(cAlias397, aQ9_397)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbLstBM22ºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para montar list box com informacoes quadro 12 /     º±±
±±º          ³campo 396 / campo 397                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbLstBM22(oDlg, cTitulo, aColunas, aLstRet, bAddLin, bDelLin, bConfirma)
Local oPanel, oBmp, oListBox, oAdiciona, oCanc, oGrava
Local lDlg := .T.
Local lOk := .F.

Default oDlg := NIL
Default aColunas := {{"",""}}
Default aLstRet := {{"",""}}
Default bAddLin := {||.T.}
Default bDelLin := {||.T.}
Default bConfirma := {||.T.}

lDlg := lDlg .And. (oDlg == NIL)
lDlg := lDlg .And. ( ValType(oDlg)!="O" )
	
If lDlg
	DEFINE MSDIALOG oDlg FROM 00,00 TO 290,490 PIXEL TITLE OemToAnsi(cTitulo)
EndIf

	oPanel 		:= TPanel():New(1,1,'',oDlg,oDlg:oFont, .T., .T.,,,235,125,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,300 NOBORDER When .F. PIXEL
	oListBox := TWBrowse():New( 20,05,235,125,,aColunas,,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  
	oListBox:SetArray(aLstRet)
	oListBox:bLine := { ||{aLstRet[oListBox:nAT][1],aLstRet[oListBox:nAT][2], aLstRet[oListBox:nAT][3]}}
	oListBox:bLDblClick := { ||Eval(oAdiciona:bAction)}
	
	@ 05,05 BUTTON oAdiciona 	Prompt "Adiciona Linha" 	SIZE 45 ,10   FONT oDlg:oFont ACTION Eval(bAddLin,oListBox)  						OF oPanel PIXEL
	@ 05,75 BUTTON oCanc 		Prompt "Exclui Linha" 		SIZE 45 ,10   FONT oDlg:oFont ACTION Eval(bDelLin,oListBox)  						OF oPanel PIXEL
	@ 05,175 BUTTON oGrava 	Prompt "Confirma os Dados" 	SIZE 65 ,10   FONT oDlg:oFont ACTION (lOk:=Eval(bConfirma),oDlg:End())  	OF oPanel PIXEL
			

If lDlg
	ACTIVATE MSDIALOG oDlg CENTERED
EndIf

Return(aLstRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbQ12Add ºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona linha para Quadro 12                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbQ12Add(oDlg, aDados, oLstBox, aQuadro12)
Local aDadosAux
Local aParam := {	{ 1 ,"Num.Identificacao", aDados[1] ,"@E 999999999",""  ,"" ,".T." ,65 ,.T. }, ; 
					{ 1 ,"Retencao na Fonte", aDados[2] ,"@E 9,999,999,999.99" 	 ,""  ,"" ,".T." ,65 ,.T. } } 


ParamBox(aParam ,"Quadro12", aDados,,,.F.,120,3, oDlg,,.F.,.F.)

aDadosAux := { 0, aDados[1], aDados[2] }
aDados := {0,0}
If Len(aQuadro12) == 1 .And. aQuadro12[1,1]=0
	aQuadro12 := {}
EndIf
aAdd(aQuadro12, aClone(aDadosAux) )
aQuadro12[Len(aQuadro12), 1] := Len(aQuadro12)

oLstBox:SetArray(aQuadro12)
oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
oLstBox:Refresh() 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbQ12Del ºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui linha do Quadro 12                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbQ12Del(oLstBox, aQuadro12)
Local nPosAt := oLstBox:nAT
Local nX

If Len(aQuadro12) > 1
	aDel(aQuadro12, nPosAt)
	aSize(aQuadro12, Len(aQuadro12)-1)
	For nX := 1 TO Len(aQuadro12)
		aQuadro12[nX, 1] := nX
	Next
	oLstBox:SetArray(aQuadro12)
	oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
	oLstBox:Refresh() 
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtQ9396AddºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona linha para quadro referente campo 396              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtQ9396Add(oDlg, aDados, oLstBox, aQ9_396)
Local aDadosAux
Local aParam := {	{ 1 ,"Prejuizos", aDados[2] ,"@E 9,999,999,999.99" 	 ,""  ,"" ,".T." ,65 ,.T. }, ; 
					{ 1 ,"NIF", aDados[1] ,"@E 999999999",""  ,"" ,".T." ,65 ,.T. } } 

ParamBox(aParam ,"Quadro 09 - Campo 396", aDados,,,.F.,120,3, oDlg,,.F.,.F.)

aDadosAux := { 0, aDados[1], aDados[2] }
aDados := {0,0}
If Len(aQ9_396) == 1 .And. aQ9_396[1,1]=0
	aQ9_396 := {}
EndIf
aAdd(aQ9_396, aClone(aDadosAux) )
aQ9_396[Len(aQ9_396), 1] := Len(aQ9_396)

oLstBox:SetArray(aQ9_396)
oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
oLstBox:Refresh() 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtQ9396DelºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui linha do quadro referente ao campo 396               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtQ9396Del(oLstBox, aQ9_396)
Local nPosAt := oLstBox:nAT
Local nX

If Len(aQ9_396) > 1
	aDel(aQ9_396, nPosAt)
	aSize(aQ9_396, Len(aQ9_396)-1)
	For nX := 1 TO Len(aQ9_396)
		aQ9_396[nX, 1] := nX
	Next
	oLstBox:SetArray(aQ9_396)
	oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
	oLstBox:Refresh() 
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtQ9397AddºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona linha para quadro campo 397                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtQ9397Add(oDlg, aDados, oLstBox, aQ9_397)
Local aDadosAux

Local aParam := {	{ 1 ,"Valor Utilizado no Periodo", aDados[2] ,"@E 9,999,999,999.99" 	 ,""  ,"" ,".T." ,65 ,.T. }, ; 
					{ 1 ,"NIF", aDados[1] ,"@E 999999999",""  ,"" ,".T." ,65 ,.T. } } 

ParamBox(aParam,"Quadro 09 - Campo 397",aDados,,,.F.,120,3,oDlg,,.F.,.F.)    

aDadosAux := { 0, aDados[1], aDados[2] }
aDados := {0.00,0.00}
If Len(aQ9_397) == 1 .And. aQ9_397[1,1]=0
	aQ9_397 := {}
EndIf
aAdd(aQ9_397, aClone(aDadosAux) )
aQ9_397[Len(aQ9_397), 1] := Len(aQ9_397)

oLstBox:SetArray(aQ9_397)
oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
oLstBox:Refresh() 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtQ9397DelºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Excluir linha do quadro para o campo 397                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtQ9397Del(oLstBox, aQ9_397)
Local nPosAt := oLstBox:nAT
Local nX

If Len(aQ9_397) > 1
	aDel(aQ9_397, nPosAt)
	aSize(aQ9_397, Len(aQ9_397)-1)
	For nX := 1 TO Len(aQ9_397)
		aQ9_397[nX, 1] := nX
	Next
	oLstBox:SetArray(aQ9_397)
	oLstBox:bLine := { ||{oLstBox:aArray[oLstBox:nAT][1],oLstBox:aArray[oLstBox:nAT][2],oLstBox:aArray[oLstBox:nAT][3]}}
	oLstBox:Refresh() 
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBXFUNA  ºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbCriaTrb(aStr,cAlias)
Local cArq	:=	CriaTrab (aStr)
dbUseArea (.T., __LocalDriver, cArq, cAlias)
Return
Static Function CtbPopTrb(cAlias, aDados)
Local nX, nY
Local aArea := GetArea()

dbSelectArea(cAlias)

For nX := 1 TO Len(aDados)
	RecLock(cAlias,.T.)
	For nY := 1 TO Len(aDados[nX])	
		FieldPut(nY, aDados[nX, nY])
	Next
	MsUnLock()
	FkCommit()	
Next

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbCarregaºAutor  ³Microsiga           º Data ³  12/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega os dados para registros 23/24/25                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbCarrega(aDados, cRegistro)
Local cArqTxt := Alltrim(mv_par05)+Alltrim(mv_par04)
Local nHandle
Local cLinha
Local aTxt := {}
Local aAux := {}
Local nX

If (nHandle := FT_FUse(cArqTxt)) == -1
	Help(" ",1,"NOFILEIMPOR")
	Return
EndIf

FT_FGOTOP()
cLinha := FT_FREADLN()
While !FT_FEOF()
	cLinha := FT_FREADLN()
	AADD(aTxt,cLinha)
	FT_FSKIP()
End
FT_FUSE()

For nX := 1 TO Len(aTxt)

	If Subs(aTxt[nX],1,2) == cRegistro
		If cRegistro == "23"
			aAux := {}
			aAdd(aAux, Val(Subs(aTxt[nX],3,5)))
			aAdd(aAux, Val(Subs(aTxt[nX],8,9)))
			aAdd(aAux, Val(Subs(aTxt[nX],17,12))/100)
		ElseIf cRegistro == "24"	
			aAux := {}
			aAdd(aAux, Val(Subs(aTxt[nX],3,5)))
			aAdd(aAux, Val(Subs(aTxt[nX],8,12))/100)
			aAdd(aAux, Val(Subs(aTxt[nX],20,9)))
		ElseIf cRegistro == "25"	
			aAux := {}
			aAdd(aAux, Val(Subs(aTxt[nX],3,5)))
			aAdd(aAux, Val(Subs(aTxt[nX],8,12))/100)
			aAdd(aAux, Val(Subs(aTxt[nX],20,9)))
		EndIf
		aAdd(aDados, aClone(aAux))
	EndIf
Next
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbLoadAcAtºAutor  ³Microsiga          º Data ³  11/26/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega os campos dinamicos de atividade complementar      º±±
±±º          ³ configurados no lançamento padrão.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CtbLoadAcAt(cAliasCT2,cDBCR)
Local aArea
Local aAreaSX3

If __lAtivComp==NIL
	aArea := GetArea()
	aAreaSX3 := SX3->( GetArea() )
	__lAtivComp := .T.
	DbSelectArea("SX3")
	DbSetOrder(2)
	
	If _aAtivCT1 == NIL
		_aAtivCT1 := {}
		If DbSeek("CT1_ACAT01")
			While SX3->(! Eof() .And. Substr(SX3->X3_CAMPO,1,8)=="CT1_ACAT")
				If  SX3->X3_ARQUIVO = "CT1"  .and. ;
					Val(Substr(SX3->X3_CAMPO, 9, 2)) >= 1 .and. X3USO( SX3->X3_USADO )
	
					AADD(_aAtivCT1, {"CT1->CT1_AT"	+ Substr(SX3->X3_CAMPO, 9, 2) + "OB";
					                ,"CT1->CT1_ACAT"+ Substr(SX3->X3_CAMPO, 9, 2);
					                ,cAliasCT2 + "CT2_AT" + Substr(SX3->X3_CAMPO, 9, 2) + cDBCR})
	
				Endif
				SX3->(DbSkip())
			Enddo
		Endif
	Endif
		
	If _aAtivCTT == NIL
		_aAtivCTT := {}
		If DbSeek("CTT_ACAT01")
			While Substr(SX3->X3_CAMPO,1,8)=="CTT_ACAT"
				If SX3->X3_ARQUIVO = "CTT" .and.;
					Val(Substr(SX3->X3_CAMPO, 9, 2)) >= 1 .and. X3USO( SX3->X3_USADO )
	
					AADD(_aAtivCTT,	{"CTT->CTT_AT"   + Substr(SX3->X3_CAMPO, 9, 2) + "OB";
									,"CTT->CTT_ACAT" + Substr(SX3->X3_CAMPO, 9, 2);
									,cAliasCT2 + "CT2_AT" + Substr(SX3->X3_CAMPO, 9, 2) + cDBCR})
	
				Endif
				SX3->(DbSkip())
			Enddo
		Endif
	Endif
	
	If _aAtivCTD == NIL
		_aAtivCTD := {}
		If DbSeek("CTD_ACAT01")
			While SX3->( !Eof() .And.Substr(SX3->X3_CAMPO,1,8) == "CTD_ACAT")
				If SX3->X3_ARQUIVO = "CTD" .and.;
				   Val(Substr(SX3->X3_CAMPO, 9, 2)) >= 1 .and. X3USO( SX3->X3_USADO )
	
					AADD(_aAtivCTD,	{"CTD->CTD_AT"	+ Substr(SX3->X3_CAMPO, 9, 2) + "OB";
									,"CTD->CTD_ACAT"+ Substr(SX3->X3_CAMPO, 9, 2);
									,cAliasCT2 + "CT2_AT" + Substr(SX3->X3_CAMPO, 9, 2) + cDBCR})
	
				Endif
				SX3->(DbSkip())
			Enddo
		Endif
	Endif
	    
	If _aAtivCTH == NIL
		_aAtivCTH := {}
		If DbSeek("CTH_ACAT01")
			While SX3->( !Eof() .And. Substr(SX3->X3_CAMPO,1,8)=="CTH_ACAT" )
				If SX3->X3_ARQUIVO = "CTH" .and.;
					Val(Substr(SX3->X3_CAMPO, 9, 2)) >= 1 .and.  X3USO( SX3->X3_USADO )
					
					AADD(_aAtivCTH,	{"CTH->CTH_AT"   + Substr(SX3->X3_CAMPO, 9, 2) + "OB";
									,"CTH->CTH_ACAT" + Substr(SX3->X3_CAMPO, 9, 2);
									,cAliasCT2 + "CT2_AT" + Substr(SX3->X3_CAMPO, 9, 2) + cDBCR})
									
				Endif
				SX3->(DbSkip())
			Enddo
		Endif
	Endif
	
	RestArea(aAreaSX3)
	RestArea(aArea)
EndIf

Return
