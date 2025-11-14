#INCLUDE "PROTHEUS.CH"
#INCLUDE "NFEARG.CH"

//Posicoes do array de impostos
#DEFINE IVA  01 
#DEFINE RNI  02 
#DEFINE PIB  03    
#DEFINE PIN  04    
#DEFINE PIM  05    
#DEFINE PII  06    
#DEFINE MAX_DEFIMP  06           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³NFEARG    ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Nota Fiscal Eletronica - Argentina                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfeArg()

Local lQuery	:= .F.
Local cQuerySF3	:= ""
Local aStruSF3	:= {}
Local cIndexSF3	:= ""
Local nIndexSF3	:= 0
Local cChaveSF3	:= ""
Local cNfAtu	:= ""
Local cEspecieV	:= GetNewPar("MV_NFEARG1","NF/NDC/NCC")		//Especies de NFs validas
Local cSerieV	:= GetNewPar("MV_NFEARG2","A/B")			//Series de NFs validas
Local cPtoVen	:= ""										//Ponto de Venda 
Local cPerg		:= "FACARG"
Local nI		:= 0

Private cAliasSF3	:= "SF3"
Private aSeqNf		:= {"",0}
Private cTipoVen	:= ""
Private lReenvia	:= .F.
Private lFechas		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta Perguntas                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx1(cPerg)
Pergunte(cPerg,.T.)

cPtoVen	 := StrZero(Val(MV_PAR01),4)					//Ponto de Venda 
cTipoVen := Iif(MV_PAR02==1,"B","S")					//Tipo de Venda
lReenvia := Iif(MV_PAR09==1 .And. ((cAliasSF3)->(FieldPos("F3_NFEARG")) > 0),.T.,.F.)					//Reenvia nfe's do periodo selecionado
lFechas  := Iif(MV_PAR10==1,.T.,.F.)					//Se as datas estarao zeradas, ou nao.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera arquivo temporario                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTemp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se e um ponto de venda valido             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPtoVen == "0000" .Or. cPtoVen == "9999"
    MsgAlert(STR0004) //"Atención!! El punto de venta nos es válido. Tiene que estar entre 0001 y 9998!"
	Return()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se as categorias de impostos foram        ³
//³configuradas corretamente                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If VerifCpos() .And. ChecaParam()

	_aTotal[12] := Substr(Dtos(dDmainc),1,6)
	_aTotal[13] := SM0->M0_CGC	
	
	#IFDEF TOP
		If TcSrvType()<>"AS/400"
			lQuery := .T.
		Endif
	#ENDIF
	
	dbSelectArea("SF3")
	If lQuery
		cAliasSF3	:= "TopSF3"
		aStruSF3	:= SF3->(dbStruct())           
		cQuerySF3	:= "SELECT *"
		cQuerySF3	+= " FROM " + RetSQLName("SF3") 
		cQuerySF3	+= " WHERE F3_FILIAL = '"+xFilial("SF3")+"' AND"
		cQuerySF3	+= " F3_DTCANC = ' ' AND"	
		cQuerySF3	+= " F3_FORMUL = 'S' AND"		
		cQuerySF3	+= " SUBSTRING(F3_NFISCAL,1,4) = '"+cPtoVen+"' AND"
		cQuerySF3	+= " F3_EMISSAO BETWEEN '"+Dtos(dDmainc)+ "' AND '"+Dtos(dDmaFin)+"' AND"    
		cQuerySF3	+= " F3_CAE = ' ' AND"	
		
		If !lReenvia
			cQuerySF3	+= " F3_NFEARG = ' ' AND" 
		Endif
		cQuerySF3	+= " D_E_L_E_T_ = ' '"
		cQuerySF3	+= " ORDER BY F3_EMISSAO,F3_SERIE,F3_NFISCAL"
	
		cQuerySF3	:= ChangeQuery(cQuerySF3)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuerySF3),cAliasSF3,.F.,.T.)	
	
		For nI := 1 To Len(aStruSF3)
			If aStruSF3[nI][2] != "C" .And. FieldPos(aStruSF3[nI][1]) != 0
				TCSetField(cAliasSF3,aStruSF3[nI][1],aStruSF3[nI][2],aStruSF3[nI][3],aStruSF3[nI][4])
			EndIf
		Next nI           
	Else
		cIndexSF3 := CriaTrab(Nil,.F.)
		cChaveSF3 := "DTOS(F3_EMISSAO)+F3_SERIE+F3_NFISCAL"
		cQuerySF3 := "F3_FILIAL == '"+xFilial("SF3")+"' .And. "
		cQuerySF3 += "Empty(F3_DTCANC) .And. "	
		cQuerySF3 += "F3_FORMUL == 'S' .And. "		
		cQuerySF3 += "Left(F3_NFISCAL,4) == '"+cPtoVen+"' .And. "
		cQuerySF3 += "Empty(F3_CAE) .And. "	
		cQuerySF3 += "Dtos(F3_EMISSAO) >= '"+Dtos(dDmainc)+"' .And. Dtos(F3_EMISSAO) <= '"+Dtos(dDmaFin)+"'"

		If !lReenvia
			cQuerySF3	+= " .And. Empty(F3_NFEARG) " 
		Endif
		
		IndRegua("SF3",cIndexSF3,cChaveSF3,,cQuerySF3,OemToAnsi(STR0001)) //"Selecionando Registros..."
			
		nIndexSF3 := RetIndex("SF3")
		dbSelectArea("SF3")
		dbSetIndex(cIndexSF3+OrdBagExt())
		dbSetOrder(nIndexSF3+1)
	Endif
	                                                                    	
	dbSelectArea(cAliasSF3)
	dbGoTop()
	While !Eof()
		IncProc()
		If SF3->(Fieldpos("F3_TPVENT")) > 0 .And. Alltrim(F3_TPVENT) == cTipoVen
			If Alltrim(F3_ESPECIE) $ cEspecieV .And. Left(Alltrim(F3_SERIE),1) $ cSerieV
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se eh a mesma nota                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cNfAtu <> Dtos(F3_EMISSAO)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA
					cNfAtu := Dtos(F3_EMISSAO)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA
					ProcReg(cAliasSF3)
			    Endif
			Endif
		Endif
		dbSelectArea(cAliasSF3)
		dbSkip()
	Enddo
	
	If lQuery
		dbSelectArea(cAliasSF3)
		dbCloseArea()
	Else
	  	dbSelectArea(cAliasSF3)
		RetIndex(cAliasSF3)
		dbClearFilter()
		Ferase(cIndexSF3+OrdBagExt())
	EndIf

Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ProcReg    ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Processa Registros                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcReg(cAliasSF3)

