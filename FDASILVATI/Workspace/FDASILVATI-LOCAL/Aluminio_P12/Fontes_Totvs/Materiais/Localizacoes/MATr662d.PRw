#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR662D.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณMATR662D 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณFactura localizado para Portugal.	 						 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function MATR662D()
Local aSaveArea	 := GetArea()
Local cPerg		 := "MTA662D"
Local nInd		 := 0
Local cArqTemp   := GetNextAlias() 
Local cLocNF	 := "\"+StrTran(GetNewPar("MV_LOCNF",""),"\","")+"\"

Private oRelDocFis
Private	nLinha	:= 3000	
Private nColIni := 0100 
Private nColFin := 2300 
Private nLinIni := 0315 
Private nLinFin := 3000 
Private aArqNF  := {} 

Private nCol1	:= nColIni + 200 
Private nCol2	:= nColFin-1180  
Private nCol3	:= nColIni + 60 
Private nCol4	:= nCol3 + 500  
Private nCol5	:= nCol4 + 350  
Private nCol6	:= nCol5 + 350  
Private nCol7	:= nCol6 + 200  
Private nCol8	:= nCol7 + 200  
Private nCol9	:= nCol8 + 350  
Private nCol10	:= nCol3 + 230  
Private nCol11	:= nCol10 + 230 
Private nCol12	:= nCol11 + 670 
Private nCol13	:= nCol12 + 230 
Private nCol14	:= nCol13 + 230 
Private nCol15	:= nCol14 + 230 
Private nCol16	:= nColIni + 855
Private nCol17	:= nCol16 + 250 
Private nCol18	:= nCol17 + 250 
Private nCol19	:= nCol18 + 250 
Private nCol20	:= nCol19 + 250 
Private nCol21	:= nCol20 + 250 
Private nCol22	:= nColIni + 1000 
Private nCol23	:= nCol22  + 400  
Private nCol24	:= nColIni + 300  
Private nCol25	:= nColFin - 200  
Private aDesCab	:= {STR0082,STR0083,STR0084,STR0085,STR0086,STR0087} 	//##'Original'##'Duplicado'##'Triplicado'##'Quadriplicado'##'Quintuplicado'##'Nao definido'


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros de perguntas para o relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//| mv_par01 - Da Nota Fiscal?       	    |
//| mv_par02 - Ate a Nota Fiscal?           |
//| mv_par03 - Da Serie?                    |
//| mv_par04 - Ate Serie?                   |
//| mv_par05 - Nr. de duplicados            |
//| mv_par06 - Considera NF Canceladas?     |     
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CriaSx1(cPerg)

If Pergunte(cPerg,.T.)
	
	oRelDocFis	:= tNewMsprinter():New(STR0001+" - "+DtoC(dDataBase))  // "Factura"
	oRelDocFis:SetPortrait() 
	If MV_PAR05 > 4
		MsgAlert("Informar o numero de copias menor que 5")
		Return
	EndIf

	If R662DVldP()

		R662DImp(cLocNF)
		
		oRelDocFis:SaveAllAsJPEG(cLocNF+cArqTemp,870,1150,140)		

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera array com os nomes das imagems das NFs geradas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		aArqTemp := Directory(cLocNF+cArqTemp+"*.JPG")

		If !Empty(aArqTemp)

			aSort(aArqTemp,,,{|x,y| x[1] < y[1]})    
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณLoop para renomear os arquivos de imagens temporarias com o nome padrao para NFs ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			For nInd:=1 To oRelDocFis:nPage
				FRename(cLocNF+aArqTemp[nInd][1],aArqNF[Val(Substr(aArqTemp[nInd][1],AT("_PAG",aArqTemp[nInd][1])+4,len(aArqTemp[nInd][1])))])
			Next
		
		EndIf
		
	EndIf
   
	// Alterado pela TOTVS EMEA em 21/03/2014
	If	ExistBlock( 'MTR662D1' )
   
		ExecBlock( 'MTR662D1', .F., .F. )
	
	EndIf
	// Fim da alteracao da TOTVS EMEA em 21/03/2014

	oRelDocFis:Preview()   

Endif

RestArea(aSaveArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662DImp 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao da factura. 									 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณR662DImp(ExpC1)                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1 = Local para armazenamento das imagens das NFs       ณฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662DImp(cLocNF)
Local aSaveArea	 := GetArea()
Local cDoc       := ""
Local cSerie     := ""
Local cCliente   := ""
Local cLoja      := ""
Local cArqTemp	 := "" 
Local cVencTit   := ""
Local cArqTmp	 := ""
Local cArqIdx	 := "" 
Local cDocAnt    := "" 
Local nTotNFs    := 0                     
Local nLinha     := 0
Local aTotDoc    := {}
Local nPosicao   := 0
Local _i         := 0
Local nTotLiqu 	 := 0
Local nTotDesc 	 := 0
Local nTotInci 	 := 0
Local nTotIVA	 := 0
Local nTotTot	 := 0
Local nCopias    := 0 
Local nPosDoc    := 0 
Local nRegSF2    := 0
Local nPagDoc    := 0  
Local nItensPag  := 0
Local lFirst	 := .T.
Local cChaveRem	 := ""         
Local nTamMsg 	 := 0
Local nMenPad	 := 1
Local nPosMsg	 := 0
Local nContX	 := 0    
Local nMsgPad	 := 0          
Local aMsgPedido := {}
Local cMPedAnt   := " "                 
Local nMoeda	 := 0
Local nTxMoeda	 := 0
Local nContMsg	 := 0
Local cPedCli	 := " "
Local lRef		 := .F.
Local cPedido	 := " "
Local cMopc		 := " "
Local cMenPad	 := " "
Local cChapa	 := " "
Local cLocCarga  := " "
Local cMunCarga	:= ""
Local cCepCarga	:= ""
Local cMunDesc	:= ""
Local cCepDesc	:= ""
Local cLocDesc 	 := " "
Local cPeso   	 := ""
Local lImpTran	 := .F.
Local nPesoL 	 := 0
Local nPesoB 	 := 0
Local cPrcVen	:= 0
Local dEmissao	:= CTOD("")
Local cImpDT    := " " 
Local cContrib	:= " "
Local cContribNulo := Replicate("#",Len(SA1->A1_CGC))
Local cTxtLote   := ""
Local cSeqNF       := ""
Local cMoradaCarga 		:= '' 
Local cMoradaDescarga	:= ''

Private oFont06		:= TFont():New("Arial",6,6,,.F.,,,,.T.,.F.)
Private oFont08		:= TFont():New("Arial",8,8,,.F.,,,,.T.,.F.)
Private oFont10		:= TFont():New("Arial",8.5,8.5,,.F.,,,,.T.,.F.)
Private oFont10n	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.) 
Private oFont06n	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private oFont07n	:= TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
Private oFont08n	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oFont16N	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Private oFont25N	:= TFont():New("Arial",25,25,,.T.,,,,.T.,.F.)
Private oBrR 		:= TBrush():New(,RGB(228,224,224),,)		//mesma cor usada no bitmap SOMBRA250.bmp
Private nLinDir		:= 0
Private nLinAlt		:= 0
Private cDtSaida 	 := " "
Private cHrSaida     := " "

cArqTemp := R662DDados(@cArqTmp,@cArqIdx)

DbSelectArea(cArqTemp)
DBSetIndex(cArqIdx)

