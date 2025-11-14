#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSUA500.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUA500  ºAutor  ³Thiago Machado Correaº Data ³  01/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Browser do PTU LayOut A500                                  º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUA500

Local oDlg
Local nOpcA
Local cComFil
Local lInverte := .F.
Local cQuery   := ""
Local cPerg    := "PLSU05"
LOCAL cAno     := ''
LOCAL cOpeOriBTO  := ''
LOCAL cAnoIniBTO  := ''
LOCAL cMesIniBTO  := ''
LOCAL cPrefixoBTO := ''
LOCAL cNumTitBTO  := ''
LOCAL cPreBTONDC  := ''
LOCAL cNumBTONDC  := ''
LOCAL cParBTONDC  := ''
LOCAL cTipBTONDC  := ''
LOCAL cParcelBTO  := ''
Local cTipTitBTO  := ''
LOCAL dVencSE1
LOCAL dEmisSE1
LOCAL cArqNom
LOCAL lFoundFAT
Local cDirNov
Local aDadE1		:= {}  
Local aDadE1NDC     := {}
Local lAgrupa		:= .F.
Local aOrders		:= {"Fatura","Título"}
Local cOrder		:= 0
Local aLoteProc     := {}
Private Inclui 		:= .T.
Private cUniOri
Private nTipEnv
Private nEnviar
Private lEnvia
Private cChavePTU
Private lCheck
Private cGrpIni
Private cGrpFim
Private aLog  		:= {}
Private aLog1 		:= {}
Private aLog2 		:= {}
Private cTpTabCBH 	:= ""   
Private aDad510  	:= {}
Private nValIR   	:= 0
Private cNumNdc		:= ""
Private nValNdc		:= 0
Private	cNumFat		:= ""
Private nValFat		:= 0
Private nValFat2	:= 0
Private cCodLay     := ""
Private nTipoLote   := 0

BTO->(DBSetOrder(1)) // Item de fatura de intercambio eventual
SE1->(DBSetOrder(1)) // Contas a Receber
BD5->(DBSetOrder(1)) // Cabecalho de Guia Ambulatorial
BE4->(DBSetOrder(1)) // Cabecalho de Guia de Internacao
BEJ->(DBSetOrder(1)) // Itens da autorizacao da Internacao
BAU->(DBSetOrder(1)) // Rede de Atendimento
BR8->(DBSetOrder(1)) // Tabela Padrao
BAQ->(DBSetOrder(1)) // Especialidades Medicas
BD4->(DBSetOrder(1)) // Unidade de Saude
BD6->(DBSetOrder(1)) // Item da Nota
BD7->(DBSetOrder(1)) // Part. Hon. Medicos Itens
BB0->(DbSetOrder(4)) // Profissional da Saude
BBF->(DbSetOrder(1)) // Especialidades

AjustaSX1()

If BD7->(FieldPos("BD7_VLRBPF")) == 0
	MsgStop("Criar campo BD7_VLRBPF")
	Return
Endif

If Pergunte(cPerg,.T.)
	
	cUniOri   := mv_par01
	nTipEnv   := mv_par02
	nEnviar   := mv_par03
	cGrpIni   := mv_par04
	cGrpFim   := mv_par05
	nTipoNota := mv_par06
	nTipoCRDA := mv_par07
	nConvert  := mv_par08
	dDataConv := mv_par09
    cDirNov   := mv_par10	
	cTpTabCBH := mv_par11	
	lAgrupa   := (mv_par13 == 2)
	cCodLay   := mv_par12
	nTipoLote := mv_par14
	
	If nConvert == 2
		SIX->(DbSetOrder(1))
		If ! SIX->(MsSeek("BW02"))
			MsgStop("Para usar a opcao de conversao 'Converter CBHPM' deve ser criado o indice 2 no arquivo BW0(zero) com a chave BW0_FILIAL+BW0_CODPD2+BW0_CODPR2+BW0_CODPD1+BW0_CODPR1")
			Return
		Endif
		If Empty(cTpTabCBH)
			MsgStop("Para se converter para CBHPM deve-se informar o tipo de tabela a que se refere a tabela AMB.")
			Return
		Endif
	Endif
	
	DbSelectArea("BTO")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria filtro para Faturas...						                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case nEnviar = 1
			cComFil := " AND BTO_ENV500 <> '1' "
		Case nEnviar = 2
			cComFil := " AND BTO_ENV500 = '1' "
		Case nEnviar = 3
			cComFil := ""
		Otherwise
			cComFil := ""
	Endcase
	
	cFiltro := "@BTO_FILIAL = '" + xFilial("BTO") + "' AND BTO_STATUS = '1' AND BTO_CODOPE = '" + cUniOri + "' AND D_E_L_E_T_ <> '*' " + cComFil
	
	If BTO->(FieldPos("BTO_GRPOPE")) > 0
		cFiltro := cFiltro + " AND BTO_GRPOPE >= '" + cGrpIni + "' AND BTO_GRPOPE <= '" + cGrpFim + "' "
	Endif
	
	If nTipoLote == 2 .And. BTO->(FieldPos("BTO_REEANE")) > 0
		cFiltro := cFiltro + " AND BTO_REEANE = '1' "
	ElseIf nTipoLote <> 2 .And. BTO->(FieldPos("BTO_REEANE")) > 0 
 		cFiltro := cFiltro + " AND BTO_REEANE <> '1' "
	EndIf  
	
	SET FILTER TO &cFiltro
	
	BTO->(MsSeek(xFilial("BTO")))
	
	Private cMarca := GetMark( )
	aSize := MsAdvSize()
	aObjects := {}       
	AAdd( aObjects, { 100, 50 , .T., .F., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T., .F. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	
	DEFINE MSDIALOG oDlg TITLE "Itens de faturamento de intercâmbio eventual" from aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta CheckBox. Marcar desmarcar todos...                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lCheck := .F.
	oCheck := IW_CheckBox(015,001,"Marca/Desmarca Todos","lCheck")
	oCheck:bChange := {|| MsAguarde( {|| A500Mark(cComFil) } ) }
	oMark := MsSelect():New("BTO","BTO_OK",,,@lInverte,@cMarca,{030,1,aPosObj[2][3],aPosObj[2][4]})	
	
	@ 015,158 say "Ordenar por:" size 40,08 of oDlg pixel 
	@ 013,191 combobox oOrder var cOrder items aOrders size 125,08 of oDlg pixel valid PLFilBTO(oOrder:nAt,oMark)
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria tela para selecao das faturas...			                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 0,ODlg:End()})
	
	If  nOpca == 1
		
		cQuery := " SELECT BTO_CODOPE, BTO_NUMERO, BTO_OPEORI, R_E_C_N_O_ AS BTO_RECNO FROM " + RetSqlName("BTO")
		cQuery += " WHERE BTO_FILIAL = '"+xFilial("BTO")+"' AND BTO_OK = '" + cMarca + "' AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery(cQuery)
	    dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMP2",.F.,.T.)
			
		While ! TMP2->(EOF())

			aDadE1 := {}
			aDadE1NDC := {}
			BTO->(dbGoTo(TMP2->BTO_RECNO))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quando o lote e do tipo ambos, existirao dois BTOs, verifica se um ja    ³    
			//³ foi gerado e aborta o outro                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If BTO->BTO_TPMOV == '3' 
				If Ascan(aLoteProc,{|x| x[1] == BTO->BTO_NUMERO}) > 0
			    	TMP2->(DbSkip())
			    	Loop
				Else
					Aadd(aLoteProc,{BTO->BTO_NUMERO})
                EndIf
			EndIf
	
			If BTO->BTO_TPMOV == '3' 
				BTO->(DbSetOrder(1))//BTO_FILIAL + BTO_CODOPE + BTO_NUMERO + BTO_OPEORI
		  		BTO->(DbSeek(xFilial("BTO")+BTO->(BTO_CODOPE+BTO_NUMERO+BTO_OPEORI)))  
		  		cKeyBTO := BTO->(BTO_FILIAL+BTO_CODOPE+BTO_NUMERO+BTO_OPEORI) 
		  		While cKeyBTO == xFilial("BTO")+BTO->(BTO_CODOPE+BTO_NUMERO+BTO_OPEORI) .And. !BTO->(Eof())    
		  			If BTO->BTO_TPCOB ==  '1'
		  				cPreBTONDC := BTO->BTO_PREFIX
			  			cNumBTONDC  := BTO->BTO_NUMTIT
			  	  		cParBTONDC  := BTO->BTO_PARCEL
			   			cTipBTONDC  := BTO->BTO_TIPTIT     
						cNumNdc	    := BTO->BTO_NUMTIT
    					nValNdc	    := BTO->BTO_VLRCOP + BTO->BTO_VLRCP2   
    					
    					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona no respectivo SE1 - Titulos a Receber                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SE1->(DbSetOrder(1))
						If  ! SE1->(MsSeek(xFilial("SE1")+BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)))
							lFoundFAT := .F.
						Else
							lFoundFAT := .T.
						If VerifIRRF(TMP2->BTO_OPEORI)
							nValIR := noround(SE1->E1_IRRF,2) 
						EndIf	
						If !(Empty(SE1->E1_PORTADO)	.Or.;
								 Empty(SE1->E1_AGEDEP) 	.Or.;
								 Empty(SE1->E1_CONTA)	.Or.;
								 Empty(SE1->E1_MOVIMEN))
								 
								aAdd(aDadE1NDC, SE1->E1_PREFIXO) 
								aAdd(aDadE1NDC, SE1->E1_NUM)
								aAdd(aDadE1NDC, SE1->E1_PARCELA)
								aAdd(aDadE1NDC, SE1->E1_TIPO)      
							EndIf
						Endif
		  			
		  			ElseIf BTO->BTO_TPCOB ==  '2'    
		  				cPrefixoBTO := BTO->BTO_PREFIX
			  			cNumTitBTO  := BTO->BTO_NUMTIT
			  	  		cParcelBTO  := BTO->BTO_PARCEL
			   			cTipTitBTO  := BTO->BTO_TIPTIT 
		   				cNumFat	    := BTO->BTO_NUMTIT	
						nValFat   	:= BTO->BTO_VLRTAX    
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona no respectivo SE1 - Titulos a Receber                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SE1->(DbSetOrder(1))
						If  ! SE1->(MsSeek(xFilial("SE1")+BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)))
							lFoundFAT := .F.
						Else
							lFoundFAT := .T.
						If VerifIRRF(TMP2->BTO_OPEORI)
							nValIR := noround(SE1->E1_IRRF,2) 
						EndIf	
							If !(Empty(SE1->E1_PORTADO)	.Or.;
								 Empty(SE1->E1_AGEDEP) 	.Or.;
								 Empty(SE1->E1_CONTA)	.Or.;
								 Empty(SE1->E1_MOVIMEN))
								 
								aAdd(aDadE1, SE1->E1_PREFIXO) 
								aAdd(aDadE1, SE1->E1_NUM)
								aAdd(aDadE1, SE1->E1_PARCELA)
								aAdd(aDadE1, SE1->E1_TIPO)      
							EndIf
						Endif
				
		  			EndIf 
		  			BTO->(DbSkip())
		  		EndDo  
		  		BTO->(dbGoTo(TMP2->BTO_RECNO)) //Retorna para o registro original  
		  		SE1->(MsSeek(xFilial("SE1")+BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)))//Reposiciona no SE1 original
			Else	
				cPrefixoBTO := BTO->BTO_PREFIX
				cNumTitBTO  := BTO->BTO_NUMTIT
				cParcelBTO  := BTO->BTO_PARCEL
				cTipTitBTO  := BTO->BTO_TIPTIT    
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no respectivo SE1 - Titulos a Receber                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE1->(DbSetOrder(1))
				If  ! SE1->(MsSeek(xFilial("SE1")+BTO->(BTO_PREFIX+BTO_NUMTIT+BTO_PARCEL+BTO_TIPTIT)))
					lFoundFAT := .F.
				Else
					lFoundFAT := .T.
					If VerifIRRF(TMP2->BTO_OPEORI)
						nValIR := noround(SE1->E1_IRRF,2) 
					EndIf	
					If !(Empty(SE1->E1_PORTADO)	.Or.;
						 Empty(SE1->E1_AGEDEP) 	.Or.;
						 Empty(SE1->E1_CONTA)	.Or.;
						 Empty(SE1->E1_MOVIMEN))
						 
						aAdd(aDadE1, SE1->E1_PREFIXO) 
						aAdd(aDadE1, SE1->E1_NUM)
						aAdd(aDadE1, SE1->E1_PARCELA)
						aAdd(aDadE1, SE1->E1_TIPO)      
					EndIf
				Endif
			
			EndIf  
			
			cAno        := dtos(stod(BTO->BTO_ANOINI + BTO->BTO_MESINI + "15")-30)
			cCodOpeBTO  := BTO->BTO_CODOPE
			cOpeOriBTO  := BTO->BTO_OPEORI
			cAnoIniBTO  := BTO->BTO_ANOINI
			cMesIniBTO  := BTO->BTO_MESINI
			dVencSE1    := SE1->E1_VENCTO
			dEmisSE1    := SE1->E1_EMISSAO
			If len(Alltrim(cNumTitBTO)) < 7 .And. cCodLay >= "A500H"
		   		cArqNom     := "N" + Replicate("_",7-len(Alltrim(cNumTitBTO)))+Alltrim(cNumTitBTO)	+ "." + substr(cCodOpeBTO,2,3)		
			Else
				cArqNom     := "N" + strzero(val(Iif(!Empty(cNumTitBTO),cNumTitBTO,BTO->BTO_NUMTIT)),7) + "." + substr(cCodOpeBTO,2,3)
            EndIf
			nTpCob		:= BTO->BTO_TPCOB     
			nTpMov		:= BTO->BTO_TPMOV			   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reembolso de anestesista e padrao fatura                                 ³
   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cCodLay >= "A500J" .And. nTipoLote == 2
				nTpMov := "2"
			EndIf
			
			If nTpMov == "1" 
				cNumNdc	:= BTO->BTO_NUMTIT
				nValNdc	:= BTO->BTO_VLRCOP + BTO->BTO_VLRCP2
            ElseIf nTpMov == "2"
				nValFat2 := BTO->BTO_CUSTOT
			EndIf			
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If cCodLay < "A500H"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona na operadora para pegar campos no R510					     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDad510 := {}
				BA0->(DbSetOrder(1))
				BA0->(MsSeek(xFilial("BA0")+cOpeOriBTO))
				aadd(aDad510,{padr("2",1),;
							  padr(BA0->BA0_SUSEP,10),;
							  padr(BA0->BA0_NOMINT,60),;
							  padr(BA0->BA0_END,40),;
							  padr('',20),;
							  padr(BA0->BA0_BAIRRO,30),;
							  padr(BA0->BA0_CEP,8),;
							  padr(BA0->BA0_CIDADE,30),;
							  padr(BA0->BA0_EST,2),;
							  Space(1) + padr(StrZero(Val(BA0->BA0_CGC),14),14),;
							  padr(strzero(val(BA0->BA0_INCEST),20),20),;
							  Iif(BA0->(FieldPos("BA0_DDD")) > 0,strzero(val(BA0->BA0_DDD),4),strzero(0,4)),;
							  Space(8),;
							  Space(8),;			  
							  Iif(!Empty(BA0->BA0_TELEF1),strzero(Val(strtran(BA0->BA0_TELEF1,'-','')),9),strzero(0,9)),;
							  Iif(!Empty(BA0->BA0_FAX1 ),strzero(Val(strtran(BA0->BA0_FAX1  ,'-','')),9),strzero(0,9)),;
							  IIf(Empty(BA0->BA0_NUMEND),"S/N",padr(BA0->BA0_NUMEND,6))})
							
				BA0->(MsSeek(xFilial("BA0")+cUniOri))
				aadd(aDad510,{padr("1",1),;
							  padr(BA0->BA0_SUSEP,10),;
							  padr(BA0->BA0_NOMINT,60),;
							  padr(BA0->BA0_END,40),;
							  padr('',20),;
							  padr(BA0->BA0_BAIRRO,30),;
							  padr(BA0->BA0_CEP,8),;
							  padr(BA0->BA0_CIDADE,30),;
							  padr(BA0->BA0_EST,2),;
							  Space(1) + padr(StrZero(Val(BA0->BA0_CGC),14),14),;
							  padr(strzero(val(BA0->BA0_INCEST),20),20),;
					  		  Iif(BA0->(FieldPos("BA0_DDD")) > 0,strzero(val(BA0->BA0_DDD),4),strzero(0,4)),;
					  		  Space(8),;
							  Space(8),;
							  Iif(!Empty(BA0->BA0_TELEF1),strzero(Val(strtran(BA0->BA0_TELEF1,'-','')),9),strzero(0,9)),;
							  Iif(!Empty(BA0->BA0_FAX1 ),strzero(Val(strtran(BA0->BA0_FAX1  ,'-','')),9),strzero(0,9)),;
							  IIf(Empty(BA0->BA0_NUMEND),"S/N",padr(BA0->BA0_NUMEND,6))})
			EndIf			
			If mv_par14 == 1
				MsAguarde( {|| GERAA500(cAno,cCodOpeBTO,cOpeOriBTO,cAnoIniBTO,cMesIniBTO,cPrefixoBTO,cNumTitBTO,dVencSE1,;
									dEmisSE1,cArqNom,nTipoNota,nTipoCRDA,nConvert,nTipEnv,cUniOri,.T.,"BD6->BD6_VLRTPF",;
									"BD7->BD7_BLOPAG == '1' .And. !BD6->BD6_MOTBPG $ '066-067-068'",cDirNov,cTpTabCBH,cParcelBTO,cTipTitBTO,aDadE1,lAgrupa,nTpMov,nTpCob,;
									cPreBTONDC,cNumBTONDC,cParBTONDC,cTipBTONDC,aDadE1NDC) } )
			
			Else
		  		MsAguarde( {|| GERAA700(cCodOpeBTO,cOpeOriBTO,cAnoIniBTO,cMesIniBTO,cPrefixoBTO,cNumTitBTO,dVencSE1,;
				                    dEmisSE1,cArqNom,cDirNov,nTpMov) } )
	        EndIf
			
			If  lFoundFAT
				PLSA500Enviado(TMP2->BTO_CODOPE,TMP2->BTO_NUMERO,TMP2->BTO_OPEORI)
			Else
				MsgAlert("Fatura "+BTO->(BTO_PREFIX+BTO_NUMTIT)+" nao pode ser exportada!")
			Endif
			
			TMP2->(DbSkip())
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha temporario...								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TMP2->(DBCloseArea())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem de processamento                         		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  len(aLog) > 0
			PLSCRIGEN(aLog,{{"Mensagem 1","@!",120},{"Mensagem 2","@!",120},{"Mensagem 3","@!",200}},"Ocorrencias no processamento",nil,nil)
		EndIf
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o filtro...								                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BTO->( dbClearFilter() )
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUA500  ºAutor  ³Thiago Machado Correaº Data ³  01/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera A500                                                   º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GERAA500(cAno,cCodOpeBTO,cOpeOriBTO,cAnoIniBTO,cMesIniBTO,cPrefixoBTO,cNumTitBTO,dVencSE1,dEmisSE1,;
				  cArqNom,nTipoNota,nTipoCRDA,nConvert,nTipEnv,_cUniOri,lQuery,cCampoTOTPF,cQuebraBD7,cDirNov,cTpTabCBH,;
				  cParcelBTO,cTipTitBTO,aDadE1,lAgrupa,nTpMov,nTpCob,cPreBTONDC,cNumBTONDC,cParBTONDC,cTipBTONDC,aDadE1NDC)
Local ii
Local i
LOCAL nI
Local iBD6
Local cNomArq  := ""
Local cQuery   := ""
Local cTipGui  := ""
Local cChave   := ""
Local cString  := ""
Local cClasse  := ""
Local cIndCli  := ""
Local cTpReg  := ""
Local cDeiRegra:= ""
Local cR502    := ""
Local cR503    := ""
Local cR504    := ""
Local cR505    := ""
Local cMes     := ""
Local cFatSer  := ""  
Local cFatUnd  := ''
Local nPos     := 0
Local nTotFat  := 0
Local lAmbula  := .F.
Local lInterc  := .F.
Local aStru502 := {}
Local aStru503 := {}
Local aStru504 := {}
Local aStru505 := {}     
Local aStru507 := {} 
Local aStru508 := {}
Local aStru510 := {}
Local aStru511 := {}
Local aStru512 := {}
Local aStru513 := {}
Local aStru514 := {}
Local aStru515 := {}
Local aMatMed  := {}
Local aRetQ    := {}
Local cBDHname := RetSqlName("BDH")   		
Local cBD5name := RetSqlName("BD5")
Local cBD6name := RetSqlName("BD6")
Local cBD7name := RetSqlName("BD7")  
LOCAL __cCodPad := GETMV("MV_PLSTBPD")   	
LOCAL cPartAgrp := GetNewPar("MV_PLAGRPT","")
LOCAL cGNT      := "-03"
LOCAL nPosBD7
LOCAL cRdaHm
LOCAL lSipNew
LOCAL lBE4INTSIP
LOCAL aRetPto504
LOCAL aRetPto502
LOCAL aRetPto506
LOCAL aRetPto507  
LOCAL aRetPto508
LOCAL aRetPto509 
LOCAL aRetPto510
LOCAL aRetPto505
LOCAL cAnoMesAnt
LOCAL cMatAnt     
LOCAL cPadInt
Local cAliasCab
Local nRecBAU
Local nIndBAU
Local lExiProc	:= .F.
Local lDiaria	:= .F.
Local lTemCon	:= .F.
Local nRecBR8   := 0
Local nOrdBR8   := 0
Local aPacote   := {0,0,{},""} 
Local nSlvVco   := 0
Local nSlvCco   := 0
Local nSlvFco   := 0
Local nSlvTad   := 0   
Local nSlvTco   := 0        
Local nSlvTfi   := 0
Local nK		:= 0
Local nJ   		:= 0
Local nVlrPag   := 0
Local cTiAutUnim:= "1"
Local cUNMEDIDA := "00"
LOCAL cSolicBase:= "" 
Local cSenAut	:= ""
Local cPrsGuiTis:= Space(20)
Local cGuiPrTIS := Space(20)
Local cCodItePac:= "" 
Local cRetB1M   := ""
Local cDescBr8	:= ""
Local cCodUnmAnt:= ""
Local aAreaBE4  := {}  
Local aAreaBAU  := {}
Local aAreaBB0  := {}
Local aRetBTU   := {}
Local cArqImp   := ""
Local cDecItem  := ""
Local cAliCrCBO := ""
Local aItensBD6 := {}
Local lDTTiss   := BE4->(FieldPos("BE4_DTINIF")) > 0 .And. ;
                   BE4->(FieldPos("BE4_HRINIF")) > 0 .And. ;
                   BE4->(FieldPos("BE4_DTFIMF")) > 0 .And. ;
                   BE4->(FieldPos("BE4_HRFIMF")) > 0 
Local lFilAudit := BE4->(FieldPos("BE4_RMAUDI"))> 0 .And. ;
				   BE4->(FieldPos("BE4_NMAUDI"))> 0 .And. ;
				   BE4->(FieldPos("BE4_REAUDI"))> 0 .And. ;
				   BE4->(FieldPos("BE4_NEAUDI"))> 0 .And. ;
				   BE4->(FieldPos("BE4_UMAUDI"))> 0 .And. ;
				   BE4->(FieldPos("BE4_UEAUDI"))> 0
Local lBX6Field := BX6->(FieldPos("BX6_PAGFOR")) > 0 .And. ;
                   BX6->(FieldPos("BX6_NOMFOR")) > 0 .And. ;
                   BX6->(FieldPos("BX6_DREANV")) > 0 .And. ;
                   BX6->(FieldPos("BX6_NNFFOR")) > 0 
                   				    
Local cNomMedAud := Space(40)
Local cRegMedAud := Space(15)
Local cUFMedAud  := Space(2)
Local cNomEnfAud := Space(40)
Local cRegEnfAud := Space(15)
Local cUFEnfAud  := Space(2)
Local cCarAtend  := "" 

Local lFounDePar := .F.
Local lFindBE4GP := .F.
Local lFindTpCon := .F.
Local lUsArImVe  := GetNewPar("MV_PLUSARI",.F.)
Local lDeParaBTU := GetNewPar("MV_PLAJBTU","0") == "1"
Local cAliCarAte := ""
Local cAliTipCon := ""
Local lGerR507   := .F. //Implementar posteriormente registro R507
Local cMatMedGen := Alltrim(GetNewPar("MV_PLOPMPT",""))
Local cIDPagForn := "0"
Local cPagNomFor := Space(40)
Local cDetRegAnv := Space(50)
Local cNumNFForn := Space(20)
Local cCodPct    := ""
Local cDesPct    := ""
Local cGuiJur    := ""
Local cTpPeExec  := ""
Local cCgcExec   := ""
Local cCNESExec  := ""
Local cCdMunExec := ""
Local cTpRedMin  := Space(1)
Local lPjRaufi   := GetNewPar("MV_PLRAUFI",.T.)
 
private cTpGuia := ""
private cUniOri := _cUniOri //tem que ser assim por causa da macro
Private cUniDes
Private dDatBas
Private cCompet
Private cNumDoc1 
Private cFatura
Private cNumDoc2
Private cNdc 
Private cTipDoc1 := "0"
Private cTipDoc2 := "0"
Private dDatVen
Private dDatEmi
Private nValor
Private cLote
Private cNota
Private cChaNot
Private cTipNot
Private cIdNotPri
Private cCodInt
Private cCodEmp
Private cMatric
Private cTipReg
Private cDigito
Private cNomUsr
Private cDtaAte
Private cCodExc
Private cCodCid
Private cTipCon :=""
Private cAteAmb
Private cTipPac :=""
Private cUniHos
Private cCodHos
Private cNomHos
Private cTipAco
Private cDtHrInt := Space(21) 
Private cDtHrSai := Space(21) 
Private	cIndAcid
Private	cTipSai
Private	cCGCHos
Private cTipInt
Private cTipNas
Private cProPri
Private cChaAut
Private cUniPre
Private cCodPre
Private cNomPre
Private cTipPar
Private dDatSer
Private cTipTab
Private cCodPsa
Private nQtdPsa
Private nVlrCob
Private nVCoCob
Private nVFiCob
Private cCodPoA
Private cUniAut
Private cNroAut
Private cUniReq
Private cPreReq
Private cViaAce
Private nTaxAdm
Private nTaxaCo
Private nTaxFil
Private cCodEsp
Private cTipPre
Private cRecPro
Private cTipPes
Private cCGCPre
Private cPacote
Private cCodAto
Private cFatMul
Private cNotPrg
Private cHorPsa  
Private cHorFim
Private cQtNasViv	:= ""
Private cQtNasMor	:= ""
Private cQtNasVPr	:= ""
Private cQtObiPre	:= ""
Private cQtObiTar	:= ""
Private cCNES       := ""
Private cSgConsPr	:= ""
Private cNrConsPr	:= ""
Private cUFConsPr	:= ""
Private cCNPJReq	:= ""
Private cNomeReq	:= ""
Private cSgConsReq	:= ""
Private cNrConsReq	:= ""
Private cUFConsReq	:= ""
Private cCdEspeReq 	:= ""
Private cTpAtend	:= ""
Private cTpSCSADT	:= ""
Private cGuiPri		:= ""
Private cID_OBT1	:= ""					  
Private cID_OBT2	:= ""					
Private cID_OBT3	:= ""					
Private cID_OBT4	:= ""					
Private cID_OBT5	:= ""					
Private cID_OBT6	:= ""				
Private cID_OBT7	:= ""			
Private cID_OBT8	:= ""						 
Private cID_OBT9	:= ""				
Private cTP_FATURA	:= ""						  
Private cCD_CIDOBT	:= ""					
Private cNR_DECOBT	:= ""						  
Private cNR_VIVO1	:= ""						  
Private cNR_VIVO2	:= ""						  
Private cNR_VIVO3	:= ""						 
Private cNR_VIVO4	:= ""						 
Private cNR_VIVO5	:= ""						  
Private cTP_OBTMULH	:= ""	   
Private cAliCab     := ""
Private cNmExec		:= ""	      
Private cAltoCusto  := ""
Private cVerTISS    := ""
Private cCBOSExec   := "" 
Private cCBOSSol    := ""
Private cTpRegInt   := ""
Private cIDRN       := ""
Private cDatAut     := ""
Private cDatSol     := ""
Private cTecUtil    := ""
Private cRegAnvis   := ""   
Private cCodUnMed   := ""
Private cCodRefFab  := ""
Private cCodRecPre  := ""
Private cCodMun     := ""
Private cMotEncer   := ""
Private cDatProtoc  := ""
Private cDatPagam   := ""
Private cCnpjFor    := ""
Private lCposV30 := BE4->(FieldPos("BE4_NASVIV")) > 0 .And. BE4->(FieldPos("BE4_NASMOR")) > 0 .And. BE4->(FieldPos("BE4_NASVPR")) > 0 .And. ;
					BE4->(FieldPos("BE4_OBTPRE")) > 0 .And. BE4->(FieldPos("BE4_OBTTAR")) > 0

Private nQTD_502 := 0
Private nQTD_503 := 0
Private nQTD_504 := 0
Private nQTD_505 := 0
Private nQTD_507 := 0
Private nQTD_508 := 0
Private nNOT_EXC := 0
Private nNOT_AMB := 0
Private nQTD_SER := 0
Private nTOT_SER := 0
Private aReg504  := {}
Private aR504    := {}
DEFAULT aDadE1	 := {}
DEFAULT lAgrupa	 := .F.
DEFAULT nTpMov   := '2'
DEFAULT nTpCob   := '2'
DEFAULT aDadE1NDC:= {}

DbSelectArea("BKC")                    
BKC->(DbSetOrder(1))
DE9->(DbSetOrder(1))
DE9->(MsSeek(xFilial("DE9")+mv_par12))

If BA0->(FieldPos("BA0_GNT")) > 0
	BA0->(DbSetOrder(1))
	If BA0->(MsSeek(xFilial("BA0")+cOpeOriBTO)) .And. ! Empty(BA0->BA0_GNT)
		cGNT := BA0->BA0_GNT
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja alterou a base para a nova estrutura do SIP               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  TamSX3("BE4_TIPNAS")[1] >= 2
	lSipNew := .T.
Else
	lSipNew := .F.
Endif
lBE4INTSIP := BE4->(FieldPos("BE4_INTSIP")) > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros de BD6						                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMes := substr(cAno,5,2)
cAno := substr(cAno,1,4)

If lQuery
	cQuery := " SELECT BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO,  "
	cQuery += cBD6name + ".R_E_C_N_O_ BD6_RECNO "
	cQuery += "FROM "+cBD6name+","+cBDHname+" "
	cQuery += "WHERE "
	cQuery += "BDH_STATUS = '0' AND "
	
	If nTpMov == '1' .Or. (nTpMov == '3' .And. nTpCob == '1')
		cQuery += "BDH_PRENDC = '"+SE1->E1_PREFIXO+"' AND "
		cQuery += "BDH_NUMNDC = '"+SE1->E1_NUM+"' AND "
		cQuery += "BDH_PARNDC = '"+SE1->E1_PARCELA+"' AND "
		cQuery += "BDH_TIPNDC = '"+SE1->E1_TIPO+"' AND "
	ElseIf nTpMov == '2' .Or. (nTpMov == '3' .And. nTpCob == '2')   
		cQuery += "BDH_PREFIX = '"+SE1->E1_PREFIXO+"' AND "
		cQuery += "BDH_NUMTIT = '"+SE1->E1_NUM+"' AND "
		cQuery += "BDH_PARCEL = '"+SE1->E1_PARCELA+"' AND "
		cQuery += "BDH_TIPTIT = '"+SE1->E1_TIPO+"' AND "
	EndIf	
	cQuery += cBDHname+".D_E_L_E_T_ = '' AND "
	cQuery += cBD6name+".D_E_L_E_T_ = '' AND "
	cQuery += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cQuery += "BDH_FILIAL = '"+xFilial("BDH")+"' AND "
	cQuery += "BD6_OPEUSR = BDH_CODINT AND "
	cQuery += "BD6_CODEMP = BDH_CODEMP AND "
	cQuery += "BD6_MATRIC = BDH_MATRIC AND "
	cQuery += "BD6_TIPREG = BDH_TIPREG AND "
	cQuery += "BD6_SEQPF = BDH_SEQPF AND "
	cQuery += "BD6_ANOPAG = BDH_ANOFT AND "
	cQuery += "BD6_MESPAG = BDH_MESFT AND "
	cQuery += "BD6_SITUAC = '1' AND "
	cQuery += "((SELECT COUNT(*) FROM "+cBD7name+" WHERE "
	cQuery += "   BD7_FILIAL = BD6_FILIAL AND "
	cQuery += "   BD7_CODOPE = BD6_CODOPE AND "
	cQuery += "   BD7_CODLDP = BD6_CODLDP AND "
	cQuery += "   BD7_CODPEG = BD6_CODPEG AND "
	cQuery += "   BD7_NUMERO = BD6_NUMERO AND "
	cQuery += "   BD7_ORIMOV = BD6_ORIMOV AND "
	cQuery += "   BD7_SEQUEN = BD6_SEQUEN AND "
	cQuery += "   BD7_BLOPAG <> '1' ) > 0 OR BD6_MOTBPG IN ('066','067','068') )" //Itens de NF precisam entrar no arquivo
	cQuery += " ORDER BY BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN "
	
	If ExistBlock("PLS500QU")
 		cQuery := ExecBlock("PLS500QU",.F.,.F.,{cQuery,cBD7name,cBD6name,cBDHname,SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)})  
 	Endif   

	PLSQuery(cQuery,"TMP")
	
Endif

TMP->(DbGoTop())

lEnvia := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se retornou algum registro								         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  TMP->(EOF())
	lEnvia := .F.
Endif