Local aArea		:= GetArea()
Local cNota		:= (cAliasSF3)->F3_NFISCAL
Local cSerie	:= (cAliasSF3)->F3_SERIE
Local cCliFor	:= (cAliasSF3)->F3_CLIEFOR
Local cLoja		:= (cAliasSF3)->F3_LOJA
Local cTES		:= (cAliasSF3)->F3_TES
Local aCab      := {} 
Local aImps     := {}        
Local cAliasSF  := Iif(cTES >= "500","SF2","SF1")     
Local cAliasSD  := Iif(cTES >= "500","SD2","SD1")     
LocaL cAliasCF  := "SA1"
Local nTotIsen  := 0
Local nTotNAlc  := 0
Local nLimLotB	:= GetNewPar("MV_NFEARG3",1000)			//Limite em pesos para geracao em Lote
Local cPtoVen	:= StrZero(Val(MV_PAR01),4)				//Ponto de Venda
Local cCpoSF    := ""
Local cIDAnt	:= ""                     
Local cDtaIniSer := "00000000"	
Local cDtaFinSer := "00000000" 
Local cFecEmis	 := "00000000" 
Local  nValImp:=0
Local cVencto := ""

//Campos dos arquivos SF?
Local nSFDoc    := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_DOC"))
Local nSFSer    := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_SERIE"))
Local nSFCliFor := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+Iif(cAliasSF == "SF2","_CLIENTE","_FORNECE")))
Local nSFLoja   := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_LOJA"))
Local nSFDtaEmis:= (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_EMISSAO"))
Local nSFDtaDgt := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_DTDIGIT")) 
Local nSFVBrut  := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_VALBRUT"))
Local nSFMoeda  := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_MOEDA"))
Local nSFTxMoeda:= (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_TXMOEDA"))
Local nSFEsp    := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_ESPECIE")) 
Local nSFCAE    := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_CAE")) 
Local nSFDtIniS := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_FECDSE")) 
Local nSFDtFinS := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_FECHSE")) 
Local nTotMerc  := (cAliasSF)->(FieldPos(SubStr(cAliasSF,2,2)+"_VALMERC")) 
Local nDecimais := MsDecimais(1)

//Campos dos arquivos SD?
Local nSDDoc    := (cAliasSD)->(FieldPos(SubStr(cAliasSD,2,2)+"_DOC"))
Local nSDSer    := (cAliasSD)->(FieldPos(SubStr(cAliasSD,2,2)+"_SERIE"))
Local nSDCliFor := (cAliasSD)->(FieldPos(SubStr(cAliasSD,2,2)+Iif(cAliasSD == "SD2","_CLIENTE","_FORNECE")))
Local nSDLoja   := (cAliasSD)->(FieldPos(SubStr(cAliasSD,2,2)+"_LOJA"))
Local nSDTes    := (cAliasSD)->(FieldPos(SubStr(cAliasSD,2,2)+"_TES"))
Local nCpo13	:= 0

Private aDImps	:= Array(MAX_DEFIMP,03)

// Moeda e Taxa para a factura/nota corrente.
Private nMoedaCor := 0
Private nTaxaMoeda:= 0
Private dDtaDgt 

//Chama funcao que cria os arrays de impostos...
CriaArrayImp()

//Caso o campo de Data da digitacao nao exista considera a data de emissao.
If nSFDtaDgt == 0
	nSFDtaDgt := nSFDtaEmis
EndIf

dbSelectArea(cAliasSF)
dbSetOrder(1)
If dbSeek(xFilial(cAliasSF)+cNota+cSerie+cCliFor+cLoja)
	
	If nSFCAE > 0
		
		cCpoSF := FieldGet(nSFCAE)
		
		If Empty(cCpoSF)
			
			// Armazena a moeda e a respectiva taxa...
			nMoedaCor  := FieldGet(nSFMoeda)
			nTaxaMoeda := FieldGet(nSFTxMoeda)
			dDtaDgt    := FieldGet(nSFDtaDgt)
			cDtaIniSer := Iif(nSFDtIniS>0,Dtos(FieldGet(nSFDtIniS)),"00000000")	
			cDtaFinSer := Iif(nSFDtFinS>0,Dtos(FieldGet(nSFDtFinS)),"00000000") 
			cFecEmis   := Iif(lFechas,Dtos(FieldGet(nSFDtaDgt)),"00000000")
			
			If cAliasSD == "SD2"
				(cAliasSD)->(dbSetOrder(3))
			Else
				(cAliasSD)->(dbSetOrder(1))
			EndIf
			
			If (cAliasSD)->(dbSeek(xFilial(cAliasSD)+cNota+cSerie+cCliFor+cLoja))
				While !(cAliasSD)->(Eof()) .And.	xFilial(cAliasSD)+(cAliasSD)->(FieldGet(nSDDoc))+(cAliasSD)->(FieldGet(nSDSer))+(cAliasSD)->(FieldGet(nSDCliFor))+(cAliasSD)->(FieldGet(nSDLoja)) == ;
					xFilial(cAliasSD)+FieldGet(nSFDoc)+FieldGet(nSFSer)+FieldGet(nSFCliFor)+FieldGet(nSFLoja)
					
					nCpo13 := PesqInfImp(cAliasSD,IVA,"3",(cAliasSD)->(FieldGet(nSDTes)))[1]	//Campo 13 - Aliquota de IVA
					IndExGrv(DesTrans(nCpo13,2),@nTotIsen,@nTotNAlc,cAliasSD,.F.)				//Campo 14 - Indicacao de Isento ou Gravado

					//Gera array com o total de cada imposto...
					AAdd(aImps,aClone(aDImps))
					
					(cAliasSD)->(dbSkip())
				Enddo
			Endif

			AAdd(aCab,"1")                      	//Campo 01 - Tipo de Registro
			AAdd(aCab,cFecEmis)						//Campo 02 - Data do comprovante
			AAdd(aCab,M991TpComp(cAliasSF,FieldGet(nSFSer),FieldGet(nSFEsp)))	//Campo 03 - Tipo de comprovante
			AAdd(aCab,"")							//Campo 04 - Controlador Fiscal ( *** NAO INFORMAR *** )
			AAdd(aCab,cPtoVen)						//Campo 05 - Ponto de Venda
			AAdd(aCab,Substr(cNota,5,8))			//Campo 06 - Numero do comprovante
			AAdd(aCab,Substr(cNota,5,8))			//Campo 07 - Numero do comprovante registrado
			AAdd(aCab,0)							//Campo 08 - Quantidade de paginas ( *** NAO INFORMAR *** )
			
			Do Case									//Campo 09 - Codigo de documento identificador do comprador
				Case (Left(Alltrim(cSerie),1) == "B" .And. Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais) < nLimLotB)	//Por Lote
					AAdd(aCab,"99")
				Otherwise
					cIDAnt := PesqIdCliFor(cAliasCF,"5",Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais))
					AAdd(aCab,cIDAnt)
			EndCase
			
			If Left(Alltrim(cSerie),1) == "B" .And. Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais) < nLimLotB	//Por Lote
				AAdd(aCab,Replicate("0",11))	//Campo 10 - Numero de identificacao do comprador
				AAdd(aCab,"")					//Campo 11 - Nome e sobrenome do comprador ou denominacao do comprador
			Else
				AAdd(aCab,PesqIdCliFor(cAliasCF,"2",Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais),cIDAnt))//Campo 10 - Numero de identificacao do comprador
				aCab[10] := SubString(aCab[10], 10, 20)
				AAdd(aCab,PesqIdCliFor(cAliasCF,"4",Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais)))		//Campo 11 - Nome e sobrenome do comprador ou denominacao do comprador
			Endif
			nValImp := TotCat(IVA,"1",aImps,"2",,,,,.T.)
			
			If nValImp == 0 
		   		nValImp:=Round(xMoeda(FieldGet(nTotMerc),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais) - (nTotIsen+nTotNAlc) 
		   	EndIf	         
			
			AAdd(aCab,Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais))					//Campo 12 - Importe total de la operacion			
			AAdd(aCab,Round(xMoeda(nTotNAlc,FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais))								//Campo 13 - Valor total que nao teve incidencia de IVA
			AAdd(aCab,nValImp)																														//Campo 14 - Importe neto gravado			

			AAdd(aCab,TotCat(IVA,"2",aImps,"2",,,,,.T.)) 	//Campo 15 - Imposto Liquidado
			AAdd(aCab,TotCat(RNI,"2",aImps,"2",,,,,.T.))	//Campo 16 - Imposto Liquidado a RNI
			AAdd(aCab,Round(xMoeda(nTotIsen,FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais))								//Campo 17 - Importe de operacoes Isentas			
			AAdd(aCab,TotCat(PIN,"2",aImps,"2",,,,,.T.))	//Campo 18 - Importe de percepciones ou pagos a conta sobre impostos nacionais
			AAdd(aCab,TotCat(PIB,"2",aImps,"2",,,,,.T.))	//Campo 19 - Importe de percepciones de ingresos brutos
			AAdd(aCab,TotCat(PIM,"2",aImps,"2",,,,,.T.))	//Campo 20 - Importe de percepciones de impostos municipais
			AAdd(aCab,TotCat(PII,"2",aImps,"2",,,,,.T.))	//Campo 21 - Importe de impostos internos		
			If (Alias()$"SF2|SD2")
				cPrefixo :=	Iif(Empty((cAliasSF)->F2_PREFIXO), &(SuperGetMV ("MV_1DUPREF")), SF2->F2_PREFIXO) 
				
				DbSelectArea("SE1")				
				SE1->(dbSetOrder(2))
				If SE1->(MsSeek(xFilial("SE1")+(cAliasSF)->F2_CLIENTE+(cAliasSF)->F2_LOJA+cPrefixo+(cAliasSF)->F2_DOC))
			
					Do While SE1->(!EOF()) .AND. (cAliasSF)->F2_CLIENTE == SE1->E1_CLIENTE .AND. (cAliasSF)->F2_LOJA == SE1->E1_LOJA .AND. (cAliasSF)->F2_DOC == SE1->E1_NUM
						cVencto := alltrim(str(year(SE1->E1_VENCREA)))+strzero(month(SE1->E1_VENCREA),2)+alltrim(strzero(day(SE1->E1_VENCREA),2))
						dbSkip()
					EndDo					
				EndIf
				DbCloseArea()					
				
			Else
		   		cPrefixo :=	Iif (Empty((cAliasSF)->F1_PREFIXO), &(SuperGetMV ("MV_2DUPREF")), SF1->F1_PREFIXO)		
				
				DbSelectArea("SE1")
				SE1->(dbSetOrder(2))
				If SE1->(MsSeek(xFilial("SE1")+(cAliasSF)->F1_FORNECE+(cAliasSF)->F1_LOJA+cPrefixo+(cAliasSF)->F1_DOC))
			
					Do While SE1->(!EOF()) .AND. (cAliasSF)->F1_FORNECE == SE1->E1_CLIENTE .AND. (cAliasSF)->F1_LOJA == SE1->E1_LOJA .AND. (cAliasSF)->F1_DOC == SE1->E1_NUM
						cVencto := alltrim(str(year(SE1->E1_VENCREA)))+strzero(month(SE1->E1_VENCREA),2)+alltrim(strzero(day(SE1->E1_VENCREA),2))
						dbSkip()
					EndDo					
				EndIf
				DbCloseArea()					
				
		   	EndIF			
			
			If cTipoVen == "B" 
				AAdd(aCab,0)							//Campo 22 - Transporte ( *** NAO INFORMAR *** )
				AAdd(aCab,PesqIdCliFor(cAliasCF,"3"))	//Campo 23 - Tipo de responsavel
				AAdd(aCab,"")							//Campo 24 - Codigo da moeda ( *** NAO INFORMAR *** )
				AAdd(aCab,0)							//Campo 25 - Tipo de cambio ( *** NAO INFORMAR *** )
			Else			
				AAdd(aCab,cDtaIniSer)					//Campo 22 - Fecha desde del servicio faturado
				AAdd(aCab,cDtaFinSer)					//Campo 23 - Fecha hasta del servicio faturado		
				AAdd(aCab,cVencto)				   		//Campo 24 - Fecha de vencimiento para el pago del servicio faturado   
				AAdd(aCab,"")							//Campo 25 - branco		
			EndIF				
			AAdd(aCab,0)	 						//Campo 26 - Quantidade de aliquotas de IVA ( *** NAO INFORMAR *** )
			AAdd(aCab,"")							//Campo 27 - Codigo da operacao ( *** NAO INFORMAR *** )
			AAdd(aCab,0)							//Campo 28 - CAE ( *** COMPLETAR COM ZEROS *** )
			AAdd(aCab,0)							//Campo 29 - Data de vencimento ( *** COMPLETAR COM ZEROS *** )
			AAdd(aCab,Replicate("0",8))				//Campo 30 - Data de Anulacao do comprovante ( *** COMPLETAR COM ZEROS *** )
			
			//Limpa o array que possui o total dos impostos...
			aImps := {}
			
			// Atualizo o campo F3_NFEARG como "S" para definir que ja esta no arquivo magnetico
			If (cAliasSF3)->(FieldPos("F3_NFEARG")) > 0                        
				aAliasSF3:=SF3->(GetArea())
				SF3->(DbsetOrder(1))
				If(SF3->(dbSeek(xFilial("SF3")+Dtos((cAliasSF3)->F3_ENTRADA)+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA+(cAliasSF3)->F3_CFO)) )
					RecLock("SF3",.F.)
					SF3->F3_NFEARG := "S"
					MsUnlock()
				EndIf
				SF3->(RestArea(aAliasSF3))	
			Endif	              
			
			dbSelectArea(cAliasSF)
			//Grava o registro
			If Left(Alltrim(cSerie),1)=="A" .Or. (Left(Alltrim(cSerie),1)=="B" .And. Round(xMoeda(FieldGet(nSFVBrut),FieldGet(nSFMoeda),1,FieldGet(nSFDtaEmis),nDecimais+1,FieldGet(nSFTxMoeda)),nDecimais)>=nLimLotB)
				GravaReg(aCab,"I")
			Else
				GravaReg(aCab,"L")
			Endif

						
		Endif
		
	Endif
	
EndIf

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GravaReg   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava Registros                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaReg(aCab,cTipo)

Local aArea		:= GetArea()
Local lNovo		:= .T.
Local cSerie	:= IIf(cTipo=="L","B","A")

If cTipo == "L"		
	If Empty(aSeqNf[1])
		aSeqNf[1] := StrZero(Val(aCab[06]),8)	// 06-Nro. de comprovante (Nota Fiscal)
		aSeqNf[2] += 1		  					// Contador
	Else
		If aSeqNf[1] == StrZero(Val(aCab[06])-aSeqNf[2],8)
			aSeqNf[2] 	+= 1
			lNovo 		:= .F.
		Else
			aSeqNf[1]	:= StrZero(Val(aCab[06]),8)	// 06-Nro. de comprovante (Nota Fiscal)
			aSeqNf[2] 	:= 1		  					// Contador
		Endif
	Endif
Endif

If cTipoVen	== "B"
	dbSelectArea("R01")
	dbSetOrder(1)
	If lNovo
		RecLock("R01",.T.)
		R01->SERIE		:= cSerie		// Serie da Nota Fiscal
		R01->TIPO		:= aCab[01]		// 01-Tipo de registro
		R01->DTCOMP		:= aCab[02]		// 02-Data do comprovante
		R01->TPCOMP		:= aCab[03]		// 03-Tipo do comprovante
		R01->CTRLFISC	:= aCab[04]		// 04-Controlador fiscal ( *** NAO INFORMAR *** )
		R01->PTOVENDA	:= aCab[05]		// 05-Ponto de venda
		R01->NUMCOMP	:= aCab[06]		// 06-Nro. de comprovante
		R01->QTDEFOL	:= aCab[08]		// 08-Quantidade de Folhas ( *** NAO INFORMAR *** )
		R01->CODDOCCLI	:= aCab[09]		// 09-Cod. documento indentificador do comprador
		R01->CODCLI		:= aCab[10]		// 10-Nro. de identificacao do comprador
		R01->CLIENTE	:= aCab[11]		// 11-Descricao do comprador
		R01->TRANSP		:= aCab[22]		// 22-Transporte ( *** NAO INFORMAR *** )
		R01->TPRESP		:= aCab[23]		// 23-Tipo de responsable
		R01->CODMOEDA	:= aCab[24]		// 24-Codigos de moneda ( *** NAO INFORMAR *** )
		R01->TPCAMBIO	:= aCab[25]		// 25-Tipo de cambio ( *** NAO INFORMAR *** )
		R01->QTDALQIVA	:= aCab[26]		// 26-Quantidade de aliquotada de IVA ( *** NAO INFORMAR *** )
		R01->CODOPER	:= aCab[27]		// 27-Codigo de operacion ( *** NAO INFORMAR *** )
		R01->CODAUT		:= aCab[28]		// 28-Codigo de Autorizacao ou de Emissao - COMPLETAR COM ZEROS
		R01->DTAUT		:= aCab[29]		// 29-Data de vencimento ou de autorizacao - COMPLETAR COM ZEROS
		R01->DTANUL		:= aCab[30]		// 30-Data de anulacao do comprovante - COMPLETAR COM ZEROS
	Else
		dbSeek("B"+aSeqNf[1])
		RecLock("R01",.F.)			
	Endif
	R01->NUMCOMPRG	:= aCab[07]			// 07-Nro. de comprovante registrado
	R01->VLRTOT		+= aCab[12]			// 12-Importe total da operacao
	R01->VLRTOTN	+= aCab[13]			// 13-Imp. tot. conc. que no integran precio neto gravado
	R01->VLRLIQ		+= aCab[14]			// 14-Importe neto gravado
	R01->IMPLIQ		+= aCab[15]			// 15-Impuesto liquido
	R01->IMPLIQRNI	+= aCab[16]			// 16-Impuesto liq. a RNI o percep. a no categorizados
	R01->VLRISEN	+= aCab[17]			// 17-Importe de operaciones exentas
	R01->VLRPERCPG	+= aCab[18]			// 18-Importe de percep. o pagos a cta. de impuestos nac.
	R01->VLRIB		+= aCab[19]			// 19-Importe de percepcion de ingresos brutos
	R01->VLRIM		+= aCab[20]			// 20-Importe de percepcion por impuestos municipales
	R01->VLRII		+= aCab[21]			// 21-Importe de impuestos internos
	MsUnlock()
Else
	dbSelectArea("R02")
	dbSetOrder(1)
	If lNovo
		RecLock("R02",.T.)
		R02->SERIE		:= cSerie		// Serie da Nota Fiscal
		R02->TIPO		:= aCab[01]		// 01-Tipo de registro
		R02->DTCOMP		:= aCab[02]		// 02-Data do comprovante
		R02->TPCOMP		:= aCab[03]		// 03-Tipo do comprovante
		R02->CTRLFISC	:= aCab[04]		// 04-Controlador fiscal ( *** NAO INFORMAR *** )
		R02->PTOVENDA	:= aCab[05]		// 05-Ponto de venda
		R02->NUMCOMP	:= aCab[06]		// 06-Nro. de comprovante
		R02->QTDEFOL	:= aCab[08]		// 08-Quantidade de Folhas ( *** NAO INFORMAR *** )
		R02->CODDOCCLI	:= aCab[09]		// 09-Cod. documento indentificador do comprador
		R02->CODCLI		:= aCab[10]		// 10-Nro. de identificacao do comprador
		R02->CLIENTE	:= aCab[11]		// 11-Descricao do comprador
		R02->FECDES		:= aCab[22]		// 22-Fecha desde del servicio faturado
		R02->FECHAS		:= aCab[23]		// 23-Fecha hasta del servicio faturado
		R02->FECVEN	    := aCab[24]		// 24-Fecha de vencimiento para el pago del servicio faturado
		R02->QTDALQIVA	:= aCab[26]		// 26-Quantidade de aliquotada de IVA ( *** NAO INFORMAR *** )
		R02->CODOPER	:= aCab[27]		// 27-Codigo de operacion ( *** NAO INFORMAR *** )
		R02->CODAUT		:= aCab[28]		// 28-Codigo de Autorizacao ou de Emissao - COMPLETAR COM ZEROS
		R01->DTAUT		:= aCab[29]		// 29-Data de vencimento ou de autorizacao - COMPLETAR COM ZEROS
		R02->DTANUL		:= aCab[30]		// 30-Data de anulacao do comprovante - COMPLETAR COM ZEROS
	Else
		dbSeek("B"+aSeqNf[1])
		RecLock("R02",.F.)			
	Endif
	R02->NUMCOMPRG	:= aCab[07]			// 07-Nro. de comprovante registrado
	R02->VLRTOT		+= aCab[12]			// 12-Importe total da operacao
	R02->VLRTOTN	+= aCab[13]			// 13-Imp. tot. conc. que no integran precio neto gravado
	R02->VLRLIQ		+= aCab[14]			// 14-Importe neto gravado
	R02->IMPLIQ		+= aCab[15]			// 15-Impuesto liquido
	R02->IMPLIQRNI	+= aCab[16]			// 16-Impuesto liq. a RNI o percep. a no categorizados
	R02->VLRISEN	+= aCab[17]			// 17-Importe de operaciones exentas
	R02->VLRPERCPG	+= aCab[18]			// 18-Importe de percep. o pagos a cta. de impuestos nac.
	R02->VLRIB		+= aCab[19]			// 19-Importe de percepcion de ingresos brutos
	R02->VLRIM		+= aCab[20]			// 20-Importe de percepcion por impuestos municipales
	R02->VLRII		+= aCab[21]			// 21-Importe de impuestos internos
	MsUnlock()
Endif	

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CriaArrayImp ³Autor ³ Julio Cesar          ³Data³ 13/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria o array que ira armazenar as informacoes dos impostos ³±±  
±±³          ³ conforme a sua categoria (IVA, RNI, PIB).                  ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaArrayImp()

//Sempre que valorizar o array aDImps eh necessario seguir a configuracao
//dos defines criados (IVA,RNI,PIB). Caso seja necessario aumente o numero
//de Defines.

//Dados referentes a categoria IVA
aDImps[IVA][1] := IVA
aDImps[IVA][2] := AllTrim(MV_PAR03) 
aDImps[IVA][3] := {}

//Dados referentes a categoria RNI (Responsable no Inscripto)
aDImps[RNI][1] := RNI
aDImps[RNI][2] := AllTrim(MV_PAR04) 
aDImps[RNI][3] := {}
                                  
//Dados referentes a categoria PIB (Percepcion de Ingreso Bruto)
aDImps[PIB][1] := PIB
aDImps[PIB][2] := AllTrim(MV_PAR05) 
aDImps[PIB][3] := {} 

//Dados referentes a categoria PIN (Percepcion de Impuestos Nacionales)
aDImps[PIN][1] := PIN
aDImps[PIN][2] := AllTrim(MV_PAR06) 
aDImps[PIN][3] := {}
                     
//Dados referentes a categoria PIM (Percepcion de Impuestos Municipales)
aDImps[PIM][1] := PIM
aDImps[PIM][2] := AllTrim(MV_PAR07) 
aDImps[PIM][3] := {}

//Dados referentes a categoria PII (Percepcion de Impuestos Internos)
aDImps[PII][1] := PII
aDImps[PII][2] := AllTrim(MV_PAR08) 
aDImps[PII][3] := {} 

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ChecaParam ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Checa parametros dos impostos                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChecaParam()

Local lRet	:= .T.
Local nTam	:= TamSX3("FB_CODIGO")[1]
Local nI	:= 0
Local nX	:= 0
Local nY	:= 0

//Verifica se as categorias de impostos foram configuradas corretamente...
For nI := 3 To 8
	cParam := AllTrim(&("MV_PAR"+StrZero(nI,2)))
	For nX := 1 To Len(cParam)
		cImp := SubStr(cParam,nX,nTam)
		For nY := 3 To 8
			If nY <> nI
				If cImp$AllTrim(&("MV_PAR"+StrZero(nY,2)))
					MsgAlert(OemToAnsi(STR0002)+cImp+OemToAnsi(STR0003)) //"O imposto "#cImp#" esta compondo mais de uma categoria. Por favor, para continuar com o processo, acerte os parametros."
					lRet := .F.
					Exit
				EndIf
			EndIf
			If !lRet
				Exit
			EndIf
		Next nY
		If !lRet
			Exit
		EndIf
		nX += (nTam)
	Next nX
	If !lRet
		Exit
	EndIf
Next nI

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ChecaParam ³ Autor ³Marcello               ³ Data ³ 19.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se os campos referentes ao CAE foram criados        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerifCpos()
Local lRet	:= .T.

lRet := (SF1->(FieldPos("F1_CAE")) > 0)
lRet := lRet .And. (SF1->(FieldPos("F1_VCTOCAE")) > 0)
lRet := lRet .And. (SF2->(FieldPos("F2_CAE")) > 0)
lRet := lRet .And. (SF2->(FieldPos("F2_VCTOCAE")) >0)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GeraTemp   ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera arquivo temporario                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTemp()

Local aArea := GetArea()
Local aStru	:= {}
Local cArq1	:= ""
Local cArq2	:= ""

If Select("R01") > 0
	dbSelectArea("R01")
	dbCloseArea()
Endif	

If Select("R02") > 0
	dbSelectArea("R02")
	dbCloseArea()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Layout do Registro de Importacao - Ventas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru,{"SERIE"		,"C",001,0})	// Serie
AADD(aStru,{"TIPO"		,"C",001,0})	// 01-Tipo de registro
AADD(aStru,{"DTCOMP"	,"C",008,0})	// 02-Data do comprovante
AADD(aStru,{"TPCOMP"	,"C",002,0})	// 03-Tipo do comprovante
AADD(aStru,{"CTRLFISC"	,"C",001,0})	// 04-Controlador fiscal ( *** NAO INFORMAR *** )
AADD(aStru,{"PTOVENDA"	,"C",004,0})	// 05-Ponto de venda
AADD(aStru,{"NUMCOMP"	,"C",008,0})	// 06-Nro. de comprovante
AADD(aStru,{"NUMCOMPRG"	,"C",008,0})	// 07-Nro. de comprovante registrado
AADD(aStru,{"QTDEFOL"	,"N",003,0})	// 08-Quantidade de Folhas ( *** NAO INFORMAR *** )
AADD(aStru,{"CODDOCCLI"	,"C",011,0})	// 09-Cod. documento indentificador do comprador
AADD(aStru,{"CODCLI"	,"C",011,0})	// 10-Nro. de identiificacao do comprador
AADD(aStru,{"CLIENTE"	,"C",030,0})	// 11-Descricao do comprador
AADD(aStru,{"VLRTOT"	,"N",015,2})	// 12-Importe total da operacao
AADD(aStru,{"VLRTOTN"	,"N",015,2})	// 13-Imp. tot. conc. que no integran precio neto gravado
AADD(aStru,{"VLRLIQ"	,"N",015,2})	// 14-Importe neto gravado
AADD(aStru,{"IMPLIQ"	,"N",015,2})	// 15-Impuesto liquido
AADD(aStru,{"IMPLIQRNI"	,"N",015,2})	// 16-Impuesto liq. a RNI o percep. a no categorizados
AADD(aStru,{"VLRISEN"	,"N",015,2})	// 17-Importe de operaciones exentas
AADD(aStru,{"VLRPERCPG"	,"N",015,2})	// 18-Importe de percep. o pagos a cta. de impuestos nac.
AADD(aStru,{"VLRIB"		,"N",015,2})	// 19-Importe de percepcion de ingresos brutos
AADD(aStru,{"VLRIM"		,"N",015,2})	// 20-Importe de percepcion por impuestos municipales
AADD(aStru,{"VLRII"		,"N",015,2})	// 21-Importe de impuestos internos
AADD(aStru,{"TRANSP"	,"N",015,0})	// 22-Transporte ( *** NAO INFORMAR *** )
AADD(aStru,{"TPRESP"	,"C",002,0})	// 23-Tipo de responsable
AADD(aStru,{"CODMOEDA"	,"C",003,0})	// 24-Codigos de moneda ( *** NAO INFORMAR *** )
AADD(aStru,{"TPCAMBIO"	,"N",010,0})	// 25-Tipo de cambio ( *** NAO INFORMAR *** )
AADD(aStru,{"QTDALQIVA"	,"N",001,0})	// 26-Quantidade de aliquotada de IVA ( *** NAO INFORMAR *** )
AADD(aStru,{"CODOPER"	,"C",001,0})	// 27-Codigo de operacion ( *** NAO INFORMAR *** )
AADD(aStru,{"CODAUT"	,"N",014,0})	// 28-CAE-Codigo de Autorizacao ou de Emissao - COMPLETAR COM ZEROS
AADD(aStru,{"DTAUT"		,"N",008,0})	// 29-Data de vencimento ou de autorizacao - COMPLETAR COM ZEROS
AADD(aStru,{"DTANUL"	,"C",008,0})	// 30-Data de anulacao do comprovante - COMPLETAR COM ZEROS

// Indice 1
cArq1 := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq1,"R01")
IndRegua("R01",cArq1,"SERIE+NUMCOMP")
dbClearIndex()