(cArqTemp)->(dbGoTop())
While !((cArqTemp)->(Eof()))
	
	nPosDoc := (cArqTemp)->(RECNO())
    cSeqNF := " "	
    
	For nCopias := 0 to MV_PAR05  
	
		(cArqTemp)->(dbGoTo(nPosDoc))
		
		cDoc      := (cArqTemp)->DOCTO
		cRemito	  := (cArqTemp)->REMITO	
		cSerie    := (cArqTemp)->SERIE
		cEspecie  := (cArqTemp)->ESPECIE
		cCliente  := (cArqTemp)->CLIENTE
		cLoja     := (cArqTemp)->LOJA
		nMoeda	  := (cArqTemp)->MOEDA 
		cTipoFre  := (cArqTemp)->TPFRET
		cTransp	  := (cArqTemp)->TRANSP
		cChapa	  := (cArqTemp)->CHAPA
		cLocCarga := (cArqTemp)->LOCCARG
		cMunCarga := (cArqTemp)->MUNCARG
		cCepCarga := (cArqTemp)->CEPCARG
		cLocDesc  := (cArqTemp)->LOCDESC
		cMunDesc  := (cArqTemp)->MUNDESC
		cCepDesc  := (cArqTemp)->CEPDESC
		cHrSaida  := (cArqTemp)->C5HORA 
		cDtSaida  := Stod((cArqTemp)->(C5DTSAIDA))	
		If Stod((cArqTemp)->(C5DTSAIDA)) >= Ddatabase
			If Stod((cArqTemp)->(C5DTSAIDA)) == Ddatabase
				If (cArqTemp)->C5HORA >= Time()
					cHrSaida:= (cArqTemp)->C5HORA
				Else	  
					cHrSaida:= Time()
				EndIf
			EndIf
			cDtSaida:= (cArqTemp)->(C5DTSAIDA)		  
		Else
			cHrSaida:= Time()
			cDtSaida:= Dtos(ddatabase)
		EndIf				
		
	   cImpDT	  := SubStr(cDtSaida,1,4)+"-"+SubStr(cDtSaida,5,2)+"-"+SubStr(cDtSaida,7,2)+" เs "+cHrSaida+" horas."
		cLocDesc  := (cArqTemp)->LOCDESC
		nTxMoeda  := IIf( !((cArqTemp)->TXMOEDA > 0), 1, (cArqTemp)->TXMOEDA )
		nLinha    := nLinIni
		lPrtCli   := .t.
		lImpTran  := .F.
		aTotDoc   := {}
		nTotLiqu  := 0
		nTotDesc  := 0
		nTotInci  := 0
		nTotIVA	  := 0
		nTotTot	  := 0
		nItensPag := 0 
		nPesoL 	  := 0
		nPesoB 	  := 0
		cChaveRem := " "
		cPedCli	  := " "
		cPedido	  := " "
		cMPedAnt  := " "		
		
		If nCopias == 0 
			nPagDoc:=0  
		EndIf
		
		aMsgPedido := {}
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPosiciona na tabela SFP	ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		PosSerForm(cSerie,cEspecie) 
		
		While (cArqTemp)->( !Eof() .and. cDoc == DOCTO .and. cSerie == SERIE .and. cCliente == CLIENTE .and. cLoja == LOJA ) // .And. cRemito == REMITO ) Paulo Eduardo pois nใo deve separar as guias por pแgina, apenas apresentar o numero no corpo da fatura
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImpressao dos dados do cliente/fornecedor ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If lPrtCli
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณmonta o layout do cabe็alho e colunas do relatorio ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
				R662DLayout(aDesCab[nCopias+1])
				R662DCabec()
				
				If Empty(cLocDesc) .or. Empty(cMunDesc) .or. Empty(cCepDesc)
					SA1->(DbSetOrder(1))
					If SA1->(DbSeek(xFilial("SA1")+(cArqTemp)->CLIENTE+(cArqTemp)->LOJA))
						cLocDesc  := AllTrim(SA1->A1_ENDENT)+", "+AllTrim(SA1->A1_NENDENT)
						cMunDesc  := SA1->A1_MUNE
						cCepDesc  := SA1->A1_CEPE
					EndIf	
				EndIf	

				cVencTit := POSICIONE("SE1",1,xFilial("SE1")+(cArqTemp)->PREFIXO+(cArqTemp)->DOCTO,"E1_VENCTO")
				
				nLinha += 50
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se ้ capacita็ใoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If  SFP->FP_CAPACIT == "1" .AND. AllTrim(SuperGetMv("MV_EMPCAPA" ,.F. ,"  ")) == AllTrim(cEmpAnt)
					oRelDocFis :Say(nLinha,nCol2, "TOTVS S/A",oFont08N,2100,,,0)
					nLinha += 30 
					oRelDocFis :Say(nLinha,nCol2, Upper("Av Bras Leme, 1717") ,oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2, Upper("02511-000 - Casa Verde") ,oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2, Upper("Sao Paulo - SP") ,oFont08N,2100,,,0)		
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2, Upper("BRASIL") ,oFont08N,2100,,,0)		
				Else
					oRelDocFis :Say(nLinha,nCol2,(cArqTemp)->CONTATO,oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2,(cArqTemp)->NOME,oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2,AllTrim((cArqTemp)->MORADA)+', '+AllTrim((cArqTemp)->NUMPOL)+" - "+AllTrim((cArqTemp)->COMPLEM),oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2,AllTrim(Transform((cArqTemp)->CODPOSTAL,PesqPict("SA1","A1_CEP")))+' - '+AllTrim((cArqTemp)->LOCALI),oFont08N,2100,,,0)
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol2,AllTrim((cArqTemp)->CONCELHO)+' - '+AllTrim(POSICIONE("SYA",1,xFilial("SYA")+(cArqTemp)->PAIS,"YA_DESCR")),oFont08N,2100,,,0)
				EndIf
				        
				dEmissao := If(Empty((cArqTemp)->EMIMAN),(cArqTemp)->EMISSAO,(cArqTemp)->EMIMAN)
				
				 cContrib:=(cArqTemp)->CONTRIBUIN 
				 cContrib:=StrTran(cContrib,"_","")
		 		 cContrib:=StrTran(cContrib," ","")
 				 cContrib:=StrTran(cContrib,"-","")
 				 cContrib:=StrTran(cContrib,"+","")
 				 cContrib:=StrTran(cContrib,".","")
 				 cContrib:=StrTran(cContrib,",","")
					
				 cContrib:=If(Empty(cContrib).or.Len(cContrib)< 5, cContribNulo,(cArqTemp)->CONTRIBUIN) 

				nLinha := 780
				oRelDocFis :Say(nLinha,nCol3+2,AllTrim((cArqTemp)->SERIE)+"/"+(cArqTemp)->DOCTO,oFont08N,2100,,,0) //Paulo Eduardo - Adicionada informa็ใo da serie
				oRelDocFis :Say(nLinha,nCol4-45,SubStr(dEmissao,1,4)+"-"+SubStr(dEmissao,5,2)+"-"+SubStr(dEmissao,7,2),oFont08N,2100,,,0) //Paulo Eduardo - Altera็ใo da data para padrใo europeu AAAA/MM/DD
				oRelDocFis :Say(nLinha,nCol5-54,(cArqTemp)->CLIENTE+(cArqTemp)->LOJA,oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol6-82,cContrib,oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol8-87,(cArqTemp)->CONDPAG ,oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol9-38,SubStr(DTOS(cVencTit),1,4)+"-"+SubStr(DTOS(cVencTit),5,2)+"-"+SubStr(DTOS(cVencTit),7,2),oFont08N,2100,,,0) //Paulo Eduardo - Altera็ใo da data para padrใo europeu AAAA/MM/DD
				
				nLinha  += 100
			 	lPrtCli := .f.        
				nRegSF2 := (cArqTemp)->REGSF2

			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuebra de Pagina ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If nLinha > 2100
			  
			
            cSeqNF := Iif(Empty(cSeqNF),"1",cSeqNF)
				nItensPag :=  0   
				lPrtCli   := .t.
				nLinha    :=  nLinIni
				cArqNF    := cLocNF+EliminaCaracEsp(AllTrim(xFilial("SF2")+cDoc+cSerie+cCliente+cLoja+aDesCab[nCopias+1]+cSeqNF+".JPG"))

            cSeqNF := Soma1(cSeqNF)

				Aadd(aArqNF,cArqNF)	

				oRelDocFis:EndPage() 

				nPagDoc++  //Numero de Paginas do Documento
				Loop
			
			EndIf
			
			nLinha += 30
			
			// Paulo Eduardo - Adicionada informa็ใo da referencia, seja ela uma guia de remessa ou pedido de venda
			If !Empty((cArqTemp)->REMITO) .or. !Empty((cArqTemp)->PEDCLI) .OR. !Empty((cArqTemp)->PEDIDO)
				lRef := .F.
				
				If !Empty((cArqTemp)->REMITO)
					If !Empty(cChaveRem)
						nLinha += 10
					EndIf
					
					If cChaveRem <> (cArqTemp)->REMITO+(cArqTemp)->SERIREM
						cChaveRem := (cArqTemp)->REMITO + (cArqTemp)->SERIREM     
						SF2->(DbSetOrder(1))
						If SF2->(DbSeek(xFilial("SF2")+(cArqTemp)->REMITO + (cArqTemp)->SERIREM + (cArqTemp)->CLIENTE + (cArqTemp)->LOJA))
							If SF2->F2_TIPODOC == "55"
								nLinha += 10
								oRelDocFis :Say(nLinha+2,nCol11+10,STR0063+AllTrim((cArqTemp)->SERIREM)+"/"+(cArqTemp)->REMITO+" de "+SubStr(DTOS(SF2->F2_EMISSAO),1,4)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),5,2)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),7,2),oFont08,2100,,,0) 	// Guia Rem.:
								lRef := .T.
							ElseIf 	SF2->F2_TIPODOC == "50"
								nLinha += 10
								oRelDocFis :Say(nLinha+2,nCol11+10,STR0064+AllTrim((cArqTemp)->SERIREM)+"/"+(cArqTemp)->REMITO+" de "+SubStr(DTOS(SF2->F2_EMISSAO),1,4)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),5,2)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),7,2),oFont08,2100,,,0) 	// Guia Trans.:
								lRef := .T.
							EndIf	
						EndIf
					EndIf
				EndIf	
			
				If !Empty((cArqTemp)->PEDIDO) .and. Empty((cArqTemp)->REMITO)
					If cPedido <> (cArqTemp)->PEDIDO
						If !lRef
							nLinha += 10
						EndIf           
						
						oRelDocFis :Say(nLinha+2,nCol11+10,STR0072 + (cArqTemp)->PEDIDO ,oFont08N,2100,,,0)	//##"Encom. Original:" 
						cPedido := (cArqTemp)->PEDIDO
						lRef := .T.
						
						//Alteracao da TOTVS EMEA em 21/03/2014
						    
							cMoradaCarga 		:= Alltrim( (cArqTemp)->C5_ENDCAR ) + Iif( !Empty( (cArqTemp)->C5_NENDCAR ), ', ' + Alltrim( (cArqTemp)->C5_NENDCAR ), '' ) + Iif( !Empty( (cArqTemp)->C5_CBAICAR ), ' - ' + Alltrim( Posicione( 'SCF', 1, xFilial( 'SCF' ) + (cArqTemp)->C5_CBAICAR, 'SCF->CF_BAIRRO' ) ), '' )
							cMoradaDescarga		:= Alltrim( (cArqTemp)->C5_ENDDES ) + Iif( !Empty( (cArqTemp)->C5_NENDDES ), ', ' + Alltrim( (cArqTemp)->C5_NENDDES ), '' ) + Iif( !Empty( (cArqTemp)->C5_CBAIDES ), ' - ' + Alltrim( Posicione( 'SCF', 1, xFilial( 'SCF' ) + (cArqTemp)->C5_CBAIDES, 'SCF->CF_BAIRRO' ) ), '' )
							nLinha += 30
							oRelDocFis :Say(nLinha+2,nCol11+10,STR0095 + cMoradaCarga ,oFont08N,2100,,,0)	//##"Carga:" 
							nLinha += 30
							oRelDocFis :Say(nLinha+2,nCol11+10,STR0096 + cMoradaDescarga ,oFont08N,2100,,,0)	//##"Descarga:"  
						    nLinha += 10
						
						//Fim da alteracao da TOTVS EMEA em 21/03/2014						
						
					EndIf	
				EndIf
				
				If !Empty((cArqTemp)->PEDCLI) .and. Empty((cArqTemp)->REMITO)
					If cPedCli <> (cArqTemp)->PEDCLI
						If !lRef
							nLinha += 10
						EndIf           
						
						oRelDocFis :Say(nLinha+2,nCol11+450,IIF(Empty((cArqTemp)->REMITO) .and. Empty((cArqTemp)->PEDIDO),STR0065,STR0066)+(cArqTemp)->PEDCLI ,oFont08N,2100,,,0) 	// V/ Referencia
						cPedCli := (cArqTemp)->PEDCLI
						lRef := .T.
					EndIf	
				EndIf
				
				If lRef
					nLinha += 30
					nItensPag++
				EndIf	
			EndIf
			                                        
			cPrcVen := Iif(!Empty((cArqTemp)->PRECO),(cArqTemp)->PRECO,( ( (cArqTemp)->TOTAL+(cArqTemp)->DESCONTO ) / (cArqTemp)->QUANT ))

			oRelDocFis :Say(nLinha,nCol1-180,(cArqTemp)->ARTIGO,oFont08N,2100,,,0) 										// codigo do artigo
			oRelDocFis :Say(nLinha,nCol10+50,Transform((cArqTemp)->QUANT   ,PesqPict("SD1","D1_QUANT")),oFont08N,2100,,,0) 		// quantidade
			oRelDocFis :Say(nLinha,nCol11+10,(cArqTemp)->DESCR_ART,oFont07n,2100,,,0) 									// descricao
			If !Empty((cArqTemp)->D2_LOTECTL)
				nLinha += 40  				   		// Lote	
				cTxtLote := 	STR0092 + " " + AllTrim((cArqTemp)->D2_LOTECTL)+ " "+;
									Iif(!Empty((cArqTemp)->D2_NUMLOTE),STR0094+" "+AllTrim((cArqTemp)->D2_NUMLOTE)+ " "," ") +;
									STR0093+" "+SubSTR(D2_DTVALID,1,4)+"-"+SubSTR(D2_DTVALID,5,2)+"-"+SubSTR(D2_DTVALID,7,2)
					oRelDocFis :Say(nLinha,nCol11+10,cTxtLote,oFont06,2100,,,0)				
			EndIf 
			oRelDocFis :Say(nLinha,nCol12+30,Transform(cPrcVen			   ,PesqPict("SD1","D1_VUNIT")),oFont08N,2100,,,0)	// preco unitario
			oRelDocFis :Say(nLinha,nCol13+50,Transform((cArqTemp)->PERCDESC,PesqPict("SD1","D1_DESC")),oFont08N,2100,,,0) 			// desconto
			oRelDocFis :Say(nLinha,nCol14+20,Transform((cArqTemp)->TOTAL   ,PesqPict("SD1","D1_VALDESC")),oFont08N,2100,,,0) 	// valor liquido
			oRelDocFis :Say(nLinha,nCol15+50,Transform((cArqTemp)->IVA     , '@e 999.99%'),oFont08N,2100,,,0) 			// IVA 
			
			//Adicionado tratamento para complemento da descri็ใo do produto
			If !Empty(AllTrim( (cArqTemp)->DESCRI ) ) .and. AllTrim((cArqTemp)->DESCR_ART) <> AllTrim((cArqTemp)->DESCRI)    
				nLinha += 30
				nItensPag++ 
				oRelDocFis :Say(nLinha,nCol11+30,AllTrim((cArqTemp)->DESCRI),oFont08N,2100,,,0)
			EndIf                                    
			
			cMopc := POSICIONE("SC6",1,xFilial("SC6")+(cArqTemp)->PEDIDO+(cArqTemp)->ITEMPV,"C6_MOPC")
			If !Empty(cMopc)
				If Len(AllTrim(cMopc)) > 33        
					nMenPad:=1
					While !Empty(MemoLine(cMopc,33,nMenPad))
						nLinha += 30
						oRelDocFis :Say(nLinha,nCol11+20,MemoLine(cMopc,33,nMenPad),oFont08,2100,,,0)
						nItensPag++
						nMenPad++
					EndDo	
				Else     
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol11+20,cMopc,oFont08,2100,,,0)
					nItensPag++
				EndIf
			EndIf
			
			//Adicionado tratamento para mensagens de isen็ใo
			If !Empty((cArqTemp)->MENPAD)
				cMenPad := &(POSICIONE("SM4",1,xFilial("SM4")+(cArqTemp)->MENPAD,"M4_FORMULA"))          
				If Len(AllTrim(cMenPad)) > 33        
					nMenPad:=1
					While !Empty(MemoLine(cMenPad,33,nMenPad))
						nLinha += 20
						oRelDocFis :Say(nLinha,nCol11+20,MemoLine(cMenPad,33,nMenPad),oFont07n,2100,,,0) 
						nItensPag++
						nMenpad++
					EndDo	
				Else
					nLinha += 20
					oRelDocFis :Say(nLinha,nCol11+20,cMenPad,oFont07n,2100,,,0)
					nItensPag++
				EndIf	

			Endif	
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณArray contendo os valores totais, separado por aliquota(Taxa) de IVA ณ
			//ณPos1 - Valor liquidos acumulado 										ณ
			//ณPos2 - Valor total dos descontos 									ณ
			//ณPos3 - Incidencia  - base do imposto 								ณ
			//ณPos4 - Valor IVA acumulado 											ณ
			//ณPos5 - Taxa 															ณ
			//ณPos6 - Valor total 													ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			nPosicao :=  Ascan( aTotDoc, { |x| x[5] == (cArqTemp)->IVA } )
			                                              
			nTmpTotBrut := (cArqTemp)->TOTAL
			nTmpDescon	:= (cArqTemp)->DESCONTO
			nTmpBasIVA	:= (cArqTemp)->BASEIVA
			nTmpValIVA	:= (cArqTemp)->VALORIVA
			nTmpTotal	:= (cArqTemp)->(IIF(BASEIVA == TOTAL, TOTAL+VALORIVA, TOTAL) )
			
			If nPosicao == 0
				AADD( aTotDoc, {nTmpTotBrut, nTmpDescon, Iif(!Empty((cArqTemp)->MENPAD),nTmpTotBrut,nTmpBasIVA), nTmpValIVA, (cArqTemp)->IVA, nTmpTotal  }  )
			Else
				aTotDoc[nPosicao][1] += nTmpTotBrut
				aTotDoc[nPosicao][2] += nTmpDescon
				aTotDoc[nPosicao][3] += Iif(!Empty((cArqTemp)->MENPAD),nTmpTotBrut,nTmpBasIVA) 
				aTotDoc[nPosicao][4] += nTmpValIVA
				aTotDoc[nPosicao][6] += nTmpTotal
			EndIf
			
			nItensPag++
			
			If !Empty((cArqTemp)->PEDIDO) 
				If cMPedAnt <> (cArqTemp)->PEDIDO
					Aadd(aMsgPedido,{(cArqTemp)->MENNOTA,(cArqTemp)->C5MENPAD})
				EndIf
			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณS๓ imprimira dados do transporte se o campo REMITO de algum dos itens estiver vazio ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Empty((cArqTemp)->REMITO)
				lImpTran := .T.
			EndIf	
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAcumula o peso liquido e peso bruto dos itens da nota posicionada   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If !Empty((cArqTemp)->PESBRUPROD) .Or. !Empty((cArqTemp)->PESLIQPROD)
          		nPesoL += (cArqTemp)->QUANT * (cArqTemp)->PESLIQPROD
            	nPesoB += (cArqTemp)->QUANT * (cArqTemp)->PESBRUPROD 
            EndIf	
		
			(cArqTemp)->(dbSkip())
			
			cMPedAnt := (cArqTemp)->PEDIDO
				
		EndDo         
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGuarda o peso liquido e peso bruto pra exibicao no campo observacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If !Empty(nPesoL) .and. !Empty(nPesoB)
			cPeso := If(nPesoL > 0,STR0079+AllTrim(Transform(nPesoL,PesqPict("SB1","B1_PESO")))+"   ","")+;	//##"Peso Liquido: "
					 If(nPesoL > 0,STR0080+AllTrim(Transform(nPesoB,PesqPict("SB1","B1_PESBRU"))),"")		//##"Peso Bruto: "       
		EndIf
				
		nLinha := 2260              

		//Adicionado tratamento para mensagens do cabe็alho do pedido - Paulo
		If Len(aMsgPedido) > 0
			nLinha += 40
			nContMsg := 1
			For nMsgPad := 1 To Len(aMsgPedido)
				For nContX := 1 To Len(aMsgPedido[nMsgPad])
					If !Empty(aMsgPedido[nMsgPad][nContX])
						If nContX == 2
							cMenPad := &(POSICIONE("SM4",1,xFilial("SM4")+aMsgPedido[nMsgPad][nContX],"M4_FORMULA"))
						Else 
							cMenPad := aMsgPedido[nMsgPad][nContX]
						EndIf	
							
						If Len(AllTrim(cMenPad)) > 0 .and. Len(AllTrim(cMenPad)) > 45        
							nTamMsg := IIF( ( ( Len( AllTrim(cMenPad) ) / 45 ) - Int( ( Len( AllTrim(cMenPad) ) / 45 ) ) ) <> 0,Int( ( Len( AllTrim(cMenPad) ) / 45 ) )+1,Int( ( Len( AllTrim(cMenPad) ) / 45 ) ))
							For nMenPad:=1 To nTamMsg
								If nContMsg <= 14
									nLinha += 20
									oRelDocFis :Say(nLinha,nCol1-190,MemoLine(cMenPad,45,nMenPad),oFont07n,2100,,,0)
									nContMsg++
								Else
									Exit	
								EndIf	
							Next	
						Else         
							If nContMsg <= 14
								nLinha += 20
								oRelDocFis :Say(nLinha,nCol1-190,cMenPad,oFont07n,2100,,,0)    
								nContMsg++
							Else
								Exit	
							EndIf	
						EndIf	
					EndIf	
				Next	
				If nContMsg > 14
					Exit
				EndIf
			Next	            
		Endif
		
		//Paulo Eduardo - Para apresentar valores do cambio utilizado caso a fatura gerada nao seja da moeda 1
		If nMoeda > 1
			nLinha += 40
			oRelDocFis :Say(nLinha,nCol1-190,STR0067+"1 "+AllTrim(GetMV( "MV_MOEDA"+AllTrim( Str( nMoeda ) ) ) )+" = "+AllTrim(Str(nTxMoeda))+" "+AllTrim(GetMV("MV_MOEDA1")),oFont08N,2100,,,0)
		EndIf	

		If lImpTran .and.  !Empty(cTransp) 
		
			nLinha += 40
			oRelDocFis :Say(nLinha,nColIni+10,STR0081,oFont08N,2100,,,0)	//##"Transporte"                                     

			If !Empty(cTipoFre)
				nLinha += 30
				oRelDocFis :Say(nLinha,nColIni+10,IIF(cTipoFre == "C", "CIF", "FOB")+" - "+AllTrim(POSICIONE("SA4",1,xFilial("SA4")+cTransp,"A4_NREDUZ")),oFont08,2100,,,0) 	// "Tipo Frete + Transportadora "
			ElseIf !Empty(cTransp) 
				nLinha += 30
				oRelDocFis :Say(nLinha,nColIni+10,AllTrim(POSICIONE("SA4",1,xFilial("SA4")+cTransp,"A4_NREDUZ")),oFont08,2100,,,0) 	// "Tipo Frete + Transportadora "
			EndIf
			
			If !Empty(cChapa)
   		   		nLinha += 30
		   		oRelDocFis :Say(nLinha,nColIni+10,STR0075,oFont08N,2100,,,0) 	//##"Viatura Matricula: "
	   	   		oRelDocFis :Say(nLinha,nColIni+275,cChapa,oFont08,2100,,,0)	
   		   	EndIf	
   	   		
			If !Empty(cLocCarga+cMunCarga+cCepCarga)
   	   			oRelDocFis :Say(nLinha+=30,nColIni+10,STR0076,oFont08N,2100,,,0)  	//##"Local de Carga: "
   				IIF(!Empty(cLocCarga),oRelDocFis :Say(nLinha+=30,nColIni+10,cLocCarga,oFont08,2100,,,0),)
				oRelDocFis :Say(nLinha+=30,nColIni+10,If(!Empty(cCepCarga),Transform((cCepCarga),PesqPict("SA1","A1_CEP"))+"  ","")+AllTrim(cMunCarga),oFont08,2100,,,0)  
   			EndIf  	
   			
			If !Empty(cLocDesc+cMunDesc+cCepDesc)
				oRelDocFis :Say(nLinha+=30,nColIni+10,STR0078,oFont08N,2100,,,0)	//##"Local de Descarga: "
				IIF(!Empty(cLocDesc),oRelDocFis :Say(nLinha+=30,nColIni+10,cLocDesc,oFont08,2100,,,0),)
				oRelDocFis :Say(nLinha+=30,nColIni+10,If(!Empty(cCepDesc),Transform((cCepDesc),PesqPict("SA1","A1_CEP"))+"  ","")+AllTrim(cMunDesc),oFont08,2100,,,0)  
			EndIf
					
		EndIf
		     oRelDocFis :Say(nLinha+=30,nColIni+10,UPPER("Data e Hora"),oFont08N,2100,,,0)	
			 oRelDocFis :Say(nLinha+=30,nColIni+10,cImpDT,oFont08,2100,,,0)	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณApresentacao de informacoes referentes a peso liquido e peso bruto ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If !Empty(cPeso) 

			nLinha += 40
			oRelDocFis :Say(nLinha,nColIni+10,cPeso,oFont08N,2100,,,0)
			
		EndIf	

		nLinha := 2400
		For _i := 1 to Len(aTotDoc)

			oRelDocFis :Say(nLinha,nCol16-40,Transform(aTotDoc[_i][1]+aTotDoc[_i][2],PesqPict("SD1","D1_TOTAL")),oFont08N,2100,,,0) 	// valor liquido acumulado
			oRelDocFis :Say(nLinha,nCol17-70,Transform(aTotDoc[_i][2],PesqPict("SD1","D1_VALDESC")),oFont08N,2100,,,0) 	// valor desconto acumulado
			oRelDocFis :Say(nLinha,nCol18-80,Transform(aTotDoc[_i][3],PesqPict("SD1","D1_BASIMP1")),oFont08N,2100,,,0) 	// base de imposto acumulado
			oRelDocFis :Say(nLinha,nCol19-70,Transform(aTotDoc[_i][4],PesqPict("SD1","D1_VALIMP1")),oFont08N,2100,,,0) 	// valor imposto acumulado
			oRelDocFis :Say(nLinha,nCol20-30,Transform(aTotDoc[_i][5],'@E 999.99%'),oFont08N,2100,,,0) 			// taxa imposto
			oRelDocFis :Say(nLinha,nCol21-78,Transform(aTotDoc[_i][6],PesqPict("SD1","D1_TOTAL")),oFont08N,2100,,,0) 	// valor total acumulado

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAcumuladores ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			nTotLiqu += aTotDoc[_i][1]+aTotDoc[_i][2]
			nTotDesc += aTotDoc[_i][2]
			nTotInci += aTotDoc[_i][3]
			nTotIVA	 += aTotDoc[_i][4]
			nTotTot	 += aTotDoc[_i][6]
			
			nLinha += 30
		Next
		
		nLinha := 2680
		
		oRelDocFis :Say(nLinha,nCol16-40,Transform(nTotLiqu,PesqPict("SD1","D1_TOTAL")),oFont08N,2100,,,0) // valor liquido acumulado
		oRelDocFis :Say(nLinha,nCol17-70,Transform(nTotDesc,PesqPict("SD1","D1_VALDESC")),oFont08N,2100,,,0) // valor desconto acumulado
		oRelDocFis :Say(nLinha,nCol18-80,Transform(nTotInci,PesqPict("SD1","D1_BASIMP1")),oFont08N,2100,,,0) // base de imposto acumulado
		oRelDocFis :Say(nLinha,nCol19-70,Transform(nTotIVA,PesqPict("SD1","D1_VALIMP1")),oFont08N,2100,,,0) 	// valor imposto acumulado
		nLinha += 70
		oRelDocFis :Say(nLinha,nCol21-115,Transform(nTotTot,PesqPict("SD1","D1_TOTAL"))+" "+AllTrim(GetMV("MV_SIMB"+AllTrim(Str(nMoeda)))),oFont08N,2100,,,0) 	//  valor total acumulado
		
		nLinha += 170
		oRelDocFis :Say(nLinha,nCol24+90,EXTENSO(nTotTot,.F.,nMoeda),oFont08N,2100,,,0) 					//  valor total acumulado
		
		oRelDocFis:EndPage()
		
		If nCopias == 0

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualizao flag de impressao da NF ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			AtuFlagImp(nRegSF2,cDtSaida,cHrSaida)
			
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera array com os nomes das imagens das NFs a serem gravadas ao final do processamento ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		cArqNF := cLocNF+EliminaCaracEsp(AllTrim(xFilial("SF2")+cDoc+cSerie+cCliente+cLoja+aDesCab[nCopias+1]+cSeqNF+".JPG"))
		Aadd(aArqNF,cArqNF)	
		nPagDoc:=0
		cSeqNF := " "

	Next nCopias
	nPagDoc:=0  
