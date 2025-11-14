#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc}
Garação de arquivo .txt de Conemb (Documento de Frete) para testes importação EDI

@author Ana Claudia da Silva
@since 07/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
User Function GFES005()
	Local oBrowse
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GW3")
	oBrowse:SetMenuDef("GFES005")
	oBrowse:SetDescription("Documentos de Frete")

	oBrowse:AddLegend("GW3_SIT=='1'", "BLACK", "Recebido")
	oBrowse:AddLegend("GW3_SIT=='2'", "RED"  , "Bloqueado")
	oBrowse:AddLegend("GW3_SIT=='3'", "GREEN", "Aprovado pelo Sistema")
	oBrowse:AddLegend("GW3_SIT=='4'", "BLUE" , "Aprovado pelo Usuário")
	oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Gerar .TXT" ACTION "GFES05TXT()"   OPERATION 11  ACCESS 0

Return aRotina

//-------------------------------------------------------------------//
//-------------------------Funcao ModelDEF---------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()

	Local oModel
	oModel := MPFormModel():New("GFES005", , , , )

Return oModel

//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()

	GFEA065()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFES05TXT
Montagem de arquivo .txt com base nos parametros do fonte GFEA065

@author Ana Claudia da Silva
@since 03/10/13
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFES05TXT()