// Indice 2
cArq2 := CriaTrab(Nil,.F.)
IndRegua("R01",cArq2,"TPCOMP+NUMCOMP")
dbClearIndex()

dbSelectArea("R01")
dbSetIndex(cArq1+OrdBagExt())
dbSetIndex(cArq2+OrdBagExt())
dbSetOrder(1)

aStru	:= {}
cArq1	:= ""
cArq2	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Layout do Registro de Importacao - Prest Serv  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru,{"SERIE"		,"C",001,0})	// Serie
AADD(aStru,{"TIPO"		,"C",001,0})	// 01-Tipo de registro
AADD(aStru,{"DTCOMP"	,"C",008,0})	// 02-Data do comprovante
AADD(aStru,{"TPCOMP"	,"C",002,0})	// 03-Tipo do comprovante
AADD(aStru,{"CTRLFISC"	,"C",001,0})	// 04-Controlador fiscal ( *** NAO INFORMAR *** )
AADD(aStru,{"PTOVENDA"	,"C",004,0})	// 05-Ponto de venda
AADD(aStru,{"NUMCOMP"	,"C",008,0})	// 06-Nro. de comprovante
AADD(aStru,{"NUMCOMPRG"	,"C",008,0})	// 07-Nro. de comprovante registrado
AADD(aStru,{"QTDEFOL"	,"N",003,0})	// 08-Quantidade de Folhas ( *** NAO INFORMAR *** )
AADD(aStru,{"CODDOCCLI"	,"C",002,0})	// 09-Cod. documento indentificador do comprador
AADD(aStru,{"CODCLI"	,"C",011,0})	// 10-Nro. de identiificacao do comprador
AADD(aStru,{"CLIENTE"	,"C",030,0})	// 11-Descricao do comprador
AADD(aStru,{"VLRTOT"	,"N",015,2})	// 12-Importe total da operacao
AADD(aStru,{"VLRTOTN"	,"N",015,2})	// 13-Imp. tot. conc. que no integran precio neto gravado
AADD(aStru,{"VLRLIQ"	,"N",015,2})	// 14-Importe neto gravado
AADD(aStru,{"IMPLIQ"	,"N",015,2})	// 15-Impuesto liquido
AADD(aStru,{"IMPLIQRNI"	,"N",015,2})	// 16-Impuesto liq. a RNI o percep. a no categorizados
AADD(aStru,{"VLRISEN"	,"N",015,2})	// 17-Importe de operaciones exentas
AADD(aStru,{"VLRPERCPG"	,"N",015,2})	// 18-Importe de percep. o pagos a cta. de impuestos nac.
AADD(aStru,{"VLRIB"		,"N",015,2})	// 19-Importe de percepcion de ingresos brutos
AADD(aStru,{"VLRIM"		,"N",015,2})	// 20-Importe de percepcion por impuestos municipales
AADD(aStru,{"VLRII"		,"N",015,2})	// 21-Importe de impuestos internos
AADD(aStru,{"FECDES"	,"C",008,0})	// 22-Fecha desde del servicio facturado 
AADD(aStru,{"FECHAS"	,"C",008,0})	// 23-Fecha hasta del servicio facturado 
AADD(aStru,{"FECVEN"	,"C",008,0})	// 24-Fecha vencimiento para el pago 
AADD(aStru,{"QTDALQIVA"	,"N",001,0})	// 26-Quantidade de aliquotada de IVA ( *** NAO INFORMAR *** )
AADD(aStru,{"CODOPER"	,"C",001,0})	// 27-Codigo de operacion ( *** NAO INFORMAR *** )
AADD(aStru,{"CODAUT"	,"N",014,0})	// 28-CAE-Codigo de Autorizacao ou de Emissao - COMPLETAR COM ZEROS
AADD(aStru,{"DTAUT"		,"N",008,0})	// 29-Data de vencimento ou de autorizacao - COMPLETAR COM ZEROS
AADD(aStru,{"DTANUL"	,"C",008,0})	// 30-Data de anulacao do comprovante - COMPLETAR COM ZEROS