EndDo

(cArqTemp)->(DbCloseArea())
Ferase(cArqTmp)
Ferase(cArqIdx)

RestArea(aSaveArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662DLayout บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Layout.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                 บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                      บฑฑ 
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบParametrosณExpC1: Numero de Copias								      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿       
*/
Static Function R662DLayout(cDuplicado)
Local aSaveArea	 := GetArea()
Local nLinAux    := nLinIni
Local cDGCI      := GetNewPar("MV_NUMDGCI","0")
Local cCplTxt    := Substr((Alias())->HASH,1,1)+Substr((Alias())->HASH,11,1)+Substr((Alias())->HASH,21,1)+Substr((Alias())->HASH,31,1)+"-"
Local cTxtRoda   := "DO - MATR662D - "+cDuplicado
Local cTxtAssDig := cCplTxt+STR0029+"nบ "+cDGCI+"/AT " //##"Processado por programa certificado "
Local cFileLogo	 := GetSrvProfString('Startpath','')+'LGDOCFAT.BMP' //Alterado por Paulo Eduardo em 08/04/2012 para apresentar o logotipo na fatura
Local cEspKey    := ""	// Codigo da especie utilizada na chave de controle de versao para documento emitido manualmente
Local cKeyCtrl   := ""	// Chave de controle de versao para documento emitido manualmente
Local cMsgNF	 := ""   

oRelDocFis :STARTPAGE()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImpressao do LOGO ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
oRelDocFis :SayBitmap(50,100,cFileLogo,400,350)               		      // Logo da Empresa
oRelDocFis :Say(100,1700,STR0001+' ( '+cDuplicado+' ) ',oFont16N,2100,,,2)  // "Factura ( original )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabe็alho do relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
oRelDocFis :Box(nLinIni,nColFin-1200,nLinIni+300,nColFin)  				// Box 1
oRelDocFis :Say(nLinIni+20,nCol2,STR0002,oFont08N,2100,,,0)         	// "Exmo(s) Senhor(es): "
nLinAux    += 380

oRelDocFis :Say(nLinIni+340,nCol1+900,cTxtAssDig,oFont08N,2100,,,2)		

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 					// Box 2

nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol1,STR0003,oFont08N,2100,,,2)       			// "Nบ Documento"
oRelDocFis :Say(nLinAux,nCol4,STR0004,oFont08N,2100,,,2)            	// "Data"
oRelDocFis :Say(nLinAux,nCol5,STR0005,oFont08N,2100,,,2)      		// "Nบ Cliente"
oRelDocFis :Say(nLinAux,nCol6,STR0006,oFont08N,2100,,,2)    		// "Nบ Contribuinte"
oRelDocFis :Say(nLinAux,nCol8,STR0008,oFont08N,2100,,,2)    			// "Cond Pagamento"
oRelDocFis :Say(nLinAux,nCol9,STR0009,oFont08N,2100,,,2)   				// "Vencimento"
nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 					// Box 3
nLinAux    += 65

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 					// Box 4
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol3 ,PadC(STR0010,20),oFont08N,2100,,,0)    		// "C๓digo" 
oRelDocFis :Say(nLinAux,nCol10-30,PadC(STR0011,40),oFont08N,2100,,,0)      	// "Qtd
oRelDocFis :Say(nLinAux,nCol11,PadC(STR0012,80),oFont08N,2100,,,0) 			// "Descri็ใo"
oRelDocFis :Say(nLinAux,nCol12-60,PadC(STR0013,40),oFont08N,2100,,,0)   	// "Pre็o Unit"
oRelDocFis :Say(nLinAux,nCol13-60,PadC(STR0014,40),oFont08N,2100,,,0)	   	// "Desc.(%)"
oRelDocFis :Say(nLinAux,nCol14-60,PadC(STR0015,40),oFont08N,2100,,,0)      	// "Lํquido"
oRelDocFis :Say(nLinAux,nCol15-60,PadC(STR0016,40),oFont08N,2100,,,0)      	// "IVA"