Local nHandle
Local cFile
Local oModelGW4
Local nCont := 1 
Local cCdEmit   
Local cNmEmit   
Local cCdRem    
Local cNmRem    
Local cNmDest   
Local cNrDoc1   
Local cNrDoc    
Local cSrDoc    
Local cCfop     
Local nPeso     
Local cCdTrp    
Local cNmTrp    
Local chrmn     
Local cHora     
Local cMin      
Local cData     
Local cDataD    
Local cDataM    
Local cDataA    
Local cDataA1   
Local cSrDC     
Local cValor    
Local cVlICMS   
Local cFrValor  
Local nPesoFr   
Local cAlIMP    
Local nCte      
Local cTpFret   
Local cTpTrib   
Local cZeros1   
Local cZeros    
Local cZeroNF1  
Local cZeroNF   
Local cZeroSr   
Local cNumCid   
Local cFil322   
Local cNrDc  
Private aSrDC	:= Array(40)
Private aNrDc1	:= Array(40)
Private aNrDc	:= Array(40)

	// Aqui ocorre o instanciamento do modelo de dados (Model)
	oModel    := FWLoadModel( "GFEA065" )
	oModelGW4 := oModel:getModel("GFEA065_GW4")

	If Pergunte("GFEA115",.T.)
		dbSelectArea("GW4")
		dbSetOrder(1)
			If dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DTOS(GW3->GW3_DTEMIS))
				
				dbSelectArea("GW1")
				GW1->( dbSetOrder(1) )
				If GW1->( dbSeek(xFilial("GW1") + GW4->GW4_TPDC + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC) )
					
				
				dbSelectArea("GW3")
				dbSetOrder(10)
				If dbSeek(GW4->GW4_FILIAL+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF)
											
					//Doc Frete
					cCdTrp   := POSICIONE("GU3",1,xFilial("GU3")+GW3->GW3_EMISDF,"GU3_IDFED")
					cNmTrp   := POSICIONE("GU3",1,xFilial("GU3")+GW3->GW3_EMISDF,"GU3_NMEMIT")
					cCdRem    := POSICIONE("GU3",1,xFilial("GU3")+GW3->GW3_CDREM ,"GU3_IDFED")
					cNmRem    := POSICIONE("GU3",1,xFilial("GU3")+GW3->GW3_CDREM ,"GU3_NMEMIT")
					cNmDest   := POSICIONE("GU3",1,xFilial("GU3")+GW3->GW3_CDDEST,"GU3_NMEMIT")
					cNrDoc1   := PADL(Alltrim(Transform((GW3->GW3_NRDF), '@R 9999999999999999')),16,"0")
					cNrDoc    := SUBSTR(cNrDoc1,5,16)
					cSrDoc    := GW3->GW3_SERDF
					cCfop     := GW3->GW3_CFOP
					nPeso     := PADL(Alltrim(Transform((GW3->GW3_PESOR*100), '@R 9999999')),7,"0")
	
					//Transportador
					dbSelectArea("GWU")
					GWU->( dbSetOrder(1) )
					GWU->( dbSeek(xFilial("GWU") + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC +GW1->GW1_NRDC ) )

	
					//Hora Importação
					chrmn     := Time()
					cHora     := SUBSTR(chrmn,1,2)
					cMin      := SUBSTR(chrmn,4,2)
	
					//Data Emissão
					cData     := DTOC(GW4->GW4_DTEMIS)
					cDataD    := SUBSTR(cdata,1,2)
					cDataM    := SUBSTR(cdata,4,2)
					cDataA    := SUBSTR(cdata,9,2)
					cDataA1   := SUBSTR(cdata,7,4)
					cSrDC     := GW4->GW4_SERDC
					//Valores
					cValor    := PADL(Alltrim(Transform((GW3->GW3_VLDF*100), '@R 999999999999999')),15,"0")
	
					cVlICMS   := PADL(Alltrim(Transform((GW3->GW3_VLIMP*100), '@R 999999999999999')),15,"0")
	
					cFrValor  := PADL(Alltrim(Transform((GW3->GW3_FRVAL*100), '@R 999999999999999')),15,"0")
	
					nPesoFr   := PADL(Alltrim(Transform((GW3->GW3_FRPESO*100), '@R 999999999999999')),15,"0")
	
					//Alicota
					cAlIMP    := PADL(Alltrim(Transform((GW3->GW3_PCIMP*100), '@R 9999')),4,"0")
	
					// Chave CTe
					If !Empty(GW3->GW3_CTE)
						nCte  := AllTrim(GW3->GW3_CTE)
					Else
						nCte  := ''
					EndIf
	
					If GW1->GW1_TPFRET == '3' .OR. GW1->GW1_TPFRET == '4'
						cTpFret   := "F"//FOB
					Else
						cTpFret   := "C"//CIF
					EndIf
	
					If GW3->GW3_TRBIMP == '3'
						cTpTrib   := "1"//3=Subs Tributaria
					Else
						cTpTrib   := "2"//1=Tributado;2=Isento/Nao-tributado;4=Diferido;5=Reduzido;6=Outros;7=Presumido
					EndIf
	
					cZeros1   := 0
					cZeros    := STRZERO(cZeros1, 105, 0)
	
					cZeroNF1  := 0
					cZeroNF   := STRZERO(cZeroNF1, 8, 0)
	
					cZeroSr   := ''
	
					cNumCid   := POSICIONE("GU3",1,xFilial("GU3")+GW6->GW6_EMIFAT,"GU3_NRCID")
					cFil322   := POSICIONE("GU7",1,xFilial("GU7")+cNumCid,"GU7_CDUF")
				EndIf
			EndIf 
		EndIf 
	
		//Seleciona um ou mais documentos de carga relacionados
		dbSelectArea("GW3")
		dbSetOrder(10)
		If dbSeek(GW4->GW4_FILIAL+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF)
			dbSelectArea("GW4")
			dbSetOrder(1)		
	 		If dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DTOS(GW3->GW3_DTEMIS))		 	
				dbSelectArea("GW1")
				dbSetOrder(1)    			
				while dbSeek(xFilial("GW1") + GW4->GW4_TPDC + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC)
					For nCont:= 1 to 40
						If((GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC) == xFilial("GW1") + GW4->GW4_TPDC + GW4->GW4_EMISDC + GW4->GW4_SERDC + GW4->GW4_NRDC)												                                                                                                													
							cNrDc   := PADL(Alltrim(Transform((GW4->GW4_NRDC), '@R 9999999999999999')),16,"0")
							aNrDc[nCont] := SUBSTR(cNrDc,9,16)
							aSrDC[nCont] := GW4->GW4_SERDC	
							GW1->( dbSkip() )
							GW4->( dbSkip() )
						Else
							aNrDc[nCont] :="00000000"	
						EndIf
						If nCont == 40						
							Exit							
						EndIf	
					Next nCont	+1	
					Exit	
					GW1->( dbSkip() )	
				Enddo
			EndIf
		EndIf 	
		
		cDiretorio  := AllTrim(MV_PAR03)
		cFile := cDiretorio + "\"+ "Conemb"+AllTrim(cNrDoc)+".TXT"
	
		nHandle := fCreate(cFile)
		If nHandle == -1
			MsgStop("Falha ao criar arquivo - erro "+str(ferror()))
			Return
		EndIf
	
		fWrite(nHandle,"000" + PADR( cNmRem, 35 )+ PADR( cNmDest, 35 )+ PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cDataA, 2 )+ PADR( cHora, 2 )+ PADR( cMin, 2 ) + "CON" + PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cHora, 2 )+ PADR( cMin, 2 ) + "0"  + PADR( " ", 585 )+ CRLF)
		fWrite(nHandle,"320" + "CONHE" + PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cHora, 2 )+ PADR( cMin, 2 ) + "0" + PADR( " ", 663 )+ CRLF )
		fWrite(nHandle,"321" + PADR( cCdTrp, 14 )+ PADR( cNmTrp, 40 )+ PADR( " ", 623 )+ CRLF )
		fWrite(nHandle,"322" + PADR( cFil322, 10 )+ PADR( cSrDoc, 5 )+ PADr( cNrDoc, 12 ) + PADR( cDataD, 2 )+ PADR( cDataM, 2 )+ PADR( cDataA1, 4 ) + PADR( cTpFret, 1 ) + PADR( nPeso, 7 ) +  PADL( cValor, 15 )+  PADL( cValor, 15 )+ PADR( cAlIMP, 4 )+  PADL( cVlICMS, 15 )+ PADL( nPesoFr, 15 ) + PADL( cFrValor, 15 ) + PADR( cZeros, 75 ) +  PADR( cTpTrib, 1 ) +PADL( cSrDC, 3 ) + PADR( cCdTrp, 14 )+ PADR( cCdRem, 14 )+ PADR( aSrDC[1], 3 )+ PADR( aNrDc[1], 8 )+ PADL(aSrDC[2], 3 )+ PADR(aNrDc[2], 8 )+ PADL( aSrDC[3], 3 )+ PADR( aNrDc[3], 8 )+ PADL( aSrDC[4], 3 )+ PADR( aNrDc[4], 8 )+ PADL( aSrDC[5], 3 )+ PADR( aNrDc[5], 8 )+ PADL( aSrDC[6], 3 )+ PADR( aNrDc[6], 8 )+ PADL( aSrDC[7], 3 )+ PADR( aNrDc[7], 8 )+ PADL( aSrDC[8], 3 )+ PADR( aNrDc[8], 8 )+ PADL( aSrDC[9], 3 )+ PADR( aNrDc[9], 8 )+ PADL( aSrDC[10], 3 )+ PADR( aNrDc[10], 8 )+ PADL( aSrDC[11], 3 )+ PADR( aNrDc[11], 8 )+ PADL( aSrDC[12], 3 )+ PADR( aNrDc[12], 8 )+ PADL( aSrDC[13], 3 )+ PADR( aNrDc[13], 8 )+ PADL( aSrDC[14], 3 )+ PADR( aNrDc[14], 8 )+ PADR( aSrDC[15], 3 )+ PADR( aNrDc[15], 8 )+ PADR( aSrDC[16], 3 )+ PADR( aNrDc[16], 8 )+ PADR( aSrDC[17], 3 )+ PADR( aNrDc[17], 8 )+ PADR( aSrDC[18], 3 )+ PADR( aNrDc[18], 8 )+ PADR( aSrDC[19], 3 )+ PADR( aNrDc[19], 8 )+ PADR( aSrDC[20], 3 )+ PADR( aNrDc[20], 8 )+ PADR( aSrDC[21], 3 )+ PADR( aNrDc[21], 8 )+ PADR( aSrDC[22], 3 )+ PADR( aNrDc[22], 8 )+ PADR( aSrDC[23], 3 )+ PADR( aNrDc[23], 8 )+ PADR( aSrDC[24], 3 )+ PADR( aNrDc[24], 8 )+ PADR( aSrDC[25], 3 )+ PADR( aNrDc[25], 8 )+ PADR( aSrDC[26], 3 )+ PADR( aNrDc[26], 8 )+ PADR( aSrDC[27], 3 )+ PADR( aNrDc[27], 8 )+ PADR( aSrDC[28], 3 )+ PADR( aNrDc[28], 8 )+ PADR( aSrDC[29], 3 )+ PADR( aNrDc[29], 8 )+ PADR( aSrDC[30], 3 )+ PADR( aNrDc[30], 8 )+ PADR( aSrDC[31], 3 )+ PADR( aNrDc[31], 8 )+ PADR( aSrDC[32], 3 )+ PADR( aNrDc[32], 8 )+ PADR( aSrDC[33], 3 )+ PADR( aNrDc[33], 8 )+ PADR( aSrDC[34], 3 )+ PADR( aNrDc[34], 8 )+ PADR( aSrDC[35], 3 )+ PADR( aNrDc[35], 8 )+ PADR( aSrDC[36], 3 )+ PADR( aNrDc[36], 8 )+ PADR( aSrDC[37], 3 )+ PADR( aNrDc[37], 8 )+ PADR( aSrDC[38], 3 )+ PADR( aNrDc[38], 8 )+ PADR( aSrDC[39], 3 )+ PADR( aNrDc[39], 8 )+ PADR( aSrDC[40], 3 )+ PADR( aNrDc[40], 8 )+"IN" + PADR( cCfop, 4 )+PADR( nCte, 45 ) + CRLF)
		Msginfo("Arquivo criado :" + cFile)
	
		IF !FCLOSE(nHandle)
			MsgAlert("Erro ao fechar arquivo. Erro número: " + STR(FERROR()))
		EndIf
	Else
		Return .F.
	EndIf
Return