// Indice 1
cArq1 := CriaTrab(aStru)
dbUseArea(.T.,__LocalDriver,cArq1,"R02")
IndRegua("R02",cArq1,"SERIE+NUMCOMP")
dbClearIndex()

// Indice 2
cArq2 := CriaTrab(Nil,.F.)
IndRegua("R02",cArq2,"TPCOMP+NUMCOMP")
dbClearIndex()

dbSelectArea("R02")
dbSetIndex(cArq1+OrdBagExt())
dbSetIndex(cArq2+OrdBagExt())                                                                 
dbSetOrder(1)

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSx1  ³ Autor ³Sergio S. Fuzinaka     ³ Data ³ 17.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta o grupo de perguntas                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

// mv_par01 - Ponto de Venda
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

Aadd(aHelpPor, STR0005) 	//"Informe o Ponto de Venta com 4 posicoes "
Aadd(aHelpPor, STR0006)		//"e que esteja compreendido entre 0001 e  "
Aadd(aHelpPor, STR0007)		//"9998, conforme descrito no layout.      "

Aadd(aHelpEng, STR0005)
Aadd(aHelpEng, STR0006)
Aadd(aHelpEng, STR0007)

Aadd(aHelpSpa, STR0005)
Aadd(aHelpSpa, STR0006)
Aadd(aHelpSpa, STR0007)