If MV_PAR06 == 1
	oRelDocFis :Say(1500,nCol11+500,STR0017,oFont25N,2100,CLR_HGRAY,,2)	//##"FACTURA ANULADA"
EndIf

nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+1400,nColFin) 	  // Box 5
oRelDocFis :line(nLinAux,nCol10,nLinAux+1400,nCol10)     //coluna divisoria 1
oRelDocFis :line(nLinAux,nCol11,nLinAux+1400,nCol11)     //coluna divisoria 2
oRelDocFis :line(nLinAux,nCol12,nLinAux+1400,nCol12)     //coluna divisoria 3
oRelDocFis :line(nLinAux,nCol13,nLinAux+1400,nCol13)     //coluna divisoria 4
oRelDocFis :line(nLinAux,nCol14,nLinAux+1400,nCol14)     //coluna divisoria 5
oRelDocFis :line(nLinAux,nCol15,nLinAux+1400,nCol15)     //coluna divisoria 6
nLinAux    += 1405

oRelDocFis :Box(nLinAux,nColIni,nLinAux+500,nColIni+800) // Box 6

oRelDocFis:FillRect({nLinAux,nColIni+805,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+60,nColFin)  // Box 7

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona a serie utilizada pelo documento na tabela SFP ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
PosSerForm((Alias())->SERIE,(Alias())->ESPECIE)

cEspKey  :=IIF(Left((Alias())->ESPECIE,2)$"FT/ND/NC/VD/TV/TD/AA/DA/RP/RE/CS/LD/RA",Left((Alias())->ESPECIE,2),"FT")
cKeyCtrl := Alltrim(cEspKey)+Iif(SFP->FP_RESTBKP=="1","D ","M ")+AllTrim((Alias())->SERMAN)+"/"+AllTrim((Alias())->DOCMAN)

IF(SFP->FP_CAPACIT=="1" .And. ( SFP->FP_PROCMAN=="1" .or. SFP->FP_RESTBKP=="1") )
	cMsgNF  := STR0073 +" - "+ STR0074+"-"+cKeyCtrl 						// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"##"C๓pia do documento original" 
ElseIf (SFP->FP_CAPACIT=="1")
	cMsgNF  := STR0073 													// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"
ElseIf (SFP->FP_PROCMAN=="1" .or. SFP->FP_RESTBKP=="1" )
	cMsgNF  := STR0074+"-"+cKeyCtrl										//##"C๓pia do documento original" 
EndIf	

oRelDocFis :Say(nLinAux-60,nColIni+780,Upper(Iif(!Empty(cMsgNF),"** "+cMsgNF+" **","")),oFont08N,2100,,,0)	

nLinAux += 10

oRelDocFis :Say(nLinAux,nCol16+40,STR0068,oFont08N,2100,,,2)     					// "Iliquido"
oRelDocFis :Say(nLinAux,nCol17,STR0018,oFont08N,2100,,,2)  							// "Descontos"
oRelDocFis :Say(nLinAux,nCol18,STR0019,oFont08N,2100,,,2)   						// "Incid๊ncia"
oRelDocFis :Say(nLinAux,nCol19,STR0020,oFont08N,2100,,,2)    						// "Valor IVA"
oRelDocFis :Say(nLinAux,nCol20,STR0021,oFont08N,2100,,,2)          					// "Taxa"
oRelDocFis :Say(nLinAux,nCol21,STR0022,oFont08N,2100,,,2)  							// "Valor Total"


nLinAux    += 55
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+300,nColFin)  							// Box 8
nLinAux    += 310
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+60,nColFin)  							// Box 9
nLinAux    += 65
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+60,nColFin)  							// Box 10
nLinAux    += 5
oRelDocFis :Say(nLinAux,nCol22,STR0024,oFont10N,2100,,,2) 