If  lEnvia
    FERASE("LOG500.TXT")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis        			                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLog1 := {}
	aLog2 := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 502				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru502,{"Chave","C",022,0})
	aadd(aStru502,{"R502" ,"C",518,0})
	
	cNomArq	 := CriaTrab( aStru502, .T. )
	DbUseArea(.T.,,cNomArq,"R02",.T.)
	R02->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R02")
	R02->(DbSetorder(1))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 503				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru503,{"Chave","C",022,0})
	aadd(aStru503,{"R503" ,"C",509,0})
	
	cNomArq	 := CriaTrab( aStru503, .T. )
	DbUseArea(.T.,,cNomArq,"R03",.T.)
	R03->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R03")
	R03->(DbSetorder(1))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 504				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru504,{"Chave","C",022,0})
	aadd(aStru504,{"R504" ,"C",871,0})//Tamanho maximo do Layout + 20 Caracteres do RECNO
	aadd(aStru504,{"R504R" ,"C",20,0})
	
	cNomArq	 := CriaTrab( aStru504, .T. )
	DbUseArea(.T.,,cNomArq,"R04",.T.)
	R04->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R04")
	R04->(DbSetorder(1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 505				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aStru505,{"Chave","C",022,0})
	aadd(aStru505,{"R505" ,"C",151,0})
	
	cNomArq	 := CriaTrab( aStru505, .T. )
	DbUseArea(.T.,,cNomArq,"R05",.T.)
	R05->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
	DbSelectArea("R05")
	R05->(DbSetorder(1))
    
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodLay < "A500H"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario 510				                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru510,{"Chave","C",011,0})
		aadd(aStru510,{"R510" ,"C",291,0})
		
		cNomArq	 := CriaTrab( aStru510, .T. )
		DbUseArea(.T.,,cNomArq,"R10",.T.)
		R10->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R10")
		R10->(DbSetorder(1))
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria arquivo temporario 511				                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru511,{"Chave","C",011,0})
		aadd(aStru511,{"R511" ,"C",102,0})
		
		cNomArq	 := CriaTrab( aStru511, .T. )
		DbUseArea(.T.,,cNomArq,"R11",.T.)
		R11->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R11")
		R11->(DbSetorder(1))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura R512  								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru512,{"Chave","C",022,0})
		aadd(aStru512,{"R512" ,"C",248,0})
		
		cNomArq	 := CriaTrab( aStru512, .T. )
		DbUseArea(.T.,,cNomArq,"R12",.T.)
		R12->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R12")
		R12->(DbSetorder(1))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura R513  								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru513,{"Chave","C",022,0})
		aadd(aStru513,{"R513" ,"C",071,0})
		
		cNomArq	 := CriaTrab( aStru513, .T. )
		DbUseArea(.T.,,cNomArq,"R13",.T.)
		R13->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R13")
		R03->(DbSetorder(1))                                                         
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura R514  								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru514,{"Chave","C",022,0})
		aadd(aStru514,{"R514" ,"C",071,0})
		
		cNomArq	 := CriaTrab( aStru514, .T. )
		DbUseArea(.T.,,cNomArq,"R14",.T.)
		R14->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R14")
		R14->(DbSetorder(1))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura R515  								                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aStru515,{"Chave","C",022,0})
		aadd(aStru515,{"R515" ,"C",115,0})
		
		cNomArq	 := CriaTrab( aStru515, .T. )
		DbUseArea(.T.,,cNomArq,"R15",.T.)
		R15->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R15")
		R15->(DbSetorder(1))    
	EndIf
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo temporario 507				                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodLay >= "A500J"
		aadd(aStru507,{"Chave","C",022,0})
		aadd(aStru507,{"R507" ,"C",288,0})
		
		cNomArq	 := CriaTrab( aStru507, .T. )
		DbUseArea(.T.,,cNomArq,"R07",.T.)
		R07->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R07")
		R07->(DbSetorder(1))
	EndIf
	
	// Cria arquivo temporario 508				                                 
	If cCodLay >= "A500L"
		aadd(aStru508,{"Chave","C",022,0})
		aadd(aStru508,{"R508" ,"C",288,0})
		
		cNomArq	 := CriaTrab( aStru508, .T. )
		DbUseArea(.T.,,cNomArq,"R08",.T.)
		R08->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
		DbSelectArea("R08")
		R08->(DbSetorder(1))
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta variaveis R501...						                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cUniDes  := cOpeOriBTO
	dDatBas  := dDatabase
	
	cAnoMesAnt := PLSDIMAM(cAnoIniBTO,cMesIniBTO,"0")
	cCompet    := substr(cAnoMesAnt,3,2) + substr(cAnoMesAnt,5,2)
	
    If cCodLay >= "A500H"
		cNumDoc1  := PADR(cPrefixoBTO+cNumTitBTO,20) //strzero(val(cNumTitBTO),20) 	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para manipular o numero do documeto e o nome do arquivo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLS50012")
           aRetPto512 := ExecBlock("PLS50012",.F.,.F.,{cNumDoc1,cPrefixoBTO,cNumTitBTO,cCompet})     
           cNumDoc1	  := aRetPto512[1]   
           cNumTitBTO  := aRetPto512[2]
          If len(Alltrim(cNumTitBTO)) < 7
		   		cArqNom     := "N" + Replicate("_",7-len(Alltrim(cNumTitBTO)))+Alltrim(cNumTitBTO)	+ "." + substr(cCodOpeBTO,2,3)		
			Else
				cArqNom     := "N" + strzero(val(Iif(!Empty(cNumTitBTO),cNumTitBTO,BTO->BTO_NUMTIT)),7) + "." + substr(cCodOpeBTO,2,3)
			EndIf 
        EndIf
			 
	Else
		cNumDoc1  := strzero(val(cNumTitBTO),11)  
	EndIf
	cFatura   := cNumDoc1	
	
	cTipDoc1  := "1"
	If nTpMov $ "1,3"   
		If cCodLay >= "A500H"
			cNumDoc2	 :=PADR(cPreBTONDC+cNumNdc,20) //strzero(val(cNumNdc),20)
        Else
            cNumDoc2	 := strzero(val(cNumNdc),11)
        EndIf
		cNdc         := cNumDoc2
		cTipDoc2     := "1"
	EndIf
	dDatVen  := dVencSE1
	dDatEmi  := dEmisSE1
	nValor   := 0
	nRecR504 := 0
	nVlrR504 := 0
	lRecR504 := .F.
	nRecMat  := 0
	nRecOut  := 0
	nMaiMat  := 0
	nMaiOut  := 0
	
	While ! TMP->(EOF())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mensagem de processamento                                  				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsProcTXT("Processando " + TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))
		ProcessMessage()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BD6...                                           				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lAmbula  := .F.
		lInterc  := .F.
		lDiaria  := .F.               
		lHonInd  := .F.
		xHorFim  := ''
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BD6...                                           				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  ! BD6->(MsSeek(xFilial("BD6")+TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			aadd(aLog2,{"   BD6 nao encontrado","Chave BD6: ",TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
			PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			TMP->(DbSkip())
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh Ambulatorial...                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSenAut	:= ""
		If  BD6->BD6_ORIMOV == "1" //guia de servico/consulta
			If  BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				lAmbula := .T.
				cTipGui := "A"
				cAliCab := "BD5"
				cTpGuia := BD5->BD5_TIPGUI
				cSenAut	:= BD5->BD5_SENHA
				//cPrsGuiTis:=BD5->BD5_NUMIMP
			Endif     
			
			If BD6->BD6_TIPGUI == '06'
				lHonInd := .T.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se eh Internacao...                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BE4->(MsSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
				
				   nRecBD6  := BD6->(Recno()) 
                   nOrdBD6  := BD6->(IndexOrd()) 
                   nRecBR8  := BR8->(Recno()) 
                   nOrdBR8  := BR8->(IndexOrd())
                   cSenAut	:= BE4->BE4_SENHA 
                   //cPrsGuiTis:=BE4->BE4_NUMIMP
                   
                   BD6->(DbSetOrder(1))
                   If BD6->(MsSeek(xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)))
	                   While !BD6->(Eof()) .and. xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV) ==;
					          					  BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
	                      	
	                      	
	                      	cQuery := " SELECT COUNT(*) COUNT FROM "+cBD7name+" WHERE "
							cQuery += "   BD7_FILIAL = '"+BD6->BD6_FILIAL+"' AND "
							cQuery += "   BD7_CODOPE = '"+BD6->BD6_CODOPE+"' AND "
							cQuery += "   BD7_CODLDP = '"+BD6->BD6_CODLDP+"' AND "
							cQuery += "   BD7_CODPEG = '"+BD6->BD6_CODPEG+"' AND "
							cQuery += "   BD7_NUMERO = '"+BD6->BD6_NUMERO+"' AND "
							cQuery += "   BD7_ORIMOV = '"+BD6->BD6_ORIMOV+"' AND "
							cQuery += "   BD7_SEQUEN = '"+BD6->BD6_SEQUEN+"' "
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Itens de NF inseridos pelo Compras precisam ser exportados		         ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !BD6->BD6_MOTBPG $ '066-067-068'
								cQuery += " AND BD7_BLOPAG <> '1' "  
							EndIf	
							PlsQuery(cQuery,"QUERYBD7")
							
							If QUERYBD7->COUNT == 0 .or. BD6->BD6_BLOCPA == '1'
								QUERYBD7->(DbCloseArea())
								BD6->(DbSkip())
								Loop
							Else
								QUERYBD7->(DbCloseArea())
	                      	Endif
	                      	
	                      	cCodSer :=BD6->BD6_CODPRO
	                      	BR8->(DbSetOrder(3))  
	                      	If BR8->(MsSeek(xFilial("BR8")+cCodSer+BD6->BD6_CODPAD)) .and. BR8->BR8_TPPROC $ '4,6'
	                      		    lDiaria := .T.
	                      		    exit
	                      	Endif   	
	                      	BD6->(DbSkip())
	                      	
	                   Enddo
                   Endif   	
                   
				   BD6->(DbGoTo(nRecBD6))  
                   BD6->(DbSetOrder(nOrdBD6))
                   BR8->(DbGoTo(nRecBR8))  
                   BR8->(DbSetOrder(nOrdBR8))
            	   
				   If lDiaria
				   		lInterc := .T.
				   		cTipGui := "I"
				   		cAliCab := "BE4"
				   Else
				   		lAmbula := .T.
				   		cTipGui := "A"
				   		cAliCab := "BE4"
				   Endif
			Endif
		Endif
		If  ! lAmbula .and. ! lInterc
			aadd(aLog2,{"   A guia nao foi caracterizada como Ambulatorial nem como internacao. Verificar.","Chave BD6: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
			PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			TMP->(DbSkip())
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta vetor com BD6  		                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecnoBD6 := TMP->BD6_RECNO  
		cChave    := TMP->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
		aBD6      := {}
		lConsulta := .T.
		lTemCon   := .F.
		lExiProc  := .F. 
		nRecBR8   := BR8->(Recno())
		nOrdBR8   := BR8->(IndexOrd())          
		BR8->(DbSetOrder(1))
		While TMP->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)==cChave .and. ! TMP->(EOF())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se tem algum procedimento que nao eh consulta                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  cTipGui == "A"                                                 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   		//³ Definido diretamente consulta em PS 10101019 como SADT pois nao e        ³ 
		   		//³ possivel altera-lo no PLSISCON a carater de SIB e demais rotinas         ³
		   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AllTrim(TMP->BD6_CODPRO) == '10101039'
					lConsulta := .F.
				Else
					If ! PLSISCON(AllTrim(TMP->BD6_CODPAD),AllTrim(TMP->BD6_CODPRO))
						lConsulta := .F.
					Else
						lTemCon   := .T.
					Endif    
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamento para saber se existe algum procedimento na guia 				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(MsSeek(xFilial("BR8")+TMP->BD6_CODPAD+TMP->BD6_CODPRO)) .and. ;
				   BR8->BR8_TPPROC == '0' .and.;
				   (!PLSISCON(AllTrim(TMP->BD6_CODPAD),AllTrim(TMP->BD6_CODPRO)) .Or. AllTrim(TMP->BD6_CODPRO) == '10101039')
					
					lExiProc := .T.
				
				Endif
			Else
				lConsulta := .F.
			Endif
			
			aadd(aBD6,TMP->BD6_RECNO)
			TMP->(DbSkip())
		Enddo
		BR8->(dbGoTo(nRecBR8))
		BR8->(DbSetOrder(nOrdBR8))
		BD6->(dbGoTo(nRecnoBD6))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variaveis R502...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cLote   := subs(BD6->BD6_CODLDP,3,2)+strzero(val(BD6->BD6_CODPEG),6)
				
		If 	nTipoNota==1
			If cCodLay >= "A500F"  
				cNota := Alltrim(BD6->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))
			Else
				cNota := StrZero(Val(BD6->BD6_NUMERO),20)     	
			EndIf	
		ElseIf nTipoNota==2 
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    		//³ Caso o numero de impresso nao esteja preenchido, envia o numero da guia  ³
    		//³ pois o registro NR_NOTA e um campo mandatorio                            ³
	     	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If Empty(BD6->BD6_NUMIMP)
		    	If cCodLay >= "A500F"
			    	cNota := Alltrim(BD6->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))
			    Else
			    	cNota := StrZero(Val(BD6->BD6_NUMERO),20)
			    EndIf	
			Else
               	cNota := StrZero(Val(BD6->BD6_NUMIMP),20)
			EndIf    
		Else
			cNota := StrZero(Val(cSenAut),20) 
		EndIf           
				
		If Empty(cNota)
			If cCodLay >= "A500F"  
				cNota := Alltrim(BD6->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))
			Else
				cNota := StrZero(Val(BD6->BD6_NUMERO),20)
			EndIf	
		EndIf                                         
		
		cChaNot := cLote + strzero(val(BD6->BD6_NUMERO),11)
		If  cTipGui == "I"  // Internacao
			cTipNot := "3"
		Else
			If lHonInd
			    cTipNot := "4"  // Honorario Individual
			ElseIf  lConsulta
				cTipNot := "1"  // Consulta
			Else
				cTipNot := "2"  // SADT
			Endif
		Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Verifica se e a nota principal para preencher o campo ID_NOTA_PRINCIPAL  ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lConsulta 
			cIdNotPri := 'S'    
		ElseIf lHonInd	      
			cIdNotPri := 'N'    
		ElseIf cTipGui == "I" 
			IIF(Empty(BE4->BE4_GUIINT),cIdNotPri := 'S',cIdNotPri := 'N')
		Else
			IIF(Empty(BD5->BD5_GUIINT),IIF(Empty(BD5->BD5_GUIPRI),cIdNotPri := 'S',cIdNotPri := 'N'),cIdNotPri := 'N')
		EndIf	
     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Verifica versao TISS do Prestador                                        ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
	   	cArqImp  := ""  
	   	cVerTISS := "" 
	   	If cTipGui == "I" 
        	cArqImp := BE4->BE4_ARQIMP	
   		Else
   			If !lUsArImVe
	            BEA->(DbSetOrder(12))//BEA_FILIAL + BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI + BEA_ORIMOV
	            If BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV))) .And. !Empty(BEA->BEA_ARQIMP)
	            	cArqImp := BEA->BEA_ARQIMP	
	            EndIf     
	        Else
	               BCI->(dbSetOrder(1)) //BCI_FILIAL, BCI_CODOPE, BCI_CODLDP, BCI_CODPEG, BCI_FASE, BCI_SITUAC, R_E_C_N_O_, D_E_L_E_T_
				If BCI->(MsSeek(xFilial("BCI")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG)))
					cArqImp := BCI->BCI_ARQUIV
				Endif
	        EndIf
	   	EndIf   
	   	
        If !lUsArImVe
		   	If !Empty(cArqImp) .And. PLSALIASEXI("BXX") .And. BXX->(FieldPos("BXX_VERTIS")) > 0
		   		BXX->(DbSetOrder(4))//BXX_FILIAL + BXX_CODINT + BXX_ARQIN
		   		If BXX->(DbSeek(xFilial("BXX")+PlsIntPad()+cArqImp ))
					cVerTISS := BXX->BXX_VERTIS
				EndIf   	
		   	EndIf    
		Else
		 	If !Empty(cArqImp) .And. PLSALIASEXI("BXX") .And. BXX->(FieldPos("BXX_TISVER")) > 0
		   		BXX->(DbSetOrder(4))//BXX_FILIAL + BXX_CODINT + BXX_ARQIN
		   		If BXX->(DbSeek(xFilial("BXX")+PlsIntPad()+cArqImp ))
					cVerTISS := BXX->BXX_TISVER
				EndIf   	
 		  	EndIf  
		EndIf
			   	
	   	If !Empty(cArqImp) .And. Empty(	cVerTISS) .And. PLSALIASEXI("BSA") .And. BXX->(FieldPos("BSA_VERTIS")) > 0   
	   		BSA->(DbSetOrder(2))//BSA_FILIAL+BSA_CONTEU 
	   		If BSA->(DbSeek(xFilial("BSA")+cArqImp))
	   			cVerTISS := BSA->BSA_VERTIS
	   		EndIf	
	   	EndIf                       
	   	
	   	If !lUsArImVe
		   	If Empty(cVerTiss) .And. BAU->(FieldPos("BAU_VERTIS")) > 0  
		   	    aAreaBAU := BAU->(GetArea())
		   	    BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
		   	    If BAU->(DbSeek(xFilial("BAU")+iif(cTipGui == "I",BE4->BE4_CODRDA,BD5->BD5_CODRDA)))
	            	cVerTISS := BAU->BAU_VERTIS
	            EndIf 
	            RestArea(aAreaBAU)
		   	EndIf 
		Else
		 	If Empty(cVerTiss) .And. BAU->(FieldPos("BAU_TISVER")) > 0  
	   	        aAreaBAU := BAU->(GetArea())
	   	        BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
		   	    If BAU->(DbSeek(xFilial("BAU")+iif(cTipGui == "I",BE4->BE4_CODRDA,BD5->BD5_CODRDA)))
	            	cVerTISS := BAU->BAU_TISVER
	            EndIf 
	            RestArea(aAreaBAU)
	   		EndIf 
	   	EndIf
	   		   	   	
	   	If Empty(cVerTISS) 
	   		cVerTISS := PLSTISSVER()
	   	EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Verifica numero da Guia TISS Prestador                                   ³    
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
		If cTipGui == "I"   
			If Empty(BE4->BE4_ANOINT) .And. Empty(BE4->BE4_MESINT) .And. Empty(BE4->BE4_NUMINT) .And. !Empty(BE4->BE4_GUIINT)
				aAreaBE4 := BE4->(GetArea())
				If BE4->(DbSeek(xFilial("BE4")+BE4->BE4_GUIINT))  
					IIf(Empty(BE4->BE4_NUMIMP),cPrsGuiTis := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cPrsGuiTis := Padr(BE4->BE4_NUMIMP,20))
				EndIf
				RestArea(aAreaBE4)	
			Else
				IIf(Empty(BE4->BE4_NUMIMP),cPrsGuiTis := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cPrsGuiTis := Padr(BE4->BE4_NUMIMP,20))
			EndIf
		Else  
		    If lHonInd  
		    	B0D->(DbSetOrder(5))//B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI 
		    	If !Empty(BD5->BD5_NUMIMP)
		    		cPrsGuiTis := Padr(BD5->BD5_NUMIMP,20)
		    	ElseIf B0D->(DbSeek(xFilial("B0D")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))) 
		    		cPrsGuiTis := Padr(B0D->(B0D_CODOPE+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT),20)	
		    	EndIf	 
		    Else    
		        BEA->(DbSetOrder(12))//BEA_FILIAL + BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI + BEA_ORIMOV
            	If !Empty(BD5->BD5_NUMIMP)
		    		cPrsGuiTis := Padr(BD5->BD5_NUMIMP,20)
            	ElseIf BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
            		cPrsGuiTis := Padr(BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT),20)
            	EndIf 
		    EndIf
		EndIf      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³ Verifica numero da Guia TISS Principal                                   ³    
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	   	If cTipGui == "I"   
	    	aAreaBE4 := BE4->(GetArea()) 
	    	If !Empty(BE4->BE4_GUIINT) .And. BE4->(DbSeek(xFilial("BE4")+Alltrim(BE4->BE4_GUIINT))) 
	        	Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
	    	EndIf
	    	RestArea(aAreaBE4)
		Else  
		    If lHonInd  
		    	B0D->(DbSetOrder(5))//B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI
		    	If B0D->(DbSeek(xFilial("B0D")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		    		aAreaBE4 := BE4->(GetArea())
					If BE4->(DbSeek(xFilial("BE4")+Alltrim(B0D->B0D_GUIORI))) 
						Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
					EndIf
					RestArea(aAreaBE4)	 
		       	EndIf	 
		    Else    
		    	aAreaBE4 := BE4->(GetArea())   
		    	If BE4->(DbSeek(xFilial("BE4")+Alltrim(BD5->BD5_GUIINT))) 
		    	 	Iif(Empty(BE4->BE4_NUMIMP),cGuiPrTIS := Padr(BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT),20),cGuiPrTIS := Padr(BE4->BE4_NUMIMP,20))
		    	EndIf
		    	RestArea(aAreaBE4)
		    EndIf
		EndIf      
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos de auditores Versao 6.0                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipGui == "I" .And. lFilAudit .And. cCodLay >= "A500H"
			cNomMedAud := Padr(BE4->BE4_NMAUDI,40)
			cRegMedAud := Padr(BE4->BE4_RMAUDI,15)
			cUFMedAud  := PadR(BE4->BE4_UMAUDI,2)
			cNomEnfAud := Padr(BE4->BE4_NEAUDI,40)
			cRegEnfAud := Padr(BE4->BE4_REAUDI,15)	   
			cUFEnfAud  := PadR(BE4->BE4_UEAUDI,2)
		EndIf   
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    	//³                                                                          ³
	   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If BA1->(FieldPos("BA1_MATEDI")) > 0
   		   BA1->(DbSetOrder(2))
		   If BA1->(MsSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG))) .And. ! Empty(BA1->BA1_MATEDI)
		      cMatAnt := BA1->BA1_MATEDI
		   Else
		      cMatAnt := BD6->BD6_MATANT
		   Endif                        
		Else             
		   cMatAnt := BD6->BD6_MATANT
		Endif  
		
		cCodInt := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,01,4),"0"+substr(cMatAnt,01,3))
		cCodEmp := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,05,4),substr(cMatAnt,04,4))
		cMatric := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,09,6),substr(cMatAnt,08,6))
		cTipReg := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,15,2),substr(cMatAnt,14,2))
		cDigito := if(len(alltrim(cMatAnt))=17,substr(cMatAnt,17,1),substr(cMatAnt,16,1))
		
		If Empty(cDigito)
			cDigito := Modulo11(cCodInt+cCodEmp+cMatric+cTipReg)
		Endif
		
		cNomUsr := RetPonto(substr(BD6->BD6_NOMUSR+Space(25),1,25))
		
		If cTipGui=="A"
			If  ! empty(&(cAliCab+"->"+cAliCab+"_DATPRO"))
				cDt := substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),1,4) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),5,2) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),7,2)
			Else
				cDt := "0000/00/00"
			Endif
			If  ! empty(&(cAliCab+"->"+cAliCab+"_HORPRO"))
				cHr := StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),1,2)), 2, 0) + ":" + StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),3,2)), 2, 0) + ":00"+cGNT
			Else
				cHr := "00:00:00"+cGNT
			Endif
			cDtaAte :=  cDt + cHr
		Else
			If  ! empty(&(cAliCab+"->"+cAliCab+"_DATPRO"))
				cDt := substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),1,4) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),5,2) + "/" + substr(dtos(&(cAliCab+"->"+cAliCab+"_DATPRO")),7,2)
			Else
				cDt := "0000/00/00"
			Endif
			If  ! empty(&(cAliCab+"->"+cAliCab+"_HORPRO"))
				cHr := StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),1,2)), 2, 0) + ":" + StrZero(Val(substr(&(cAliCab+"->"+cAliCab+"_HORPRO"),3,2)), 2, 0) + ":00"+cGNT
			Else
				cHr := "00:00:00"+cGNT
			Endif
			cDtaAte :=  cDt + cHr
		Endif
		
		cCodCid := &(cAliCab+"->"+cAliCab+"_CID")
		
		cCodCid := StrTran(cCodCid,"*","")
		cCodCid := StrTran(cCodCid,"+","")
		cCodCid := StrTran(cCodCid,".","")
		cCodCid := Subs(AllTrim(cCodCid)+Space(06),1,6)
		
		If  empty(cCodCid)
			cCodCid := "Z00   "
		Endif                                        
		
		cAteAmb := IIF(cTipGui=="A" .And. lExiProc  ,"1","2")
		// Boa tarde Guilherme,
		//
		//	O correto entendimento sobre o campo ID_AMBULA é que ele sinaliza que o atendimento foi um tratamento ambulatorial, 
		//  o que normalmente ocorre em Pronto Socorro. 
		//	As únicas validações possíveis via programação para esse campo ID_AMBULA são: para consultas eletivas (1001-4 ou 1010101-2) 
		//  e para internações (presença do 503 e diária) o campo deve ser sempre sinalizado como 2 (não). Para os outros casos, a 
		//  informação é fornecida pelo prestador de serviço da Unimed Prestadora e somente pode ser avaliado através de 
		//  auditoria médica e não automaticamente pelo sistema.	 
		//
		// Atenciosamente
		// Denise Maria Lemes de Almeida 
		// Tecnologia da Informação - Unimed do Brasil 
		// Fone (0xx11) 3265-9838 
		//
		// A linha abaixo foi adicionada devido ao e-mail acima	
		If lExiProc .and. lTemCon
			cAteAmb := "2"
		Endif
		//O atendimento SOMENTE pode ser ambulatorial caso nao seja uma consulta e nao seja uma GIH
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca a tabela de Alias de Carater de Atendimento e Consulta             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay >= "A500I"
			BTP->(DbSetOrder(1))
			If BTP->(DbSeek(xFilial("BTP")+"23"))//Carater de Atendimento
				cAliCarAte := BTP->BTP_ALIAS
			EndIf	
			If BTP->(DbSeek(xFilial("BTP")+"52"))//Tipo de Consulta
				cAliTipCon := BTP->BTP_ALIAS
			EndIf	
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o registro TP_CARATER_ATEND - Passo 1: Internacao            	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipGui== "I"  
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra diferenciada PTU 6.1                                          	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	  
			If cCodLay >= "A500I"   
				cCarAtend := Space(1)  //Reinicializa
				cTipCon   := Space(1) //A Partir da versao 6.1, o tipo de consulta so e preenchido para atendimentos de consulta
	            
				If !Empty(cAliCarAte)
					cCarAtend := Alltrim(PLSGETVINC("BTU_CDTERM", cAliCarAte, nil, "23" , AllTrim(BE4->BE4_TIPADM), .F. , nil, nil ) )
				EndIf	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao achou vinculo BTU, procura na regra antiga                      	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(cCarAtend)
					DbSelectArea("BDR")
	           		BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
	           		If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
	               		If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
	                   		cCarAtend := BDR->BDR_CODEDI 
	               		Else
	                   		If BDR->BDR_CARINT == "E" //Eletiva
	                   	 		cCarAtend := "1"
	        	       		ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
	                   			 cCarAtend := "2"
	                   		EndIf 
	                   	EndIf	
	               	EndIf    
				EndIf 
 
				If Empty (cCarAtend)//Padrao e eletivo
					cCarAtend := '1'
				EndIf	 
		 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Regra inferior PTU 6.1   			                                   	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			Else		
			    DbSelectArea("BDR")
	            BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
	            If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
	                If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
	                    cTipCon := BDR->BDR_CODEDI 
	                Else
	                    If BDR->BDR_CARINT == "E" //Eletiva
	                        cTipCon := "0"
	                    ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
	                        cTipCon := "1"
	                    EndIf
	                EndIf    
	            Else
	                Do Case //Case falhe o Seek no Tipo de Guia, realiza o tratamento ja utilizado pelo sistema anteriormente
				        Case BD6->BD6_TIPCON == '1'//primeira
					        cTipCon := '0'
				        Case BD6->BD6_TIPCON == '2' //segmento
					        cTipCon := '2'
				        Case BD6->BD6_TIPCON == '3'//pre-natal
			   		        cTipCon := '3'
				        Otherwise
					        cTipCon := '0'
			        EndCase
	            EndIf
            EndIf
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Guias de Consulta/SADT/Honorario Individual                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        ElseIf cTipGui=="A" 
	        
	        cTipCon := '0' //Padrao
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para guias de honorario, devo posicionar na internacao origem            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If BD6->BD6_TIPGUI == '06' 
	
		    	BE4->(DbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
		    	If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT))
		    	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Regra diferenciada PTU 6.1                                          	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		If cCodLay >= "A500I"   

						cCarAtend := Space(1)  //Reinicializa
						cTipCon   := Space(1)
	                    If !Empty(cAliTipCon)
		    	  	   		cTipCon := Alltrim(PLSGETVINC("BTU_CDTERM", cAliTipCon, nil, "52" , BD6->BD6_TIPCON, .F. , nil, nil ) )
			            EndIf    
	 					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se nao achou De-Para TISS, usa De-Para pre-definido                   	 ³  
						//³	1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento;5=Retorno       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			            If Empty(cTipCon)
			            	Do Case 
			            		Case BD6->BD6_TIPCON == "1"//Primeira  
			            			cTipCon := "1"
			            		Case BD6->BD6_TIPCON == "2"//Seguimento
			            		  	cTipCon := "5"
			            		Case BD6->BD6_TIPCON == "3"//Pre-Natal
			            		 	cTipCon := "3"
			            		Case BD6->BD6_TIPCON == "4"//Por Encaminhamento
			            			cTipCon := "4"   	  
			            		Case BD6->BD6_TIPCON == "5"//Retorno
			            			cTipCon := "2"   		
			            	EndCase
			            EndIf

			            If !lConsulta .And. !Empty(cAliCarAte)
							cCarAtend := Alltrim(PLSGETVINC("BTU_CDTERM", cAliCarAte, nil, "23" , AllTrim(BE4->BE4_TIPADM), .F. , nil, nil )) 
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Nao achou vinculo BTU, procura na regra antiga                      	 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty(cCarAtend) .And. !lConsulta
							DbSelectArea("BDR")
			           		BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
			           		If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
			               		If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
			                   		cCarAtend := BDR->BDR_CODEDI 
			               		Else
			                   		If BDR->BDR_CARINT == "E" //Eletiva
			                   	 		cCarAtend := "1"
			        	       		ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
			                   			 cCarAtend := "2"
			                   		EndIf 
			                   	EndIf	
			               	EndIf    
						EndIf 
		                
						If Empty(cCarAtend) .And. !lConsulta//Padrao e eletivo
							cCarAtend := '1'
						EndIf	
  					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Regra inferior a PTU 6.1        	                                  	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		Else
				        DbSelectArea("BDR")
			            BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
			            If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
			                If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
			                    cTipCon := BDR->BDR_CODEDI 
			                Else
			                    If BDR->BDR_CARINT == "E" //Eletiva
			                        cTipCon := "0"
			                    ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
			                        cTipCon := "1"
			                    EndIf
			                EndIf    
			            Else
			                Do Case //Case falhe o Seek no Tipo de Guia, realiza o tratamento ja utilizado pelo sistema anteriormente
						        Case BD6->BD6_TIPCON == '1'//primeira
							        cTipCon := '0'
						        Case BD6->BD6_TIPCON == '2' //segmento
							        cTipCon := '2'
						        Case BD6->BD6_TIPCON == '3'//pre-natal
					   		        cTipCon := '3'
						        Otherwise
							        cTipCon := '0'
					        EndCase
			            EndIf
		            Endif
		    	EndIf  
	
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso exista uma guia de resumo sem diaria preciso posicionar na BE4      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    ElseIf BD6->BD6_TIPGUI == '05' 
		    	
		    	BE4->(DbSetOrder(1))//BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO + BE4_SITUAC + BE4_FASE
		    	If BE4->(DbSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Regra diferenciada PTU 6.1                                          	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    		If cCodLay >= "A500I"    
		    		
		    			cCarAtend := Space(1)  //Reinicializa
						cTipCon   := Space(1)
		    		    
		    		    If !Empty(cAliTipCon)
		       	  	   		cTipCon := Alltrim(PLSGETVINC("BTU_CDTERM", cAliTipCon, nil, "52" , BD6->BD6_TIPCON, .F. , nil, nil )) 
			            EndIf  
			           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se nao achou De-Para TISS, usa De-Para pre-definido                   	 ³  
						//³	1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento;5=Retorno       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			            If Empty(cTipCon)
			            	Do Case 
			            		Case BD6->BD6_TIPCON == "1"//Primeira  
			            			cTipCon := "1"
			            		Case BD6->BD6_TIPCON == "2"//Seguimento
			            		  	cTipCon := "5"
			            		Case BD6->BD6_TIPCON == "3"//Pre-Natal
			            		 	cTipCon := "3"
			            		Case BD6->BD6_TIPCON == "4"//Por Encaminhamento
			            			cTipCon := "4"   	  
			            		Case BD6->BD6_TIPCON == "5"//Retorno
			            			cTipCon := "2"   		
			            	EndCase
			            EndIf  
			            
			            If !lConsulta .And. !Empty(cAliCarAte)
							cCarAtend := Alltrim(PLSGETVINC("BTU_CDTERM", cAliCarAte, nil, "23" , AllTrim(BE4->BE4_TIPADM), .F. , nil, nil ) )
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Nao achou vinculo BTU, procura na regra antiga                      	 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty(cCarAtend) .And. !lConsulta
							DbSelectArea("BDR")
			           		BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
			           		If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
			               		If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
			                   		cCarAtend := BDR->BDR_CODEDI 
			               		Else
			                   		If BDR->BDR_CARINT == "E" //Eletiva
			                   	 		cCarAtend := "1"
			        	       		ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
			                   			cCarAtend := "2"
			                   		EndIf 
			                   	EndIf	
			               	EndIf    
						EndIf 
		 
						If Empty (cCarAtend) .And. !lConsulta//Padrao e eletivo
							cCarAtend := '1'
						EndIf	
	
		  	 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Regra inferior ao PTU 6.1	                                          	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	 		Else  
		  	 			lFindTpCon := .F. //Reinicializa
		  	 			
			    		DbSelectArea("BDR")
			            BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
			            If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(BE4->BE4_TIPADM))) 
			                lFindTpCon := .T.
			                If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
			                    cTipCon := BDR->BDR_CODEDI 
			                Else
			                    If BDR->BDR_CARINT == "E" //Eletiva
			                        cTipCon := "0"
			                    ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
			                        cTipCon := "1"
			                    EndIf
			                EndIf    
			            EndIf 
			            
			           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Nao achou no BE4, utiliza a BD6 padrao                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    	If !lFindTpCon
				    		Do Case
						    	Case BD6->BD6_TIPCON == '1'//primeira
							    	cTipCon := '0'
							    Case BD6->BD6_TIPCON == '2' .And. BD6->BD6_CODPRO = "10101012"//segmento
								    cTipCon := '2'
							    Case BD6->BD6_TIPCON == '3' .And. BD6->BD6_CODPRO = "10101012"//pre-natal
						   		    cTipCon := '3'
							    Otherwise
								    cTipCon := '0'
						    EndCase
				    	EndIf  
		    	   
			        EndIf    
		    	EndIf
		    
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ SADT e Consulta                                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		    Else 	
		    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Regra diferenciada PTU 6.1                                          	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  	
		    	If cCodLay >= "A500I"   
		    		cCarAtend := Space(1)       //Reinicializa
		    		cTipCon   := Space(1)  //Reinicializa
		    		If !Empty(cAliTipCon)
		 		    	cTipCon := Alltrim(PLSGETVINC("BTU_CDTERM", cAliTipCon, nil, "52" , BD6->BD6_TIPCON, .F. , nil, nil ) )
		 		    EndIf	 
		 	    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se nao achou De-Para TISS, usa De-Para pre-definido                   	 ³  
					//³	1=Primeira;2=Seguimento;3=Pre-Natal;4=Por Encaminhamento;5=Retorno       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        If Empty(cTipCon)
			           	Do Case 
			           		Case BD6->BD6_TIPCON == "1"//Primeira  
			           			cTipCon := "1"
			           		Case BD6->BD6_TIPCON == "2"//Seguimento
			           		  	cTipCon := "5"
			           		Case BD6->BD6_TIPCON == "3"//Pre-Natal
			           		 	cTipCon := "3"
			           		Case BD6->BD6_TIPCON == "4"//Por Encaminhamento
			           			cTipCon := "4"   	  
			           		Case BD6->BD6_TIPCON == "5"//Retorno
			           			cTipCon := "2"   		
			           	EndCase
			        EndIf 
		    	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Novo campo BD5_TIPADM tambem indica Emergencia/Urgencia                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    If BD5->(FieldPos("BD5_TIPADM")) > 0 .And. !lConsulta
						If AllTrim(BD5->BD5_TIPADM) == "4" .OR. AllTrim(BD5->BD5_TIPADM) == "5"
							cCarAtend := '2'
	                    ElseIf !Empty(cAliCarAte)
							cCarAtend := Alltrim(PLSGETVINC("BTU_CDTERM", cAliCarAte, nil, "23" , BD5->BD5_TIPADM, .F. , nil, nil ) )
						EndIf 
					EndIf  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Nao achou vinculo BTU, procura na regra antiga                      	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(cCarAtend) .And. !lConsulta
						DbSelectArea("BDR")
			       		BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD
			       		If BDR->(FieldPos("BDR_CODEDI")) > 0  .And. BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+BD5->BD5_TIPADM)) 
			           		If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
			               		cCarAtend := BDR->BDR_CODEDI 
			           		Else
			               		If BDR->BDR_CARINT == "E" //Eletiva
			               	 		cCarAtend := "1"
			      	       		ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
			               			cCarAtend := "2"
			               		EndIf 
			               	EndIf	
			           	EndIf    
					EndIf 
				
					If Empty (cCarAtend) .And. !lConsulta //Padrao e eletivo
						cCarAtend := '1'
					EndIf  
						
			  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Regra versao anterior a PTU 6.0                                       	 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  		
		    	Else
				    Do Case
					    Case BD6->BD6_TIPCON == '1'//primeira
						    cTipCon := '0'
					    Case BD6->BD6_TIPCON == '2' .And. BD6->BD6_CODPRO = "10101012"//segmento
						    cTipCon := '2'
					    Case BD6->BD6_TIPCON == '3' .And. BD6->BD6_CODPRO = "10101012"//pre-natal
				   		    cTipCon := '3'
					    Otherwise
						    cTipCon := '0'
				    EndCase
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Novo campo BD5_TIPADM tambem indica Emergencia/Urgencia                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    If BD5->(FieldPos("BD5_TIPADM")) > 0 .AND. (AllTrim(BD5->BD5_TIPADM) == "4" .OR. AllTrim(BD5->BD5_TIPADM) == "5")
						cTipCon := '1'
					EndIf
				EndIf	
				
				
			EndIf
		EndIf   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ DT_PROTOCOLO e DT_PGTO_PRESTADOR                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDatProtoc := Dtos(BD6->BD6_DTANAL)
		If !Empty(BD6->BD6_DTPAGT) 
			cDatPagam  := Dtos(BD6->BD6_DTPAGT) 
		Else
		   BDT->(DbSetOrder(1))//BDT_FILIAL + BDT_CODINT + BDT_ANO + BDT_MES + dtos(BDT_DATINI) + dtos(BDT_DATFIN)
		   If BDT->(DbSeek(xFilial("BDT")+PlsIntPad()+BD6->(BD6_ANOPAG+BD6_MESPAG)))
               cDatPagam  := Dtos(BDT->BDT_DATFIN)	
		   EndIf
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para tratar DT_PROTOCOLO e DT_PGTO_PRESTADOR            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLS50008")
           aRetPto508 := ExecBlock("PLS50008",.F.,.F.,{BD6->(Recno())})     
           cDatProtoc := aRetPto508[1]   
           cDatPagam  := aRetPto508[2] 
        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ NR_CNPJ_FORNECEDOR - Trecho removido pois enviava CPNJ para todos itens  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		             
		                                    
 		/*If BAU->(DbSeek(xFilial("BAU")+BD6->BD6_CODRDA))
			iF !Empty(BAU->BAU_CPFCGC) .And. BAU->BAU_TIPPE == "J"
				cCnpjFor:= Strzero(Val(BAU->BAU_CPFCGC),14,0)		
		    Else
		        cCnpjFor:= Replicate("0",14)
		    Endif
		Endif */
		
		cTipPac := IIF(cTipGui=="A" .and. cAliCab == "BD5" ,strzero(val(BD5->(BD5_TIPPAC)),1),"1")
		If  ! cTipPac $ "1,2,3,4,5,6,7,8,9"
			cTipPac := "1"
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o registro REG_INTERNACAO                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipGui == "I" 
			cTpRegInt := BE4->BE4_REGINT
		EndIf
 	    
 	    If ExistBlock("PLS50007")
           aRetPto507 := ExecBlock("PLS50007",.F.,.F.,{cTipCon})
           If ValType(aRetPto507) == "A" .And. Len(aRetPto507) >= 1
               cTipCon := aRetPto507[1]
          Endif   
        Endif   
        

		If cVerTISS < "3.00.00"
			If cTipGui=="A"  
				If cAliCab == "BD5"
					cTpSCSADT  := BD5->BD5_TIPSAI
				Else
					cTpSCSADT  := "5"
				Endif
			Else
				cTpSCSADT := space(1)
			Endif
		Else
			cTpSCSADT := space(1)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variaveis R503...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        cTipNas    := "00" // Tipo de Internacao Obstetrica
        
        If cVerTISS < "3.00.00"
			cQtNasViv  := "00" // Nascidos Vivos a Termo
			cQtNasMor  := "00" // Nascidos Mortos
			cQtNasVPr  := "00" // Nascidos Vivos Prematuros
			cQtObiPre  := "0"  // Obito Neonatal precoce
			cQtObiTar  := "0"  // Obito Neonatal Tardio
			cID_OBT1   := "N"					  
			cID_OBT2   := "N"					
			cID_OBT3   := "N"					
			cID_OBT4   := "N"					
			cID_OBT5   := "N"					
			cID_OBT6   := "N"				
			cID_OBT7   := "N"			
			cID_OBT8   := "N"						 
			cID_OBT9   := "N"  
			cTP_OBTMULH:= "1"
		Else
			cQtNasViv  := "00" // Nascidos Vivos a Termo
			cQtNasMor  := "00" // Nascidos Mortos
			cQtNasVPr  := "00" // Nascidos Vivos Prematuros
			cQtObiPre  := "0" // Obito Neonatal precoce
			cQtObiTar  := "0" // Obito Neonatal Tardio
			cID_OBT1   := Space(1)					  
			cID_OBT2   := Space(1)					
			cID_OBT3   := Space(1)					
			cID_OBT4   := Space(1)					
			cID_OBT5   := Space(1)					
			cID_OBT6   := Space(1)				
			cID_OBT7   := Space(1)			
			cID_OBT8   := Space(1)						 
			cID_OBT9   := Space(1)
			cTP_OBTMULH:= Space(1)
		EndIf						
		cTP_FATURA := "1"						  
		cCD_CIDOBT := space(6)					
		cNR_DECOBT := space(7)						  
		cNR_VIVO1  := space(15)						  
		cNR_VIVO2  := space(15)
		cNR_VIVO3  := space(15)
		cNR_VIVO4  := space(15)
		cNR_VIVO5  := space(15)
		
		If cVerTISS < '3.00.00'
			cIndAcid   := '0'			      
		Else
			cIndAcid   := '9' //9 = Não Acidente			      
		EndIf
		
		cTiAutUnim :=If(BD5->BD5_TPGRV=="1","1","2") // Tipo de autorizaçõa TP_AUTORIZ				      
		xHorFim  := ''

		If cTipGui == "A"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava a senha de Autorizacao...                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If len(Alltrim(&(cAliCab+"->"+cAliCab+"_NRAOPE"))) > 10 
				cNroAut := Substr(&(cAliCab+"->"+cAliCab+"_NRAOPE"),1,10)
			Else
				cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAOPE")),10)
			EndIf
			If val(cNroAut) == 0
				
				nRecBEA := BEA->(Recno())
				nOrdBEA := BEA->(IndexOrd())     
				cGuiSol := BD5->BD5_NRLBOR  
				
				//tratamento para virada de versao... tem q considerar que guias podem ter sido importadas na 10 e estao gerando na 11	
				If !Empty(cGuiSol) 
					BEA->(DbSetOrder(1))
					If BEA->(MsSeek(xFilial('BEA')+cGuiSol))		
						//pego o dado da guia orinal
						If  ! empty(BEA->BEA_NRAOPE)
							cNroAut := strzero(val(BEA->BEA_NRAOPE),10)
						Endif                                          
					Endif
					BEA->(DbGoto(nRecBEA))
					BEA->(DbSetOrder(nOrdBEA))
				Endif
			Endif
			
			
			If  val(cNroAut) > 0
				cUniAut := cCodInt
				cCodExc := "L"
			Else
				cUniAut := "0000"
				cCodExc := "0"
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Guia de Honorario Individual                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If BD6->BD6_TIPGUI == "06"    
			    aAreaBE4 := BE4->(GetArea())
    			cDtHrInt := Space(21) 
				cDtHrSai := Space(21)
			    If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT))   
			    	nRecBE4 := BE4->(Recno())	
			    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifico se a Guia de Solicitação tem data de Alta                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        xHorFim  := strtran(strtran(BD5->BD5_HORPRO,':',''),' ','')
                    xHorFim  := substr(xHorFim,1,2) + ":"+ substr(xHorFim,3,2)
		           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se TISS 3.00.00 utiliza Data Inicio e Fim do faturamento                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		            If cVerTISS >= "3.00.00" .And. lDTTiss .And. cCodLay >= "A500H"
                    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   	//³ Procura uma de resumo com data de alta preenchida dentro do periodo      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cWhilBE4HI := xFilial("BE4")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
						BE4->(DbSetOrder(15))//BE4_FILIAL + BE4_GUIINT  
			
						If BE4->(DbSeek(xFilial("BE4")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)))    
							
							While cWhilBE4HI == xFilial("BE4")+BE4->BE4_GUIINT .And. !BE4->(Eof())
							    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   			//³ Prioridade: Data Iicio e Fim de Faturamento                              ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Empty(BE4->BE4_DTFIMF) .And. ;
								    ((BD6->BD6_DATPRO > BE4->BE4_DTINIF) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTINIF .And. BD6->BD6_HORPRO >= BE4->BE4_HRINIF)) .And. ;
								    ((BD6->BD6_DATPRO < BE4->BE4_DTFIMF) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTFIMF .And. BD6->BD6_HORPRO <= BE4->BE4_HRFIMF))  
								 
									cDtHrInt := substr(dtos(BE4->BE4_DTINIF),1,4) + "/" +; 
						  		   	substr(dtos(BE4->BE4_DTINIF),5,2) + "/" + ;
								    substr(dtos(BE4->BE4_DTINIF),7,2)       + ;
		 							Substr(BE4->BE4_HRINIF,1,2)+":"+ ;
									Substr(BE4->BE4_HRINIF,3,2)+":"+ ;
								   	Iif(Len(ALLTRIM(BE4->BE4_HRINIF)) >5, Substr(BE4->BE4_HRINIF,5,2),"00")+cGNT   

				     		
								    cDtHrSai := substr(dtos(BE4->BE4_DTFIMF),1,4) + "/" +;
				     				substr(dtos(BE4->BE4_DTFIMF),5,2) + "/" +;
								  	substr(dtos(BE4->BE4_DTFIMF),7,2)		  +;  
								  	Substr(BE4->BE4_HRFIMF,1,2)+":"+ ;
							    	Substr(BE4->BE4_HRFIMF,3,2)+":"+ ;
							    	Iif(Len(ALLTRIM(BE4->BE4_HRFIMF)) >5, Substr(BE4->BE4_HRFIMF,5,2),"00")+cGNT 
							    	
							    	Exit  
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   			//³ Nao achei Data Inicio/Fim de Faturamento, uso Data de Internacao/Alta    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							    If !Empty(BE4->BE4_DTALTA) .And. ;  
							    	((BD6->BD6_DATPRO > BE4->BE4_DATPRO) .Or. (BD6->BD6_DATPRO == BE4->BE4_DATPRO .And. BD6->BD6_HORPRO >= BE4->BE4_HORPRO)) .And. ;
								    ((BD6->BD6_DATPRO < BE4->BE4_DTALTA) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTALTA .And. BD6->BD6_HORPRO <= BE4->BE4_HRALTA))  
								       
						            cDtHrInt := substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
						  		    substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
								    substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
								    Substr(BE4->BE4_HORPRO,1,2)+":"+ ;
								    Substr(BE4->BE4_HORPRO,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HORPRO)) >5, Substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
		
						     		
						     		cDtHrSai := substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +; 
				     				substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
								    substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
								    Substr(BE4->BE4_HRALTA,1,2)+":"+ ;
								    Substr(BE4->BE4_HRALTA,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HRALTA)) >5, Substr(BE4->BE4_HRALTA,5,2),"00")+cGNT   
									
									Exit
								EndIf
								
								BE4->(DbSkip())
							EndDo
						EndIf                                                                    

                  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   	//³ Nao achei resumo, busco a solicitacao                                    ³
					   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
					   	If Empty(cDtHrInt) .And. Empty(cDtHrSai)  
					   		BE4->(DbSetOrder(1))
					   		BE4->(dbGoTo(nRecBE4))  
					   		
                    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   		//³ Prioridade: Data Iicio e Fim de Faturamento                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !Empty(BE4->BE4_DTFIMF) .And. ;
							    ((BD6->BD6_DATPRO > BE4->BE4_DTINIF) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTINIF .And. BD6->BD6_HORPRO >= BE4->BE4_HRINIF)) .And. ;
							    ((BD6->BD6_DATPRO < BE4->BE4_DTFIMF) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTFIMF .And. BD6->BD6_HORPRO <= BE4->BE4_HRFIMF))  
							 
								cDtHrInt := substr(dtos(BE4->BE4_DTINIF),1,4) + "/" +; 
						  	   	substr(dtos(BE4->BE4_DTINIF),5,2) + "/" + ;
							    substr(dtos(BE4->BE4_DTINIF),7,2)       + ;
		 						Substr(BE4->BE4_HRINIF,1,2)+":"+ ;
								Substr(BE4->BE4_HRINIF,3,2)+":"+ ;
							   	Iif(Len(ALLTRIM(BE4->BE4_HRINIF)) >5, Substr(BE4->BE4_HRINIF,5,2),"00")+cGNT   

						   	    
						   	    
							        
							    cDtHrSai := substr(dtos(BE4->BE4_DTFIMF),1,4) + "/" +;
				     			substr(dtos(BE4->BE4_DTFIMF),5,2) + "/" +;
							  	substr(dtos(BE4->BE4_DTFIMF),7,2)		  +;  
							  	Substr(BE4->BE4_HRFIMF,1,2)+":"+ ;
							   	Substr(BE4->BE4_HRFIMF,3,2)+":"+ ;
							   	Iif(Len(ALLTRIM(BE4->BE4_HRFIMF)) >5, Substr(BE4->BE4_HRFIMF,5,2),"00")+cGNT 
							    	
							   	  
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   		//³ Nao achei Data Inicio/Fim de Faturamento, uso Data de Internacao/Alta    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Empty(cDtHrInt) .And. Empty(cDtHrSai) .And. !Empty(BE4->BE4_DTALTA) .And. ; 
							    	((BD6->BD6_DATPRO > BE4->BE4_DATPRO) .Or. (BD6->BD6_DATPRO == BE4->BE4_DATPRO .And. BD6->BD6_HORPRO >= BE4->BE4_HORPRO)) .And. ;
								    ((BD6->BD6_DATPRO < BE4->BE4_DTALTA) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTALTA .And. BD6->BD6_HORPRO <= BE4->BE4_HRALTA))  
								       
						        cDtHrInt := substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
						  	    substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
							    substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
							    Substr(BE4->BE4_HORPRO,1,2)+":"+ ;
							    Substr(BE4->BE4_HORPRO,3,2)+":"+ ;
							    Iif(Len(ALLTRIM(BE4->BE4_HORPRO)) >5, Substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
		
						     		
						    	cDtHrSai := substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +; 
				     			substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
							    substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
							    Substr(BE4->BE4_HRALTA,1,2)+":"+ ;
							    Substr(BE4->BE4_HRALTA,3,2)+":"+ ;
							    Iif(Len(ALLTRIM(BE4->BE4_HRALTA)) >5, Substr(BE4->BE4_HRALTA,5,2),"00")+cGNT   
									
								
							EndIf
                        EndIf
                    
		        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se TISS inferior a versao 3.00.00 utiliza Data de Internacao e alta      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        Else 
			        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   	//³ Procura uma de resumo com data de alta preenchida dentro do periodo      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cWhilBE4HI := xFilial("BE4")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
						BE4->(DbSetOrder(15))//BE4_FILIAL + BE4_GUIINT  
						
						If BE4->(DbSeek(xFilial("BE4")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)))    
							While cWhilBE4HI == xFilial("BE4")+BE4->BE4_GUIINT .And. !BE4->(Eof())

							    If !Empty(BE4->BE4_DTALTA) .And. ;   
							    	((BD6->BD6_DATPRO > BE4->BE4_DATPRO) .Or. (BD6->BD6_DATPRO == BE4->BE4_DATPRO .And. BD6->BD6_HORPRO >= BE4->BE4_HORPRO)) .And. ;
								    ((BD6->BD6_DATPRO < BE4->BE4_DTALTA) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTALTA .And. BD6->BD6_HORPRO <= BE4->BE4_HRALTA))  
								       
						            cDtHrInt := substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
						  		    substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
								    substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
								    Substr(BE4->BE4_HORPRO,1,2)+":"+ ;
								    Substr(BE4->BE4_HORPRO,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HORPRO)) >5, Substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
		
						     		
						     		cDtHrSai := substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +; 
				     				substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
								    substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
								    Substr(BE4->BE4_HRALTA,1,2)+":"+ ;
								    Substr(BE4->BE4_HRALTA,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HRALTA)) >5, Substr(BE4->BE4_HRALTA,5,2),"00")+cGNT   
									
									Exit
								EndIf
								
								BE4->(DbSkip())
							EndDo	
			        		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					   		//³ Nao achei resumo, busco a solicitacao                                    ³
					   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
					   		BE4->(DbSetOrder(1))					   		
					   		BE4->(dbGoTo(nRecBE4))
			        		If Empty(cDtHrInt) .And. Empty(cDtHrSai) .And. Empty(BE4->BE4_DTALTA)
			        		
			        		 	If !Empty(BE4->BE4_DTALTA) .And. ;  
							    	((BD6->BD6_DATPRO > BE4->BE4_DATPRO) .Or. (BD6->BD6_DATPRO == BE4->BE4_DATPRO .And. BD6->BD6_HORPRO >= BE4->BE4_HORPRO)) .And. ;
								    ((BD6->BD6_DATPRO < BE4->BE4_DTALTA) .Or. (BD6->BD6_DATPRO == BE4->BE4_DTALTA .And. BD6->BD6_HORPRO <= BE4->BE4_HRALTA))  
								       
						            cDtHrInt := substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
						  		    substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
								    substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
								    Substr(BE4->BE4_HORPRO,1,2)+":"+ ;
								    Substr(BE4->BE4_HORPRO,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HORPRO)) >5, Substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
		
						     		
						     		cDtHrSai := substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +; 
				     				substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
								    substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
								    Substr(BE4->BE4_HRALTA,1,2)+":"+ ;
								    Substr(BE4->BE4_HRALTA,3,2)+":"+ ;
								    Iif(Len(ALLTRIM(BE4->BE4_HRALTA)) >5, Substr(BE4->BE4_HRALTA,5,2),"00")+cGNT   
									
									
								EndIf
			        		EndIf
			        	EndIf
			        
					EndIf	
			    EndIf
			    RestArea(aAreaBE4)
			Else
				cDtHrInt := Space(21) 
				cDtHrSai := Space(21)
				xHorFim  := strtran(strtran(BD5->BD5_HORPRO,':',''),' ','')
                xHorFim  := substr(xHorFim,1,2) + ":"+ substr(xHorFim,3,2)
			EndIf	
			//0=Relacionado ao trabalho;1=Acidente de Transito;2=Outros Acidente;9=Nao Acidente
			If lHonInd  
		    	B0D->(DbSetOrder(5))//B0D_FILIAL + B0D_OPEMOV + B0D_CODLDP + B0D_CODPEG + B0D_NUMGUI
		    	If B0D->(DbSeek(xFilial("B0D")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		    		aAreaBE4 := BE4->(GetArea())
					If BE4->(DbSeek(xFilial("BE4")+Alltrim(B0D->B0D_GUIORI))) 
						Do Case
			    			Case Empty(BE4->BE4_INDACI) .and. cVerTISS < '3.00.00' //0-Nao informado
			        			cIndAcid := "0"
						    Case BE4->BE4_INDACI == "0" //1-Acidente do trabalho        
						        cIndAcid := "1"
						    Case BE4->BE4_INDACI == "1" //2-Acidente de transito
						        cIndAcid := "2"               
						    Case BE4->BE4_INDACI == "2" //3-Acidente - outros   
						        cIndAcid := "3"
							Case ( Empty(BE4->BE4_INDACI).OR. BE4->BE4_INDACI=="9" )  .and. cVerTISS >= '3.00.00'      // 9-Não acidente
								cIndAcid := "9"
							EndCase
					EndIf
					RestArea(aAreaBE4)	 
		       	EndIf	 
		       	
		    Else    
		        BEA->(DbSetOrder(12))//BEA_FILIAL + BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI + BEA_ORIMOV
            	If BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
            		Do Case
			   		    Case Empty(BEA->BEA_INDACI) .and. cVerTISS < '3.00.00'//0-Nao informado
					        cIndAcid := "0"
					    Case BEA->BEA_INDACI == "0" //1-Acidente do trabalho        
			    		    cIndAcid := "1"
					    Case BEA->BEA_INDACI == "1" //2-Acidente de transito
					        cIndAcid := "2"               
			   			Case BEA->BEA_INDACI == "2" //3-Acidente - outros   
			       			cIndAcid := "3"   
	       				Case ( Empty(BEA->BEA_INDACI).OR. BEA->BEA_INDACI=="9" )  .and. cVerTISS >= '3.00.00'      // 9-Não acidente
							cIndAcid := "9"
						EndCase
            	EndIf 
            EndIf	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava a senha de Autorizacao...                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄcÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNroAut := ''
			nRecBE4 := &(cAliCab+"->(Recno())")
			nOrdBE4 := &(cAliCab+"->(IndexOrd())")     
			cGuiSol := &(cAliCab+"->"+cAliCab+"_GUIINT")  
			
			If  ! empty(&(cAliCab+"->"+cAliCab+"_NRAOPE"))
				cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAOPE")),10)
			Else                                              // Botucatu pediu que buscasse no NRAEMP qdo NRAOPE estivesse vazio ??? AGS
				cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAEMP")),10)   // Rever este caso para os demais clientes ??? AGS
			Endif
			//tratamento para virada de versao... tem q considerar que guias podem ter sido importadas na 10 e estao gerando na 11	
			If !Empty(cGuiSol) .and. Empty(cNroAut)
				&(cAliCab+"->(DbSetOrder("+alltrim(str(1))+"))")
				&(cAliCab+"->(MsSeek('"+xFilial(cAliCab)+cGuiSol+"'))")		
				//pego o dado da guia orinal
				If  ! empty(&(cAliCab+"->"+cAliCab+"_NRAOPE"))
					cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAOPE")),10)
				Else                                              // Botucatu pediu que buscasse no NRAEMP qdo NRAOPE estivesse vazio ??? AGS
					cNroAut := strzero(val(&(cAliCab+"->"+cAliCab+"_NRAEMP")),10)   // Rever este caso para os demais clientes ??? AGS
				Endif                                          
				&(cAliCab+"->(DbGoto("+alltrim(str(nRecBE4))+"))")
				&(cAliCab+"->(DbSetOrder("+alltrim(str(nOrdBE4))+"))")
			Endif
			If  val(cNroAut) > 0
				cUniAut := cCodInt
				cCodExc := "C"
			Else
				cUniAut := "0000"
				cCodExc := "0"
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca procedimento principal na Autorizacao...                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChaAut := xFilial("BEJ") + BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)
			cProPri := Space(8)
			
			BEJ->(MsSeek( cChaAut ))
			
			While  ! BEJ->(EOF()) .and. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT)==cChaAut
				
				If  BEJ->BEJ_PROPRI == "1"
					cProPri := BEJ->BEJ_CODPRO
					EXIT
				Endif
				
				BEJ->(DbSkip())
			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona a RDA...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BAU->(MsSeek( xFilial("BAU")+BE4->BE4_CODRDA ))
				cCGCHos := strzero(val(BAU->BAU_CPFCGC),14)
			Else
				cCGCHos := replicate("0",14)
			Endif
			cUniHos := BE4->BE4_OPERDA
			
			If  nTipoCRDA == 1
				cCodHos := strzero(val(BE4->BE4_CODRDA),8)
			Else
				If  Empty(BAU->BAU_CONREG)
					cCodHos := "00" + BAU->BAU_CODIGO
				Else
					cCodHos := "00" + StrZero(Val(BAU->BAU_CONREG),6)
				Endif
			Endif
			cNomHos := RetPonto(substr(BE4->BE4_NOMRDA+Space(25),1,25))

			cTipAco := IIF(strzero(val(BE4->BE4_PADINT),1) == "1","B ","A ")
			
			If AllTrim(cTipAco) == "A"
			   cFatMul := "0100"
			Else
			   cFatMul := "0200"
			Endif   
			
			xHorFim  := strtran(strtran(BE4->BE4_HORPRO,':',''),' ','')
            xHorFim  := substr(xHorFim,1,2) + ":"+ substr(xHorFim,3,2)
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se TISS 3.00.00 utiliza Data Inicio e Fim do faturamento                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If cVerTISS >= "3.00.00" .And. cCodLay >= "A500H" .And. BE4->(FieldPos("BE4_DTINIF")) > 0 .And. ;
                                          							 BE4->(FieldPos("BE4_HRINIF")) > 0 .And. ;
                                       							     BE4->(FieldPos("BE4_DTFIMF")) > 0 .And. ;
                                       								 BE4->(FieldPos("BE4_HRFIMF")) > 0  
                                              
           	   	cDtHrInt := substr(dtos(BE4->BE4_DTINIF),1,4) + "/" +; 
			  		    substr(dtos(BE4->BE4_DTINIF),5,2) + "/" + ;
					    substr(dtos(BE4->BE4_DTINIF),7,2)       + ;
					    Substr(BE4->BE4_HRINIF,1,2)+":"+ ;
					    Substr(BE4->BE4_HRINIF,3,2)+":"+ ;
					    Iif(Len(ALLTRIM(BE4->BE4_HRINIF)) >5, Substr(BE4->BE4_HRINIF,5,2),"00")+cGNT     
					    
				cDtHrSai := substr(dtos(BE4->BE4_DTFIMF),1,4) + "/" +; 
	     				substr(dtos(BE4->BE4_DTFIMF),5,2) + "/" +;
					    substr(dtos(BE4->BE4_DTFIMF),7,2)		  +;
					    Substr(BE4->BE4_HRFIMF,1,2)+":"+ ;
					    Substr(BE4->BE4_HRFIMF,3,2)+":"+ ;
					    Iif(Len(ALLTRIM(BE4->BE4_HRFIMF)) >5, Substr(BE4->BE4_HRFIMF,5,2),"00")+cGNT  
	    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se TISS inferior a versao 3.00.00 utiliza Data de Internacao e alta      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            Else
		    	cDtHrInt := substr(dtos(BE4->BE4_DATPRO),1,4) + "/" +; 
			  		    substr(dtos(BE4->BE4_DATPRO),5,2) + "/" + ;
					    substr(dtos(BE4->BE4_DATPRO),7,2)       + ;
					    substr(BE4->BE4_HORPRO,1,2) + ":"	     + ;
					    substr(BE4->BE4_HORPRO,3,2) + ":"       + ;
					    Iif(len(Alltrim(BE4->BE4_HORPRO))==6,substr(BE4->BE4_HORPRO,5,2),"00")+cGNT   
					    
	
				cDtHrSai := substr(dtos(BE4->BE4_DTALTA),1,4) + "/" +;
	     				substr(dtos(BE4->BE4_DTALTA),5,2) + "/" +;
					    substr(dtos(BE4->BE4_DTALTA),7,2)		  +;
					    substr(BE4->BE4_HRALTA,1,2) + ":"		  +;
					    substr(BE4->BE4_HRALTA,3,2) + ":00"+cGNT   
            EndIf
            
			Do Case
			    Case Empty(BE4->BE4_INDACI) .and. cVerTISS < '3.00.00' //0-Nao informado
			        cIndAcid := "0"
			    Case BE4->BE4_INDACI == "0" //1-Acidente do trabalho        
			        cIndAcid := "1"
			    Case BE4->BE4_INDACI == "1" //2-Acidente de transito
			        cIndAcid := "2"               
			    Case BE4->BE4_INDACI == "2" //3-Acidente - outros   
			        cIndAcid := "3"                                   
				Case ( Empty(BE4->BE4_INDACI) .and. BE4->BE4_INDACI =="9" ) .or. cVerTISS >= '3.00.00'
					cIndAcid := "9"			        
			EndCase
			
			BIY->(DbSetOrder(1))
			If BIY->(MsSeek(xFilial("BIY")+BE4->BE4_CODOPE+BE4->BE4_TIPALT))
				If  BIY->(FieldPos("BIY_MOTSAI")) > 0 .and. !Empty(BIY->BIY_MOTSAI)
					cTipSai := strzero(val(BIY->BIY_MOTSAI),2)
				Else
					cTipSai := If(empty(BE4->BE4_TIPALT),"11",strzero(val(BE4->BE4_TIPALT),2))
				Endif
			Else
				cTipSai := If(empty(BE4->BE4_TIPALT),"11",strzero(val(BE4->BE4_TIPALT),2))
			Endif

			If ExistBlock("PLS500EX")
			   cTipInt := ExecBlock("PLS500EX",.F.,.F.,{ BE4->BE4_GRPINT, BE4->BE4_TIPINT })
			Else
				If BQR->(FieldPos("BQR_CODEDI")) > 0
					BQR->(dbSetOrder(1))
					If BQR->(MsSeek(xFilial("BQR")+BE4->(BE4_GRPINT+BE4_TIPINT)))
						cTipInt := AllTrim(BQR->BQR_CODEDI)
					Else
						cTipInt := " "
					EndIf
				Else
				   	Do Case
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "01"
				           cTipInt := "1" // Internacao Clinica
			    	  Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "02"
				           cTipInt := "6" // Pediatrica
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "03"
				           cTipInt := "7" // Psiquiatrica
				      Case BE4->BE4_GRPINT == "1" .And. BE4->BE4_TIPINT == "05"
				           cTipInt := "3" // Internacao Obstetrica
				      Case BE4->BE4_GRPINT == "2" .And. BE4->BE4_TIPINT == "01"
				           cTipInt := "2" // Internacao Cirurgica
				      Case BE4->BE4_GRPINT == "2" .And. BE4->BE4_TIPINT == "03"
				           cTipInt := "3" // Internacao Obstetrica
			    	  Otherwise
			        	   cTipInt := BE4->BE4_GRPINT + "." + BE4->BE4_TIPINT
				   	EndCase        
				EndIf
			EndIf
                
			If  ! cTipInt $ "1,2,3,6,7"
				aadd(aLog2,{"   Tipo Internacao invalida: " + cTipInt,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
				cTipInt := "0"
  			    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			Endif
			
			cTP_FATURA := Iif(BE4->BE4_TIPFAT == "T",'1','2')
			cCD_CIDOBT := left(BE4->BE4_CIDOBT,6)					
			cNR_DECOBT := left(BE4->BE4_NRDCOB,7)					
			cTP_OBTMULH:= strzero(val(BE4->BE4_OBTMUL),1)				      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                          	                                             ³
			//³ Angelo - 20/10/2005                                                      ³
			//³ O BE4_TIPNAS teve o tamanho alterado de 2 para 4 em funcao da nova       ³
			//³ versao do SIP, porem o PTU continuou como era antes.                     ³
			//³ Esta alteracao sera revista para manter a compatibilidade com o PTU.     ³
			//³ A alteracao abaixo foi feita (de forma temporaria) porque Botucatu ja    ³
			//³ havia feito a alteracao do tamanho do campo.                             ³
			//³ Isto esta na lista de bops.                                              ³
			//³                          	                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  lSipNew // ja alterou a base de dados para a nova estrutura do SIP
				If lCposV30
		            If cTipInt == "3"  // Internacao Obstetrica
						cTipNas	:= strzero(val(BE4->BE4_TIPNAS),2)
						If  ! cTipNas $ "00,01,02,03,04,05,06,07,08,09,10,11,12"
		        	        aadd(aLog2,{"   Tipo Nascimento invalido: " + cTipNas,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			                PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			            Endif 
			            
			            If cVerTISS < "3.00.00"
							cQtNasViv := StrZero(BE4->BE4_NASVIV, 2, 0) // Nascidos Vivos a Termo
					  		cQtNasMor := StrZero(BE4->BE4_NASMOR, 2, 0) // Nascidos Mortos
					   		cQtNasVPr := StrZero(BE4->BE4_NASVPR, 2, 0) // Nascidos Vivos Prematuros
					   		cQtObiPre := StrZero(BE4->BE4_OBTPRE, 1, 0) // Obito Neonatal precoce
							cQtObiTar := StrZero(BE4->BE4_OBTTAR, 1, 0) // Obito Neonatal Tardio
							Do Case 
								Case cTipNas == '01'// Em Gestacao
									cID_OBT1   := "S"					
								Case cTipNas == '02'// Aborto
									cID_OBT2   := "S"					
								Case cTipNas == '06'// Transtorno materno relacionado a gravidez
									cID_OBT3   := "S"					
								Case cTipNas == '07'// Complic. Puerperio
									cID_OBT4   := "S"
								Case cTipNas == '08'	// Atend. ao RN na sala de parto				
									cID_OBT5   := "S"					
								Case cTipNas == '09'// Complicacao Neonatal
									cID_OBT6   := "S"				
								Case cTipNas == '10'// Bx. Peso < 2,5 Kg
									cID_OBT7   := "S"
								Case cTipNas == '11'	 // Parto Cesareo		
									cID_OBT8   := "S"
								Case cTipNas == '12'	// Parto Normal					 
									cID_OBT9   := "S"
								Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  1 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  1)//parto normal
									cID_OBT9   := "S"
								Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  2 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  2)//parto cesaria
									cID_OBT8   := "S"
								Case cTipNas $ '03,04,05' .and. (val(BE4->BE4_TIPPAR) ==  3 .or. val(strtran(BE4->BE4_TIPPAR,"1.","")) ==  3 .or. BE4->BE4_ATENRN == '1')//Atend. ao RN na sala de parto                                   
         					  		cID_OBT5   := "S"							
					   		EndCase     
							//novos campos criados no TISS                						
							If BE4->(FieldPos("BE4_EMGEST")) > 0 .and. BE4->BE4_EMGEST == '1'
								cID_OBT1   := "S"
							Endif
							If BE4->(FieldPos("BE4_ABORTO")) > 0 .and. BE4->BE4_ABORTO == '1'
								cID_OBT2   := "S"
							Endif     
							If BE4->(FieldPos("BE4_TRAGRA")) > 0 .and. BE4->BE4_TRAGRA == '1'
								cID_OBT3   := "S"
							Endif       
							If BE4->(FieldPos("BE4_COMURP")) > 0 .and. BE4->BE4_COMURP == '1'
								cID_OBT4   := "S"
							Endif       
							If BE4->(FieldPos("BE4_ATESPA")) > 0 .and. BE4->BE4_ATESPA == '1'
								cID_OBT5   := "S"
							Endif     
							If BE4->(FieldPos("BE4_COMNAL")) > 0 .and. BE4->BE4_COMNAL == '1'
								cID_OBT6   := "S"
							Endif       
							If BE4->(FieldPos("BE4_BAIPES")) > 0 .and. BE4->BE4_BAIPES == '1'
								cID_OBT7   := "S"
							Endif       
							If BE4->(FieldPos("BE4_PARCES")) > 0 .and. BE4->BE4_PARCES == '1'
								cID_OBT8   := "S"
							Endif                 
							If BE4->(FieldPos("BE4_PATNOR")) > 0 .and. BE4->BE4_PATNOR == '1'
								cID_OBT9   := "S"
							Endif  
						Else
							cQtNasViv := "00" // Nascidos Vivos a Termo
				  			cQtNasMor := "00" // Nascidos Mortos
				 			cQtNasVPr := "00" // Nascidos Vivos Prematuros
				 			cQtObiPre := "0"  // Obito Neonatal precoce
				 			cQtObiTar := "0"  // Obito Neonatal Tardio
							cID_OBT1  := Space(1)				  
							cID_OBT2  := Space(1)				
							cID_OBT3  := Space(1)					
							cID_OBT4  := Space(1)				
							cID_OBT5  := Space(1)					
							cID_OBT6  := Space(1)				
							cID_OBT7  := Space(1)			
							cID_OBT8  := Space(1)						 
							cID_OBT9  := Space(1)
						EndIf	     									
						cNR_VIVO1  := padr(alltrim(BE4->BE4_NRDCNV),15)        
						cNR_VIVO2  := space(15)
						cNR_VIVO3  := space(15)
						cNR_VIVO4  := space(15)
						cNR_VIVO5  := space(15)							
					Else
						cTipNas   := "00" // Tipo de Internacao Obstetrica
						If cVerTISS < "3.00.00"
							cQtNasViv := "00" // Nascidos Vivos a Termo
				  			cQtNasMor := "00" // Nascidos Mortos
				 			cQtNasVPr := "00" // Nascidos Vivos Prematuros
				 			cQtObiPre := "0"  // Obito Neonatal precoce
				 			cQtObiTar := "0"  // Obito Neonatal Tardio
							cID_OBT1  := "N"					  
							cID_OBT2  := "N"					
							cID_OBT3  := "N"					
							cID_OBT4  := "N"					
							cID_OBT5  := "N"					
							cID_OBT6  := "N"				
							cID_OBT7  := "N"			
							cID_OBT8  := "N"						 
							cID_OBT9  := "N"  
						Else 
							cQtNasViv := "00" // Nascidos Vivos a Termo
				  			cQtNasMor := "00" // Nascidos Mortos
				 			cQtNasVPr := "00" // Nascidos Vivos Prematuros
				 			cQtObiPre := "0"  // Obito Neonatal precoce
				 			cQtObiTar := "0"  // Obito Neonatal Tardio
							cID_OBT1  := Space(1)				  
							cID_OBT2  := Space(1)				
							cID_OBT3  := Space(1)					
							cID_OBT4  := Space(1)				
							cID_OBT5  := Space(1)					
							cID_OBT6  := Space(1)				
							cID_OBT7  := Space(1)			
							cID_OBT8  := Space(1)						 
							cID_OBT9  := Space(1)
						EndIf  
											
						cNR_VIVO1  := space(15)						  
						cNR_VIVO2  := space(15)
						cNR_VIVO3  := space(15)
						cNR_VIVO4  := space(15)
						cNR_VIVO5  := space(15)							
					EndIf
				EndIf
			Else
				cTipNas	:= strzero(val(BE4->BE4_TIPNAS),1)
				If  ! cTipNas $ "0,1,2,3,4,5,6"
					aadd(aLog2,{"   Tipo Nascimento invalido: " + cTipNas,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
				    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Endif
			Endif 			
		Endif
		
		If cTipGui == "A"
			cAliasCab := "BD5"
		Else
			cAliasCab := "BE4"
		EndIf

		cSgConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_SIGLA"), 12)
		cNrConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_REGSOL"), 15)
		cUFConsReq := PadR(&(cAliasCab + "->" + cAliasCab + "_ESTSOL"), 2)
		cNomeReq   := RetPonto(PadR(&(cAliasCab + "->" + cAliasCab + "_NOMSOL"), 40))
		cSolicBase := &(cAliasCab + "->" + cAliasCab + "_ESTSOL")+&(cAliasCab + "->" + cAliasCab + "_REGSOL")+&(cAliasCab + "->" + cAliasCab + "_SIGLA")
		If ! Empty(cSolicBase)
		   If BB0->(MsSeek(xFilial("BB0")+cSolicBase))
			   cCNPJReq := StrZero(Val(BB0->BB0_CGC), 14, 0)
		   Else
   		       cCNPJReq := REPLICATE("0",14)
		   EndIf
		Else
		   cCNPJReq := REPLICATE("0",14)
		Endif   

		If &(cAliasCab + "->" + cAliasCab + "_ATERNA") == '1' .Or. (cAliasCab == 'BE4' .And. BE4->BE4_ATENRN == '1')
			cIDRN  := 'S'
		Else
	 		cIDRN  := 'N'
		EndIf
			    
		cDatAut := Dtos(&(cAliasCab + "->" + cAliasCab + "_DATPRO"))
		If cAliasCab == "BE4"
			cDatSol := cDatAut 
		Else
		    cDatSol := Dtos(&(cAliasCab + "->" + cAliasCab + "_DATSOL"))
		EndIf	   
		
		If Empty(cDatSol) .And. !Empty(cDatAut ) .And. &(cAliasCab + "->" + cAliasCab + "_TIPGUI") =="06"
			cDatSol:= cDatAut 
	    EndIf           
	    
		nRecBAU := BAU->(RecNo())
		nIndBAU := BAU->(IndexOrd())
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Posiciona na BAU para buscar campos do prestador requisitante que estao vazios ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BAU->(DbSetOrder(5))
		If BAU->(MsSeek(xFilial("BAU")+&(cAliasCab + "->" + cAliasCab + "_CDPFSO"), .F.))
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ SG_CONS_PROF_REQ  - Sigla do Conselho Profissional do prestador requisitante   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! Empty(cSgConsReq) .And. ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
			   cSgConsReq := PadR(BAU->BAU_SIGLCR, 12)
	           If ! Empty(cSgConsReq) .And. ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
			      cSgConsReq := PadR("OUT", 12)
			      Conout("SIGAPLS - PLSUA500 - BD7_SIGLA invalido ["+Alltrim(&(cAliasCab + "->" + cAliasCab + "_SIGLA"))+"] Guia "+&(cAliasCab + "->(" + cAliasCab + "_CODLDP+" + cAliasCab + "_CODPEG+" + cAliasCab + "_NUMERO)"))
			   Endif
			Endif 
	
			If ! ( AllTrim(cSgConsReq) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
			      cSgConsReq := PadR("OUT", 12)
			      Conout("SIGAPLS - PLSUA500 - BD7_SIGLA invalido ["+Alltrim(&(cAliasCab + "->" + cAliasCab + "_SIGLA"))+"] Guia "+&(cAliasCab + "->(" + cAliasCab + "_CODLDP+" + cAliasCab + "_CODPEG+" + cAliasCab + "_NUMERO)"))
			Endif
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ NR_CONS_PROF_REQ  - Número do Conselho Profissional do prestador requisitante  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If empty(cNrConsReq) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3
			   cNrConsReq := PadR(BAU->BAU_CONREG, 15)     
			   If Empty(cNrConsReq) .And. cTipNot <> "1"
					aAdd(aLog2, {"   Nr Conselho Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   EndIf
			Endif   
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ SG_UF_CONS_REQ  - Sigla da Unidade Federativa do Conselho Profissional do prest³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If empty(cUFConsReq)
			   cUFConsReq := PadR(BAU->BAU_ESTCR, 2)
			   If Empty(cUFConsReq) .And. cTipNot <> "1"
					aAdd(aLog2, {"   UF Conselho Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   EndIf
			Endif   
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ NM_PREST_REQ  - Nome do prestador requisitante                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Empty(cNomeReq)
			   cNomeReq := RetPonto(PadR(BAU->BAU_NOME, 40))
			   If Empty(cNomeReq) .And. cTipNot <> "1"
					aAdd(aLog2, {"   Nome Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   EndIf
			   
			   If cTipNot == "1" .And. ! Empty(cNomeReq)
			      cNomeReq := Space(40)
			   Endif   
			Endif   
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ NR_CNPJ_CPF_REQ  - Número do CNPJ ou do CPF do prestador requisitante          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Empty(cCNPJReq)
			   cCNPJReq := StrZero(Val(BAU->BAU_CPFCGC), 14)
			   If Empty(Val(cCNPJReq)) .And. cTipNot <> "1"
					aAdd(aLog2, {"   CPF/CGC Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   EndIf       
			   
			   If cTipNot == "1"
	   		      cCNPJReq := REPLICATE("0",14)
	   		   Endif   
			Endif   
		EndIf     
		
				                  
		/*If Val(AllTrim(DE9->DE9_VERLAY)) >= 3
			BBF->(MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+&(cAliasCab + "->" + cAliasCab + "_OPERDA")))      // busca a primeira especialidade da rda
			If  BAQ->(MsSeek( xFilial("BAQ")+&(cAliasCab + "->" + cAliasCab + "_OPERDA")+SubStr(BBF->BBF_CODESP,5,3)))  // busca o codigo da especialidade para PTU
				cCdEspeReq := StrZero(Val(BAQ->BAQ_INTERC),2)
			Else
				cCdEspeReq := Replicate("0",2)
				If cTipNot <> "1" 
					aAdd(aLog2, {"   Especialidade Solicitante em branco","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    	PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			    EndIf
			Endif
		Endif*/
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico o CBOS do Prestador Solicitante                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  cVerTISS <= "2.02.03"
	  		cCBOSSol := '999999'
		Else
			cCBOSSol := '000000'
		Endif
		If cTipNot <> '1'.and.  cVerTISS > "3.00.00" //Tipo de Nota Consulta forca '000000'
			If BD6->(FieldPos("BD6_ESPSOL")) > 0 .And. !Empty(BD6->BD6_ESPSOL)
				If BAQ->(DbSeek(xFilial("BAQ")+PlsIntPad()+BD6->BD6_ESPSOL)) .And. !Empty(BAQ->BAQ_CBOS)     
					cCBOSSol := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6) 
				Else
					aAdd(aLog2, {"   CBOS Solicitante nao encontrado ou nao informado - Verificar Alias: BAQ"," Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
				    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				EndIf  	
			Else
				BB0->(DbSetOrder(4))//BB0_FILIAL + BB0_ESTADO + BB0_NUMCR + BB0_CODSIG + BB0_CODOPE
				If BB0->(DbSeek(xFilial("BB0")+&(cAliasCab + "->" + cAliasCab + "_ESTSOL")+&(cAliasCab + "->" + cAliasCab + "_REGSOL")+&(cAliasCab + "->" + cAliasCab + "_SIGLA")))
					If BB0->BB0_VINC == '1' //1=Faz parte da Rede de Atendimento  
						aAreaBAU := BAU->(GetArea())
		            	BAU->(DbSetOrder(5))//BAU_FILIAL + BAU_CODBB0
		            	BAU->(DbSeek(xFilial("BAU")+BB0->BB0_CODIGO))
		            	
		            	BAX->(DbSetOrder(1))//BAX_FILIAL + BAX_CODIGO + BAX_CODINT + BAX_CODLOC + BAX_CODESP + BAX_CODSUB
		               	If BAX->(DbSeek(xFilial("BAX")+BAU->BAU_CODIGO))  
		            		While xFilial("BAX")+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODIGO) .And. !BAX->(Eof())
								If BAX->BAX_ESPPRI == "1" 
									If BAQ->(DbSeek(xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP))) .And. !Empty(BAQ->BAQ_CBOS)
							    		cCBOSSol := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6)
						    			Exit
						    		Else
						    			cAliCrCBO := "BAQ"
						    		EndIf 
								Else
									cAliCrCBO := "BAX"
								EndIf  
								BAX->(DbSkip())
		                    EndDo
		            	Else
		            		cAliCrCBO := "BAX"
		            	EndIf  
		            	RestArea(aAreaBAU)	
					Else //2=Nao faz parte da Rede de Atendimento
		            	BQ1->(DbSetOrder(1))//BQ1_FILIAL + BQ1_CODIGO + BQ1_CODESP
		            	If BQ1->(DbSeek(xFilial("BQ1")+BB0->BB0_CODIGO))	
		            		BAQ->(DbSetOrder(1))//BAQ_FILIAL + BAQ_CODINT + BAQ_CODESP
							If BAQ->(DbSeek(xFilial("BAQ")+PlsIntPad()+BQ1->BQ1_CODESP))      
								cCBOSSol := Substr(PLSDELIM(BAQ->BAQ_CBOS),1,6)
							Else
								cAliCrCBO := "BAQ"
							EndIf  
		            	Else
		            		cAliCrCBO := "BQ1"
		            	EndIf
					EndIf  
					
					If Val(cCBOSSol) == 0
						aAdd(aLog2, {"   CBOS Solicitante nao encontrado - Verificar Alias: "+cAliCrCBO," Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
					    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			        EndIf
				EndIf
				BAU->(DbSetOrder(nIndBAU))
				BAU->(DbGoTo(nRecBAU)) 
			EndIf 
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para tratar o prestador solicitante                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLS50010")
			aRetPto510 :=  ExecBlock("PLS50010",.F.,.F.,{cSgConsReq,cNrConsReq,cUFConsReq,cNomeReq,cCNPJReq})
			cSgConsReq  := PadR(aRetPto510[1],12)   
        	cNrConsReq  := PadR(aRetPto510[2],15)
        	cUFConsReq  := Padr(aRetPto510[3],02)
        	cNomeReq    := Padr(aRetPto510[4],40)
        	cCNPJReq    := Padr(aRetPto510[5],14)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Critica se um campo do prestador requisitante esta vazio                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipNot <> "1" .And. ; //Empty(&(cAliasCab + "->" + cAliasCab + "_CDPFSO")) .and. Val(AllTrim(DE9->DE9_VERLAY)) >= 3// Nao eh consulta e solicitante em branco
			(Empty(cSgConsReq) .Or. Empty(cNrConsReq) .Or. Empty(cUFConsReq) .Or. Empty(cNomeReq) .Or. Empty(cCNPJReq) )
      
      		aAdd(aLog2, {"   Guia sem Prestador Solicitante","Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MOTIVO_ENCERRAM - Motivo de encerramento                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMotEncer := Space(2)
		If cAliasCab == "BE4"		
			If BIY->(FieldPos("BIY_CODEDI")) > 0
				BIY->(DbSetOrder(1))//BIY_FILIAL + BIY_CODOPE + BIY_CODSAI
				If BIY->(DbSeek(xFilial("BIY")+PlsIntPad()+BE4->BE4_TIPALT))
					If !Empty(BIY->BIY_CODEDI)
						cMotEncer := BIY->BIY_CODEDI 
					Else   
						aAdd(aLog2, {"   Codigo EDI Motivo de Encerramento nao informado (BIY_CODEDI)"," Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
					EndIf
				EndIf
			Else
				aAdd(aLog2, {"   Necessario criar o campo BIY_CODEDI"," Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		  		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			EndIf	
		EndIf
		//cTpAtend :=01  Remoção
		//cTpAtend :=02  Pequena Cirurgia
		//cTpAtend :=03  Terapias
		//cTpAtend :=04  Consultas
		//cTpAtend :=05  Exames
		//cTpAtend :=06  Atendimento Domicilar
		//cTpAtend :=07  SADT Internado  somente com diária associada e ID_AMBULA = "2" (não)
		//cTpAtend :=08  Quimioterapia
		//cTpAtend :=09  Radioterapia
		//cTpAtend :=10  TRS (Terapia Renal Substitutiva)
		//cTpAtend :=11  Pronto Socorro     
		//cTpAtend :=12  Ocupacional
		//cTpAtend :=13  Pequeno Atendimento (sutura, gesso e outros)
		cTpAtend := space(2)
		
		If cTipGui=="A"
			If cAliCab == "BD5"
				If BD5->BD5_TIPGUI == '01' .and. Empty(BD5->BD5_TIPATE)
					cTpAtend := "04"
				ElseIf !Empty(BD5->BD5_TIPATE) 
					cTpAtend := BD5->BD5_TIPATE
				ElseIf BD5->BD5_TIPGUI == '06'
				    cTpAtend := '07' //Honorario Individual assume o tipo Internacao
				Endif
			Else
			    cTpAtend := "05"
			Endif
		Endif  
		
		If cTipGui=="A" .and. Empty(cTpAtend)
			If Val(AllTrim(DE9->DE9_VERLAY)) >= 3
				aAdd(aLog2, {"   Tipo Nota Invalido - Não foi possível definir Tipo de Atendimento","Tipo Nota: " + cTipNot + " / Chave " + cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
				PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			Endif
		Endif    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para versao 6.1 (layout A500I)                                           ³
        //³ 1. TP_NOTA = 1 (Consulta)  												 ³	
        //³ TP_NOTA = 2 (SP/SADT) e o campo TP_ATENDIMENTO = 4 (Consulta)            ³
        //³ Para os demais casos, preencher com branco.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay >= "A500I" .And. !(cTipNot == '1' .Or. (cTipNot =='2' .And. cTpAtend == '04'))
			cTipCon := Space(1)	
		EndIf   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Versao 6.3 - Para TP_NOTA=1,3 ou 4, TP_ATENDIMENTO preencher com brancos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
		If cCodLay >= "A500J" .And. cTipNot $ "134"
			cTpAtend := Space(2)
		EndIf
		
		If cCodLay >= "A500I" .And. !(cTipNot $ "2/3") 
			cCarAtend := Space(1)
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regra Guia Principal para PTU 5.0                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cGuiPri    := ""   
		lFindBE4GP := .F.
		
		If cTipGui == "A" 
			If !Empty(BD5->BD5_GUIINT)   
				aAreaBE4 := BE4->(GetArea())     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Primeiramente procuro uma guia de Resumo, se nao achar, procuro a        ³     
				//³ guia de solicitacao de internacao                                        ³	
	   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BE4->(DbSetOrder(15))//BE4_FILIAL+BE4_GUIINT
				If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT)) 
					While xFilial("BE4")+BE4->BE4_GUIINT == BD5->(BD5_FILIAL+BD5_GUIINT) .And. !BE4->(Eof())
						If BD5->BD5_DATPRO >= BE4->BE4_DATPRO .And. ;
						  (BD5->BD5_DATPRO <= BE4->BE4_DTALTA .Or. Empty(BE4->BE4_DTALTA)) .And. BE4->BE4_TIPGUI == "05"
							lFindBE4GP := .T.
							Exit
						EndIf 
						BE4->(DbSkip())
					EndDo
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Guia de solicitacao                                                      ³     
	   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lFindBE4GP
					BE4->(DbSetOrder(1))
					If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT)) 
						While xFilial("BE4")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO) == BD5->(BD5_FILIAL+BD5_GUIINT) .And. !BE4->(Eof())
							If BD5->BD5_DATPRO >= BE4->BE4_DATPRO .And. ;
							  (BD5->BD5_DATPRO <= BE4->BE4_DTALTA .Or. Empty(BE4->BE4_DTALTA)) .And. BE4->BE4_TIPGUI == "03"
								lFindBE4GP := .T.
								Exit
							EndIf 
							BE4->(DbSkip())
						EndDo
			 		EndIf
				EndIf

				If lFindBE4GP 
					If 	nTipoNota == 1           
						If cCodLay >= "A500F"
			    			cGuiPri := Alltrim(BE4->(BE4_CODLDP+BE4_CODPEG+BE4_NUMERO))  
			    		Else
			       			cGuiPri := StrZero(Val(BE4->BE4_NUMERO),20)    
			       		EndIf	
	   				ElseIf nTipoNota == 2 
					    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			    		//³ Caso o numero de impresso nao esteja preenchido, envia o numero da guia  ³
				     	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				     	If Empty(BE4->BE4_NUMIMP)
						   	If cCodLay >= "A500F"
			    		   		cGuiPri := Alltrim(BE4->(BE4_CODLDP+BE4_CODPEG+BE4_NUMERO))   
			    		   	Else
			       		   		cGuiPri := StrZero(Val(BE4->BE4_NUMERO),20)
			       		   	EndIf	
						Else
			               	cGuiPri := StrZero(Val(BE4->BE4_NUMIMP),20)   
			            EndIf  
		 				
		 			Else  
		 				cGuiPri := StrZero(Val(BE4->BE4_SENHA),20)    
		   			EndIf           
				EndIf
				RestArea(aAreaBE4)	  
			EndIf
		EndIf     

        If cTipGui == "A" .And. !Empty(BD5->BD5_GUIPRI) .And. Empty(cGuiPri) .And. !lFindBE4GP .And. Empty(BD5->BD5_GUIINT)  


			cGuiPri:= PESQNUMIN(BD5->BD5_GUIPRI,"2")

        EndIf

		If Empty(cGuiPri)
			cGuiPri := Replicate("0",20)
		Endif
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regra antiga de Guia Principal                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipGui=="A" 
			cGuiPri := IIF( Empty(strzero(val(BD5->BD5_GUIINT),20)) ,strzero(val(BD5->BD5_GUIPRI),20),strzero(val(BD5->BD5_GUIINT),20) ) 
		Else
			cGuiPri := Replicate("0",20)
		Endif
		
		If Empty(val(cGuiPri))
			cGuiPri := cNota
		Endif */
		
		For iBD6 := 1 to len(aBD6)  
			cDesPct:= ""
			cCodPct:= ""			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BD6...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BD6->(dbGoTo(aBD6[iBD6]))

			If cTipGui <> "A"   
				If cTipNas $ "03,04,05"
					If BD6->(BD6_CODPAD+BD6_CODPRO) $ "0145080038,0145080194,0231309054" // Cesariana com Histerectomia, Cesariana - feto unico ou multiplo
						cTipNas := "11"
					ElseIf BD6->(BD6_CODPAD+BD6_CODPRO) $ "0145080186,0145080100,0231309127,0231309135" // Parto (via baixa), Parto multiplo por via baixa
						cTipNas := "12"
					EndIf
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BR8...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BR8->(MsSeek( xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO) ))
				cClasse := BR8->BR8_CLASSE
			Else
				cClasse := "000000"
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se tem codigo de Unidade de Medida                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCodUnMed  := "000" 
			If BR8->BR8_TPPROC $ "1/2/5/7" .And. BA8->(FieldPos("BA8_UNMEDI")) > 0 
				BA8->(DbSetOrder(4))//BA8_FILIAL+BA8_CODPRO+BA8_CODTAB
				If BA8->(DbSeek(xFilial("BA8")+BR8->BR8_CODPSA)) .And. !Empty(BA8->BA8_UNMEDI)
		     		cCodUnMed  := Strzero(Val(BA8->BA8_UNMEDI),3)  
				EndIf				
			EndIf  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CD_REF_MATERIAL_FAB                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCodRefFab := IIf(cCodLay >= "A500I",Space(60),Space(30))  
			cCodRecPre := Replicate("0",10)
			If BD6->(FieldPos("BD6_REFFED")) > 0 .And. Alltrim(BD6->BD6_CODPRO) == cMatMedGen
				If !Empty(BD6->BD6_REFFED)
					cCodRefFab := IIf(cCodLay >= "A500I",Padr(BD6->BD6_REFFED,60),Padr(BD6->BD6_REFFED,30))
				Else
					aadd(aLog2,{"   OPME Generico sem cod. referencia do material no fabricante: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			        PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				EndIf			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Novos campos OPME versao 6.3                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			cIDPagForn := "0"
			cPagNomFor := Space(40)
			cDetRegAnv := Space(50)
			cNumNFForn := Space(20)      
			cCnpjFor   := Replicate("0",14)
			cRegAnvis := Space(15)
				
			If Alltrim(cCodLay) >= "A500J" .And. lBX6Field .And. (BR8->BR8_TPPROC == "5" .Or. Alltrim(BD6->BD6_CODPRO) == cMatMedGen )
		
				//Vou priorizar os dados informados na BX6
				BX6->(DbSetOrder(1))//BX6_FILIAL + BX6_CODOPE + BX6_CODLDP + BX6_CODPEG + BX6_NUMERO + BX6_ORIMOV + BX6_SEQUEN + BX6_CODPAD + BX6_CODPRO
				If BX6->(DbSeek(xFilial("BX6")+BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN))) 
			    	//ID_PAG_FORN
			    	If !Empty(BX6->BX6_PAGFOR)
			    		cIDPagForn := BX6->BX6_PAGFOR
			    	EndIf  

			    	//NM_FORNECEDOR  
			    	If !Empty(BX6->BX6_NOMFOR)
			    		cPagNomFor := Substr(BX6->BX6_NOMFOR,1,40)
			    	EndIf

			    	//DET_REG_ANVISA
			    	If !Empty(BX6->BX6_DREANV)
			    		cDetRegAnv := Substr(BX6->BX6_DREANV,1,50)
			    	EndIf
			    
			    	//NR_NOTA_FISCAL_FORN 
			    	If !Empty(BX6->BX6_NNFFOR)
			    		cNumNFForn := Substr(BX6->BX6_NNFFOR,1,20)
			    	EndIf      
			    	
			    	If !Empty(BX6->BX6_CNPJFO)
			    		cCnpjFor:= Strzero(Val(BX6->BX6_CNPJFO),14,0)
			    	EndIf	 
			    	
			    	//NR_REG_ANVISA
			    	If !Empty(BX6->BX6_REGANV)
			    		cRegAnvis := Substr(BX6->BX6_REGANV,1,15)
			    	Else
			    		BA8->(DbSetOrder(4))//BA8_FILIAL+BA8_CODPRO+BA8_CODTAB
			   			If BA8->(DbSeek(xFilial("BA8")+BR8->BR8_CODPSA)) .And. !Empty(BA8->BA8_RGANVI)
				  			cRegAnvis := Padr(Substr(BA8->BA8_RGANVI,1,15),15)                                                                            	
			   			EndIf   
			    	EndIf
			    		 
				EndIf	
			 
				//Verifico se o evento foi atrelado a uma NF, posso utilizar esses dados se nao informados na BX6 
				SF1->(DbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO       
				If BD6->(FieldPos("BD6_NFE")) > 0 .And. SF1->(DbSeek(Substr(BD6->BD6_NFE,1,len(SF1->F1_FILIAL)+len(SF1->F1_DOC)+len(SF1->F1_SERIE)+len(SF1->F1_FORNECE)+len(SF1->F1_LOJA))))
					If cIDPagForn == "0"
						cIDPagForn := "1"//1 - Pagamento ao fornecedor (compra feita pela Unimed)
					EndIf
					
					If Empty(cNumNFForn)	
						cNumNFForn := Padr(SF1->F1_DOC,20)
					EndIf  
																
				    SA2->(DbSetOrder(1))//A2_FILIAL+A2_COD_A2_LOJA
				    If SA2->(DbSeek(xFilial("SA2")+SF1->(F1_FORNECE+F1_LOJA)))
				    	If Empty(cPagNomFor)
				    		cPagNomFor := Substr(SA2->A2_NOME,1,40)	
				    	EndIf
				    	If Val(cCnpjFor) == 0
				    		cCnpjFor:= Strzero(Val(SA2->A2_CGC),14,0)
				    	EndIf	
				    EndIf
				EndIf
				
		    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Seta logs                	                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   	IF cIDPagForn == "0"
			   		aadd(aLog2,{"   Opme sem pagamento ao fornecedor informado: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			        PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   	EndIf
			   	
			   	If Empty(cPagNomFor)
			   		aadd(aLog2,{"   Opme sem nome do fornecedor informado: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			        PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			   	EndIf 
			   	
			   	If Empty(cDetRegAnv)
			    	aadd(aLog2,{"   Opme sem detentor do registro na Anvisa informado: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			        PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			    EndIf       
			    	    	
		    	If Empty(cNumNFForn)
		    		aadd(aLog2,{"   Opme sem número da Nota Fiscal informado: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		            PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		    	EndIf  	
		    	
		    	If Val(cCnpjFor) == 0
		    		aadd(aLog2,{"   Opme sem CNPJ do fornecedor da Nota Fiscal informado: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
		            PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		    	EndIf  
		    	
		    	If Empty(cRegAnvis)
		    		aadd(aLog2,{"   Ortese/Protese sem registro ANVISA: " + Alltrim(BR8->BR8_CODPSA),"Chave BD5: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			        PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")	
			    EndIf   		 
			EndIf
			
			If Empty((cAliasCab)->&(cAliasCab+"_GUIJUR")) .Or. (cAliasCab)->&(cAliasCab+"_GUIJUR") == '0'
				cGuiJur := "N"
			Else
				cGuiJur := "S"
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta variaveis R504...	                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTipGui <> "A" .and. cAliasCab == "BE4"  .and. BD6->BD6_DATPRO < BE4->BE4_DATPRO
				dDatSer := BE4->BE4_DATPRO
			Else
				dDatSer := BD6->BD6_DATPRO
			Endif            
			
			cTipTab := BR8->BR8_TPPROC
			Do Case
				Case cTipTab $ "0"
					cTipTab := "0"
				Case cTipTab $ "3|4"
					cTipTab := "1"
				Case cTipTab $ "1|5"
					cTipTab := "2"
				Case cTipTab $ "2"
					cTipTab := "3"
				Case cTipTab $ "6"
					cTipTab := "4"
				Otherwise
					cTipTab := "0"
			EndCase

			If  nTipEnv == 1 // Fechado
				Do Case
					Case cTipTab == "2" // Material
						cCodPsa := "90000021"  // codigo material fechado conforme manual ptu
					Case cTipTab == "3" // Medicamento
						cCodPsa := "90000013"   // codigo medicamento fechado conforme manual ptu
					Otherwise  
						lFounDePar := .F. //Reinicializa 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ De-Para TISS - BTU      	                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lDeParaBTU  
						    cCodPct:= BR8->BR8_CODPSA
						    cDesPct:= BR8->BR8_DESCRI
							aRetBTU := PTUDePaBTU(nil,BD6->BD6_CODPRO,BD6->BD6_CODPAD,.F.,.T.)
							If len(aRetBTU) > 0
								cCodPsa := Alltrim(aRetBTU[2]) 
								lFounDePar := .T.
							EndIf  
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		 				//³ De-Para B1M             	                                             ³
		   				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
						ElseIf PlsAliasExi("B1M")   
							cCodPsa := PLDeParINT(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,@lFounDePar,"E") 	
						EndIf
						If !lFounDePar
							If  ! empty(BR8->BR8_CODEDI)
								cCodPsa := strzero(val(BR8->BR8_CODEDI),8)
							Else
								cCodPsa := strzero(val(BD6->BD6_CODPRO),8)
							Endif
						EndIf	
				EndCase
			Else
				lFounDePar := .F. //Reinicializa     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ De-Para TISS - BTU      	                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lDeParaBTU   
				    cCodPct:= BR8->BR8_CODPSA
				    cDesPct:= BR8->BR8_DESCRI
						
					aRetBTU := PTUDePaBTU(nil,BD6->BD6_CODPRO,BD6->BD6_CODPAD,.F.,.T.)
					If len(aRetBTU) > 0
						cCodPsa := Alltrim(aRetBTU[2]) 
						lFounDePar := .T.
					EndIf    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ De-Para B1M           	  	                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				ElseIf PlsAliasExi("B1M")       
			   		cCodPsa := PLDeParINT(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,@lFounDePar) 		
				EndIf
				If !lFounDePar
					If  ! empty(BR8->BR8_CODEDI)
						cCodPsa := strzero(val(BR8->BR8_CODEDI),8)
					Else
						cCodPsa := strzero(val(BD6->BD6_CODPRO),8)
					Endif
				EndIf	
			Endif
			
			If Int(BD6->BD6_QTDPRO) > 9999
				nQtdPsa := 9999
			Else
				nQtdPsa := BD6->BD6_QTDPRO
			Endif      
			
			
			If BD6->BD6_PROCCI == '1'
				Do Case
					Case BD6->BD6_TECUTI == "C"
						cTecUtil := '1'
					Case BD6->BD6_TECUTI == "V"
						cTecUtil := '2'
					Case BD6->BD6_TECUTI == "R"
						cTecUtil := '3'		
					Case Empty(BD6->BD6_TECUTI)	   
						cTecUtil := '1'	
				EndCase	
			Else
				cTecUtil := '0'
			EndIf       
			
			If BD6->BD6_VIA >= '1'
				BGR->(DbSetOrder(1))
				If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
					If !Empty(BGR->BGR_CODEDI)
						cViaAce := strzero(val(BGR->BGR_CODEDI),2)
					Else                                           
						//Se o sistema entrar aqui nesse if e o cadastro nao estiver da maneira abaixo, vai dar erro no validador.
						// 0 = Independe da via (100% HM)
						// 1 = Mesma via (50% HM)
						// 2 = Via diferente (70% HM)
						cViaAce := strzero(val(BGR->BGR_CODVIA),2)
					Endif
					cFatSer := strzero((BD6->BD6_PERHES)+100,3)
					If cFatSer == '000'
						cFatSer := '100'
					Endif
				Else              
					aadd(aLog2,{"   Via de acesso informada na guia não encontrada no cadastro.","Chave BD6: ",BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
					PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Endif
            Else
            	cViaAce := strzero(val(BD6->BD6_VIA),2)
            	cFatSer := strzero(BD6->BD6_PERHES+100,3)
				If cFatSer == '000'
					cFatSer := '100'
				Endif
            Endif
	
			cPacote := Iif (!Empty(BD6->BD6_CD_PAC) .Or. cTipTab == "4","S","N") 
			cNotPrg := replicate("0",11)
			
			cHorPsa := strzero(val(substr(BD6->BD6_HORPRO,1,2)),2) + ":" + strzero(val(substr(BD6->BD6_HORPRO,3,2)),2) + ":" + Iif(Len(BD6->BD6_HORPRO)>4,strzero(val(substr(BD6->BD6_HORPRO,5,2)),2),"00")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica horario fim para urgencia/emergencia                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cCodLay >= "A500I" .And. cCarAtend == "2") .Or. (cCodLay < "A500I" .And. cTipCon == '1')
				If !Empty(BD6->BD6_HORFIM)
					cHorFim := strzero(val(substr(BD6->BD6_HORFIM,1,2)),2) + ":" + strzero(val(substr(BD6->BD6_HORFIM,3,2)),2) + ":" + Iif(Len(BD6->BD6_HORPRO)>4,strzero(val(substr(BD6->BD6_HORFIM,5,2)),2),"00")    
			    Else
			    	cHorFim := strzero(val(substr(xHorFim,1,2)),2) + ":" + strzero(val(substr(xHorFim,4,2)),2) + ":" + Iif(Len(BD6->BD6_HORPRO)>4,strzero(val(substr(xHorFim,5,2)),2),"00")    			
			    Endif
			    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        		//³ Ponto de entrada para tratativa de horario final                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    
			    If ExistBlock("PLS50011")
					cHorFim := ExecBlock("PLS50011",.F.,.F.,{cHorFim,BD6->(Recno())})
           	  	EndIf 

			    If cHorFim == "00:00:00"  
			    	aadd(aLog2,{"   Necessario informar Hora Final, evento de Emergencia/Urgencia.","Chave BD6: ",BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
					PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				EndIf
			Else
				cHorFim := Space(8)
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona a BD4...			                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//AN0	
			//AN1	3A
			//AN2	3C
			//AN3	4C
			//AN4	6B
			//AN5	7C
			//AN6	9B
			//AN7	10C
			//AN8	12A
			If  BD4->(Msseek( xFilial("BD4")+BD6->(BD6_CODOPE+BD6_CODTAB+BD6_CODPAD+BD6_CODPRO)+"PA" )) //Todas unidades iniciadas por PA
					xCodPoA := alltrim(BD4->BD4_PORMED)					
					Do Case
					Case xCodPoA == "3A"
						cCodPoA := "1"
					Case xCodPoA == "3C"
						cCodPoA := "2"
					Case xCodPoA == "4C"
						cCodPoA := "3"
					Case xCodPoA == "6B"
						cCodPoA := "4"
					Case xCodPoA == "7C"
						cCodPoA := "5"
					Case xCodPoA == "9B"
						cCodPoA := "6"
					Case xCodPoA == "10C"
						cCodPoA := "7"
					Case xCodPoA == "12A"
						cCodPoA := "8"
					Otherwise
						cCodPoA := "0"
					endcase
			Else
					cCodPoA := " "
			Endif
			
			If  ! BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				aadd(aLog2,{"   BD7 nao encontrado.","Chave BD6: ",BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
				PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Loop
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa valores   		                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nBD6    := noround(&(cCampoTOTPF),2)
			nBD7    := 0
			aReg504 := {}
			cRdaHm  := ""

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa BD7         		                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == (xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)) .and. ! BD7->(Eof())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Salta registros bloqueados                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  &cQuebraBD7
					BD7->(dbSkip())
					Loop
				Endif  
				
				aPacote := {0,0,{},""} //[1] valor real [2] valor cg [3] composicao aberta
				If PLSALIASEXI("B43")
					B43->(DbSetOrder(1))
				Endif      
				cFatUnd := ""
				If PLSALIASEXI("B43") .and. cPacote == 'S' .and. B43->(MsSeek(xFilial("B43")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN))) 
			          	//alimento os itens do pacote
			          	While !B43->(Eof()) .and. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN) == xFilial("B43")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			          		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ De-Para TISS - BTU      	                                             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						    If lDeParaBTU  
								aRetBTU := PTUDePaBTU(nil,B43->B43_CODPRO,B43->B43_CODPAD,.F.,.T.)
								If len(aRetBTU) > 0
									cCodItePac := Alltrim(aRetBTU[2]) 
								Else
									cCodItePac := B43->B43_CODPRO
								EndIf  
			          		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  				//³ Verifica De/Para com a tabela B1M                                        ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			          		ElseIf PlsAliasExi("B1M")   
								cRetB1M := PLDeParINT(B43->B43_CODPAD,B43->B43_CODPRO,BD6->BD6_DATPRO,@lFounDePar,"E") 
								IIf(lFounDePar,cCodItePac := cRetB1M,cCodItePac := B43->B43_CODPRO)
							Else
								cCodItePac := B43->B43_CODPRO	
							EndIf      
							
			          		aadd(aPacote[3],{B43->B43_CODPAD,cCodItePac,B43->B43_VALFIX,B43->B43_VALCH,B43->B43_PRINCI,B43->B43_TIPO,0})
			          		aPacote[1] += B43->B43_VALFIX
			          		aPacote[2] += B43->B43_VALCH
			          		aPacote[4] := B43->B43_NIVPAC
			          		B43->(DbSkip())
			          	Enddo          
			          	//calculo o percentual de cada item no valor total do pacote
			          	nSomaPac := 0
			          	For nI:=1 to Len(aPacote[3])
			          		aPacote[3][nI][7] := If(aPacote[3][nI][3] > 0,Round(aPacote[3][nI][3]/aPacote[1],Len(Str(aPacote[3][nI][3]/aPacote[1]))),;
			          		Round(aPacote[3][nI][4]/aPacote[2],Len(Str(aPacote[3][nI][4]/aPacote[2]))))
			          		nSomaPac += aPacote[3][nI][7]
			          	Next                                           
			          	//trato o arredondamento
			          	If nSomaPac <> 1 .and. nSomaPac > 0                           
			          		If nSomaPac > 1
			          			nDifPac := nSomaPac - 1  
			          			aPacote[3][nI-1][7] -= nDifPac
								nSomaPac -= nDifPac
			          		Else
			          			nDifPac := 1 - nSomaPac
			          			aPacote[3][nI-1][7] += nDifPac
			          			nSomaPac += nDifPac
			          		Endif
			          	Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona a RDA...			                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BAU->(DbSetOrder(1))
				BAU->(MsSeek( xFilial("BAU")+BD7->BD7_CODRDA ))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona a Especialidade...                                                          ³
				//³ Alterado acima pelo fato de o prestador que realmente executou e o que esta no BD7... ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTpPeExec  := BAU->BAU_TIPPE
 				cCgcExec   := PadL(AllTrim(BAU->BAU_CPFCGC),14,'0')
 				BB8->(DbSetOrder(1))
				If BB8->(MsSeek(xFilial("BB8")+BD7->BD7_CODRDA+BD6->BD6_OPERDA+BD6->BD6_CODLOC+BD6->BD6_LOCAL))
					cCNESExec   := IIf(!Empty(BB8->BB8_CNES),PadR(BB8->BB8_CNES, 7),"9999999")
					cCdMunExec := IIf(!Empty(BB8->BB8_CODMUN),BB8->BB8_CODMUN,"0000000")
				Else
					cCNESExec   := "9999999"
					cCdMunExec := IIF(!Empty(BAU->BAU_MUN),BAU->BAU_MUN,"0000000")
				EndIf
				cRda := BD7->BD7_CODRDA
				cEsp := BD7->BD7_CODESP
				cSgConsPr := PadR(BD7->BD7_SIGLA, 12)
				cNrConsPr := PadR(BD7->BD7_REGPRE, 15)
				cUFConsPr := PadR(BD7->BD7_ESTPRE, 2)
				cNmExec   := RetPonto(padr(BD7->BD7_NOMPRE,40))
				If (Empty(cNmExec) .Or. Empty(cSgConsPr) .Or. Empty(cNrConsPr) .Or. Empty(cUFConsPr)) .And. !Empty(BD7->BD7_CDPFPR)
					aAreaBB0 := BB0->(GetArea()) 
					BB0->(DbSetOrder(1))//BB0_FILIAL+BB0_CODIGO
					If BB0->(DbSeek(xFilial("BB0")+BD7->BD7_CDPFPR))
						If Empty(cNmExec)   
                    		cNmExec   := RetPonto(padr(BB0->BB0_NOME,40))
                    	EndIf
                    	If Empty(cSgConsPr)   
                    		cSgConsPr := PadR(BB0->BB0_CODSIG, 12)
                    	EndIf
                    	If Empty(cNrConsPr)   
                    		cNrConsPr := PadR(BB0->BB0_NUMCR, 15)
                    	EndIf
                    	If Empty(cUFConsPr)   
                    		cUFConsPr := PadR(BB0->BB0_ESTADO, 2)
                    	EndIf		
					Endif 
					RestArea(aAreaBB0)
				EndIf     
				
				If ! Empty(cSgConsPr) .And. ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
   				   cSgConsPr := PadR(BAU->BAU_SIGLCR, 12)
                   If ! Empty(cSgConsPr) .And. ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
				      cSgConsPr := PadR("OUT", 12)
				      Conout("SIGAPLS - PLSUA500 - BD7_SIGLA invalido ["+Alltrim(BD7->BD7_SIGLA)+"] Guia "+BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_CODUNM))
				   Endif
				Endif 
				
				If ! ( AllTrim(cSgConsPr) $ "CRAS,COREN,CRF,CREFIT,CRM,CRV,CRN,CRO,CRP,OUT" )
				      cSgConsPr := PadR("OUT", 12)
				      Conout("SIGAPLS - PLSUA500 - BD7_SIGLA invalido ["+Alltrim(BD7->BD7_SIGLA)+"] Guia "+BD7->(BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_CODUNM))
				Endif
			
				If empty(cNrConsPr)
				   cNrConsPr := PadR(BAU->BAU_CONREG, 15)
				Endif   
				
				If empty(cUFConsPr)
				   cUFConsPr := PadR(BAU->BAU_ESTCR, 2)
				Endif   

				If Empty(cESP)
					cEsp := BD6->BD6_CODESP
				Endif
				
				If  plsintpad() == "0024"  // somente botucatu - pois estava com a base de dados errada em funcao de importacao
					If  BBF->(MsSeek(xFilial("BBF")+cRda+BD6->BD6_OPERDA+cEsp)) // verifica se a RDA tem a especialidade informada
						If  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp)) // busca o codigo da especialidade para PTU
							cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
						Else
							cCodEsp := replicate("0",2)
						Endif
					Else
						BBF->(MsSeek(xFilial("BBF")+cRda+BD6->BD6_OPERDA))      // busca a primeira especialidade da rda
						cEsp := substr(BBF->BBF_CODESP,5,3)
						If  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp))  // busca o codigo da especialidade para PTU
							cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
						Else
							cCodEsp := replicate("0",2)
						Endif
					Endif
				Else
					IF !Empty(BD6->BD6_ESPEDI)     
						cCodEsp := BD6->BD6_ESPEDI	 
					ElseIf  BAQ->(MsSeek( xFilial("BAQ")+BD6->BD6_OPERDA+cEsp))
						cCodEsp := strzero(val(BAQ->BAQ_INTERC),2)
					Else
						cCodEsp := replicate("0",2)
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta campos baseados no BAU                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNomPre := RetPonto(substr(BAU->BAU_NOME+Space(40),1,40))
				Do Case
					Case BAU->BAU_TIPPRE == "MED"
						cTipPre := "01"
					Case BAU->BAU_TIPPRE == "HOS"
						cTipPre := "02"
					Case BAU->BAU_TIPPRE == "LAB"
						cTipPre := "03"
					Case BAU->BAU_TIPPRE == "CLI"
						cTipPre := "04"
				   Case BAU->BAU_TIPPRE == "HOM" //HOME CARE - (atendimentos domiciliares)
					    cTipPre := "08"
					Case BAU->BAU_TIPPRE == "COO" //Cooperativa
						cTipPre := "09"
					Case BAU->BAU_TIPPRE <> "MED" .and. BAU->BAU_TIPPE == "F"
						cTipPre := "05"
					Otherwise
						cTipPre := "06"
				EndCase
				
				If cVerTISS == "2.02.03" .And. cCodLay >= "A500H"
					cCBOSExec := "999999"
				ElseIf cTipPre == "01" .And. BAQ->( Found() )
					cCBOSExec := Strzero(Val(PLSDELIM(BAQ->BAQ_CBOS)),6)
				Else
				    cCBOSExec := Strzero(0,6)
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada para tratar o executante                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("PLS50009")
					aRetPto509 :=  ExecBlock("PLS50009",.F.,.F.,{cSgConsPr,cNrConsPr,cUFConsPr,cNmExec})
					cSgConsPr  := Padr(aRetPto509[1],12)
           	  		cNrConsPr  := Padr(aRetPto509[2],15)
           			cUFConsPr  := Padr(aRetPto509[3],02)
           			cNmExec    := Padr(aRetPto509[4],40)
         		EndIf 
         		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada para tratar CBOS                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("PLS50006")
					aRetPto506 := ExecBlock("PLS50006",.F.,.F.,{cCBOSSol,cCBOSExec,BD6->(Recno())})
					cCBOSSol   := Padr(aRetPto506[1],6)
           	  		cCBOSExec  := Padr(aRetPto506[2],6)
           	  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   		//³ Mesmo com PE, preciso forcar a regra do manual                                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           	  		If cVerTISS <= "2.02.03" .AND. cCodLay >= "A500H"
	  						cCBOSSol := '999999'
					    ElseIf cTipNot == "1"
							cCBOSSol := '000000'
						Endif
          		EndIf
			
				If  BAU->BAU_COPCRE == "1"
					cRecPro := "S"
				Else
					cRecPro := IIF(BAU->BAU_RECPRO=="1","S","N")
				Endif
			    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CNES e Codigo do Municipio                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    BB8->(DbSetOrder(1))
				If BB8->(MsSeek(xFilial("BB8")+BAU->BAU_CODIGO+BD6->BD6_OPERDA+BD6->BD6_CODLOC+BD6->BD6_LOCAL))
					cCNES   := IIf(!Empty(BB8->BB8_CNES),PadR(BB8->BB8_CNES, 7),"9999999")
					cCodMun := IIf(!Empty(BB8->BB8_CODMUN),BB8->BB8_CODMUN,"0000000")
				Else
					cCNES   := "9999999"
					cCodMun := IIF(!Empty(BAU->BAU_MUN),BAU->BAU_MUN,"0000000")
				EndIf
	
				cTipPes := BAU->BAU_TIPPE
				cCGCPre := strzero(val(BAU->BAU_CPFCGC),14)
				If  cCGCPre == "00000000000000"
					aadd(aLog2,{"   RDA sem cnpj: " + BAU->BAU_CODIGO,"",""})
				    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
				Endif
				If  nTipoCRDA == 1
					cCodPre := "00" + BAU->BAU_CODIGO
				Else
					If  Empty(BAU->BAU_CONREG)
						cCodPre := "00" + BAU->BAU_CODIGO
					Else
						cCodPre := "00" + StrZero(Val(BAU->BAU_CONREG),6)
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³a situacao abaixo atende Botucatu - analisar o caso para os demais clientes  AGS ???  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  BAU->BAU_TIPPRE $ "MED,ANE"
					cCodAto := '1'
				Else
					cCodAto := '2'
				Endif
				cTpRedMin := PadR(BAU->BAU_TIPRED,1)
				cAltoCusto := IIf(BAU->BAU_ALTCUS == "1","S","N")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Busca prestador requisitante (CD_UNI_PRE_REQ e CD_PRE_REQ)                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				cUniReq := replicate("0",4)   
				cPreReq := replicate("0",8)   
				aAreaBAU := BAU->(GetArea()) 
				BAU->(DbSetOrder(5))//BAU_FILIAL+BAU_CODBB0
				If !Empty(BD6->BD6_CDPFSOL) .And. BAU->(DbSeek(xFilial("BAU")+BD6->BD6_CDPFSOL)) 
					If  nTipoCRDA == 1
				 		cPreReq := "00" + BAU->BAU_CODIGO
			   		Else
				  		If  Empty(BAU->BAU_CONREG)
					  		cPreReq := "00" + BAU->BAU_CODIGO
				  		Else
					  		cPreReq := "00" + StrZero(Val(BAU->BAU_CONREG),6)
				   		Endif
			 		Endif
					cUniReq := BD6->BD6_OPEUSR
				EndIf
				RestArea(aAreaBAU)  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se BD7_CODTPA nao preenchido, procuro primeiro registro na BKX (priorizo o '0')      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
				If (Empty(BD7->BD7_CODTPA))
					If BKC->(DbSeek(xFilial("BKC")+BD7->BD7_CODUNM+PLSINTPAD()))
						cTipPar := Alltrim(BKC->BKC_CODPAR) 
					Else
						cTipPar :='0'
					Endif
				Else
					cTipPar :=Subs(BD7->BD7_CODTPA,1,1)
				Endif	
					
				If  cTipPar == "9"
					cTipPar := "0"
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tipo de nota Consulta, participacao passa a ser 0 = Não se aplica participação       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				If  cTipNot == "1"
					cTipPar := "0"
				Endif 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tipo de nota SADT, se nao preenchido forco zero e diferencio COP e FIL               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				If  cTipNot == "2"
					If alltrim(BD7->BD7_CODTPA) <> '0' .and. !Empty(BD7->BD7_CODTPA)
						cTipPar := Subs(BD7->BD7_CODTPA,1,1)
					Else
						If Empty(cTipPar)
							cTipPar := "0"
						Endif	
					Endif     
	   
					If  Alltrim(BD7->BD7_CODUNM) $ "COP,FIL"
						If  empty(cRdaHm)
							nPosBD7 := BD7->(RecNo())
							If  BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+"HM")))
								cRdaHm := BD7->BD7_CODRDA
							Endif
							BD7->(dbGoTo(nPosBD7))
						Endif
						If  BD7->BD7_CODRDA <> cRdaHm
							cTipPar := "X"
						Endif
					Endif   
					
				Endif                       
				IF BD7->BD7_FATMUL > 1
					cFatUnd := alltrim(STR(BD7->BD7_FATMUL*100)) 
				Else                
					cFatUnd := '100'
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tipo de nota Internacao, forco taxas e diarias e diferencio COP e FIL                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
				If  cTipNot == "3"
					If alltrim(BD7->BD7_CODUNM) $ "VDI,VTX"
						cTipPar := "H"
					EndIf	
					
					If  Alltrim(BD7->BD7_CODUNM) $ "COP,FIL"
						If  empty(cRdaHm)
							nPosBD7 := BD7->(RecNo())
							If  BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+"HM")))
								cRdaHm := BD7->BD7_CODRDA
							Endif
							BD7->(dbGoTo(nPosBD7))
						Endif
						If  BD7->BD7_CODRDA <> cRdaHm
							cTipPar := "X"
						Endif
					Endif
					
				Endif
				
				 If cOpeOriBTO == GetNewPar("MV_PLOPPEA","0999") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")  // corrido para quando for PEA pegar o mesmo codigo da operadora 
				 	cUniPre := padr(BAU->BAU_CODOPE,4)
				 Else
				 	cUniPre := padr(BD7->BD7_CODOPE,4)
				 Endif				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula valores          	                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVlrCob := 0
				nVlrPag := 0
				nVCoCob := 0
				nVFiCob := 0
				nTaxAdm := 0
				nTaxaCo := 0
				nTaxFil := 0
				
				cBD7PF  := strzero(noround(BD7->BD7_VLRTPF,2)*100,14,2)
				cBD7TAD := strzero(noround(BD7->BD7_VLRTAD,2)*100,14,2)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VL_PAGO_PREST - so e enviado de operadora do RS para RS                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				aArea := GetArea()
				DbSelectArea("BA0")
				DbSetOrder(1)//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
				If lPjRaufi .And. BA0->(DbSeek(xFilial("BA0")+cUniOri)) .And. BA0->BA0_EST = "RS"
				    If BA0->(DbSeek(xFilial("BA0")+cUniDes)) .And. BA0->BA0_EST = "RS"
				        cBD7VPG := strzero(noround(BD7->BD7_VLRPAG,2)*100,14,2)
				        nBD7VPG := val(cBD7VPG) / 100
				    Else
				        nBD7VPG := 0 
				    EndIf   
				Else
				    nBD7VPG := 0 
			    EndIf
				RestArea(aArea)     
				
				nBD7PF  := val(cBD7PF)  / 100
				nBD7TAD := val(cBD7TAD) / 100
				
				nBD7PF  := nBD7PF-nBD7TAD
				
				If  BD7->BD7_CODUNM $ "COP,COR"
					nVCoCob := noround(nBD7PF,2)
					nTaxaCo := noround(nBD7TAD,2)
				Else
					If  BD7->BD7_CODUNM == "FIL"
						nVFiCob := noround(nBD7PF,2)
						nTaxFil := noround(nBD7TAD,2)
					Else
						nVlrCob := noround(nBD7PF,2)
   						If nTpMov <> "1"  
							nTaxAdm := noround(nBD7TAD,2)
						Else   
						   	nTaxAdm := 0
						   	nBD6 := nBD6 - noround(nBD7TAD,2)
						EndIf					
					Endif
				Endif
				nVlrPag := noround(nBD7VPG,2)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se valor = zeros, grava log e salta o registro                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				/*
				If (nVlrCob+nVCoCob+nVFiCob+nTaxAdm+nTaxaCo+nTaxFil) <= 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ gravar log									                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aadd(aLog2,{"   soma dos valores igual a azero: " ,"Recno: "+Alltrim(Str(BD7->(Recno()))+" Chave BD7: "),BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM)})
					PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
					BD7->(DbSkip())
					Loop
				Endif
				*/
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de Entrada para checar regras especificas	Federacao			   	 |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("PLS500REG")
					aRet := ExecBlock( "PLS500REG",.F.,.F. )
					If Len(aRet) > 0
					   For nI := 1 To Len(aRet)
						   AaDd(aLog2,{ aRet[nI,2],aRet[nI,3],aRet[nI,4] } )
					       PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
					   Next	   
					EndIf	
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta vetor para registro R504                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            	If ExistBlock("PLS50005")
        	         aRetPto505 := ExecBlock("PLS50005",.F.,.F.,{cCodEsp,cCodPsa,cTipPar,cTipTab,cPacote,cCodPoA})	
					 If ValType(aRetPto505) == "A" .And. Len(aRetPto505) >= 2
							cCodEsp := aRetPto505[1]
							cCodPsa := aRetPto505[2]
					 Endif
					 If ValType(aRetPto505) == "A" .And. Len(aRetPto505) >= 5
							cTipPar := aRetPto505[3]
							cTipTab := aRetPto505[4]
							cPacote := aRetPto505[5]
					 Endif   
					 If ValType(aRetPto505) == "A" .And. Len(aRetPto505) >= 11                                   
							nVlrCob := aRetPto505[6]
							nVCoCob := aRetPto505[7]
							nVFiCob := aRetPto505[8]
							nTaxAdm := If(nTpMov<>"1",aRetPto505[9],0)
							nTaxaCo := aRetPto505[10]
							nTaxFil := aRetPto505[11]
					  Endif
				Endif
				   
				nPos := 0
				
				//troca de codigo AMB pata CBHPM....
				
					If nConvert == 2
						If Empty(dDataConv) .Or. dtos(BD7->BD7_DATPRO) >= dtos(dDataConv)
							BW0->(DbSetOrder(2))
							If BW0->(MsSeek(xFilial("BW0")+cTpTabCBH+cCodPsa))
								cCodPsa := Subs(Alltrim(BW0->BW0_CODPR1),1,8)
							Else
								BW0->(DbSetOrder(1))
								If BW0->(MsSeek(xFilial("BW0")+cTpTabCBH+cCodPsa))
									cCodPsa := Subs(Alltrim(BW0->BW0_CODPR2),1,8)
								Endif
							Endif
						Endif
					Endif
					
				If lAgrupa				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  		//³ Implementacao criada para Sul Capixaba, define qual participacao         ³  
			  		//³ aglutina o mesmo procedimento (mesmo com participacoes diferentes)       ³    
 			  		//³ Para procedimentos cirurgicos, nunca ser agultinado                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				    If !Empty(cPartAgrp)
				    	If BR8->BR8_TIPEVE <> "2"		
							nPos := aScan(aReg504,{|x| Alltrim(x[6])  == Alltrim(cCodPre) .and. ;
						                            Alltrim(x[11]) == Alltrim(cCodPsa) })        
						Else
							nPos := 0
						EndIf                            
					Else
						nPos := aScan(aReg504,{|x| Alltrim(x[6])  == Alltrim(cCodPre) .and. ;
						                            Alltrim(x[8])  == Alltrim(cTipPar) .and. ;
						                            Alltrim(x[11]) == Alltrim(cCodPsa) })     
					EndIf
					
					cCodUnmAnt:=BD7->BD7_CODUNM
				EndIf
				
				If  nPos == 0 .or. Len(aPacote[3])>0
            	    If ExistBlock("PLS50004")
        	           aRetPto504 := ExecBlock("PLS50004",.F.,.F.,{cCodEsp,cCodPsa,cTipPar,cTipTab,cPacote,cCodPoA})
						
						If ValType(aRetPto504) == "A" .And. Len(aRetPto504) >= 2
							cCodEsp := aRetPto504[1]
							cCodPsa := aRetPto504[2]
						Endif
						If ValType(aRetPto504) == "A" .And. Len(aRetPto504) >= 5
							cTipPar := aRetPto504[3]
							cTipTab := aRetPto504[4]
							cPacote := aRetPto504[5]
						Endif                        
						If ValType(aRetPto504) == "A" .And. Len(aRetPto504) >= 11                                   
							nVlrCob := aRetPto504[6]
							nVCoCob := aRetPto504[7]
							nVFiCob := aRetPto504[8]
							nTaxAdm := If(nTpMov<>"1",aRetPto505[9],0)
							nTaxaCo := aRetPto504[10]
							nTaxFil := aRetPto504[11]
						Endif
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Monta matriz															 |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len(aPacote[3]) > 0
						nSlvVco := 0
						nSlvCco := 0
						nSlvFco := 0
						nSlvTad := 0   
						nSlvTco := 0        
						nSlvTfi := 0
						For nI:=1 To Len(aPacote[3])	
							
							nRecBR8   := BR8->(Recno())
							nOrdBR8   := BR8->(IndexOrd())          
							BR8->(MsSeek( xFilial("BR8")+aPacote[3][nI][1]+aPacote[3][nI][2] ))
								cTipTab := BR8->BR8_TPPROC
								Do Case
									Case cTipTab $ "0"
										cTipTab := "0"
								Case cTipTab $ "3|4"
										cTipTab := "1"
								Case cTipTab $ "1|5"
										cTipTab := "2"
									Case cTipTab $ "2"
										cTipTab := "3"
									Case cTipTab $ "6"
										cTipTab := "4"
									Otherwise
										cTipTab := "0"
								EndCase
				 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Unidade de Medida - Conforme Tabela "S" - Anexo 01 do manual do Ptu 3.4  ³
							//³ indicado pelo campo na tabela padrao BR8_UNMENU-Unidade Medida Numerica  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cUNMEDIDA := "00"
						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						   //³ Posiciona no Registro "  A500C para verificar a versao do layout...		      ³
						   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						   DE1->(DbSetOrder(2))
						   If DE1->(DbSeek(xFilial("DE1")+AllTrim(DE9->DE9_CODLAY)+" R501  014"))                                      
								cDeiRegra := StrTran(DE1->DE1_REGRA,'"',"") 
								If VAL(cDeiRegra) >= 12 // VERSAO DO LAYOUT MAIOR OU IGUAL A 10 VERIFICA SE O CAMPO EXISTE
					        		If BR8->(FieldPos("BR8_UNMENU")) == 0
									   MsgStop("Criar campo BR8_UNMENU - Unidade de Medida - Conforme Tabela S - Anexo 01 do manual do Ptu 3.4")
									   cUNMEDIDA := "00"				   
					                Else
						    	        If Empty(BR8->BR8_UNMENU)
											cUNMEDIDA := "00"
					   					Else
					   						cUNMEDIDA := strzero(BR8->BR8_UNMENU,2)
						   				Endif
						   			Endif
								Endif		  
				           Endif
						 
							BR8->(DbGoTo(nRecBR8))
							BR8->(DbSetOrder(nOrdBR8))
							
	  						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			                //³ Verifica se ha um mesmo item da guia com o mesmo horario                 ³
			                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			                If len(aItensBD6) > 0 .And. aScan(aItensBD6,{|x| x[1] == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)}) == 0
			                	aItensBD6 := {}
			                EndIf
	
			                If len(aItensBD6) > 0
			    
			                    If aScan(aItensBD6,{|x|Alltrim(x[2]) == Alltrim(cCodPsa) .And. x[3] == cHorPsa}) > 0
				                    While aScan(aItensBD6,{|x|Alltrim(x[2]) == Alltrim(cCodPsa) .And. x[3] == cHorPsa}) > 0 
				                    	
				                    	cHorPsa := Substr(cHorPsa,1,6)+Strzero(Val(SubStr(cHorPsa,7,2)) + 1,2) 
				               	        
				               	        If SubStr(cHorPsa,7,2) == "60" 
				               	        	cHorPsa := SubStr(cHorPsa,1,3)+Strzero(Val(SubStr(cHorPsa,4,2)) + 1,2)+":00"
				               	        EndIf
				               	        
				               	        If SubStr(cHorPsa,4,2) == "60" 
				               	            cHorPsa := Strzero(Val(SubStr(cHorPsa,1,2)) + 1,2)+":00:00"
				                    	EndIf
				                    EndDo  
				                EndIf    
			                EndIf	
			 				If Len(aPacote[3,nI]) > 0 .And. Len(aPacote[4])>0 .And. aPacote[4] $ "BLE,BLY,B42"   
								nQtdPsa:=VerQtdPac(aPacote[3,nI],aPacote,BD7->BD7_CODPAD,BD7->BD7_CODPRO,nQtdPsa,dTos(dDatSer))
							Endif       
                            
							aAdd(aItensBD6,{BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),Alltrim(cCodPsa),cHorPsa})	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			                //³ Incrementa array aR504                                                   ³
			                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
							aR504 := {}
							aadd(aR504,Space(8))						// 01 Sequencial
							aadd(aR504,Space(3))						// 02 Tipo de Registro
							aadd(aR504,cLote)							// 03 Lote
							aadd(aR504,Space(11))                      // 04 Reservado
							aadd(aR504,cUniPre)                         // 05 Unimed do Prestador
							aadd(aR504,cCodPre)                         // 06 Codigo do Prestador
							aadd(aR504,cNomPre)                         // 07 Nome do Prestador
							aadd(aR504,cTipPar)                         // 08 Participacao
							aadd(aR504,dtos(dDatSer))                   // 09 Data de Execucao
							aadd(aR504,cTipTab)                         // 10 Tipo de Tabela
							aadd(aR504,strzero(val(aPacote[3][nI][2]),8))                         // 11 Codigo do Servico
							
							If cTipTab $ "0/4"
							  	aadd(aR504,Strzero(Int(Round(nQtdPsa, 2)),4)+"0000") // 12 Quantidade
							Else 
							    cDecItem := cValToChar(nQtdPsa - Int(nQtdPsa)) 
							    cDecItem := Padr(Substr(cDecItem,3,len(cDecItem)),4,"0")
								aadd(aR504,Strzero(int(nQtdPsa),4)+cDecItem)         // 12 Quantidade
							EndIf
							
							aadd(aR504,strzero(noround(nVlrCob*aPacote[3][nI][7],2)*100,14))        // 13 Valor de Honorario
							nSlvVco += noround(nVlrCob*aPacote[3][nI][7],2)
							
							aadd(aR504,strzero(noround(nVCoCob*aPacote[3][nI][7],2)*100,14))        // 14 Valor de CO
							nSlvCco += noround(nVCoCob*aPacote[3][nI][7],2)
							
							aadd(aR504,strzero(noround(nVFiCob*aPacote[3][nI][7],2)*100,14))	        // 15 Valor de Filme
							nSlvFco += noround(nVFiCob*aPacote[3][nI][7],2)
							
							aadd(aR504,IF(cTipPar=="A",cCodPoA," "))                         // 16 Codigo do Porte Anestesico
							aadd(aR504,cUniAut)                         // 17 Unimed Autorizadora
							aadd(aR504,space(9))						// 18 RESERVADO PARA O FUTURO
							aadd(aR504,cUniReq)                         // 19 Unimed do Requisitante
							aadd(aR504,cPreReq)                         // 20 Codigo do Requisitante
							aadd(aR504,cViaAce)                         // 21 Via de Acesso
	
						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						   //³PTU 4.1A (NDC)															      ³
						   //³  	      																	  ³						   						   
						   //³Registro R504    															      ³
						   //³Sequencias 022 (VL_ADIC_SER), 023 (VL_ADIC_CO) e 024 (VL_ADIC_FILME)		      ³
						   //³Regra:	 																      ³
						   //³Se R501 TP_COBRANCA (variavel nTpCob) = 1(NDC), devem ser preenchidos com zeros ³
						   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																	
							aadd(aR504,If(nTpMov<>"1",strzero(noround(nTaxAdm*aPacote[3][nI][7],2)*100,14),strzero(0,14)))  		// 22 Taxa de administracao do Servico						
							nSlvTad += noround(nTaxAdm*aPacote[3][nI][7],2)
							
							aadd(aR504,If(nTpMov<>"1",strzero(noround(nTaxaCo*aPacote[3][nI][7],2)*100,14),strzero(0,14))) 		// 23 Taxa de administracao do CO
							nSlvTco += noround(nTaxaCo*aPacote[3][nI][7],2)
							
							aadd(aR504,If(nTpMov<>"1",strzero(noround(nTaxFil*aPacote[3][nI][7],2)*100,14),strzero(0,14))) 	    // 24 Taxa de administracao do Filme
							nSlvTfi += noround(nTaxFil*aPacote[3][nI][7],2)
							
							aadd(aR504,cCodEsp)                         // 25 Codigo da especialidade
							aadd(aR504,cTipPre)                         // 26 Tipo de Prestador
							aadd(aR504,cRecPro)                         // 27 Recurso proprio
							aadd(aR504,cTipPes)                         // 28 Tipo de Pessoa
							aadd(aR504,cCGCPre)                         // 29 CNPJ, CGC ou CPF
							aadd(aR504,cPacote)                         // 30 Pacote
							aadd(aR504,cCodAto)                         // 31 Codigo do Ato
					        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						    //³ O fator multiplicador foi definido 100 porque na versao 5.0 do PTU             ³
						    //³ a urgencia e emergencia e definida no registro ID_ACRES_URG_EMER               ³
						    //³ Essa regra no 6.3 gerou problema ao não permitir mais que seja colocado o valor³
						    //³ correto do percentual para os codigos de via de acesso diferentes de 0, 1 e 2. ³
						    //³ Roger Cangianeli - 20151113.                                                   ³ 
						    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
							If !Empty(BD6->BD6_ESPEDI)  
								cNmExec   := PadR(BD6->BD6_NOMEDI, 40)   
								cSgConsPr := Padr(BD6->BD6_SIGEXE, 12) 								
								cNrConsPr := PadR(BD6->BD6_REGEXE, 15)
								cUFConsPr := BD6->BD6_ESTEXE 
							EndIf														
							aadd(aR504,If(cFatUnd>'100',cFatUnd,cFatSer))			         		// 32 Fator multiplicador  
							aadd(aR504,cNotPrg)                         // 33 Sequencial da nota para prorrogacao
							aadd(aR504,cHorPsa)			                // 34 Hora que foi realizado o servico
					    	aadd(aR504,cCNES)							// 35 Codigo Nacional de Estabelecimento de Saude do Prestador do servico - TISS
					    	aadd(aR504,cNmExec)					  		// 36 Nome do profissional executante.
					    	aadd(aR504,cSgConsPr)						// 37 Sigla do Conselho Profissional do prestador do serviço.
					    	aadd(aR504,cNrConsPr)						// 38 Número do Conselho Profissional do prestador do serviço
					    	aadd(aR504,cUFConsPr)						// 39 Sigla da Unidade Federativa do Conselho Profissional do prestador do serviço.
					    	aadd(aR504,space(2))						// 40 Unidade de Medida - Conforme Tabela S Anexo 01
		    			   	aadd(aR504,Space(14))						// 41 Reservado
					    	aadd(aR504,Space(40))						// 42 Reservado
					    	aadd(aR504,Space(12))						// 43 Reservado
					    	aadd(aR504,Space(15))						// 44 Reservado
					    	aadd(aR504,Space(2))						// 45 Reservado
					    	aadd(aR504,Iif(cTpGuia=="04","S","N"))		// 46 ID-REEMBOLSO
							aadd(aR504,cNroAut)							// 47 Número da Autorização
							aadd(aR504,If(nVlrPag<>0,Strzero(noround(nVlrPag,2)*100,14),replicate("0",14))) // 48 Valor pago ao prestador
							 
							If Empty(BD6->BD6_CD_PAC)    
								If lDeParaBTU 
						 			aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(cCodPct),1,8),replicate("0",8)))	// 49 CD_PACOTE  
						 		Else
						 			aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(BR8->BR8_CODPSA),1,8),replicate("0",8)))	// 49 CD_PACOTE  
						 		EndIf						 		
						 	Else
						 		aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(BD6->BD6_CD_PAC),1,8),replicate("0",8)))	// 49 CD_PACOTE
						 	EndIf
						 			
						 	aadd(aR504,Space(20))							// 50 Reservado para o futuro.
						 	aadd(aR504,cTiAutUnim)		   					// 51 Tipo de autorizaçõa		   
						 	
						 	If lDeParaBTU .And. !Empty(cDesPct)
						 		cDescBr8:= cDesPct
						 	Else
						 		cDescBr8:= BR8->BR8_DESCRI						 		
						 	EndIf	
						 	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ponto de entrada para efetuar tratamento na descriçõa.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						 	If ExistBlock("PL500DESC")
       						    cDescBr8 := ExecBlock("PL500DESC",.F.,.F.,{cDescBr8})
					    	Endif   
       
						 	aadd(aR504,Substr(cDescBr8,1,80))			// 52 DS_SERVIÇO		
						 	aadd(aR504,cAltoCusto)						// 53 Identificação de prestador de alto custo / S = Sim, N = Não		
							aadd(aR504,cNota)                           // 54 Nro da nota de controle da Unimed 
							aadd(aR504,cHorFim)                         // 55 Hora que foi finalizado o servico
				 			aadd(aR504,IIf(cFatSer<>'100','S','N'))    // 56 Identificador de acréscimo de urgência/emergência
						 	aadd(aR504,cCBOSExec)                       // 57 Classificação Brasileira de Ocupações do profissional executante
						 	aadd(aR504,cTecUtil)                        // 58 Técnica utilizada para realização do procedimento   
						 	aadd(aR504,cDatAut)                     	// 59 Data da autorizacao
						 	aadd(aR504,cDatSol)                   	    // 60 Data da solicitacao
						 	aadd(aR504,cCodUnMed)                       // 61 Codigo da Unidade de Medida
						 	aadd(aR504,cRegAnvis)                       // 62 Número de registro do material na ANVISA
						 	aadd(aR504,cCodMun)                         // 63 Codigo do Municipio     
						 	If cCodLay >= "A500I"
						 		aadd(aR504,Space(30))                   // 64 Reservado
						 	Else
						 		aadd(aR504,cCodRefFab)                  // 64 Código de referência do material no fabricante
						 	EndIf
						 	aadd(aR504,cDatPagam)                       // 65 Data do pagamento ao prestador
						 	aadd(aR504,cCnpjFor)                        // 66 CNPJ do prestador
					        aadd(aR504,cCodRecPre)              	    // 67 Código recebido do prestador
						 	aadd(aR504,cCodRefFab)                      // 68 Código de referência do material no fabricante			 	                     
						 	aadd(aR504,cIDPagForn)                      // 69 Indicador de pagamento direto ao fornecedor
						 	aadd(aR504,cPagNomFor)                      // 70 Nome do Fornecedor do material
						 	aadd(aR504,cDetRegAnv)                      // 71 Obrigatório para OPME. Demais casos, preencher com brancos.
						 	aadd(aR504,cNumNFForn)                      // 72 Regra: Obrigatório para ID_PAG_FORN=1
						 	aadd(aR504,cTpRedMin)                       // 73 Tipo de Rede conforme Manual do Intercâmbio Nacional
						 					 		 	
						 	aadd(aR504,StrZero(BD7->(RECNO()),20))		// 74 Recno do BD7 para gravar o BD7_SEQ500 ** SEMPRE DEIXAR POR ULTIMO **  
						 	
						 	
						 	
							aadd(aReg504,aR504)
							nQtd_Ser += nQtdPsa
						Next
						//trata questoes de arredondamento na abertura do pacote                
						nPos := Len(aReg504)
						If noround(nVlrCob,2) <> nSlvVco 
							nDifPac := noround(nVlrCob,2) - nSlvVco 
							aReg504[nPos,13] := strzero(val(aReg504[nPos,13]) + (noround(nDifPac,2)*100),14)        // 13 Valor de Honorario     
						Endif
						
						If noround(nVCoCob,2) <> nSlvCco
							nDifPac := noround(nVCoCob,2) - nSlvCco
							aReg504[nPos,14] := strzero(val(aReg504[nPos,14]) + (noround(nDifPac,2)*100),14)        // 14 Valor de CO     
						Endif
						
						If noround(nVFiCob,2) <> nSlvFco
							nDifPac := noround(nVFiCob,2) - nSlvFco
							aReg504[nPos,15] := strzero(val(aReg504[nPos,15]) + (noround(nDifPac,2)*100),14)	        // 15 Valor de Filme     
						Endif
						
						If nTpMov<>"1" .AND. noround(nTaxAdm,2) <> nSlvTad           
							nDifPac := noround(nTaxAdm,2) - nSlvTad 
							aReg504[nPos,22] := strzero(val(aReg504[nPos,22]) + (noround(nDifPac,2)*100),14)  		// 22 Taxa de administracao do Servico 
						Endif
						
						If noround(nTaxaCo,2) <> nSlvTco       
							nDifPac := noround(nTaxaCo,2) - nSlvTco
							aReg504[nPos,23] := strzero(val(aReg504[nPos,23]) + (noround(nDifPac,2)*100),14) 		// 23 Taxa de administracao do CO 
						Endif
						
						If noround(nTaxFil,2) <> nSlvTfi	   
							nDifPac := noround(nTaxFil,2) - nSlvTfi
							aReg504[nPos,24] := strzero(val(aReg504[nPos,24]) + (noround(nDifPac,2)*100),14) 	    // 24 Taxa de administracao do Filme
						Endif
						
					Else
						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						   //³ Posiciona no Registro "  A500C para verificar a versao do layout... ³
						   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							nRecBR8   := BR8->(Recno())
							nOrdBR8   := BR8->(IndexOrd())          
	                      	BR8->(DbSetOrder(3))  
	                      	BR8->(MsSeek(xFilial("BR8")+cCodpSA))

				 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Unidade de Medida - Conforme Tabela "S" - Anexo 01 do manual do Ptu 3.4  ³
							//³ indicado pelo campo na tabela padrao BR8_UNMENU-Unidade Medida Numerica  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cUNMEDIDA := "00"
						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						   //³ Posiciona no Registro "  A500C para verificar a versao do layout...		      ³
						   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						   DE1->(DbSetOrder(2))
						   If DE1->(DbSeek(xFilial("DE1")+AllTrim(DE9->DE9_CODLAY)+" R501  014"))                                      
								cDeiRegra := StrTran(DE1->DE1_REGRA,'"',"") 
								If VAL(cDeiRegra) >= 12 // VERSAO DO LAYOUT MAIOR OU IGUAL A 10 VERIFICA SE O CAMPO EXISTE
					        		If BR8->(FieldPos("BR8_UNMENU")) == 0
									   MsgStop("Criar campo BR8_UNMENU - Unidade de Medida - Conforme Tabela S - Anexo 01 do manual do Ptu 3.4")
									   cUNMEDIDA := "00"				   
					                Else
						    	        If Empty(BR8->BR8_UNMENU)
											cUNMEDIDA := "00"
					   					Else
					   						cUNMEDIDA := strzero(BR8->BR8_UNMENU,2)
						   				Endif
						   			Endif
								Endif		  
				           Endif

							BR8->(DbGoTo(nRecBR8))
							BR8->(DbSetOrder(nOrdBR8))
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			                //³ Verifica se ha um mesmo item da guia com o mesmo horario                 ³
			                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			                If len(aItensBD6) > 0 .And. aScan(aItensBD6,{|x| x[1] == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)}) == 0
			                	aItensBD6 := {}
			                EndIf
	
			                If len(aItensBD6) > 0
			    
			                    If aScan(aItensBD6,{|x|Alltrim(x[2]) == Alltrim(cCodPsa) .And. x[3] == cHorPsa}) > 0
				                    While aScan(aItensBD6,{|x|Alltrim(x[2]) == Alltrim(cCodPsa) .And. x[3] == cHorPsa}) > 0 
				                    	
				                    	cHorPsa := Substr(cHorPsa,1,6)+Strzero(Val(SubStr(cHorPsa,7,2)) + 1,2) 
				               	        
				               	        If SubStr(cHorPsa,7,2) == "60" 
				               	        	cHorPsa := SubStr(cHorPsa,1,3)+Strzero(Val(SubStr(cHorPsa,4,2)) + 1,2)+":00"
				               	        EndIf
				               	        
				               	        If SubStr(cHorPsa,4,2) == "60" 
				               	            cHorPsa := Strzero(Val(SubStr(cHorPsa,1,2)) + 1,2)+":00:00"
				                    	EndIf
				                    EndDo  
				                EndIf    
			                EndIf	
                            
							aAdd(aItensBD6,{BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),Alltrim(cCodPsa),cHorPsa})	
						    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			                //³ Incrementa array aR504                                                   ³
			                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
							aR504 := {}
							aadd(aR504,Space(8))						// 01 Sequencial
							aadd(aR504,Space(3))						// 02 Tipo de Registro
							aadd(aR504,cLote)							// 03 Lote
							aadd(aR504,Space(11))                      // 04 Reservado
							aadd(aR504,cUniPre)                         // 05 Unimed do Prestador
							aadd(aR504,cCodPre)                         // 06 Codigo do Prestador
							aadd(aR504,cNomPre)                         // 07 Nome do Prestador
							aadd(aR504,cTipPar)                         // 08 Participacao
							aadd(aR504,dtos(dDatSer))                   // 09 Data de Execucao
							aadd(aR504,cTipTab)                         // 10 Tipo de Tabela
							aadd(aR504,cCodPsa)                         // 11 Codigo do Servico
							If cTipTab $ "0/4"
							  	aadd(aR504,Strzero(Int(Round(nQtdPsa, 2)),4)+"0000") // 12 Quantidade
							Else 
							    cDecItem := cValToChar(nQtdPsa - Int(nQtdPsa)) 
							    cDecItem := Padr(Substr(cDecItem,3,len(cDecItem)),4,"0")
								aadd(aR504,Strzero(int(nQtdPsa),4)+cDecItem)         // 12 Quantidade
							EndIf
							aadd(aR504,strzero(noround(nVlrCob,2)*100,14))        // 13 Valor de Honorario
							aadd(aR504,strzero(noround(nVCoCob,2)*100,14))        // 14 Valor de CO
							aadd(aR504,strzero(noround(nVFiCob,2)*100,14))	        // 15 Valor de Filme
							aadd(aR504,IF(cTipPar=="A",cCodPoA," "))                         // 16 Codigo do Porte Anestesico
							aadd(aR504,cUniAut)                         // 17 Unimed Autorizadora
							aadd(aR504,space(9))						// 18 Reservado para o futuro
							aadd(aR504,cUniReq)                         // 19 Unimed do Requisitante
							aadd(aR504,cPreReq)                         // 20 Codigo do Requisitante
							aadd(aR504,cViaAce)                         // 21 Via de Acesso
							aadd(aR504,If(nTpMov<>"1",strzero(noround(nTaxAdm,2)*100,14),strzero(0,14)))		// 22 Taxa de administracao do Servico
							aadd(aR504,strzero(noround(nTaxaCo,2)*100,14)) 		// 23 Taxa de administracao do CO
							aadd(aR504,strzero(noround(nTaxFil,2)*100,14)) 	    // 24 Taxa de administracao do Filme
							aadd(aR504,cCodEsp)                         // 25 Codigo da especialidade
							aadd(aR504,cTipPre)                         // 26 Tipo de Prestador
							aadd(aR504,cRecPro)                         // 27 Recurso proprio
							aadd(aR504,cTipPes)                         // 28 Tipo de Pessoa
							aadd(aR504,cCGCPre)                         // 29 CNPJ, CGC ou CPF
							
							cPacote:=Iif (!Empty(BD6->BD6_CD_PAC),"S","N") 
							
							aadd(aR504,cPacote)                         // 30 Pacote
							aadd(aR504,cCodAto)                         // 31 Codigo do Ato
						    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						    //³ O fator multiplicador foi definido 100 porque na versao 5.0 do PTU             ³
						    //³ a urgencia e emergencia e definida no registro ID_ACRES_URG_EMER               ³
						    //³ Essa regra no 6.3 gerou problema ao não permitir mais que seja colocado o valor³
						    //³ correto do percentual para os codigos de via de acesso diferentes de 0, 1 e 2. ³
						    //³ Roger Cangianeli - 20151113.                                                   ³ 
						    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
							If !Empty(BD6->BD6_ESPEDI)  
								cNmExec   := PadR(BD6->BD6_NOMEDI, 40)   
								cSgConsPr := Padr(BD6->BD6_SIGEXE, 12) 								
								cNrConsPr := PadR(BD6->BD6_REGEXE, 15)
								cUFConsPr := BD6->BD6_ESTEXE 
							EndIf														
							aadd(aR504,If(cFatUnd>'100',cFatUnd,cFatSer))   				// 32 Fator multiplicador
						   	aadd(aR504,cNotPrg)                         // 33 Sequencial da nota para prorrogacao
							aadd(aR504,cHorPsa)			                // 34 Hora que foi realizado o servico
					    	aadd(aR504,Space(7))						// 35 RESERVADO
					    	aadd(aR504,cNmExec)							// 36 Nome do profissional executante.
					    	aadd(aR504,cSgConsPr)						// 37 Sigla do Conselho Profissional do prestador do serviço.
					    	aadd(aR504,cNrConsPr)						// 38 Número do Conselho Profissional do prestador do serviço
					    	aadd(aR504,cUFConsPr)						// 39 Sigla da Unidade Federativa do Conselho Profissional do prestador do serviço.
					    	aadd(aR504,Space(2))						// 40 Reservado para o futuro
					    	aadd(aR504,Space(14))						// 41 Reservado
					    	aadd(aR504,Space(40))						// 42 Reservado
					    	aadd(aR504,Space(12))						// 43 Reservado
					    	aadd(aR504,Space(15))						// 44 Reservado
					    	aadd(aR504,Space(2))						// 45 Reservado
				
					    	aadd(aR504,Iif(cTpGuia=="04","S","N"))		// 46 ID-REEMBOLSO
							aadd(aR504,cNroAut)							// 47 Numero da Autorizacao
							aadd(aR504,If(nVlrPag<>0,strzero(noround(nVlrPag,2)*100,14),replicate("0",14)))     // 48 Valor pago ao prestador 
							
                            If Empty (BD6->BD6_CD_PAC)
								If lDeParaBTU 
						 			aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(cCodPct),1,8),replicate("0",8)))	// 49 CD_PACOTE  
						 		Else
						 			aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(BR8->BR8_CODPSA),1,8),replicate("0",8)))	// 49 CD_PACOTE  
						 		EndIf						 		
						    Else
						 		aadd(aR504,Iif(cPacote=="S",Substr(Alltrim(BD6->BD6_CD_PAC),1,8),replicate("0",8))) // 49 CD_PACOTE
						 	EndIF
						 		
						 	aadd(aR504,Space(20))						// 50 Reservado
						 	aadd(aR504,cTiAutUnim)		   				// 51 Tipo de autorizaçõa
						 	
						 	If lDeParaBTU .And. !Empty(cDesPct)
						 		cDescBr8:= cDesPct   
						 	Else 
						 		cDescBr8:= BR8->BR8_DESCRI   						 		
						 	EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ponto de entrada para efetuar tratamento na descriçõa.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						 	
						 	If ExistBlock("PL500DESC")
       						    cDescBr8 := ExecBlock("PL500DESC",.F.,.F.,{cDescBr8})
					    	Endif   
					    	
       
						 	aadd(aR504,Substr(cDescBr8,1,80))			// 52 Descrição do serviço				 	
						 	aadd(aR504,Space(1))						// 53 Reservado				 	
						 	
						 	aadd(aR504,cNota)                           // 54 Nro da nota de controle da Unimed    
					 		aadd(aR504,cHorFim)                         // 55 Hora que foi finalizado o servico
				 			aadd(aR504,IIf(cFatSer<>'100','S','N'))    // 56 Identificador de acréscimo de urgência/emergência
						 	aadd(aR504,cCBOSExec)                       // 57 Classificação Brasileira de Ocupações do profissional executante
						 	aadd(aR504,cTecUtil)                        // 58 Técnica utilizada para realização do procedimento   
						 	aadd(aR504,cDatAut)                     	// 59 Data da autorizacao
						 	aadd(aR504,cDatSol)                   	   	// 60 Data da solicitacao
						 	aadd(aR504,cCodUnMed)                   	// 61 Codigo da Unidade de Medida
						 	aadd(aR504,cRegAnvis)                    	// 62 Número de registro do material na ANVISA
						 	aadd(aR504,Space(7))                     // 63 Reservado   
						 	If cCodLay >= "A500I"
						 		aadd(aR504,Space(30))                   // 64 Reservado
						 	Else
						 		aadd(aR504,cCodRefFab)                  // 64 Código de referência do material no fabricante
						 	EndIf
						 	aadd(aR504,cDatPagam)                       // 65 Data do pagamento ao prestador
						 	aadd(aR504,cCnpjFor)                        // 66 CNPJ do prestador
					        aadd(aR504,cCodRecPre)              	    // 67 Código recebido do prestador
						 	aadd(aR504,cCodRefFab)                      // 68 Código de referência do material no fabricante		
						 	
						 	aadd(aR504,cIDPagForn)                       // 69 Indicador de pagamento direto ao fornecedor
						 	aadd(aR504,cPagNomFor)                       // 70 Nome do Fornecedor do material
						 	aadd(aR504,cDetRegAnv)                       // 71 Obrigatório para OPME. Demais casos, preencher com brancos.
						 	aadd(aR504,cNumNFForn)                       // 72 Regra: Obrigatório para ID_PAG_FORN=1
						 	aadd(aR504,cTpRedMin)                       	// 73 Tipo de Rede conforme Manual do Intercâmbio Nacional
						 					 		 	
						 	aadd(aR504,StrZero(BD7->(RECNO()),20))		// 74 Recno do BD7 para gravar o BD7_SEQ500 ** SEMPRE DEIXAR POR ULTIMO **
							aadd(aReg504,aR504)
							nQtd_Ser += nQtdPsa
					Endif
				Else
					If !Empty(cPartAgrp)
						aReg504[nPos,8] := cPartAgrp                    // 08 Participacao 
					EndIf
					aReg504[nPos,13] := strzero(val(aReg504[nPos,13]) + (noround(nVlrCob,2)*100),14)        // 13 Valor de Honorario
					aReg504[nPos,14] := strzero(val(aReg504[nPos,14]) + (noround(nVCoCob,2)*100),14)        // 14 Valor de CO
					aReg504[nPos,15] := strzero(val(aReg504[nPos,15]) + (noround(nVFiCob,2)*100),14)	        // 15 Valor de Filme
					aReg504[nPos,22] := strzero(val(aReg504[nPos,22]) + (noround(nTaxAdm,2)*100),14)  		// 22 Taxa de administracao do Servico
					aReg504[nPos,23] := strzero(val(aReg504[nPos,23]) + (noround(nTaxaCo,2)*100),14) 		// 23 Taxa de administracao do CO
					aReg504[nPos,24] := strzero(val(aReg504[nPos,24]) + (noround(nTaxFil,2)*100),14) 	    // 24 Taxa de administracao do Filme
					aReg504[nPos,48] := strzero(val(aReg504[nPos,48]) + (noround(nVlrPag,2)*100),14) 	    // 24 Valor pago ao prestador 
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Totaliza valores para validacao	 do arquivo...			                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotFat  += nVlrCob
				nTotFat  += nVCoCob
				nTotFat  += nVFiCob
				nTotFat  += If(nTpMov<>"1",nTaxAdm,0)
				nTotFat  += nTaxaCo
				nTotFat  += nTaxFil
				nvalor	 := nTotFat //devido ao ptu 4.0 ter que separar os registros da medicina ocupacional da assistencial o valor 
				nTot_Ser += noround(nVlrCob,2) // nVlrCob
				nBD7     += (nVlrCob+nVCoCob+nVFiCob+nTaxAdm+nTaxaCo+nTaxFil)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acessa proximo registro                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BD7->(DbSkip())
			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se os valores bateram                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nDif := round(nBD6,2) - round(nBD7,2)
			If  nDif <> 0
				aadd(aLog2,{"   Diferenca entre BD6 e BD7",;
				"BD6: " + alltrim(transform(nbd6,"@E 999,999.99")) + "   BD7: " + alltrim(transform(nBD7,"@E 999,999.99")),;
				"Chave BD7: " + BD6->(BD6_CODOPE+" "+BD6_CODLDP+" "+BD6_CODPEG+" "+BD6_NUMERO+" "+BD6_ORIMOV+" "+BD6_SEQUEN)})
   			    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Processa vetor com registros R504                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For i := 1 to len(aReg504)
				If  nTipEnv == 1 .and. cCodPsa $ "90000021#90000013"
					nPos := aScan(aMatMed,{|x| x[1] == aReg504[i,5]+aReg504[i,6] .and. x[8] == aReg504[i,11] })
					If  nPos == 0
						aadd( aMatMed,{ (aReg504[i][05]+aReg504[i][06]),;
						aReg504[i][01]+;
						aReg504[i][02]+;
						aReg504[i][03]+;
						aReg504[i][04]+;
						aReg504[i][05]+;
						aReg504[i][06]+;
						aReg504[i][07]+;
						aReg504[i][08]+;
						aReg504[i][09]+;
						aReg504[i][10]+;
						aReg504[i][11],;
						aReg504[i][12],;
						aReg504[i][13],;
						aReg504[i][14]+;
						aReg504[i][15]+;
						aReg504[i][16]+;
						aReg504[i][17]+;
						aReg504[i][18]+;
						aReg504[i][19]+;
						aReg504[i][20]+;
						aReg504[i][21],;
						aReg504[i][22],;
						aReg504[i][23]+;
						aReg504[i][24]+;
						aReg504[i][25]+;
						aReg504[i][26]+;
						aReg504[i][27]+;
						aReg504[i][28]+;
						aReg504[i][29]+;
						aReg504[i][30]+;
						aReg504[i][31]+;
						aReg504[i][32]+;
						aReg504[i][33]+;
						aReg504[i][34]+;
						aReg504[i][35]+;
						aReg504[i][36]+;
						aReg504[i][37]+;
						aReg504[i][38]+;
						aReg504[i][39]+;
						aReg504[i][40]+;
						aReg504[i][41]+;
						aReg504[i][42]+;
						aReg504[i][43]+;
						aReg504[i][44]+;
						aReg504[i][45]+;
						aReg504[i][46]+;
						aReg504[i][47]+;
						aReg504[i][48]+;
						aReg504[i][49]+;
						aReg504[i][50]+;
						aReg504[i][51]+;
						aReg504[i][52]+;
						aReg504[i][53]+;
						aReg504[i][54]+;
						aReg504[i][55]+;
						aReg504[i][56]+;
						aReg504[i][57]+;
						aReg504[i][58]+;
						aReg504[i][59]+;
						aReg504[i][60]+;
						aReg504[i][61]+;
						aReg504[i][62]+;
						aReg504[i][63]+;
						aReg504[i][64]+;
						aReg504[i][65]+;
						aReg504[i][66]+;
						aReg504[i][67],; 
						aReg504[i][68],;
						aReg504[i][69],;
						aReg504[i][70],;
						aReg504[i][71],;
						aReg504[i][72],;
						aReg504[i][73],;
						aReg504[i][11],;
						aReg504[i][Len(aReg504[i])]})  
					Else
						aMatMed[nPos][3] := strzero(val(aMatMed[nPos][3]) + val(aReg504[i][12]),8)
						aMatMed[nPos][4] := strzero(val(aMatMed[nPos][4]) + val(aReg504[i][13]),14)
						aMatMed[nPos][6] := strzero(val(aMatMed[nPos][6]) + val(aReg504[i][22]),14)
					Endif
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava R504 do arquivo temporario...						                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  nDif <> 0
						Do Case
							Case val(aReg504[i][13]) > 0 .and. (val(aReg504[i][13]) + (nDif * 100) > 0)
								aReg504[i][13] := strzero(val(aReg504[i][13]) + (nDif * 100),14)
								nTot_Ser        += nDif
								nTotFat         += nDif
								nDif            := 0
							Case val(aReg504[i][14]) > 0 .and. (val(aReg504[i][14]) + (nDif * 100) > 0)
								aReg504[i][14] := strzero(val(aReg504[i][14]) + (nDif * 100),14)
								nTotFat         += nDif
								nDif            := 0
							Case val(aReg504[i][15]) > 0 .and. (val(aReg504[i][15]) + (nDif * 100) > 0)
								aReg504[i][15] := strzero(val(aReg504[i][15]) + (nDif * 100),14)
								nTotFat         += nDif
								nDif            := 0
						EndCase
					Endif
					cR504 := ""
					For ii := 1 to len(aReg504[i])  
						cR504 += aReg504[i][ii]
					Next
					R04->(Reclock("R04",.T.))
       			R04->Chave  	:= (cChaNot+"504")
					R04->R504 		:= cR504
					R04->R504R 	:= aReg504[I,74]
					R04->(MsUnlock())
					nQtd_504++
					
					If  substr(cCodPsa,1,2) $ "80,90"
						If  val(aReg504[i][13]) > nMaiMat
							nMaiMat := val(aReg504[i][13])
							nRecMat := R04->(RecNo())
						Endif
					Else
						If  val(aReg504[i][13]) > nMaiOut
							nMaiOut := val(aReg504[i][13])
							nRecOut := R04->(RecNo())
						Endif
					Endif
					
				Endif
			Next
		Next
		If cTipNas $ "03,04,05"
			cTipNas := "00"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R504 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nPos := 1 to len(aMatMed)
			R04->(Reclock("R04",.T.))
		    R04->Chave := (cChaNot+"504")
			R04->R504  := (aMatMed[nPos][2]+aMatMed[nPos][3]+aMatMed[nPos][4]+aMatMed[nPos][5]+aMatMed[nPos][6]+aMatMed[nPos][7])  
			If Len(aMatMed[nPos]) > 14 .And. VAL(aMatMed[nPos][15]) > 0
				R04->R504R := aMatMed[nPos][15]
			Else 
				R04->R504R := aMatMed[nPos][14]
			EndIf
			R04->(MsUnlock())
			nQtd_504++
			If  val(aMatMed[nPos][3]) > nMaiMat
				nMaiMat := val(aMatMed[nPos][3])
				nRecMat := R04->(RecNo())
			Endif
		Next
		aMatMed  := {}
		
 	    If ExistBlock("PLS50002")
           aRetPto502 := ExecBlock("PLS50002",.F.,.F.,{cCodCid})
           If ValType(aRetPto502) == "A" .And. Len(aRetPto502) >= 1
               cCodCid := aRetPto502[1]
          Endif   
        Endif   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se tem algum registro para esta guia                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  Len(aReg504) == 0
            Loop
        Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variavel cR502...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cR502 := Space(8)							// 01 Sequencial
		cR502 += Space(3)							// 02 Tipo de Registro
		cR502 += cLote								// 03 Nro do Lote
		cR502 += Space(11)							// 04 Reservado
	   	cR502 += space(1)    				    	// 05 Reservado
		cR502 += cCodInt							// 06 Codigo da Unimed
		cR502 += space(3)          					// 07 Reservado
		cR502 += (cCodEmp+cMatric+cTipReg+cDigito) // 08 Identificacao do Beneficiario
		cR502 += cNomUsr							// 09 Nome
		cR502 += cDtaAte    						// 10 Data de Atendimento
		cR502 += cCodExc							// 11 Codigo da Excessao
		IIf(cCodLay >= "A500I",cR502 += space(1),cR502 += cTipCon)// 12 Tipo de carater de atendimento - TISS (Novo dominio de valores - 3=pre-natal;4=referencia;5=Urgencia)
		cR502 += Space(2)							// 13 Reservado
		cR502 += cCodCid							// 14 Cid
		cR502 += replicate(" ",14)					// 15 Reservado
		cR502 += cTipPac							// 16 Tipo de Paciente
		cR502 += cTpSCSADT							// 17 Tipo de Saída para atendimentos de Consulta e SADT – TISS.
		cR502 += cTpAtend							// 18 Tipo de Atendimento - TISS
		cR502 += Space(11)							// 19 Reservado
		cR502 += cNota                              // 20 Nro da Nota 
		cR502 += cGuiPri                            // 21 Nro Nota Guia Principal  
		cR502 += cDtHrInt                           // 22 Data da internação hospitalar (data inicio faturamento)
		cR502 += cDtHrSai                           // 23 Data da alta (data fim de faturamento)    
      	cR502 += Space(8)                           // 24 Data da ultima autorizacao (Nao tratado no sistema)
       cR502 += cTipNot                            // 25 Tipo de nota conforme Guias TISS de cobrança   
       cR502 += cIdNotPri                          // 26 Indicador de Nota Principal, sinalizando que pode ser referenciada 
       cR502 += cVerTISS                           // 27 Número de versão da TISS que o prestador enviou a cobrança   
       cR502 += cPrsGuiTis                         // 28 Número da Guia TISS do Prestador 
       cR502 += cGuiPrTIS                          // 29 Número da Guia TISS Principal  
       cR502 += Space(20)                          // 30 Número da Guia TISS atribuído pela Operadora 
       cR502 += cIndAcid                           // 31 Tipo de indicador de acidente.   
       cR502 += cMotEncer                          // 32 Motivo de encerramento          
       If cTipNot == "1"
			cR502 += StrZero(0,14)					// 33 Número do CNPJ ou do CPF do prestador requisitante. - TISS
			cR502 += Space(40)						// 34 Nome do prestador requisitante - TISS
			cR502 += Space(12)						// 35 Sigla do Conselho Profissional do prestador requisitante - TISS
			cR502 += Space(15)						// 36 Numero do Conselho Profissional do prestador requisitante - TISS
			cR502 += Space(2)						// 37 Sigla da Unidade Federativa do Conselho Profissional do prestador requisitante - TISS
		Else
			cR502 += cCNPJReq						// 33 Numero do CNPJ ou do CPF do prestador requisitante - TISS
			cR502 += cNomeReq						// 34 Nome do prestador requisitante - TISS
			cR502 += cSgConsReq						// 35 Sigla do Conselho Profissional do prestador requisitante - TISS
			cR502 += cNrConsReq						// 36 Numero do Conselho Profissional do prestador requisitante - TISS
			cR502 += cUFConsReq						// 37 Sigla da Unidade Federativa do Conselho Profissional do prestador requisitante - TISS
       EndIf
		cR502 += cCBOSSol                           // 38 Classificação Brasileira de Ocupações do profissional requisitante  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nota Glosada no AJIUS nao implementada ainda, sera alinhada com clientes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay >= "A500H"
			cR502 += Space(11)			     	 		// 39 Reservado   
			cR502 += Space(11)			     	   		// 40 Reservado   
		Else
			cR502 += StrZero(0,11)			     		// 39 Número da Fatura Glosada no Ajius    
			cR502 += StrZero(0,11)			     		// 40 Número da NDR Glosada no Ajius        
		EndIf	      
		cR502 += StrZero(0,8)			     		// 41 Número do lote glosado no Ajius
		cR502 += Space(20)   			     		// 42 Número da nota glosada no Ajius  
		
 		cR502 += cDatProtoc                         // 43 Data do protocolo do prestador
		cR502 += cIDRN                              // 44 Indicador de atendimento ao recém-nato
		cR502 += StrZero(0,20)                      // 45 Número do documento 1 Glosado no Ajius
		cR502 += StrZero(0,20)                      // 46 Número do documento 2 Glosado no Ajius
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Novos campos versao 6.1                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay >= "A500I" 
			cR502 += cCarAtend                     // 47 Tipo de caráter do atendimento
	   		cR502 += cTipCon                      	// 	48 Tipo de Consulta
		EndIf
		// Novos campos da versão 8.0
		If cCodLay >= "A500L" 
			cR502 += cGuiJur                   		// 49 Liminar Judicial
	   		cR502 += cTpPeExec                    	// 50 Tipo pessoa contratado executante
	   		cR502 += cCgcExec                    	// 51 CPF/CNPJ contratado executante
	   		cR502 += cCNESExec                    	// 52 CNES contratado executante
	   		cR502 += cCdMunExec                   	// 53 Código Municipio contratado executante   
		EndIf		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta variavel cR503...	                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  cTipGui == "A"
			cR503 := Space(259)
		Else
			If ExistBlock("PLS50003")
				ExecBlock("PLS50003",.F.,.F.)
			Endif
			
			cR503 := Space(8)						  // 01 Sequencial
			cR503 += Space(3)						  // 02 Tipo de Registro
			cR503 += cLote							  // 03 Nro do Lote
			cR503 += Space(11)						  // 04 Reservado
			cR503 += cUniHos						  // 05 Unimed do Hospital
			cR503 += cCodHos						  // 06 Codigo do Hospital
			cR503 += cNomHos						  // 07 Nome do Hospital
			cR503 += cTipAco						  // 08 Tipo de Acomodacao
			cR503 += Space(21)                       // 09 Reservado
			cR503 += Space(21)                       // 10 Reservado
			cR503 += cFatMul			             // 11 Fator Multiplicador
			
			cR503 += Space(1)						  // 12 Reservado
			cR503 += Space(2)						  // 13 Reservado
			cR503 += cCGCHos						  // 14 CGC do Prestador
			cR503 += cTipInt						  // 15 Tipo de Internacao
        	
        	If  ! cTipNas $ "00,01,02,03,04,05,06,07,08,09,10,11,12"
        	    cTipNas := "00"
        	Endif
        	cR503 += space(2)						  			// 16 RESERVADO PARA O FUTURO
        	cR503 += cQtNasViv						  			// 17 Quantidade de nascidos vivos a termo
        	cR503 += cQtNasMor						  			// 18 Quantidade de nascidos mortos
        	cR503 += cQtNasVPr 						  			// 19 Quantidade de nascidos vivos prematuros
        	cR503 += cQtObiPre 						  			// 20 Quantidade de obito neonatal precoce - nascido vivo que morre antes do setimo (7) dia completo de vida
        	cR503 += cQtObiTar 						  			// 21 Quantidade de obito neonatal tardio - nascido vivo que morre do setimo (7) dia completo de vida ate o vigesimo oitavo (28) dia completo de vida
			cR503 += cID_OBT1						  			// 22	
			cR503 += cID_OBT2						  			// 23
			cR503 += cID_OBT3						  			// 24
			cR503 += cID_OBT4						  			// 25
			cR503 += cID_OBT5						  			// 26
			cR503 += cID_OBT6						  			// 27
			cR503 += cID_OBT7						  			// 28
			cR503 += cID_OBT8						  			// 29
			cR503 += cID_OBT9						  			// 30
			cR503 += cTP_FATURA						  			// 31 Tipo de faturamento da conta hospitalar.
			cR503 += cCD_CIDOBT						  			// 32 Número do Código Internacional da Doença.
			cR503 += Space(7)						  			// 33 Reservado
			cR503 += cNR_VIVO1						  			// 34 Número da declaração de nascimento.
			cR503 += cNR_VIVO2						  			// 35 Número da declaração de nascimento.
			cR503 += cNR_VIVO3						  			// 36 Número da declaração de nascimento.
			cR503 += cNR_VIVO4						  			// 37 Número da declaração de nascimento.
			cR503 += cNR_VIVO5						  			// 38 Número da declaração de nascimento.
			cR503 += cTP_OBTMULH				      			// 39 Número da declaração de nascimento.

			If !Empty(cCD_CIDOBT) .And. Empty(cNR_DECOBT)
				aadd(aLog2,{" Numero da declaracao de obito - Obrigatorio se campo CD_CID_OBITO preenchido: " + cTipNas,"Chave BE4: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)})
			    PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
			    cR503 +=  Space(17)	 							// 40 Número da declaração de óbito.
		    Else
			    cR503 +=  Padr(cNR_DECOBT,17)					// 40 Número da declaração de óbito.
		    Endif
		        
		    If Val(cQtObiPre)>0 .Or. Val(cQtObiTar)>0
		    	cR503 += cCD_CIDOBT // CD_CID_OBITO_1          // 41 Número do Código Internacional da Doença.        
		    Else
		    	cR503 += Space(6) // CD_CID_OBITO_1            // 41 Número do Código Internacional da Doença. 
		    EndIf                 
		    
		    cR503 += Space(6) // CD_CID_OBITO_2                // 42 Número do Código Internacional da Doença.              
		    cR503 += Space(6) // CD_CID_OBITO_3                // 43 Número do Código Internacional da Doença. 
		    cR503 += Space(6) // CD_CID_OBITO_4                // 44 Número do Código Internacional da Doença. 
		    cR503 += Space(6) // CD_CID_OBITO_5		            //  45 Número do Código Internacional da Doença.                                    
		
		    If Val(cQtObiPre)>0 .Or. Val(cQtObiTar)>0
		    	cR503 += Padr(cNR_DECOBT,17) // NR_DECLARA_OBITO_1 // 46 Número da declaração de óbito do RN.                  
		    Else
		    	cR503 += Space(17) // NR_DECLARA_OBITO_1           // 46 Número da declaração de óbito do RN.
		    EndIf                 
							    
   		    cR503 += Space(17) // NR_DECLARA_OBITO_2           // 47 Número da declaração de óbito do RN.                 
		    cR503 += Space(17) // NR_DECLARA_OBITO_3           // 48 Número da declaração de óbito do RN.
		    cR503 += Space(17) // NR_DECLARA_OBITO_4           // 49 Número da declaração de óbito do RN.
		    cR503 += Space(17) // NR_DECLARA_OBITO_5    	   // 50 Número da declaração de óbito do RN.    
		    cR503 += cNota                                     // 51 Número da nota de controle da Unimed      
		    cR503 += cTpRegInt                                 // 52 Regime de Internação
		    cR503 += cNomMedAud                                // 53 Nome do médico que auditou a conta hospitalar na executora 
		    cR503 += cRegMedAud                                // 54 Número do CRM do médico que auditou a conta hospitalar na executora   
		    cR503 += cNomEnfAud                                // 55 Nome do enfermeiro que auditou a conta hospitalar na executora
		    cR503 += cRegEnfAud                                // 56 Número do COREN do enfermeiro que auditou a conta hospitalar na executora
		    cR503 += cUFMedAud                                 // 57 Código da Unidade Federativa do CRM do médico que auditou a conta hospitalar na executora
		    cR503 += cUFEnfAud                                 // 58 Código da Unidade Federativa do COREN do enfermeiro que auditou a conta hospitalar na executora
		    						
			nQtd_503++
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R502 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R02->(Reclock("R02",.T.))
	    R02->Chave := (cChaNot+"502")
		R02->R502  := cR502
		R02->(MsUnlock())
		nQtd_502++
		If  cCodExc <> "0"
			nNot_Exc++
		Endif
		//If  cAteAmb == "1"
		//	nNot_Amb++    Reservado para o futuro
		//Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava R503 do arquivo temporario...						                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R03->(Reclock("R03",.T.))
	    R03->Chave := (cChaNot+"503")
		R03->R503  := cR503
		R03->(MsUnlock())
		
		cIndCli := alltrim(&(cAliCab+"->"+cAliCab+"_INDCLI"))+alltrim(&(cAliCab+"->"+cAliCab+"_INDCL2"))
		If (cAliCab)->(FieldPos((cAliCab+"_REGCPL"))) == 0
			cTpReg := '1'
		Else
			If (cAliCab)->(FieldPos(cAliCab+"_REGCPL")) > 0 .and. !Empty(&(cAliCab+"->"+cAliCab+"_REGCPL"))
				cTpReg := &(cAliCab+"->"+cAliCab+"_REGCPL")
			Else 
				cTpReg := '1'
			EndIf
		EndIf 
		If alltrim(cTpAtend) $ '02/03/08/09/10' 
			If Empty(cIndCli)
				cR505 := Space(8)						    // 01 Sequencial
				cR505 += Space(3)						    // 02 Tipo de Registro
				cR505 += cLote							    // 03 Nro do Lote
				cR505 += Space(11)		    			    // 04 Reservado
				cR505 += '1'						        // 05 Tipo de registro
				cR505 += padr("INDICACAO NAO INFORMADA",100)// 06 Descrição do complemento da nota.			
				cR505 += cNota                              // 07 Nro da Nota 
				cR505 += Space(500)                         // 08 Especificação do material solicitado
				
				R05->(Reclock("R05",.T.))
			    R05->Chave := (cChaNot+"505")
				R05->R505  := cR505
				R05->(MsUnlock())
				nQTD_505++
			Else
				//Registro: 502
				//Critica: Obrigatório a existência de pelo menos um registro R505 do tipo Indicação Clínica (TP_REG_CPL=1) 
				//para TP_ATENDIMENTO (R502) igual a "02" (Pequena Cirurgia), "03" (Terapias), "08"(Quimioterapia), "09" 
				//(Radioterapia) ou "10" (TRS).
				//Campo: TP_ATENDIMENTO
                //Aqui eu forco o tipo ser 1 para nao apresentar a mensagem acima na validacao do ptu
				cTpReg := '1'
			Endif
		Endif
		While !Empty(RetPonto(cIndCli))
			cR505 := Space(8)						  // 01 Sequencial
			cR505 += Space(3)						  // 02 Tipo de Registro
			cR505 += cLote							  // 03 Nro do Lote
			cR505 += Space(11)		    			  // 04 Reservado
			cR505 += cTpReg						      // 05 Tipo de registro
			cR505 += padr(subs(RetPonto(cIndCli),1,100),100)	// 06 Descrição do complemento da nota.			
			cR505 += cNota                            // 07 Nro da Nota 
			cR505 += Space(500)                       // 08 Especificação do material solicitado
			
			R05->(Reclock("R05",.T.))
		    R05->Chave := (cChaNot+"505")
			R05->R505  := cR505
			R05->(MsUnlock())
			nQTD_505++
			cIndCli := subs(cIndCli,101,Len(alltrim(&(cAliCab+"->"+cAliCab+"_INDCLI"))+alltrim(&(cAliCab+"->"+cAliCab+"_INDCL2"))))// vai ate o tamanho dos campos 
		Enddo
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coloca diferenca em mat/med                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  GetNewPar("MV_PLATUER","1") == "1"
		If  nTotFat <> nValor
			If  nRecMat <>  0 .or. nRecOut <> 0
				If  nRecMat <>  0
					R04->(dbGoTo(nRecMat))
				Else
					R04->(dbGoTo(nRecOut))
				Endif
				nDif := noround(noround(nValor * 100,0) - noround(nTotFat * 100,0),0)
				nVlr := val(substr(R04->R504,109,14))
				If  (nVlr + nDif) >= 0
					nTotFat  += nDif / 100
					nTot_Ser += nDif / 100
					nVlr     += nDif
					R04->(Reclock("R04",.F.))   
					cR04 := R04->R504
					R04->R504  := substr(cR04,1,108) + strzero(nVlr,14) + substr(cR04,123,573)
					R04->(MsUnlock())
				Endif
			Endif
		Endif                               
	Elseif nTotFat <> nValor
		aadd(aLog1,{"Erro - diferenca encontrada","Oper: " + cOpeOriBTO+ "   Titulo: " + cPrefixoBTO + " " + cNumTitBTO,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nValor,"@E 999,999,999.99"))})
   	    PlsLogFil(Space(03)+aLog1[Len(aLog1),1]+Space(03)+aLog1[Len(aLog1),2]+Space(03)+aLog1[Len(aLog1),3],"LOG500.TXT")
   	    R02->(dbCloseArea())
		R03->(dbCloseArea())
		R04->(dbCloseArea())
		R05->(dbCloseArea())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay < "A500H"
			R11->(dbCloseArea())
			R10->(dbCloseArea())
		EndIf	 
		
		If cCodLay >= "A500J"
			R07->(dbCloseArea())
		EndIf
		
		If cCodLay >= "A500L"
			R08->(dbCloseArea())
		EndIf	 	            
		
		TMP->(DBCloseArea()) 
		If  len(aLog1) > 0 .or. len(aLog2) > 0
			If  len(aLog1) > 0
				For i := 1 to len(aLog1)
					aadd(aLog,aLog1[i])
				Next
			Endif
			If  len(aLog2) > 0
				For i := 1 to len(aLog2)
					aadd(aLog,aLog2[i])
				Next
			Endif
			aadd(aLog,{"","",""})
		Endif
		MsgStop("O Arquivo não foi gerado devido a falhas de arredondamento.")
   	    Return
	Endif
	If  nTotFat <> nValor
		aadd(aLog1,{"Erro - diferenca encontrada","Oper: " + cOpeOriBTO+ "   Titulo: " + cPrefixoBTO + " " + cNumTitBTO,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nValor,"@E 999,999,999.99"))})
   	    PlsLogFil(Space(03)+aLog1[Len(aLog1),1]+Space(03)+aLog1[Len(aLog1),2]+Space(03)+aLog1[Len(aLog1),3],"LOG500.TXT")
	Endif 
	
	If  !Existblock("PL500FAT")   
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCodLay < "A500H"
			cSql := "SELECT BM1_CODTIP,BM1_DESTIP,SUM(BM1_VALOR) TOTAL,BFQ_TPCOB FROM "
			cSql += RetSqlName("BM1") + " " 
			cSql += "INNER JOIN " + RetSqlName("BFQ") + " "
			cSql += "ON BFQ_FILIAL = '"+xFilial("BFQ")+"' "
			cSql += "AND BFQ_CODINT = BM1_CODINT "
			cSql += "AND BFQ_PROPRI||BFQ_CODLAN=BM1_CODTIP "
			cSql += "WHERE BM1_FILIAL = '"+xFilial("BM1")+"' " 
			If nTpMov == '3'
				cSql += "AND BM1_PREFIX IN ('" + cPrefixoBTO +"','"+ cPreBTONDC+"') "
				cSql += "AND BM1_NUMTIT IN ('" + cNumTitBTO +"','"+ cNumBTONDC+"') "
				cSql += "AND BM1_PARCEL IN ('" + cParcelBTO +"','"+ cParBTONDC+"') "
				cSql += "AND BM1_TIPTIT IN ('" + cTipTitBTO +"','"+ cTipBTONDC+"') "    
			Else
				cSql += "AND BM1_PREFIX = '" + cPrefixoBTO + "' "
				cSql += "AND BM1_NUMTIT = '" + cNumTitBTO + "' "
				cSql += "AND BM1_PARCEL = '" + cParcelBTO + "' "
				cSql += "AND BM1_TIPTIT = '" + cTipTitBTO + "' "   	
			EndIf
			cSql += "AND "+ RetSqlName("BM1")+".D_E_L_E_T_ = ' ' "	 
			cSql += "AND "+ RetSqlName("BFQ")+".D_E_L_E_T_ = ' ' "	
			cSql += " GROUP BY BM1_CODTIP,BM1_DESTIP,BFQ_TPCOB"    
	
			cSql	:= ChangeQuery(cSql)  
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"Tmp511",.F.,.T.)
	
			nSeq := "01"
			Tmp511->(DbGoTop())
			While !Tmp511->(Eof())
				R11->(Reclock("R11",.T.))
				R11->R511 := space(11)+nSeq+padr(Tmp511->(BM1_CODTIP+BM1_DESTIP),74)+strzero(Tmp511->(TOTAL) * 100,14)+Tmp511->(BFQ_TPCOB)
				R11->(MsUnlock())
				Tmp511->(DbSkip())
				nSeq := Soma1(nSeq) 
				/*If nTpCob == "1"
				   exit 
				endif*/
			Enddo           
	  		Tmp511->(DbCloseArea()) 	
	  	
	  	EndIf
	Else
		Execblock("PL500FAT",.f.,.f.,{})
	Endif         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodLay < "A500H"   
		For nK := 1 to Len(aDad510)
			cString := space(11)
			For nJ:=1 to Len(aDad510[nK])
				cString += aDad510[nK][nJ]
			Next                   
			R10->(Reclock("R10",.T.))
				R10->R510 := cString
			R10->(MsUnlock())
		Next
		R10->(DbGoTop())
		R11->(DbGoTop())
	EndIf
	R02->(DbGoTop())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodLay < "A500H"
		If Len(aDadE1NDC) > 0
			PlsGerBol(aDadE1NDC)		
		EndIf                            
		
		If Len(aDadE1) > 0
			PlsGerBol(aDadE1)		
		EndIf                       
	
		R12->(DbGoTop())
		R13->(DbGoTop())
		R14->(DbGoTop())
		R15->(DbGoTop())
    EndIf
    
	If  ! R02->(EOF())
		PTULn("501",.T.)
		PlsPTU(PadR(mv_par12, 6),cArqNom,cDirNov,.F.)
		// Devido a separaçõa da medicina Assistencial da ocupacional do envio dos arquivos d
		aadd(aLog1,{"Arquivo gerado ","Oper: " + cOpeOriBTO + "   Titulo: " + cPrefixoBTO + " " + cNumTitBTO,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nTotFat,"@E 999,999,999.99"))})
	    PlsLogFil(Space(03)+aLog1[Len(aLog1),1]+Space(03)+aLog1[Len(aLog1),2]+Space(03)+aLog1[Len(aLog1),3],"LOG500.TXT")
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe log de ocorrencias                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  len(aLog1) > 0 .or. ;
		len(aLog2) > 0
		If  len(aLog1) > 0
			For i := 1 to len(aLog1)
				aadd(aLog,aLog1[i])
			Next
		Endif
		If  len(aLog2) > 0
			For i := 1 to len(aLog2)
				aadd(aLog,aLog2[i])
			Next
		Endif
		aadd(aLog,{"","",""})
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha arquivo temporario...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	R02->(dbCloseArea())
	R03->(dbCloseArea())
	R04->(dbCloseArea())
	R05->(dbCloseArea())
	If cCodLay >= "A500J"
		R07->(dbCloseArea()) 
	EndIf	
	If cCodLay >= "A500L"
		R08->(dbCloseArea())
	EndIf 	          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir da versao 6.0, os registros de boleto foram removidos do A500   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodLay < "A500H"
		R10->(dbCloseArea())
		R11->(dbCloseArea())         
		R12->(dbCloseArea())
		R13->(dbCloseArea())
		R14->(dbCloseArea())
		R15->(dbCloseArea())	 
	Endif	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha temporario...						                         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TMP->(DBCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao      						                         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSRSCon  ºAutor  ³Thiago Machado Correaº Data ³  08/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna String para verificar se procedimento eh Consulta   º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSA500Enviado(cUnimed, cNumero, cInterc)

BTO->(DbGoTop())   
BTO->(DbSetOrder(1))

If  BTO->(MsSeek(xFilial("BTO")+cUnimed+cNumero+cInterc))
	BTO->(Reclock("BTO",.F.))
	BTO->BTO_ENV500 := "1"
	BTO->(MsUnlock())
Else
	MsgAlert("Erro ao marcar fatura como enviada. Fatura de Intercambio nao Encontrada! - "+cUnimed + cNumero)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSRSCon  ºAutor  ³Thiago Machado Correaº Data ³  08/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna String para verificar se procedimento eh Consulta   º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSRSCon()

Local aConsultas := {AllTrim(GETMV("MV_PLSCDCO"))}
Local cRet1 := ""
Local cRet2 := ""
Local nFor  := 0
Local aRet  := {}

If ExistBlock("PLSISCON")
	aRet := ExecBlock("PLSISCON",.F.,.F.)
	For nFor := 1 To Len(aRet)
		aadd(aConsultas,aRet[nFor])
	Next
Endif

For nFor := 1 To Len(aConsultas)
	cRet1 += Subs(aConsultas[nFor],1,2)+","
	cRet2 += AllTrim(Subs(aConsultas[nFor],3,16))+","
Next

Return({cRet1,cRet2})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A500MARK³ Autor ³ Thiago Machado Correa ³ Data ³ 25.10.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos os itens do Browse...                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A500Mark(cFiltro)

LOCAL cSQL

MsProcTXT(If(lCheck,"Marcando","Desmarcando")+" Todas as Faturas...")
ProcessMessage()

cSQL := "UPDATE "+RetSQLName("BTO")+" SET BTO_OK = "

If lCheck
	cSQL := cSQL + "'"+cMarca+"'"
Else
	cSQL := cSQL + "''"
Endif

cSQL += " WHERE BTO_FILIAL = '" + xFilial("BTO") + "' AND D_E_L_E_T_ <> '*' AND "
cSQL += " BTO_STATUS = '1' AND BTO_CODOPE = '" + cUniOri + "' " + cFiltro

If BTO->(FieldPos("BTO_GRPOPE")) > 0
	cSQL += " AND BTO_GRPOPE >= '" + cGrpIni + "' AND BTO_GRPOPE <= '" + cGrpFim + "' "
Endif

TCSQLExec(cSQL)

BTO->(DbGoTop())
BTO->(MsSeek(xFilial("BTO")))

oMark:oBrowse:Refresh()


Return

Function ValR11()
Local lRetorno

    If R11->(Eof())
	   	lRetorno := .F.
    Else
	   	lRetorno := .T.
    Endif
    
Return lRetorno

Static Function RetPonto(cExp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige campos...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cExp := StrTran(cExp,"-"," ")                                       
cExp := StrTran(cExp,"."," ")
cExp := StrTran(cExp,"´"," ") 
cExp := StrTran(cExp,","," ") 
cExp := StrTran(cExp,"("," ") 
cExp := StrTran(cExp,")"," ") 
cExp := StrTran(cExp,"/"," ") 
cExp := StrTran(cExp,"\"," ") 
cExp := StrTran(cExp,":"," ") 
cExp := StrTran(cExp,"^"," ")
cExp := StrTran(cExp,"*"," ")
cExp := StrTran(cExp,"$"," ")
cExp := StrTran(cExp,"#"," ")
cExp := StrTran(cExp,"!"," ")
cExp := StrTran(cExp,"["," ")
cExp := StrTran(cExp,"]"," ")
cExp := StrTran(cExp,"?"," ")
cExp := StrTran(cExp,";"," ")
cExp := StrTran(cExp,"ç","c")
cExp := StrTran(cExp,"`"," ")
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
cExp := StrTran(cExp,"á","a")
cExp := StrTran(cExp,"ã","a")                                     
cExp := StrTran(cExp,"à","a")
cExp := StrTran(cExp,"â","a")
cExp := StrTran(cExp,"é","e")
cExp := StrTran(cExp,"è","e")
cExp := StrTran(cExp,"ê","e")
cExp := StrTran(cExp,"í","i")
cExp := StrTran(cExp,"ì","i")
cExp := StrTran(cExp,"ó","o")
cExp := StrTran(cExp,"ò","o")
cExp := StrTran(cExp,"õ","o")
cExp := StrTran(cExp,"ô","o")
cExp := StrTran(cExp,"ú","u")
cExp := StrTran(cExp,"ù","u")
cExp := StrTran(cExp,"Á","A")
cExp := StrTran(cExp,"À","A")
cExp := StrTran(cExp,"Â","A")
cExp := StrTran(cExp,"Ã","A")
cExp := StrTran(cExp,"É","E")
cExp := StrTran(cExp,"È","E")
cExp := StrTran(cExp,"Ê","E")
cExp := StrTran(cExp,"Í","I")
cExp := StrTran(cExp,"Ì","I")
cExp := StrTran(cExp,"Ó","O")
cExp := StrTran(cExp,"Ò","O")
cExp := StrTran(cExp,"Õ","O")
cExp := StrTran(cExp,"Ô","O")
cExp := StrTran(cExp,"Ú","U")
cExp := StrTran(cExp,"Ç","C")
cExp := StrTran(cExp,"@"," ")
cExp := StrTran(cExp,"%"," ")
cExp := StrTran(cExp,"~"," ")
cExp := StrTran(cExp,"¨"," ")
cExp := StrTran(cExp,"{"," ")
cExp := StrTran(cExp,"}"," ")
cExp := StrTran(cExp,"+"," ")
cExp := StrTran(cExp,"-"," ")
cExp := StrTran(cExp,"="," ")
cExp := StrTran(cExp,"_"," ")
cExp := StrTran(cExp,"<"," ")
cExp := StrTran(cExp,">"," ")
cExp := StrTran(cExp,"&"," ")
cExp := StrTran(cExp,"|"," ")
                       
If ExistBlock("PLS500RP")
	cExp := ExecBlock("PLS500RP",.F.,.F.,{cExp})  
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cExp)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³PLSGerBol³ Autor ³ Microsiga             ³ Data ³ 08.02.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera o boleto da transacao A500                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGerBol(aDadE1)
Local aArea			:= GetArea()
Local nI			:= 0              
Local cR512			:= Space(11)
Local cR513			:= Space(11)
Local cR514			:= Space(11)
Local cR515			:= Space(11)
Local cCarteira		:= "9" 		
Local cEspecie		:= "R$" 	
Local cAceite		:= "N"		
Local cE1_PREFIXO	:= ""                      
Local cE1_NUM		:= ""
Local cE1_PARCELA	:= ""
Local cE1_TIPO		:= ""
Local cSA6Key		:= ""
Local aDadosBanco	:= {}
Local aMsgBoleto	:= {}
Local aObservacoes	:= {}
Local lRet			:= .T.
DEFAULT aDadE1 := {}

SEA->(dbSetOrder(1))
SE1->(dbSetOrder(1))
SA6->(dbSetOrder(1))	

cE1_PREFIXO	:= aDadE1[1]
cE1_NUM		:= aDadE1[2]
cE1_PARCELA	:= aDadE1[3]
cE1_TIPO	:= aDadE1[4]
                           
SE1->(dbSetOrder(1))
If SE1->(MsSeek(xFilial("SE1")+(cE1_PREFIXO+cE1_NUM+cE1_PARCELA+cE1_TIPO)))        
	If ((Empty(SE1->E1_PORTADO) .OR. Empty(SE1->E1_AGEDEP)) .AND. !Empty(SE1->E1_NUMBOR))
		SEA->(DbSeek(xFilial("SEA")+SE1->E1_NUMBOR+ cPrefixo + cTitulo + cParcela + cTipo))
		cSA6Key:=SEA->EA_PORTADO+SEA->EA_AGEDEP+SEA->EA_NUMCON
	ElseIf !Empty(SE1->E1_PORTADO) .AND. !Empty(SE1->E1_AGEDEP)
		cSA6Key:=SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA
	EndIf
EndIf             

DbSelectArea("SA6")
SA6->(DbSetOrder(1))   

If SA6->(MsSeek(xFilial("SA6")+cSA6Key))           
	aDadosBanco  := {	AllTrim(SA6->A6_NUMBCO)                            ,;  	//Numero do Banco
						AllTrim(SA6->A6_NREDUZ)                          	,;  //Nome do Banco
						AllTrim(SA6->A6_AGENCIA)	                      	,;  //Agencia
						Subs(SA6->A6_NUMCON,1,AT("-",SA6->A6_NUMCON)-1)	,; 	//Conta Corrente
						Subs(SA6->A6_NUMCON,AT("-",SA6->A6_NUMCON)+1)  	}   //Dígito da conta corrente
		
	If Subs(aDadosBanco[1],1,3) == '001' //Banco do Brasil
		cCarteira 	:= '18'
	ElseIf Subs(aDadosBanco[1],1,3) == '104' //CEF
		cCarteira 	:= 'SR'
		cEspecie	:= 'GUIA'
		cAceite		:= '2'
	Else
		lRet := .F.	
	EndIf
	
	If lRet
		aCodBar := Ret_cBarra(	Subs(aDadosBanco[1],1,3),;
								aDadosBanco[3],;
								aDadosBanco[4],;
								aDadosBanco[5],;
								Strzero(Val(Alltrim(SE1->E1_NUM)),6)+StrZERO(Val(Alltrim(SE1->E1_PARCELA)),2),;
								SE1->E1_SALDO - SE1->E1_IRRF,;
								SE1->E1_PREFIXO,;
								SE1->E1_NUM,;
								SE1->E1_PARCELA,;
								SE1->E1_TIPO,;
								cCarteira,;
								cEspecie,;
								cAceite )     
		
		cR512 += PadR(SA6->A6_NUMBCO,5)			//NR_BANCO
		cR512 += PadR(SA6->A6_AGENCIA+SA6->A6_NUMCON,25)//AGENCIA_CD_CEDENTE
		cR512 += PadR(aCodBar[3],20) 		   	//NOSSO_NUMERO
		cR512 += Space(15)						//USO_BANCO
		cR512 += PadR(cCarteira,10)				//DS_CARTEIRA
		cR512 += PadR(cEspecie,4)	 			//ESPECIE
		cR512 += StrZero(nValor*100,14)			//VLR_DOCUMENTO
		cR512 += DtoS(SE1->E1_EMISSAO)			//DT_DOCUMENTO
		cR512 += PadR("R$",5)					//ESPECIE_DOC
		cR512 += PadR(cAceite,2)				//ACEITE
		cR512 += DtoS(dDataBase)				//DT_PROCES     
		
		If ExistBlock("PLSLCPGEDI",.F.,.F.,{})		
			cR512 += PadR(ExecBlock("PLSLCPGEDI",.F.,.F.),120)
		Else
			cR512 += PadR("Qualquer banco ate a data do vencimento",60)//LOCAL_PAGTO
			cR512 += Space(60)			//OBS_LOCAL_PAGTO
		EndIf
		
		cR512 += "2"                    // Tipo de Boleto
		                                  
		R12->(RecLock("R12",.T.))
			R12->R512 := cR512
		R12->(MsUnlock())           
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Instruções   		 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                          
		If ExistBlock("PLR580MSGB")
			aMsgBoleto := ExecBlock("PLR580MSGB",.f.,.f.)
		Else
			aMsgBoleto   := PLSRetText(	1,;
										SE1->(E1_ANOBASE+E1_MESBASE),;
										SE1->E1_CODINT,;
										SE1->E1_CODEMP,;
										SE1->E1_CONEMP,;
										SE1->E1_SUBCON)
		Endif
		
		For nI := 1 to Len(aMsgBoleto)	
			cR513 := Space(11)
			cR513 += aMsgBoleto[nI]     
			
			R13->(RecLock("R13",.T.))
				R13->R513 := PadR(cR513,60)
			R13->(MsUnlock())     
			     
		Next nI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega mensagens de observacao...        |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLR580MSGO")
			aObservacoes := ExecBlock("PLR580MSGO",.f.,.f.)
		Else
			aObservacoes := PLSRetText(	2,;
										SE1->(E1_ANOBASE+E1_MESBASE),;
										SE1->E1_CODINT,;
										SE1->E1_CODEMP,;
										SE1->E1_CONEMP,;
										SE1->E1_SUBCON)
		Endif                       
		
		For nI := 1 to Len(aObservacoes)		
			cR514 := Space(11)
			cR514 += aObservacoes[nI]
		
			R14->(RecLock("R14",.T.))
				R14->R514 := PadR(cR514,60)
			R14->(MsUnlock())          
		Next nI      
		
		cR515 += PadR(aCodBar[2],60)
		cR515 += PadR(aCodBar[1],44)   
		
		R15->(RecLock("R15",.T.))
			R15->R515 := cR515
		R15->(MsUnlock())    	
	EndIf
EndIf

RestArea(aArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ret_cBarra³ Autor ³ Rafael M. Quadrotti   ³ Data ³ 13/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DO BOLETO                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ret_cBarra(	cBanco,cAgencia,cConta,cDacCC,cNroDoc,nValor,cPrefixo,;
							cNumero,cParcela,cTipo,cCarteira, cEspecie, cAceite)
Local cMsg      := ""
Local aArea		:= GetArea()
Local aCodBar	:= {}
Local cMoeda	:= "9"

DbSelectArea("SE1")
DbSetOrder(1)
If SE1->(MsSeek(xFilial("SE1")+cPrefixo+cNumero+cParcela+cTipo))

	aCodBar:= RetDados(	cPrefixo,;
						cNumero,;
						cParcela,;
						cTipo,;
						cBanco,;
						cAgencia,;
						cConta,;
						cDacCC,;
						cNroDoc,;
						nValor,;
						cCarteira,;
						cMoeda,;
						cEspecie,;
						cAceite )
	
	If Len(aCodBar)=3
		If Empty(aCodBar[1])
			cMsg     += "[1]codigo de barra"
		EndIf
		If Empty(aCodBar[2])
			cMsg     += "; [2]linha digitavel"
		EndIf
		If Empty(aCodBar[3])
			cMsg     += "; [3]nosso numero"
		EndIf
		If !empty(cMsg)
			Aviso("Atenção","Erro no(s) campo(s): " + cMsg,{"Ok"}, 2 )  	
			aCodBar	:= {}
		EndIf
	EndIf    
EndIf
RestArea(aArea)
Return aCodBar

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSRetText³ Autor ³ Microsiga             ³ Data ³ 09/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DO BOLETO                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSRetText(nTipo,cBase,cCodInt,cCodemp,cConEmp,cSubCon)
Local cQuery  	 := ""
Local cNTable1   := "" 	// Nome da tabela no SQL
Local cNTable2   := "" 	// Nome da tabela no SQL
Local cNTable3   := "" 	// Nome da tabela no SQL
Local aMsg		 := {} 	// Array de mensagens
Local lFim		 := .F.
DEFAULT nTipo	 := 0  
DEFAULT cBase    := ""
DEFAULT cCodInt	 := ""

cQuery := "SELECT BH1.*,BH2.* "
cQuery += "FROM " +RetSqlName("BH1")+ " BH1 , " +RetSqlName("BH2")+ " BH2 "
cQuery += "WHERE BH1.BH1_FILIAL='"	+	xFilial("BH1")		+	"'    AND "
cQuery += "		 BH1.BH1_CODINT='"	+	cCodInt				+	"'    AND "
cQuery += "		 BH1.BH1_TIPO='"	+	Transform(nTipo,"9")+	"'    AND "

If !Empty(cCodEmp)
	cQuery += "(('"+cCodEmp +"' BETWEEN BH1.BH1_EMPDE   AND BH1.BH1_EMPATE) OR (BH1.BH1_EMPATE='' AND BH1.BH1_EMPDE='') ) AND "
EndIf
If !Empty(cConEmp)
	cQuery += "(('"+cConEmp +"' BETWEEN BH1.BH1_CONDE   AND BH1.BH1_CONATE)  OR (BH1.BH1_CONATE='' AND BH1.BH1_CONDE='') ) AND "
EndIf
If !Empty(cSubCon)
	cQuery += "(('"+cSuBCon +"' BETWEEN BH1.BH1_SUBDE   AND BH1.BH1_SUBATE)  OR (BH1.BH1_SUBATE='' AND BH1.BH1_SUBDE='') ) AND "
EndIf
If !Empty(cBase)
	cQuery += "(('"+cBase   +"' BETWEEN BH1.BH1_BASEIN AND BH1.BH1_BASEFI) OR (BH1.BH1_BASEIN='' AND BH1.BH1_BASEFI='') ) AND "
EndIf

//BH2 MENSAGENS PARA IMPRESSAO
cQuery += "		 BH2.BH2_FILIAL = '" + xFilial("BH2")	+ "' AND "
cQuery += "		 BH2.BH2_CODIGO = BH1.BH1_CODIGO  AND "
cQuery += "		 BH1.D_E_L_E_T_ = ' ' AND  
cQuery += "      BH2.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY BH1_FILIAL, BH1_CODIGO, BH1_CODINT, BH1_TIPO "

cQuery	:= ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"MSG",.F.,.T.)

While 	!Eof()
	If Iif(BH1->(FieldPos("BH1_CONDIC")) > 0 , (Empty(MSG->BH1_CONDIC) .or. (&(MSG->BH1_CONDIC))), .T.)
		cMsg := &(MSG->BH2_MSG01)
		While !Empty(cMsg)			
			Aadd(aMsg,SubStr(cMsg,1,60))
			cMsg := SubStr(cMsg,61,Len(AllTrim(cMsg)))
		
			If (nTipo = 1 .And. Len(aMsg) == 3) .Or. (nTipo = 2 .And. Len(aMsg) == 5)
				lFim := .T.
				Exit				
			EndIf			
		EndDo 		
	Endif	  
	If lFim
		Exit
	EndIf
	MSG->(DbSkip())
EndDo

MSG->(DbCloseArea())

Return aMsg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Thiago Machado Correaº Data ³  18/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aRegs	:=	{}

SX1->(dbSetOrder(1))
If SX1->(DbSeek(Padr("PLSU05",Len(SX1->X1_GRUPO))+"06")) .And. Empty(SX1->X1_DEF03)
	SX1->(RecLock("SX1",.F.))	
		SX1->(dbDelete())	
	SX1->(MsUnlock())
EndIf 

aadd(aRegs,{"PLSU05","04","Grp. Operad. Inicial","","","mv_ch4","C", 2,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","BA2",""})
aadd(aRegs,{"PLSU05","05","Grp. Operad. Final"  ,"","","mv_ch5","C", 2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BA2",""})
aadd(aRegs,{"PLSU05","06","Imprimir Nota"    ,"","","mv_ch6","N", 1,0,0,"C","","mv_par06","Numero da Guia"         ,"","","","","Numero Impresso"            ,"","","","","Senha Aut."              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{"PLSU05","07","Cod.Prestador"    ,"","","mv_ch7","N", 1,0,0,"C","","mv_par07","Codigo RDA"         ,"","","","","Nr.Cons.Reg."            ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{"PLSU05","08","Converter CBHPM"    ,"","","mv_ch8","N", 1,0,0,"C","","mv_par08","Nao"         ,"","","","","Sim"            ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{"PLSU05","09","A partir de"    ,"","","mv_ch9","D", 8,0,0,"G","","mv_par09",""         ,"","","","",""            ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{"PLSU05","10","Diretorio de Gravacao?","","","mv_cha","C",50,0,2,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,""})
If PlsGetVersao() >= 8
	aadd(aRegs,{"PLSU05","11","Tp.Tab. AMB"  ,"","","mv_chB","C",2,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","B41PLS"	  ,""})
else
	aadd(aRegs,{"PLSU05","11","Tp.Tab. AMB"  ,"","","mv_chB","C",2,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","B41"	  ,""})
Endif
aadd(aRegs,{"PLSU05","12","LayOut A500    ","","","mv_chc","C",10,0,0,"G","","mv_par12","","","","A500","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLSU05","13","Agrupa por prestador(R504)?"  ,"","","mv_chd","N", 1,0,2,"C","","mv_par13","Nao"         ,"","","","","Sim"            ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})                     
aadd(aRegs,{"PLSU05","14","Tipo de Lote"    ,"","","mv_che","N", 1,0,0,"C","","mv_par06","Fatura Normal"         ,"","","","","Reembolso Anestesista"            ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )   

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLFilBTO  ºAutor  ³Microsiga  		  º Data ³  12/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PLFilBTO -> Cria filtro na exportacao do arquivo A500	       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLFilBTO(nAt,oMark)
Default nAt := 1
BTO->(dbSetOrder(IIf(nAt==1,nAt,3)))
Eval({|| oMark:oBrowse:Refresh()})
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraNumSeq504ºAutor  ³Microsiga        º Data ³  03/27/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o codigo sequcncial da exportacao e para o tratamento º±±
±±º          ³do ptu a550 ajius                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GeraNumSeq504()  

Local cSeq:=""
Local nRec:=0  
Local cTexto:=Alltrim(R04->R504R)

cSeq:=PTULN("R504")

nRec:=Val(cTexto)

BD7->(DbGoTo(nRec))
BD7->(RecLock("BD7",.F.)) 
BD7->BD7_SEQ500:=cSeq
BD7->(MsUnlock())

return cSeq 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLQTA500TO   ºAutor  ³Microsiga        º Data ³  16/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Trata o totalizador de eventos para gerar o R509           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLQTA500TO(nQtd)  
Local cRet     := ''    
Local cDecItem := ''

cDecItem := cValToChar(nQtd - Int(nQtd)) 
cDecItem := Padr(Substr(cDecItem,3,len(cDecItem)),4,"0")
cRet := Strzero(int(nQtd),7)+cDecItem							    
							    
Return(cRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLDeParINT  ºAutor  ³ Microsiga       º Data ³  03/06/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a vigencia do De/Para CODEDI                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLDeParINT(cCodPad,cCodPsa,dDatPro,lFind,cTpSeek) 
Local cRet      := cCodPsa  
Local lExisB1M  := PlsAliasExi("B1M")  
Local aAreaBR8  := BR8->(GetArea())
Default cTpSeek := "E"
Default lFind   := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ cTpSeek - "E" -> Envio (busca por CodPad+CodPsa)                    ³  
//³           "R" -> Recebimento (busca por CodEdi)                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If cTpSeek == "E" 
	B1M->(DbSetOrder(1))//B1M_FILIAL+B1M_CODPAD+B1M_CODPSA
	If lExisB1M
		If B1M->(DbSeek(xFilial("B1M")+cCodPad+cCodPsa))
			While xFilial("B1M")+cCodPad+Alltrim(cCodPsa) == B1M->(B1M_FILIAL+B1M_CODPAD)+Alltrim(B1M->B1M_CODPSA) .And. !B1M->(Eof())
				If B1M->B1M_ATIVO == "1" .And. dDatPro >= B1M->B1M_DATINI .And. (Empty(B1M->B1M_DATFIN) .Or. dDatPro <= B1M->B1M_DATFIN) 
					cRet := B1M->B1M_CODEDI
					lFind := .T.
					Exit
				EndIf	
				B1M->(DbSkip())
		    EndDo
		EndIf
	EndIf
	If !lFind  
		BR8->(DbSetOrder(1))
		BR8->(DbSeek(xFilial("BR8")+cCodPad+cCodPsa))  
		If !Empty(BR8->BR8_CODEDI)
			cRet  := BR8->BR8_CODEDI 
			lFind := .T.
		EndIf
	EndIf	
ElseIf cTpSeek == "R"   
	B1M->(DbSetOrder(2))//B1M_FILIAL+B1M_CODEDI
	If B1M->(DbSeek(xFilial("B1M")+cCodPsa))
		While xFilial("B1M")+Alltrim(cCodPsa) == B1M->B1M_FILIAL+Alltrim(B1M->B1M_CODEDI) .And. !B1M->(Eof())
			If B1M->B1M_ATIVO == "1" .And. dDatPro >= B1M->B1M_DATINI .And. (Empty(B1M->B1M_DATFIN) .Or. dDatPro <= B1M->B1M_DATFIN) 
				cRet := B1M->B1M_CODPSA
				lFind := .T.
				Exit
			EndIf	
			B1M->(DbSkip())
	    EndDo
	EndIf
EndIf

RestArea(aAreaBR8)
Return(Alltrim (cRet))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerifIRRF    ºAutor  ³Microsiga        º Data ³  23/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o codigo da Operadora para saber se manda ou nao o º±±
±±º          ³ o IRRF no A500   Campo VL_IR                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerifIRRF(cOutOP)  

Local   cTipUn   := ""
Local   cMinOp   := PLSINTPAD()
Local   cTipMUn  := ""
Local   lEnvIr   := .F.
Default cOutOP   := "" 


aAreaBA0 := BA0->(GetArea())
DbSelectArea("BA0")
DbSetOrder(1)//BA0_FILIAL+BA0_CODIDE+BA0_CODINT 

If	!Empty (cOutOP)
	If BA0->(DbSeek(xFilial("BA0")+cOutOP))
          
        // verifico em qual range esta a operadora que estou gerando o Lote.   	
		Do Case
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0600"
				cTipUn := "1"     //Singulares
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0601" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0650"
				cTipUn := "2"      //Seccionais
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0651" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0850"
				cTipUn := "3"      //Entidades Internacionais
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0851" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0949"
			    cTipUn := "4"      // Intrafederativas     
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0950" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0990"
			    cTipUn := "5"      // Interfederativas/Federação
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0991" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0998"
			    cTipUn := "6"      //Empresas do Complexo (Seguradora,UAS,etc.)
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT == "0999"
			    cTipUn := "7"      //Confederação Nacional
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "1001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "1600"
			    cTipUn := "8"      //Singulares Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "1950" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "1990"
			    cTipUn := "9"      //Centrais Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT == "1999"
			    cTipUn := "10"      //Confederação Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "2001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "2999"
			    cTipUn := "11"      //Usimeds
					
			Otherwise
				cTipUn := "1"
			Endcase
		RestArea(aAreaBA0)    

	EndIf
Endif

If	!Empty (cMinOp)
	If BA0->(DbSeek(xFilial("BA0")+cMinOp))
          
        // verifico em qual range esta a minha operadora.   	
		Do Case
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0600"
				cTipMUn := "1"     //Singulares
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0601" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0650"
				cTipMUn := "2"      //Seccionais
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0651" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0850"
				cTipMUn := "3"      //Entidades Internacionais
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0851" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0949"
			    cTipMUn := "4"      // Intrafederativas     
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0950" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0990"
			    cTipMUn := "5"      // Interfederativas/Federação
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "0991" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "0998"
			    cTipMUn := "6"      //Empresas do Complexo (Seguradora,UAS,etc.)
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT == "0999"
			    cTipMUn := "7"      //Confederação Nacional
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "1001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "1600"
			    cTipMUn := "8"      //Singulares Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "1950" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "1990"
			    cTipMUn := "9"      //Centrais Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT == "1999"
			    cTipMUn := "10"      //Confederação Unicred
			Case BA0->BA0_CODIDE+BA0->BA0_CODINT >= "2001" .And. BA0->BA0_CODIDE+BA0->BA0_CODINT <= "2999"
			    cTipMUn := "11"      //Usimeds
					
			Otherwise
				cTipMUn := "1"
			Endcase
		RestArea(aAreaBA0)    

	EndIf
Endif

If !Empty (cTipMUn) .And. !Empty (cTipUn)
	If cTipMUn <> cTipUn
		lEnvIr := .T. 
	Endif
Endif

return (lEnvIr)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GeraR507    º Autor ³Microsiga        º Data ³  01/10/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera registro R507 - Reembolso de anestesista              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GeraA700(cCodOpeBTO,cOpeOriBTO,cAnoIniBTO,cMesIniBTO,cPrefixoBTO,cNumTitBTO,dVencSE1,dEmisSE1,cArqNom,cDirNov,nTpMov) 
Local cR507      := ""  
Local cR508      := ""  
Local cNomArq    := ""           
Local cAnoMesAnt := ""
Local aStru502   := {}
Local aStru503   := {}
Local aStru504   := {}
Local aStru505   := {}     
Local aStru507   := {} 
Local aStru508   := {} 
Local i          := 0
Local ii         := 0       
Local nTotFat    := 0
Local aR507      := {}
Local aR508      := {}
Local aReg507    := {} 
Local aReg508    := {}   
Local lFounDePar := .F.
Local lDeParaBTU := GetNewPar("MV_PLAJBTU","0") == "1"

Local cBDHname := RetSqlName("BDH")   		
Local cBD5name := RetSqlName("BD5")
Local cBD6name := RetSqlName("BD6")
Local cBD7name := RetSqlName("BD7")  
Local cSql     := ""

Local cTipGui    := ""
Local cNota      := ""
Local cUniPre    := ""
Local cNot       := ""     
Local cCodInt    := ""
Local cCodEmp    := ""
Local cMatric    := ""
Local cTipReg    := ""
Local cDigito    := ""
Local cNomUsr    := ""
Local cSexo      := ""
Local cDatNas    := ""
Local cIDRN      := ""
Local cDatPro    := ""
Local cDatReemb  := ""
Local cCarAtend  := "" 
Local cCNPJPre   := ""
Local cNomPrest  := ""  
Local cNomeProf  := ""
Local cSiglaCon  := ""
Local cNumConPro := ""
Local cUFConsPro := ""
Local cCodPsa    := ""
Local cQtdPsa    := ""   
Local cVlrDifenc := ""
Local cVlrSerCob := ""
Local cNumAut    := ""
            
Private nQTD_502 := 0
Private nQTD_503 := 0
Private nQTD_504 := 0
Private nQTD_505 := 0
Private nQTD_507 := 0
Private nQTD_508 := 0
Private nNOT_EXC := 0
Private nNOT_AMB := 0
Private nQTD_SER := 0
Private nTOT_SER := 0

Private cUniDes  := ""
Private cCompet  := ""  
Private cNumDoc1 := ""
Private cTipDoc1 := "1"
Private cTipDoc2 := "0"
Private dDatBas  := dDatabase  
Private dDatVen  
Private dDatEmi    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 502				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru502,{"Chave","C",022,0})
aadd(aStru502,{"R502" ,"C",518,0})
	
cNomArq	 := CriaTrab( aStru502, .T. )
DbUseArea(.T.,,cNomArq,"R02",.T.)
R02->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R02")
R02->(DbSetorder(1))
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 503				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru503,{"Chave","C",022,0})
aadd(aStru503,{"R503" ,"C",509,0})
	
cNomArq	 := CriaTrab( aStru503, .T. )
DbUseArea(.T.,,cNomArq,"R03",.T.)
R03->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R03")
R03->(DbSetorder(1))
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 504				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru504,{"Chave","C",022,0})
aadd(aStru504,{"R504" ,"C",871,0})//Tamanho maximo do Layout + 20 Caracteres do RECNO
aadd(aStru504,{"R504R","C",020,0})

cNomArq	 := CriaTrab( aStru504, .T. )
DbUseArea(.T.,,cNomArq,"R04",.T.)
R04->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R04")
R04->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 505				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru505,{"Chave","C",022,0})
aadd(aStru505,{"R505" ,"C",151,0})
	
cNomArq	 := CriaTrab( aStru505, .T. )
DbUseArea(.T.,,cNomArq,"R05",.T.)
R05->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R05")
R05->(DbSetorder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 507				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aStru507,{"Chave","C",022,0})
aadd(aStru507,{"R507" ,"C",156,0})  
aadd(aStru507,{"R507R","C",020,0})
	
cNomArq	 := CriaTrab( aStru507, .T. )
DbUseArea(.T.,,cNomArq,"R07",.T.)
R07->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R07")
R07->(DbSetorder(1))

//Cria arquivo temporario 508

aadd(aStru508,{"Chave","C",022,0})
aadd(aStru508,{"R508" ,"C",252,0})  
	
cNomArq	 := CriaTrab( aStru508, .T. )
DbUseArea(.T.,,cNomArq,"R08",.T.)
R08->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R08")
R08->(DbSetorder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis 501           				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cUniDes    := cOpeOriBTO    
cCompet    := substr(cAnoMesAnt,3,2) + substr(cAnoMesAnt,5,2)
cAnoMesAnt := PLSDIMAM(cAnoIniBTO,cMesIniBTO,"0")
cCompet    := substr(cAnoMesAnt,3,2) + substr(cAnoMesAnt,5,2)
dDatVen    := dVencSE1    
dDatEmi    := dEmisSE1  
cNumDoc1   := Padr(cPrefixoBTO+cNumTitBTO,20)  
cNumDoc2 := Space(20)
cTipDoc2 := "0"


BDR->(DbSetOrder(1))//BDR_FILIAL+BDR_CODOPE+BDR_CODTAD      
B44->(DbSetOrder(1))//B44_FILIAL + B44_OPEMOV+ B44_ANOAUT + B44_MESAUT + B44_NUMAUT
BK6->(DbSetOrder(3))//BK6_FILIAL + BK6_CODIGO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query principal com os registro de intercambio Anestesista...      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV,BD6_SEQUEN, BD6_VLRPAG, BD6_VLRBPR, BD5.R_E_C_N_O_ "
cSql += " FROM "+RetSqlName("BD6")+" BD6 "
cSql += " INNER JOIN "+RetSqlName("BD5")+" BD5 " 
cSql += " ON  BD5.BD5_FILIAL = BD6.BD6_FILIAL " 
cSql += " AND BD5.BD5_CODOPE = BD6.BD6_CODOPE " 
cSql += " AND BD5.BD5_CODLDP = BD6.BD6_CODLDP " 
cSql += " AND BD5.BD5_CODPEG = BD6.BD6_CODPEG " 
cSql += " AND BD5.BD5_NUMERO = BD6.BD6_NUMERO " 
cSql += " AND BD5.BD5_CODLDP = '"+GetNewPar("MV_PLSPREM","9000")+"' " 
cSql += " AND BD5.BD5_PRE507 = '"+BTO->BTO_PREFIX+"'" 
cSql += " AND BD5.BD5_NUM507 = '"+BTO->BTO_NUMTIT+"'" 
cSql += " AND BD5.BD5_PAR507 = '"+BTO->BTO_PARCEL+"'" 
cSql += " AND BD5.BD5_TIP507 = '"+BTO->BTO_TIPTIT+"'"   
cSql += " AND BD5.BD5_REEANE = '1' "
cSql += " AND BD5.BD5_ENV507 = '1' "
cSql += " AND BD5.D_E_L_E_T_ <> '*' "
cSql += " WHERE BD6_FILIAL = '"+xFilial("BD6")+"' "
cSql += " AND BD6_CODOPE = '"+PlsIntPad()+"' "
cSql += " AND BD6_BLOCPA <> '1' " 
cSql += " AND BD6.D_E_L_E_T_ <> '*' " 
cSql += " ORDER BY BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN"

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQL), "TMP", .F., .T.)      

TMP->(DbGoTop())

If TMP->(EOF())
	MsgInfo("Não foram encontrados registros para exportação. Contate o administrador do sistema.")
Endif

While !TMP->(EOF())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rodo guias com evento de reembolso de anestesista                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	aLog1 	   := {}
	aLog2 	   := {}
	cTipGui    := Space(1)
	cDatNas    := Space(8)
	cSexo      := Space(1)  
	cCarAtend  := Space(1) 
	cTipPes    := Space(1)   
	cCNPJPre   := Replicate("0",14)  
	lFounDePar := .F.
	cNomPrest  := Space(40)    
	lFounDePar := .F.    
	cNumAut    := Replicate("0",10)    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BD6...                                           				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !BD6->(MsSeek(xFilial("BD6")+TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		aadd(aLog2,{"   BD6 nao encontrado","Chave BD6: ",TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		TMP->(DbSkip())
		Loop
	Endif    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BD5...                                           				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC)))
		aadd(aLog2,{"   BD5 nao encontrado","Chave BD6: ",TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		TMP->(DbSkip())
		Loop
	Endif        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BD7...                                           				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		aadd(aLog2,{"   BD7 nao encontrado","Chave BD6: ",TMP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		TMP->(DbSkip())
		Loop
	Endif    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona B44...                                           				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !B44->(MsSeek(xFilial("B44")+BD5->(BD5_OPEMOV+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT)))
		aadd(aLog2,{"   B44 nao encontrado","Chave B44: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		TMP->(DbSkip())
		Loop
	Endif     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BK6...                                           				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !BK6->(MsSeek(xFilial("BK6")+B44->B44_CODREF))
		aadd(aLog2,{"   BK6 nao encontrado","Chave B44: ",BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)})
		PlsLogFil(Space(03)+aLog2[Len(aLog2),1]+Space(03)+aLog2[Len(aLog2),2]+Space(03)+aLog2[Len(aLog2),3],"LOG500.TXT")
		TMP->(DbSkip())
		Loop
	Endif                              
	
	cNota    := Alltrim(BD6->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))     
	cDatPro  := Dtos(BD6->BD6_DATPRO)        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ De-Para TISS - BTU      	                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDeParaBTU  
		aRetBTU := PTUDePaBTU(nil,BD6->BD6_CODPRO,BD6->BD6_CODPAD,.F.,.T.)
		If len(aRetBTU) > 0
			cCodPsa := Alltrim(aRetBTU[2]) 
			lFounDePar := .T.
		EndIf  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ De-Para B1M             	                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	ElseIf PlsAliasExi("B1M")   
		cCodPsa := PLDeParINT(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,@lFounDePar,"E") 	
	EndIf
	If !lFounDePar
		IIf(!Empty(BR8->BR8_CODEDI),cCodPsa := strzero(val(BR8->BR8_CODEDI),8),cCodPsa := strzero(val(BD6->BD6_CODPRO),8))
	EndIf	
							
	 
	If BD6->BD6_ORIMOV == "1" .And. BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))//guia de servico/consulta
		cTipGui := "A" 
	ElseIf BE4->(MsSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))//guia de internacao
		cTipGui := "I"  
	EndIf	
	
	cNomPrest  := Substr(BK6->BK6_NOME,1,40) 
	cCNPJPre   := StrZero(Val(BK6->BK6_CGC),14,0)  
	cSiglaCon  := Padr(B44->B44_SIGLA,12)
	cNumConPro := Padr(B44->B44_REGEXE,15)
	cUFConsPro := B44->B44_ESTEXE     
	cDatReemb  := Dtos(B44->B44_DATPAG)   
	cNomeProf  := Padr(B44->B44_NOMEXE,40)
	
	IIf(B44->B44_TIPPRE == "MED",cTipPes := "F",cTipPes := "J")
		
	cVlrDifenc := Strzero((BD6->BD6_VLRPAG-BD6->BD6_VLRBPR)*100,14)
	cVlrSerCob := Strzero(BD6->BD6_VLRPAG * 100,14)  
	nTotFat    += BD6->BD6_VLRPAG-BD6->BD6_VLRBPR
					
	IIf(cTipGui == "A",cAliasCab := "BD5",cAliasCab := "BE4")
	
	If BDR->(MsSeek(xFilial("BDR")+PlsIntPad()+AllTrim(&(cAliasCab + "->" + cAliasCab + "_TIPADM"))))
		If !Empty(BDR->BDR_CODEDI) //Se estiver informado o campo BDR_CODEDI, o mesmo sera priorizado 
	    	cCarAtend := BDR->BDR_CODEDI 
	    Else
	    	If BDR->BDR_CARINT == "E" //Eletiva
				cCarAtend := "1"
			ElseIf BDR->BDR_CARINT == "U" //Urgencia/Emergencia
				cCarAtend := "2"
			EndIf 
		EndIf		
	EndIf
		
	If &(cAliasCab + "->" + cAliasCab + "_ATERNA") == '1' .Or. (cAliasCab == 'BE4' .And. BE4->BE4_ATENRN == '1')
		cIDRN  := "S"
	Else
		cIDRN  := "N"
	EndIf
			
	BA1->(DbSetOrder(2))
	If BA1->(MsSeek(xFilial("BA1")+BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG))) 
		IIF(BA1->(FieldPos("BA1_MATEDI")) > 0 .And. ! Empty(BA1->BA1_MATEDI),cMatAnt := BA1->BA1_MATEDI,cMatAnt := BD6->BD6_MATANT)
		cDatNas := Dtos(BA1->BA1_DATNAS)
		IIF(BA1->BA1_SEXO == "1",cSexo := "M",cSexo := "F")
	Endif  
	
	BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
	If BAU->(DbSeek(xFilial("BAU")+ BD6->BD6_CODRDA))
		cTpRedMin := PadR(BAU->BAU_TIPRED,1)
	EndIf 
	                   			
	cCodInt := BD6->BD6_OPEUSR
	cCodEmp := BD6->BD6_CODEMP
	cMatric := BD6->BD6_MATRIC
	cTipReg := BD6->BD6_TIPREG
	cDigito := BD6->BD6_DIGITO
			
	If Empty(cDigito)
		cDigito := Modulo11(cCodInt+cCodEmp+cMatric+cTipReg)
	Endif
			
	cNomUsr := RetPonto(substr(BD6->BD6_NOMUSR+Space(25),1,25))
			
	cLote   := subs(BD6->BD6_CODLDP,3,2)+strzero(val(BD6->BD6_CODPEG),6)
	cChaNot := cLote + strzero(val(BD6->BD6_NUMERO),11)
	                                                             
	cUniPre := padr(BD6->BD6_OPEUSR,4)      
	cNot    := Alltrim(BD6->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO))     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ De-Para TISS - BTU      	                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDeParaBTU  
		aRetBTU := PTUDePaBTU(nil,BD6->BD6_CODPRO,BD6->BD6_CODPAD,.F.,.T.)
		If len(aRetBTU) > 0
			cCodPsa := Alltrim(aRetBTU[2]) 
			lFounDePar := .T.
		EndIf  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ De-Para B1M             	                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	ElseIf PlsAliasExi("B1M")   
		cCodPsa := PLDeParINT(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,@lFounDePar,"E") 	
	EndIf
	If !lFounDePar
		If  ! empty(BR8->BR8_CODEDI)
			cCodPsa := strzero(val(BR8->BR8_CODEDI),8)
			cDesPsa := PadR(BR8->BR8_DESCRI,80)
		Else
			cCodPsa := strzero(val(BD6->BD6_CODPRO),8)
			cDesPsa := PadR(BD6->BD6_DESPRO,80)
		Endif
	EndIf	  
	
	cQtdPsa := Strzero(Int(Round(BD6->BD6_QTDPRO, 2)),4)+"0000"
						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta array para geracao posterior do arquivo                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aR507 := {}
	aadd(aR507,Space(8))							  // 01 Sequencial
	aadd(aR507,Space(3))							  // 02 Tipo de Registro
	aadd(aR507,cLote)								  // 03 Número do lote de notas.   
	aadd(aR507,cNota)                           // 04 Número da nota de controle da Unimed ou número identificação de reembolso
	aadd(aR507,cUniPre)                         // 05 Código da Unimed   
	aadd(aR507,cCodEmp+cMatric+cTipReg+cDigito) // 06 Código de Identificação do Beneficiário, incluindo o dígito verificador, sendo o código da Unimed colocado em campo à parte.
	aadd(aR507,cNomUsr)                         // 07 Nome do Beneficiário.  
	aadd(aR507,cDatNas)                         // 08 Data de nascimento          
	aadd(aR507,cSexo)                           // 09 Sexo do Beneficiário.    
	aadd(aR507,cIDRN)								  // 10 Indicador de atendimento ao recém-nato
	aadd(aR507,cDatReemb)                       // 11 Data do reembolso ao beneficiário         
	aadd(aR507,cCarAtend)                       // 12 Tipo de caráter do atendimento 
	aadd(aR507,cTipPes)                         // 13 Tipo de pessoa (prestador)
	aadd(aR507,cCNPJPre)                        // 14 Número do CNPJ ou do CPF do prestador   
	aadd(aR507,cNomPrest)                       // 15 Nome do prestador    
	aadd(aR507,'1')                       		  // 16 Identificação de cobrança de reembolso ou Ressarcimento ao SUS
	aadd(aR507,StrZero(BD7->(RECNO()),20))		  // 17 Recno do BD7 para gravar o BD7_SEQ500 ** SEMPRE DEIXAR POR ULTIMO **       
	
	
	aR508 := {}
	aadd(aR508,Space(8))							  // 01 Sequencial
	aadd(aR508,Space(3))							  // 02 Tipo de Registro
	aadd(aR508,cLote)								  // 03 Número do lote de notas.   
	aadd(aR508,cNota)                           // 04 Número da nota de controle da Unimed ou número identificação de reembolso
	aadd(aR508,cDatPro)                         // 05 Data de execução do serviço.	
	aadd(aR508,cNomeProf)                       // 06 Nome do profissional executante.
	aadd(aR508,cSiglaCon)                       // 07 Sigla do Conselho Profissional
	aadd(aR508,cNumConPro)                      // 08 Número do Conselho Profissional do prestador
	aadd(aR508,cUFConsPro)                      // 09 Sigla da Unidade Federativa do Conselho Profissional do prestador
	aadd(aR508,"A")                             // 10 Preencher com A = Anestesista
	aadd(aR508,"0")                             // 11 Preencher com 0 = Rol Unimed
	aadd(aR508,cCodPsa)                         // 12 Código do Serviço.
	aadd(aR508,cQtdPsa)						 	  // 13 Quantidade do serviço cobrada
	aadd(aR508,cVlrDifenc)                      // 14 Valor da diferença do serviço cobrado
	aadd(aR508,cVlrSerCob)						  // 15 Valor do serviço cobrado
	aadd(aR508,cNumAut)					  	  	  // 16 Número da Autorização
	aadd(aR508,cDesPsa)					  	  	  // 17 Descrição do Serviço
	 
	
	aadd(aReg507,aR507)
	aadd(aReg508,aR508)
	
	TMP->(DbSkip())
EndDo

TMP->(dbCloseArea())   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo temporario 507				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
For i := 1 to len(aReg507)   
	cR507 := "" 
	For ii := 1 to len(aReg507[i])  
		cR507 += aReg507[i][ii]
	Next 
		
	R07->(Reclock("R07",.T.))
	R07->Chave  := (cChaNot+"507")
	R07->R507 	:= cR507                                	
	R07->R507R 	:= aReg507[I,17]
	R07->(MsUnlock())
	nQtd_507++
Next
R07->(DbGoTop())	


//Cria arquivo temporario 508
 
For i := 1 to len(aReg508)   
	cR508 := "" 
	For ii := 1 to len(aReg508[i])  
		cR508 += aReg508[i][ii]
	Next 
		
	R08->(Reclock("R08",.T.))
	R08->Chave  := (cChaNot+"508")
	R08->R508 	:= cR508                                	
	R08->(MsUnlock())
	nQtd_508++
Next
R08->(DbGoTop())	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o arquivo           				                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
cCodOpeBTO  := BTO->BTO_CODOPE
cOpeOriBTO  := BTO->BTO_OPEORI

If !R07->(EOF())			
	PlsPTU(PadR(mv_par12, 6),cArqNom,cDirNov,.F.)         
	aadd(aLog1,{"Arquivo gerado ","Oper: " + cOpeOriBTO + "   Titulo: " + cPrefixoBTO + " " + cNumTitBTO,"Movimento:  "+ alltrim(transform(nTotFat,"@E 999,999,999.99")) + "   Fatura:  "+alltrim(transform(nTotFat,"@E 999,999,999.99"))})
    PlsLogFil(Space(03)+aLog1[Len(aLog1),1]+Space(03)+aLog1[Len(aLog1),2]+Space(03)+aLog1[Len(aLog1),3],"LOG500.TXT")
EndIf
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem de processamento                         	                	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If len(aLog1) > 0 .or. len(aLog2) > 0
	If  len(aLog1) > 0
		For i := 1 to len(aLog1)
			aadd(aLog,aLog1[i])
		Next
	Endif
	If  len(aLog2) > 0
		For i := 1 to len(aLog2)
			aadd(aLog,aLog2[i])
		Next
	Endif
	aadd(aLog,{"","",""})
Endif
		
R02->(dbCloseArea())
R03->(dbCloseArea())
R04->(dbCloseArea())
R05->(dbCloseArea()) 
R07->(dbCloseArea())
R08->(dbCloseArea())					
Return         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraNumSeq507ºAutor  ³Microsiga        º Data ³  03/27/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o codigo sequcncial da exportacao e para o tratamento º±±
±±º          ³do ptu a550 ajius                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GeraSeq507()  

Local cSeq   := ""
Local nRec   := 0  
Local cTexto := Alltrim(R07->R507R)

cSeq := PTULN("R507")

nRec := Val(cTexto)

BD7->(DbGoTo(nRec))
BD7->(RecLock("BD7",.F.)) 
BD7->BD7_SEQ500 := cSeq
BD7->(MsUnlock())

Return cSeq


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerQtdPac    ºAutor  ³TOTVS            º Data ³  30/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifico qual a quantidade para determinado item do pacote º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VerQtdPac(aPacte,aPacChq,cBd7CdPd,cBd7CdPr,nQtdPac,dDatUtS)  

Local cSqlP	         := "" 
Local cAptePd        := ""
Local cAptePr		 := "" 
Local cCodPacP       := ""   
Local cB43ChNv       := "" 
Local cAliPct        := ""
Default nQtdPac      := 1
Default cBd7CdPr     := ""
Default cBd7CdPd     := ""
Default aPacte       := {} 
Default aPacChq      := {}   
Default dDatUtS      := dtos(dDatUtS)


If Len(aPacChq) >= 4 .And. Len(aPacte)>= 2
	cB43ChNv := aPacChq[4]
	cAptePd  := aPacte [1] 
	cAptePr  := aPacte [2]
EndIf    

If cB43ChNv == "BLE"
   cAliPct := "BLE" 
ElseIf cB43ChNv == "BLY"   
   cAliPct := "BLY"
ElseIf cB43ChNv == "B42"
   cAliPct := "B42"
Else
   cAliPct := ""  
   cB43ChNv:= ""
EndIf

   
If PLSALIASEXI(cAliPct) .And. !Empty (cB43ChNv) .And. !Empty (cBd7CdPd) .And. !Empty (cBd7CdPr) .And. !Empty (cAptePd) .And. !Empty (cAptePr) .And. (cAliPct)->(FieldPos(cAliPct+"_QTDPAC")) > 0  
	
	cSqlP := " SELECT " + cAliPct + "_QTDPAC," + cAliPct + "_VIGDE,  " + cAliPct + "_VIGATE  "
	cSqlP += "  FROM " + RetSqlName(cAliPct) 
	cSqlP += " WHERE " + cAliPct + "_FILIAL = '"+xFilial(cAliPct)+  "' "
	cSqlP += "   AND "+ cAliPct +"_CODINT = '" + plsintpad() + "' "
	cSqlP += "   AND "+ cAliPct +"_CODPAD = '" + cBd7CdPd + "' "
	cSqlP += "   AND "+ cAliPct +"_CODPRO = '"+cBd7CdPr+ "' "
	cSqlP += "   AND "+ cAliPct +"_CPADOC = '" + cAptePd + "' "
	cSqlP += "   AND "+ cAliPct +"_CODOPC = '"+cAptePr+ "' "
	cSqlP += "   AND "+ cAliPct +"_ATIVO <> ' 0 ' "
    cSqlP += "   AND '"+ dDatUtS + "' BETWEEN "+ cAliPct +"_VIGDE AND " + cAliPct + "_VIGATE OR  ("+ cAliPct +"_VIGATE ='') "
	cSqlP += "   AND D_E_L_E_T_ = '' "
	
	cSqlP := ChangeQuery(cSqlP)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSqlP),"TmpPtp",.T.,.F.)

	if !TmpPtp->( Eof() )
	
		nQtdPac := &("TMPPTP->"+cAliPct+"_QTDPAC")
		
	EndIf                             	
				
	TmpPtp->( dbClosearea() )
		            
	If nQtdPac = 0
		nQtdPac:= 1
	EndIf	     
EndIf

Return nQtdPac                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PESQNUMIN    ºAutor  ³TOTVS            º Data ³  23/06/17        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posiciono no local + Peg + Numero da guia através da autorizacao¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PESQNUMIN(cChave,cTipo) 
Local lValTd	:= Iif (Empty(cTipo), .T., .F.)
Local lAchou	:= .F.
Local aArea	:= BE4->(GetArea())
Local cRet		:= ""

If (cTipo == '1' .Or. lValTd)
	BE4->(DbSetOrder(1)) //BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
	If ( BE4->(DbSeek(xFilial("BE4")+cChave)) )
		cRet := (BE4->BE4_CODOPE + BE4->BE4_ANOINT + BE4->BE4_MESINT + BE4->BE4_NUMINT)
		lAchou := .T.
	Else
		cRet := cChave
	EndIf
EndIf

If (cTipo == '2' .Or. lValTd .And. !lAchou)
	BE4->(DbSetOrder(2)) //BE4_FILIAL, BE4_CODOPE, BE4_ANOINT, BE4_MESINT, BE4_NUMINT
	If ( BE4->(DbSeek(xFilial("BE4")+cChave)) )
		cRet := (BE4->BE4_CODOPE + BE4->BE4_CODLDP + BE4->BE4_CODPEG + BE4->BE4_NUMERO)
	Else
		cRet := cChave
	EndIf
EndIf	

RestArea(aArea)	

Return cRet	