PutSx1(cPerg,"01",STR0008,STR0008,STR0008,"mv_ch1","C",04,0,0,"G",,,,,"mv_par01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa) //"Informe o Ponto de Venda"

// mv_par02 - Tipo Generación
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}  

Aadd(aHelpPor, STR0009)	//"Informe cuál archivo se generará:       "
Aadd(aHelpPor, STR0010)	//"1 - Venta de bienes                     "
Aadd(aHelpPor, STR0011)	//"2 - Prestación de Servicios             "

Aadd(aHelpEng, STR0009)
Aadd(aHelpEng, STR0010)
Aadd(aHelpEng, STR0011)

Aadd(aHelpSpa, STR0009)
Aadd(aHelpSpa, STR0010)
Aadd(aHelpSpa, STR0011)

PutSx1(cPerg,"02",STR0012,STR0012,STR0012,"mv_ch2","N",01,0,0,"C",,,,,"mv_par02",STR0013,STR0013,STR0013,,STR0011,STR0011,STR0011,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa) //"Tipo Generación" # "1 - Vendas" # "2 - Prestación de Servicios"

// mv_par03 - Impostos Liquidado (IVA)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0014)	//"Codigos de impostos que representam IVA. "

AAdd(aHelpEng,STR0014)

AAdd(aHelpSpa,STR0014)