nLinAux    += 70
oRelDocFis :Say(nLinAux,nColIni,STR0025,oFont10,2100,,,0)  							// "Ao abrigo do art. 36. no. 5, alinea f) do CIVA: Os artigos facturados foram colocados เ disposicao do adquirente na(s) data(s) do(s) documento(s) acima mencionado(s)"
nLinAux    += 50

//Alteracao da TOTVS EMEA em 21/03/2014

	oRelDocFis :Say(nLinAux,nColIni,STR0026,oFont10,2100,,,0)   						// "Reservamo-nos o direito de debitar juros de mora se as condies de pagamento no forem cumpridas (art.ผ. 102.ผ C—digo Comercial)"

//Fim da alteracao da TOTVS EMEA em 21/03/2014

nLinAux    += 60
oRelDocFis :Say(nLinAux,nColIni,STR0028,oFont10,2100,,,0)  	// "O valor deste documento ้ de: "
nLinAux    += 50
oRelDocFis :line(nLinAux,nColIni,nLinAux,nColFin)    						 //linha
nLinAux    += 30
If cDuplicado $ "Quadruplicado|Quintuplicado"
	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda,oFont10,2100,,,0)		
	oRelDocFis :Say(nLinAux,nColFin,STR0030,oFont10,2100,,,1)					// "TOTVS - Microsiga Protheus - www.totvs.com"
	nLinAux    += 40	
	oRelDocFis :Say(nLinAux,nCol18+450,UPPER(STR0091),oFont10N,2100,,,1)