PutSx1(cPerg,"03",STR0015,STR0015,STR0015,"mv_ch3","C",50,0,1,"G","fImpsMta991('1')","","","","mv_par03","","","","IVA|IV1|IV3|IV7|IV8","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Impuestos Liquidado (IVA)"

// mv_par04 - Impostos RNI
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0016)	//"Codigos de impostos que representam RNI "
AAdd(aHelpPor,STR0017)	//"ou não categorizado                     "

AAdd(aHelpEng,STR0016)
AAdd(aHelpEng,STR0017)

AAdd(aHelpSpa,STR0016)
AAdd(aHelpSpa,STR0017)

PutSx1(cPerg,"04",STR0018,STR0018,STR0018,"mv_ch4","C",50,0,1,"G","fImpsMta991('2')","","","","mv_par04","","","","IV2","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Impostos RNI ou não categ."

// mv_par05 - Ingressos Brutos
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0019)		//"Codigos de impostos que representam IB.  "

AAdd(aHelpEng,STR0019)

AAdd(aHelpSpa,STR0019)

PutSx1(cPerg,"05",STR0020,STR0020,STR0020,"mv_ch5","C",50,0,1,"G","fImpsMta991('3')","","","","mv_par05","","","","IB2|IB3|IBP","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Ingressos Brutos"

// mv_par06 - Impostos Nacionais
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0021)	//"Codigo de los impuestos que representan  "
AAdd(aHelpPor,STR0022) //"la percepción de IVA o otros pagos a     "
AAdd(aHelpPor,STR0023) //"cuenta de Impuestos Nacionales.          "