Else
 	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda,oFont10,2100,,,0)		
	oRelDocFis :Say(nLinAux,nColFin,STR0030,oFont10,2100,,,1)					// "TOTVS - Microsiga Protheus - www.totvs.com"    
EndIf	

RestArea(aSaveArea)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRotina para criacao da(s) pergunta(s) no SX1. 			 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ  
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบParametrosณExpC: Pergunta							 				 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaSX1( cPergunta )
Local aSaveArea	:= GetArea()
Local nI		:= 0
Local nJ		:= 0
Local lSX1		:= .F.
Local aPergs	:= {}
Local aEstrut	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor	:= {}
Local aTam      := {}

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2",;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4",;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

aTam := TamSx3("F2_DOC")

/*
"Da Fatura ?"
"Ate Fatura ?"
"Da Serie ?"
"Ate Serie ?" 
"Nบ Dupl. ?"
"Somente Faturas Anuladas ?"
*/

Aadd(aPergs,{cPergunta,"01",STR0057,STR0057	,STR0057,"mv_ch1","C",aTam[1],aTam[2],1,"C","","mv_par01","","","","","",""	,"","","","",""	,"","","","","","","","","","","","","","","","S"})
Aadd(aPergs,{cPergunta,"02",STR0058,STR0058,STR0058,"mv_ch2","C",aTam[1],aTam[2],1,"C","","mv_par02","","","","","","","","","","","","","","","","","",""	,"","","","",""	,"","","","S"})

aTam := TamSx3("F2_SERIE")
Aadd(aPergs,{cPergunta,"03",STR0059	,STR0059,STR0059 ,"mv_ch3"	,"C",aTam[1],aTam[2],1,"C","","mv_par03","",""	,"","","","","","","","","","","","","","","","","","","","","","","","","S"})
Aadd(aPergs,{cPergunta,"04",STR0060,STR0060,STR0060,"mv_ch4","C",aTam[1],aTam[2],1,"C","","mv_par04","",""	,"","","","","","","","","","","","","","","","","","","","","","","","","S"})