AAdd(aHelpEng,STR0021)
AAdd(aHelpEng,STR0022)
AAdd(aHelpEng,STR0023)

AAdd(aHelpSpa,STR0021)
AAdd(aHelpSpa,STR0022)
AAdd(aHelpSpa,STR0023)

PutSx1(cPerg,"06",STR0024,STR0024,STR0024,"mv_ch6","C",50,0,1,"G","fImpsMta991('4')","","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Impuestos Percep. o Nacionales"

// mv_par07 - Impostos Municipais
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0025)	//"Codigos de impostos que representam os   "
AAdd(aHelpPor,STR0026) //"Impostos Municipais.                     "

AAdd(aHelpEng,STR0025)
AAdd(aHelpEng,STR0026)

AAdd(aHelpSpa,STR0025)
AAdd(aHelpSpa,STR0026)

PutSx1(cPerg,"07",STR0027,STR0027,STR0027,"mv_ch7","C",50,0,1,"G","fImpsMta991('5')","","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Impostos Municipais"

// mv_par08 - Impostos Internos
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,STR0028) //"Codigos de impostos que representam      "
AAdd(aHelpPor,STR0029)	//"Impostos Internos.                       "

AAdd(aHelpEng,STR0028)
AAdd(aHelpEng,STR0029)

AAdd(aHelpSpa,STR0028)
AAdd(aHelpSpa,STR0029)

PutSx1(cPerg,"08",STR0030,STR0030,STR0030,"mv_ch8","C",50,0,1,"G","fImpsMta991('6')","","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa) //"Impostos Internos"

// mv_par09 - Reenvia Archivo
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}  

Aadd(aHelpPor, STR0031) //"Aquí se define, si es necesario volver a  "
Aadd(aHelpPor, STR0032) //"generar el archivo para documentos que ya "
Aadd(aHelpPor, STR0033) //"fueron enviados pero que aun no se recibió"
Aadd(aHelpPor, STR0034) //"la respuesta de AFIP                      "

Aadd(aHelpEng, STR0031)
Aadd(aHelpEng, STR0032)
Aadd(aHelpEng, STR0033)
Aadd(aHelpEng, STR0034)

aadd(aHelpSpa, STR0031)
Aadd(aHelpSpa, STR0032)
Aadd(aHelpSpa, STR0033)
Aadd(aHelpSpa, STR0034)

PutSx1(cPerg,"09",STR0035,STR0035,STR0035,"mv_ch9","N",01,0,0,"C",,,,,"mv_par09",STR0041,STR0041,STR0041,,STR0042,STR0042,STR0042,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa) //"Regenerar Archivo" # "1 - Si" # "2 - No"

// mv_par10 - Informe fechas
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}  

Aadd(aHelpPor, STR0036)  //"Si selecciona la opción 'No', el campo    "
Aadd(aHelpPor, STR0037) //"'Fecha del comprobante' se rellenerá con  "
Aadd(aHelpPor, STR0038) //"ceros, de lo contrario, con la fecha de   "
Aadd(aHelpPor, STR0039) //"emision de la factura                     "

Aadd(aHelpEng, STR0036)
Aadd(aHelpEng, STR0037)
Aadd(aHelpEng, STR0038)
Aadd(aHelpEng, STR0039)

Aadd(aHelpSpa, STR0036)
Aadd(aHelpSpa, STR0037)
Aadd(aHelpSpa, STR0038)
Aadd(aHelpSpa, STR0039)

PutSx1(cPerg,"10",STR0040,STR0040,STR0040,"mv_cha","N",01,0,0,"C",,,,,"mv_par10",STR0041,STR0041,STR0041,,STR0042,STR0042,STR0042,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa) //"Informe Fechas" # "1 - Si" # "2 - No"

Return Nil