Aadd(aPergs,{cPergunta,"05",STR0061	,STR0061,STR0061,"mv_ch5","N",1	,0,1,"G","","mv_par05","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})
Aadd(aPergs,{cPergunta,"06",STR0062,STR0062,STR0062,"mv_ch6","N",1,0,1,"C","","mv_par06","1-Sim","1-Sim","1-Sim","","","2-Nao","2-Nao","2-Nao","","","","","","","","","","","","","","","","","","","S"})

ProcRegua(Len(aPergs))
dbSelectArea("SX1")
dbSetOrder(1)
IF ! dbSeek(cPergunta)
	For nI:= 1 To Len(aPergs)
		If !Empty(aPergs[nI][1])
			If !dbSeek(aPergs[nI,1]+aPergs[nI,2])
				lSX1 := .T.
				RecLock("SX1",.T.)
				For nJ:=1 To Len(aPergs[nI])
					If !Empty(FieldName(FieldPos(aEstrut[nJ])))
						FieldPut(FieldPos(aEstrut[nJ]),aPergs[nI,nJ])
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
				IncProc(STR0031+ "...")
			EndIf
		EndIf
	Next nI
Endif

AHelpPor	:= {STR0032,STR0033,STR0034}	// "Informe o numero inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpSpa	:= {STR0032,STR0033,STR0034}	// "Informe o numero inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpEng	:= {STR0032,STR0033,STR0034}	// "Informe o numero inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."  


PutSX1Help("P." + cPergunta + "01.",aHelpPor,aHelpEng,aHelpSpa,.T.) 

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}
 
AHelpPor 	:= {STR0035,STR0036,STR0037}	// "Informe o numero final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpEng 	:= {STR0035,STR0036,STR0037}	// "Informe o numero final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpSpa 	:= {STR0035,STR0036,STR0037}	// "Informe o numero final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."

PutSX1Help("P." + cPergunta + "02.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}

AHelpPor	:= {STR0038,STR0039,STR0040}	// "Informe a serie inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpSpa	:= {STR0038,STR0039,STR0040}	// "Informe a serie inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpEng	:= {STR0038,STR0039,STR0040}	// "Informe a serie inicial da nota "/"fiscal para filtrar os dados "/"do relat๓rio."

PutSX1Help("P." + cPergunta + "03.",aHelpPor,aHelpEng,aHelpSpa,.T.)     

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}


AHelpPor 	:= {STR0041,STR0042,STR0043}	// "Informe a serie final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpEng 	:= {STR0041,STR0042,STR0043}	// "Informe a serie final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."
AHelpSpa 	:= {STR0041,STR0042,STR0043}	// "Informe a serie final da nota "/"fiscal para filtrar os dados "/"do relat๓rio."

PutSX1Help("P." + cPergunta + "04.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor 	:= {}
AHelpEng	:= {}
AHelpSpa 	:= {}

AHelpPor	:= {STR0044,STR0045,STR0046} 	//"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."
AHelpSpa 	:= {STR0044,STR0045,STR0046} 	//"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."
AHelpEng	:= {STR0044,STR0045,STR0046} 	//"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."

PutSX1Help("P." + cPergunta + "05.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}

AHelpPor 	:= {STR0047,STR0048,STR0049,STR0050}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."       
AHelpEng 	:= {STR0047,STR0048,STR0049,STR0050}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."   
AHelpSpa 	:= {STR0047,STR0048,STR0049,STR0050}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."   


PutSX1Help("P." + cPergunta + "06.",aHelpPor,aHelpEng,aHelpSpa,.T.)


AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

RestArea(aSaveArea)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662DVldP	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณValidacao do grupo de perguntas.							 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro / Falso		                             บฑฑ  
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662DVldP()

Local aSaveArea	:= GetArea()
Local lRet := .T.

If Empty(MV_PAR01) .And. Empty(MV_PAR02)
	lRet := .F.
	Help(" ",1,"NONFIN",,STR0051,1,0)	 	// "Nao indicado documento fiscal inicial e final. Para todos indicar '       ' e 'ZZZZZZZZ'",
ElseIf Empty(MV_PAR03) .And. Empty(MV_PAR04)
	lRet := .F.
	Help(" ",1,"NOSRIN",,STR0052,1,0) 		// "Nao indicado serie de documento fiscal inicial e final . Para todos indicar '       ' e 'ZZZZZZZZ'"
EndIf

RestArea(aSaveArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662DCabec บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Cabecalho.									 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro				                             บฑฑ  
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662DCabec()

Local aSaveArea	 := GetArea()
Local aDadosEmp  := {}
Local aAuxString := {}
Local nI		 := 0
Local nLinhaAux	 := nLinIni+100
Local cCapSoc    := GetNewPar("MV_CAPSOC","")
Local cMatCRC    := GetNewPar("MV_MATCRC","")
Local nPosCidade := At(  "/", cMatCRC )
Local cCidade	 := SubStr(cMatCRC,nPosCidade+1,Len(cMatCRC))	
Local cCRC		 := SubStr(cMatCRC,1,nPosCidade-1)	

aDadosEmp := R662DEmpr() //Dados da empresa

//Se o nome da empresa for maior que 43, entใo a String serแ quebrada e impressa em 2 LINHAS no maximo
If Len(aDadosEmp[1]) > 50
	aAuxString := R662DBrkStr(aDadosEmp[1],50,2)
	For nI := 1 To Len(aAuxString)
		oRelDocFis :Say(nLinhaAux,nColIni,aAuxString[nI],oFont08)								// Nome da Empresa
		nLinhaAux +=  30
	Next
Else
	oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[1],oFont08)									// Nome da Empresa
	nLinhaAux +=  30
EndIF
oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[2],oFont08) 										// Morada
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[3],oFont08) 										// Codigo Postal
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0053+aDadosEmp[4],oFont08)           						// "Contribuinte: "
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0054+aDadosEmp[5]+'  '+STR0055+aDadosEmp[6] ,oFont08)		// "Telefone: "/"Fax: "
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0056+": "+cCapSoc ,oFont08)		// "Capital Social" 
nLinhaAux +=  30                                    
oRelDocFis :Say(nLinhaAux,nColIni,STR0070+cCidade+" "+STR0071+": "+cCRC,oFont08)
RestArea(aSaveArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662DEmpr	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os dados da empresa posicionada					 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro				                             บฑฑ  
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662DEmpr()

Local aSaveArea	:= GetArea()
Local aDadosEmp	:= {}

DbSelectArea("SM0")
DbSetOrder(1)
DbSeek(cEmpAnt+cFilAnt)
Aadd(aDadosEmp,	Capital(ALLTRIM(SM0->M0_NOMECOM))) 							// Nome da Empresa
Aadd(aDadosEmp, Capital(SM0->(ALLTRIM(M0_ENDCOB)+' '+ALLTRIM(M0_BAIRCOB))) ) // Endere็o cobranca
Aadd(aDadosEmp, SM0->(M0_CEPCOB+' '+ Capital(ALLTRIM(M0_CIDCOB)))) 			// Codigo postal + Concelho cobranca
Aadd(aDadosEmp, SUBSTR(SM0->M0_CGC,1,9)) 							// Identifica็ใo Fiscal
Aadd(aDadosEmp, ALLTRIM(SM0->M0_TEL) ) 								// Telefone
Aadd(aDadosEmp, ALLTRIM(SM0->M0_FAX) ) 								// Fax

RestArea(aSaveArea)
Return aDadosEmp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR662DDados บAutor  ณVendas CRM          บ Data ณ  03/09/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria uma tabela temporaria para impressao da fatura.		   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                  บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpC: cAlias ( Tabela temporaria )		                   บฑฑ  
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบParametrosณExpC1: Tabela fisica temporaria.						       บฑฑ
ฑฑบ          ณExpC2: Indice fisico temporario.							   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662DDados(cArqTmp,cArqIdx)

Local aSaveArea		:= GetArea()
Local cQuery		:= ""
Local cArqTrb		:= ""
Local cChave		:= ""
Local cAliasSF2		:= IIF(MV_PAR06 == 1,RetSqlName("SF2")+"_CANC",RetSqlName("SF2"))
Local cAliasSD2		:= IIF(MV_PAR06 == 1,RetSqlName("SD2")+"_CANC",RetSqlName("SD2"))
Local cExpTransp	:= ""


#IFDEF TOP
	If TcSrvType() <> "AS/400"
		cArqTrb := GetNextAlias()
		
		cQuery := "SELECT SF2.F2_DOC DOCTO, SF2.F2_SERIE SERIE, SF2.F2_CLIENTE CLIENTE, SF2.F2_LOJA LOJA, SF2.F2_PREFIXO PREFIXO, SD2.D2_COD ARTIGO, "+Chr(13)+Chr(10)
		cQuery += "SD2.D2_ITEM ITEM, SD2.D2_QUANT QUANT, SD2.D2_PRUNIT PRECO, SD2.D2_TOTAL TOTAL, SD2.D2_DESC PERCDESC, SD2.D2_MENPAD MENPAD, SD2.D2_DESCON DESCONTO, "+Chr(13)+Chr(10)
		cQuery += "SD2.D2_ALQIMP1 IVA, SD2.D2_BASIMP1 BASEIVA, SD2.D2_VALIMP1 VALORIVA, SD2.D2_REMITO REMITO, SD2.D2_SERIREM SERIREM, SD2.D2_PEDIDO PEDIDO,SA1.A1_NOME NOME, SA1.A1_MUN MUNIC, SA1.A1_PAIS PAIS,  "+Chr(13)+Chr(10)
		cQuery += "SF2.F2_ESPECIE ESPECIE, SA1.A1_END MORADA, SA1.A1_COMPLEM COMPLEM, SA1.A1_CEP CODPOSTAL, SA1.A1_ESTADO CONCELHO, SA1.A1_LOCALI LOCALI, SA1.A1_CONTATO CONTATO, "+Chr(13)+Chr(10)

		//Alteracao da TOTVS EMEA em 21/03/2014 
		 
			cQuery += "SC5.C5_ENDCAR, SC5.C5_NENDCAR, SC5.C5_CBAICAR, SC5.C5_ENDDES, SC5.C5_NENDDES, SC5.C5_CBAIDES, "+Chr(13)+Chr(10)
		
  		//Fim da alteracao da TOTVS EMEA em 21/03/2014

		cQuery += "SF2.F2_EMISSAO EMISSAO, SF2.F2_EMIMAN EMIMAN, SA1.A1_CGC CONTRIBUIN, SA1.A1_BAIRRO FREG, SA1.A1_NEND NUMPOL, SB1.B1_DESC DESCR_ART, SB1.B1_PESO PESLIQPROD, SB1.B1_PESBRU PESBRUPROD, SC6.C6_PEDCLI PEDCLI, SC6.C6_ITEM ITEMPV, SF2.F2_HASH HASH, SF2.F2_SERMAN SERMAN, SF2.F2_DOCMAN DOCMAN, "
		cQuery += "SC6.C6_DESCRI DESCRI, SC5.C5_MENPAD C5MENPAD, SC5.C5_MENNOTA MENNOTA, SC5.C5_TPFRETE TPFRET, SC5.C5_DESC1 DESC1, SC5.C5_DESC2 DESC2, SC5.C5_DESC3 DESC3, SC5.C5_DESC4 DESC4,SD2.D2_LOTECTL D2_LOTECTL, SD2.D2_DTVALID D2_DTVALID,SD2.D2_NUMLOTE D2_NUMLOTE, "
		cQuery += "SF2.F2_TRANSP TRANSP, SF2.F2_MOEDA MOEDA, SF2.F2_TXMOEDA TXMOEDA,SF2.R_E_C_N_O_ REGSF2, "+Chr(13)+Chr(10)
		cQuery += "SF2.F2_CHAPA CHAPA, SF2.F2_LOCCARG LOCCARG, SF2.F2_LOCDESC LOCDESC, SF2.F2_DTSAIDA DTSAIDA, SF2.F2_HORA HORA, SF2.F2_MUNCARG MUNCARG, SF2.F2_CEPCARG CEPCARG, SF2.F2_MUNDESC MUNDESC, SF2.F2_CEPDESC CEPDESC, SC5.C5_DTSAIDA C5DTSAIDA,SC5.C5_HORA C5HORA, "+Chr(13)+Chr(10)
		cQuery += "( SELECT SE4.E4_DESCRI  "+Chr(13)+Chr(10)
		cQuery += "FROM "+RetSqlName("SE4") +" SE4 "+Chr(13)+Chr(10)
		cQuery += "WHERE SE4.D_E_L_E_T_ = ' '  "+Chr(13)+Chr(10)
		cQuery += "AND SE4.E4_FILIAL = '"+xFilial("SE4")+"'"+Chr(13)+Chr(10)
		cQuery += "AND SE4.E4_CODIGO = SF2.F2_COND ) CONDPAG  "+Chr(13)+Chr(10)
		cQuery += "FROM "+cAliasSF2+" SF2 JOIN "+cAliasSD2+" SD2 "+Chr(13)+Chr(10)
		cQuery += "ON ( SD2.D2_FILIAL = SF2.F2_FILIAL AND SD2.D2_DOC = SF2.F2_DOC "+Chr(13)+Chr(10)
		cQuery += "AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "+Chr(13)+Chr(10)
		cQuery += "AND SD2.D2_LOJA = SF2.F2_LOJA AND SD2.D_E_L_E_T_ = ' ' ) "+Chr(13)+Chr(10)
		cQuery += "JOIN "+RetSqlName("SA1")+" SA1 ON ( SA1.A1_FILIAL = '"+xFilial("SA1")+"' "+Chr(13)+Chr(10)
		cQuery += "AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA AND SA1.D_E_L_E_T_ = ' ' ) "+Chr(13)+Chr(10)
		cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON ( SB1.B1_FILIAL = '"+xFilial("SB1")+"' "+Chr(13)+Chr(10)
		cQuery += "AND SB1.B1_COD = SD2.D2_COD AND SB1.D_E_L_E_T_ = ' ' ) " +Chr(13)+Chr(10)
		cQuery += "LEFT JOIN "+RetSqlName("SC6")+" SC6 ON ( SC6.C6_FILIAL = '"+xFilial("SC6")+"' "+Chr(13)+Chr(10)
		cQuery += "AND SC6.C6_NUM = SD2.D2_PEDIDO AND SC6.C6_ITEM = SD2.D2_ITEMPV AND SC6.D_E_L_E_T_ = ' ' ) " +Chr(13)+Chr(10)
		cQuery += "LEFT JOIN "+RetSqlName("SC5")+" SC5 ON (SC5.C5_FILIAL = '"+xFilial("SC5")+"' AND SC5.C5_NUM = SD2.D2_PEDIDO AND SC6.D_E_L_E_T_ = ' ' ) " +Chr(13)+Chr(10)
		cQuery += "WHERE SF2.F2_FILIAL = '"+xFilial("SF2")+"' "+Chr(13)+Chr(10)
		cQuery += "AND SF2.F2_DOC BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
		cQuery += "AND SF2.F2_SERIE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "+Chr(13)+Chr(10)
		cQuery += "AND SF2.F2_TIPODOC = '01' "+Chr(13)+Chr(10)	
		cQuery += "AND F2_FIMP <> '1' "+Chr(13)+Chr(10)
		cQuery += "AND SF2.D_E_L_E_T_ = ' ' "+Chr(13)+Chr(10)
		cQuery += "ORDER BY DOCTO, SERIE, CLIENTE, LOJA, ITEM "+Chr(13)+Chr(10)
	
		cQuery := ChangeQuery(cQuery) 
		
		IIF(Select(cArqTrb) > 0,(cArqTrb)->(DbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqTrb,.T.,.F.)
		
		cArqTmp := CriaTrab(Nil,.F.)
		COPY TO &cArqTmp
		IIF(Select(cArqTrb) > 0,(cArqTrb)->(DbCloseArea()),Nil)
		DbUseArea(.T.,,cArqTmp,cArqTrb,.F.,.F.)
		cArqIdx := cArqTmp+OrdBagExt()
		cChave	:= "DOCTO+SERIE+CLIENTE+LOJA+ITEM"
		DBCreateIndex(cArqIdx,cChave,{ || &cChave },.T.)
		cArqTmp := cArqTmp+GetDbExtension()
	EndIf
	
#ENDIF

RestArea(aSaveArea)
Return(cArqTrb)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR662DBrkStrบAutor  ณVendas CRM          บ Data ณ  03/09/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz quebra de linha caso o tamanho do nome da empresa for    บฑฑ
ฑฑบ          ณmaior que 43.		  										   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                  บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpA: Nome da empresa com quebra.				               บฑฑ  
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบParametrosณExpC1: Nome da empresa 						      		   บฑฑ
ฑฑบ          ณExpN2: Tamanho											   บฑฑ   
ฑฑบ          ณExpN3: Numero de linhas									   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662DBrkStr(cStr,nTam,nLin) 

Local cTexto	:= ""
Local nPos		:= 0
Local nX		:= 0
Local aRet		:= {}
Local aPalavras	:= {}

Default cStr	:= ""
Default nTam	:= 0
Default nLin	:= 0

If !Empty(cStr)
	cTexto := Alltrim(cStr)
	nPos := AT(" ",cTexto)
	While nPos > 0
		Aadd(aPalavras,Substr(cTexto,1,nPos-1))
		cTexto := Substr(cTexto,nPos + 1)
		nPos := AT(" ",cTexto)
	Enddo
	Aadd(aPalavras,Alltrim(cTexto))
Endif
If nTam > 0
	nX := 1
	cTexto := ""
	While nX <= Len(aPalavras)
		If (Len(cTexto) + Len(aPalavras[nX])) <= nTam
			cTexto += aPalavras[nX]
			cTexto += " "
			nX++
		Else
			If !Empty(cTexto)
				Aadd(aRet,Alltrim(cTexto))
				cTexto := ""
			Else
				Aadd(aRet,aPalavras[nX])
				nX++
			Endif
		Endif
	Enddo
	If !Empty(cTexto)
		Aadd(aRet,cTexto)
	Endif
Else
	aRet := AClone(aPalavras)
Endif
If nLin > 0
	If Len(aRet) < nLin
		For nX := 1 To (nLin - Len(aRet))
			Aadd(aRet," ")
		Next
	Else
		If Len(aRet) > nLin
			aRet := Asize(aRet,nLin)
		Endif
	Endif
Endif

Return( aRet )




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณAtuFlagImp   ณ Autor ณ Marco Aurelio - Mano    ณ Data ณ07/02/12  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณAtualiza flag de impressao de Nota Fiscal                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณAtuFlagImp(ExpN1)                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpN1 = Numero do registro da tabela                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณSAFT-PT - Portugal                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/          
Static Function AtuFlagImp(nReg,cDtSaida,cHrSaida)
Local aArea     := GetArea()		// Salva araea atual para posterior restauracao
Local cQuery    := ""				// Auxiliar para execucao de query
Local lRet      := .T.				// Conteudo de retorno

If MV_PAR06 == 2

	SF2->(dbGoTo(nReg))
	SF2->(RecLock("SF2",.F.))
	SF2->F2_FIMP := "1"
	SF2->(MsUnLock())
	                 
	SF2->(dbGoTo(nReg))
	SF2->(RecLock("SF2",.F.))
   	SF2->F2_HORASAI := cHrSaida
	SF2->F2_DTSAIDA := Stod(cDtSaida)
	SF2->(MsUnLock())
	

Else

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta query para atualizacao do flag de impressao de notas canceladas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "UPDATE "
	cQuery += RetSqlName("SF2")+"_CANC SET F2_FIMP = 1 "	
	cQuery += " "	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCondicoes para filtro ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery += "WHERE R_E_C_N_O_ = "+cValToChar(nReg)

	If TcSqlExec(cQuery) <> 0
		Aviso(STR0088,STR0089,{"OK"}) //##Aten็ใo##Falha na tentativa de inserir dados na tabela espelho
		lRet := .F.
	EndIf     
	
EndIf

RestArea(aArea)

Return(lRet)

