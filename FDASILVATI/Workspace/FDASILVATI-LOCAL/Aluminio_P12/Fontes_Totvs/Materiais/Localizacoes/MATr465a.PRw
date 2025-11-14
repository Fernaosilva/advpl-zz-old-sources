#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR465A.CH"

                                       		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณMATR465A 	 บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณNota de Cr้dito de Cliente		 						 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATR465A()
Local aSaveArea	 := GetArea()
Local cPerg		 := "MTR465A"
Local nInd		 := 0
Local cArqTemp  := GetNextAlias() 
Local cLocNF	 := "\"+StrTran(GetNewPar("MV_LOCNF",""),"\","")+"\"
Private aDesCab	:= {STR0075,STR0076,STR0077,STR0078,STR0079,STR0080} 	//##'Original'##'Duplicado'##'Triplicado'##'Quadriplicado'##"Quintuplicado"##'Nao definido'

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

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros de perguntas para o relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//| mv_par01 - Da Nota Fiscal?       	      |
//| mv_par02 - Ate a Nota Fiscal?             |
//| mv_par03 - Da Serie?                      |
//| mv_par04 - Ate Serie?                     |
//| mv_par05 - Nr. de duplicados              |
//| mv_par06 - "Notas de Cr้dito Anuladas?"   |     
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CriaSx1(cPerg)

If Pergunte(cPerg,.T.)
	
	oRelDocFis:= tNewMsprinter():New(STR0001+" - "+DtoC(dDataBase))  // "Factura"
	oRelDocFis:SetPortrait()
	If MV_PAR05 > 4
		MsgAlert(STR0087) //##"Informar o n๚mero de c๓pias menor que 5"
		Return
	EndIf		

	If R465AVldP()
	
		R465AImp(cLocNF)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSalva imagens das NFs quando estiver processando notas normais ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If MV_PAR06 == 2

			//Metodo SaveAllAsJEPg tem que ser antes do PreView, caso contrแrio nใo salva o Logo.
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
		
		oRelDocFis:Preview()
		
	EndIf
Endif

RestArea(aSaveArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR465AImp 	 บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao da Nota de Cr้dito								 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณSintaxe   ณR465AImp(ExpC1)                                            ณฑฑ            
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
Static Function R465AImp(cLocNF)
Local aSaveArea	 := GetArea()
Local cDoc       := ""
Local cSerie     := ""  
Local cCliFor    := ""
Local cLoja      := ""
Local cFormul    := ""
Local cLabelMsg  := ""
Local cArqTemp	 := "" 
Local cVencTit   := ""
Local cArqTmp	 := ""
Local cArqIdx	 := ""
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
Local nRegSF1    := 0   
Local nPagDoc    := 0  
Local nItensPag  := 0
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
Local cNFOri	 := ""
Local cSERIOri	 := ""
Local cPedido	 := ""
Local lRef		 := .F.
Local nValIncid  := 0
Local cDocOri    := ""
Local dEmissao	:= CTOD("") 
Local cContrib	:= " "
Local cContribNulo := Replicate("#",Len(SA1->A1_CGC)) 
Local cTxtLote  := " " 
Local cSeqNF       := ""

Private oFont06		:= TFont():New("Arial",6,6,,.F.,,,,.T.,.F.)
Private oFont08	 := TFont():New("Arial",8,8,,.F.,,,,.T.,.F.)
Private oFont10	 := TFont():New("Arial",8.5,8.5,,.F.,,,,.T.,.F.)
Private oFont06n	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private oFont07n	:= TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
Private oFont10n := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont08n := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Private oFont25N := TFont():New("Arial",25,25,,.T.,,,,.T.,.F.)
Private oBrR 	 := TBrush():New(,RGB(228,224,224),,)		//mesma cor usada no bitmap SOMBRA250.bmp
Private nLinDir	 := 0
Private nLinAlt	 := 0

cArqTemp := R465ADados(@cArqTmp,@cArqIdx)

DbSelectArea(cArqTemp)
DBSetIndex(cArqIdx)

(cArqTemp)->(dbGoTop())
While !((cArqTemp)->(Eof()))
	
	nPosDoc   := (cArqTemp)->(RECNO())
    cSeqNF := " "  
	
	For nCopias := 0 to MV_PAR05  
	
		(cArqTemp)->(dbGoTo(nPosDoc))
		
		cDoc     := (cArqTemp)->DOCTO
		cSerie   := (cArqTemp)->SERIE 
		cEspecie := (cArqTemp)->ESPECIE  
		cCliFor  := (cArqTemp)->CLIENTE
		cLoja    := (cArqTemp)->LOJA
		cFormul  := (cArqTemp)->FORMUL
		nMoeda	 := (cArqTemp)->MOEDA
		nTxMoeda := (cArqTemp)->TXMOEDA
		cNFOri	 := (cArqTemp)->NFORI
		cSERIEOri:= (cArqTemp)->SERIEORI 	
		nLinha   := nLinIni
		lPrtCli  := .t.
		aTotDoc  := {}
		nTotLiqu := 0
		nTotDesc := 0
		nTotInci := 0
		nTotIVA	 := 0
		nTotTot	 := 0
		nItensPag:= 0
		cChaveRem:= " "
		
		If nCopias == 0 
			nPagDoc:=0  
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPosiciona na tabela SFP	ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		PosSerForm(cSerie,cEspecie)
		
		While (cArqTemp)->( !Eof() .and. cDoc == DOCTO .and. cSerie == SERIE .and. cCliFor == Cliente .and. loja == cLoja .And. Formul == cFormul)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPosiciona SF1 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู            
			If nPagDoc == 0 .and. nItensPag == 0
			    nRegSF1 := (cArqTemp)->REGSF1
			EndIf
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImpressao dos dados do cliente/fornecedor ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If lPrtCli
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณmonta o layout do cabe็alho e colunas do relatorio ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
				R465ALayout(aDesCab[nCopias+1])
				R465ACabec()
				
				cVencTit := POSICIONE("SE1",1,xFilial("SE1")+(cArqTemp)->PREFIXO+(cArqTemp)->DOCTO,"E1_VENCTO")
				cPedido  := POSICIONE("SC6",4,xFilial("SC6")+cNFOri+cSerieOri,"C6_NUM")
				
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
				nLinha += 100
				lPrtCli := .f.        
				nRegSF1 := (cArqTemp)->REGSF1
			EndIf 
			
			//Quebra de Pagina //
         If nLinha > 2100  
				

            cSeqNF := Iif(Empty(cSeqNF),"1",cSeqNF)
				lPrtCli  :=.t.
				nItensPag:=0   
				nLinha   := nLinIni
				oRelDocFis:EndPage() 
				
				SF1->(dbGoTo(nRegSF1))
				cArqNF :=    cLocNF+EliminaCaracEsp(AllTrim(SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_FORMUL+F1_TIPODOC+aDesCab[nCopias+1]+cSeqNF+".JPG")))
            cSeqNF := Soma1(cSeqNF)
				
				Aadd(aArqNF,cArqNF)	
				nPagDoc++  //Numero de Paginas do Documento
				Loop
			EndIf
			
			nLinha += 30
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDestaca quebra de itens pelo documento de origem ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If !Empty((cArqTemp)->NFORI)
				lRef := .F.
				
				If cChaveRem <> (cArqTemp)->NFORI+(cArqTemp)->SERIEORI
					cDocOri := (cArqTemp)->NFORI + (cArqTemp)->SERIEORI	
					cChaveRem := (cArqTemp)->NFORI + (cArqTemp)->SERIEORI     
					SF2->(DbSetOrder(1))
					If SF2->(DbSeek(xFilial("SF2")+(cArqTemp)->NFORI + (cArqTemp)->SERIEORI + (cArqTemp)->CLIENTE + (cArqTemp)->LOJA))

						If SF2->F2_TIPODOC $ "55|50"
							If Empty(SF2->F2_DOCMAN)
								cDocOri := IIF(SF2->F2_TIPODOC == "55",STR0063,STR0064)+AllTrim((cArqTemp)->SERIEORI)+"/"+(cArqTemp)->NFORI+" de "+SubStr(DTOS(SF2->F2_EMISSAO),1,4)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),5,2)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),7,2)	//##"GR: " "##"GT: "
							Else
								cDocOri := IIF(SF2->F2_TIPODOC == "55",STR0063,STR0064)+AllTrim(SF2->F2_SERMAN)+"/"+AllTrim(SF2->F2_DOCMAN)+" de "+SubStr(DTOS(SF2->F2_EMIMAN),1,4)+"-"+SubStr(DTOS(SF2->F2_EMIMAN),5,2)+"-"+SubStr(DTOS(SF2->F2_EMIMAN),7,2) 		//##"GR: " "##"GT: "
							EndIf    
							
						ElseIf SF2->F2_TIPODOC == "01"
							If Empty(SF2->F2_DOCMAN)
								cDocOri := STR0065+AllTrim((cArqTemp)->SERIEORI)+"/"+(cArqTemp)->NFORI+" de "+SubStr(DTOS(SF2->F2_EMISSAO),1,4)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),5,2)+"-"+SubStr(DTOS(SF2->F2_EMISSAO),7,2) 	//##"FT: "
							Else
								cDocOri := STR0065+AllTrim(SF2->F2_SERMAN)+"/"+AllTrim(SF2->F2_DOCMAN)+" de "+SubStr(DTOS(SF2->F2_EMIMAN),1,4)+"-"+SubStr(DTOS(SF2->F2_EMIMAN),5,2)+"-"+SubStr(DTOS(SF2->F2_EMIMAN),7,2) 	//##"FT: "
							EndIf      
							
						EndIf	

					Else
						SF1->(DbSetOrder(1))
						If SF1->(DbSeek(xFilial("SF1")+(cArqTemp)->NFORI + (cArqTemp)->SERIEORI + (cArqTemp)->CLIENTE + (cArqTemp)->LOJA))
							If SF1->F1_TIPODOC == "51"
								If Empty(SF1->F1_DOCMAN)
									cDocOri := STR0074+AllTrim((cArqTemp)->SERIEORI)+"/"+(cArqTemp)->NFORI+" de "+SubStr(DTOS(SF1->F1_EMISSAO),1,4)+"-"+SubStr(DTOS(SF1->F1_EMISSAO),5,2)+"-"+SubStr(DTOS(SF1->F1_EMISSAO),7,2)	//##"GD: " 
								Else
									cDocOri := STR0074+AllTrim(SF1->F1_SERMAN)+"/"+AllTrim(SF1->F1_DOCMAN)+" de "+SubStr(DTOS(SF1->F1_EMIMAN),1,4)+"-"+SubStr(DTOS(SF1->F1_EMIMAN),5,2)+"-"+SubStr(DTOS(SF1->F1_EMIMAN),7,2) 	//##"GD: " 
								EndIf    
							EndIf 
						EndIf			
					EndIf                        
					
					If !Empty(cDocOri)
				  		nLinha += 10
						oRelDocFis :Say(nLinha+2,nCol11+10,cDocOri,oFont08N,2100,,,0) 	//##"FT: "##"VD: "
						lRef := .T.  
					EndIf
					
				EndIf
							
				If lRef
					nLinha += 30
					nItensPag++
				EndIf	
			EndIf
			                                        
			oRelDocFis :Say(nLinha,nCol1-180,(cArqTemp)->ARTIGO,oFont08N,2100,,,0) 										// codigo do artigo
			oRelDocFis :Say(nLinha,nCol10+50,Transform((cArqTemp)->QUANT, PesqPict("SD1","D1_QUANT")),oFont08N,2100,,,0) 			// quantidade
			oRelDocFis :Say(nLinha,nCol11+10,(cArqTemp)->(IIF(!Empty(ARTCLI),ARTCLI,DESCR_ART)),oFont08N,2100,,,0) 		// descricao
			If !Empty((cArqTemp)->D1_LOTECTL)
				nLinha += 40  				   		// Lote
				cTxtLote := 	STR0084 + " " + AllTrim((cArqTemp)->D1_LOTECTL)+ " "+;
									Iif(!Empty((cArqTemp)->D1_NUMLOTE),STR0086+" "+AllTrim((cArqTemp)->D1_NUMLOTE)+ " "," ") +;
									STR0085+" "+SubSTR(D1_DTVALID,1,4)+"-"+SubSTR(D1_DTVALID,5,2)+"-"+SubSTR(D1_DTVALID,7,2)
					oRelDocFis :Say(nLinha,nCol11+10,cTxtLote,oFont06,2100,,,0)					 
				  	
			EndIf 
			oRelDocFis :Say(nLinha,nCol12+30,Transform((cArqTemp)->PRECO, PesqPict("SD1","D1_VUNIT")),oFont08N,2100,,,0)	    // preco unitario
			oRelDocFis :Say(nLinha,nCol13+50,Transform((cArqTemp)->PERCDESC, PesqPict("SD1","D1_DESC")),oFont08N,2100,,,0) 			// desconto
			oRelDocFis :Say(nLinha,nCol14+20,Transform((cArqTemp)->TOTAL-(cArqTemp)->D1_VALDESC,PesqPict("SD1","D1_VALDESC")),oFont08N,2100,,,0) 	// valor liquido
			oRelDocFis :Say(nLinha,nCol15+50,Transform((cArqTemp)->IVA, '@e 999.99%'),oFont08N,2100,,,0) 			// IVA
			
			//Adicionado tratamento para mensagens de isen็ใo
			If !Empty((cArqTemp)->MENPAD)
				nItensPag++                               
				cMenPad := &(POSICIONE("SM4",1,xFilial("SM4")+(cArqTemp)->MENPAD,"M4_FORMULA"))          
				
				If Len(AllTrim(cMenPad)) > 45        
					nTamMsg := IIF( ( ( Len( AllTrim(cMenPad) ) / 45 ) - Int( ( Len( AllTrim(cMenPad) ) / 45 ) ) ) <> 0,Int( ( Len( AllTrim(cMenPad) ) / 45 ) )+1,Int( ( Len( AllTrim(cMenPad) ) / 45 ) ))
					For nMenPad:=1 To nTamMsg
						nLinha += 30
						oRelDocFis :Say(nLinha,nCol11+30,MemoLine(cMenPad,45,nMenPad),oFont08,2100,,,0)
						nItensPag++ 
					Next	
				Else
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol11+30,cMenPad,oFont08,2100,,,0)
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
			nPosicao  :=  Ascan( aTotDoc, { |x| x[5] == (cArqTemp)->IVA } )
			nValIncid := Iif(!Empty((cArqTemp)->MENPAD),(cArqTemp)->TOTAL - (cArqTemp)->D1_VALDESC,(cArqTemp)->BASEIVA)
			
			If nPosicao == 0
				AADD( aTotDoc, {(cArqTemp)->TOTAL, (cArqTemp)->D1_VALDESC, nValIncid, (cArqTemp)->VALORIVA, (cArqTemp)->IVA, (cArqTemp)->(nValIncid+VALORIVA)  }  )
			Else
				aTotDoc[nPosicao][1] += (cArqTemp)->TOTAL
				aTotDoc[nPosicao][2] += (cArqTemp)->D1_VALDESC
				aTotDoc[nPosicao][3] += nValIncid
				aTotDoc[nPosicao][4] += (cArqTemp)->VALORIVA
				aTotDoc[nPosicao][6] += (cArqTemp)->(nValIncid+VALORIVA) // se a base do iva ้ igual ao valor da mercadoria, entao ้ iva acrescentado, senใo ้ iva incluido
			EndIf
			nItensPag++
			
			(cArqTemp)->(dbSkip())   
		EndDo
				
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPara apresentar valores do cambio utilizado caso a fatura gerada nao seja da moeda 1 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If nMoeda > 1
			nLinha := 2310              
			oRelDocFis :Say(nLinha,nCol1-100,STR0088+"1 "+AllTrim(GetMV( "MV_MOEDA"+AllTrim( Str( nMoeda ) ) ) )+" = "+AllTrim(Str(nTxMoeda))+" "+AllTrim(GetMV("MV_MOEDA1")),oFont08N,2100,,,0) //##"Cambio: "
		EndIf	

		nLinha := 2400
		For _i := 1 to Len(aTotDoc)
			oRelDocFis :Say(nLinha,nCol16-40,Transform(aTotDoc[_i][1], PesqPict("SD1","D1_TOTAL")),oFont08N,2100,,,0) // valor liquido acumulado
			oRelDocFis :Say(nLinha,nCol17-70,Transform(aTotDoc[_i][2], PesqPict("SD1","D1_VALDESC")),oFont08N,2100,,,0) // valor desconto acumulado
			oRelDocFis :Say(nLinha,nCol18-80,Transform(aTotDoc[_i][3], PesqPict("SD1","D1_BASIMP1")),oFont08N,2100,,,0) // base de imposto acumulado
			oRelDocFis :Say(nLinha,nCol19-70,Transform(aTotDoc[_i][4], PesqPict("SD1","D1_VALIMP1")),oFont08N,2100,,,0) // valor imposto acumulado
			oRelDocFis :Say(nLinha,nCol20-30,Transform(aTotDoc[_i][5],'@E 999.99%'),oFont08N,2100,,,0) // taxa imposto
			oRelDocFis :Say(nLinha,nCol21-78,Transform(aTotDoc[_i][6], PesqPict("SD1","D1_TOTAL")),oFont08N,2100,,,0) // valor total acumulado

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAcumuladores ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			nTotLiqu += aTotDoc[_i][1]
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
		oRelDocFis :Say(nLinha,nCol19-70,Transform(nTotIVA,PesqPict("SD1","D1_VALIMP1")),oFont08N,2100,,,0) // valor imposto acumulado
		nLinha += 70
		oRelDocFis :Say(nLinha,nCol21-115,Transform(nTotTot,PesqPict("SD1","D1_TOTAL"))+" "+AllTrim(GetMV("MV_SIMB"+AllTrim(Str(nMoeda)))),oFont08N,2100,,,0) //  valor total acumulado
		
		nLinha += 150
		oRelDocFis :Say(nLinha,nCol24+100,EXTENSO(nTotTot,.F.,nMoeda),oFont08N,2100,,,0) //  valor total acumulado
		
		oRelDocFis:EndPage()
		
		If nCopias == 0
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualizao flag de impressao da NF ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If MV_PAR06 == 2
				SF1->(dbGoTo(nRegSF1))
				SF1->(RecLock("SF1",.F.))
				SF1->F1_IMP := "1"
				SF1->(MsUnLock())
			EndIf
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera array com os nomes das imagems das NFs a serem gravadas ao final do processamento ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
      cArqNF := cLocNF+EliminaCaracEsp(AllTrim(SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_FORMUL+F1_TIPODOC+aDesCab[nCopias+1]+cSeqNF+".JPG")))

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
ฑฑบPrograma  ณR465ALayout บAutor  ณTOTVS	           บ Data ณ  01/02/12 บฑฑ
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
Static Function R465ALayout(cDuplicado)

Local aSaveArea	 := GetArea()
Local nLinAux    := nLinIni
Local cDGCI      := GetNewPar("MV_NUMDGCI","0")
Local cCplTxt    := Substr((Alias())->HASH,1,1)+Substr((Alias())->HASH,11,1)+Substr((Alias())->HASH,21,1)+Substr((Alias())->HASH,31,1)+"-"
Local cTxtRoda   := "DO - MATR465A - "
Local cTxtAssDig := cCplTxt+STR0029+"nบ "+cDGCI+"/AT " //##"Processado por programa certificado "
Local cFileLogo	 := GetSrvProfString('Startpath','')+'\LGDOCFAT.BMP'
Local cMsgNF	 := ""

oRelDocFis :STARTPAGE()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImpressao do LOGO ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
oRelDocFis :SayBitmap(50,100,cFileLogo,400,350)               		      // Logo da Empresa
oRelDocFis :Say(100,1700,STR0001+' ( '+cDuplicado+' ) ',oFont16N,2100,,,2)  // "Nota de Cr้dito ( original )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabe็alho do relatorio ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
oRelDocFis :Box(nLinIni,nColFin-1200,nLinIni+300,nColFin)     // Box 1
oRelDocFis :Say(nLinIni+20,nCol2,STR0002,oFont08N,2100,,,0)  // "Exmo(s) Senhor(es): "
nLinAux    += 380

oRelDocFis :Say(nLinIni+340,nCol1+900,cTxtAssDig,oFont08N,2100,,,2)		

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 2                 	
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol1,STR0003,oFont08N,2100,,,2)       					// "Nบ Documento"
oRelDocFis :Say(nLinAux,nCol4,STR0004,oFont08N,2100,,,2)             			// "Data"
oRelDocFis :Say(nLinAux,nCol5,STR0005,oFont08N,2100,,,2)      				// "Nบ Cliente"
oRelDocFis :Say(nLinAux,nCol6,STR0006,oFont08N,2100,,,2)    				// "Nบ Contribuinte"
oRelDocFis :Say(nLinAux,nCol8,STR0008,oFont08N,2100,,,2)    				// "Condi็๕es Vendas"
oRelDocFis :Say(nLinAux,nCol9,STR0009,oFont08N,2100,,,2)   						// "Vencimento"
nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 3
nLinAux    += 65

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 4
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol3 ,PadC(STR0010,20),oFont08N,2100,,,0)    		// "C๓digo" 
oRelDocFis :Say(nLinAux,nCol10,PadC(STR0011,40),oFont08N,2100,,,0)        	// "Qtd
oRelDocFis :Say(nLinAux,nCol11,PadC(STR0012,80),oFont08N,2100,,,0) 		// "Descri็ใo"
oRelDocFis :Say(nLinAux,nCol12,PadC(STR0013,40),oFont08N,2100,,,0)   		// "Pre็o Unit"
oRelDocFis :Say(nLinAux,nCol13,PadC(STR0014,40),oFont08N,2100,,,0)    		// "Desc.(%)"
oRelDocFis :Say(nLinAux,nCol14,PadC(STR0015,40),oFont08N,2100,,,0)       	// "Lํquido"
oRelDocFis :Say(nLinAux,nCol15,PadC(STR0016,40),oFont08N,2100,,,0)      	// "IVA"

If MV_PAR06 == 1
	oRelDocFis :Say(1500,nCol11+500,STR0017,oFont25N,2100,CLR_HGRAY,,2)   	// "NOTA ANULADA"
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
	cMsgNF  := STR0072 +" - "+ STR0073+"-"+cKeyCtrl 						// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"##"C๓pia do documento original-FTM abc/0001" 
ElseIf (SFP->FP_CAPACIT=="1")
	cMsgNF  := STR0072 														// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"
ElseIf (SFP->FP_PROCMAN=="1" .or. SFP->FP_RESTBKP=="1" )
	cMsgNF  := STR0073+"-"+cKeyCtrl											//##"C๓pia do documento original" 
EndIf

oRelDocFis :Say(nLinAux-60,nColIni+780,Iif(!Empty(cMsgNF),"** "+Upper(cMsgNF)+" **",""),oFont08N,2100,,,0)	

nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol16+40,STR0068,oFont08N,2100,,,2)     			// "Iliquido"
oRelDocFis :Say(nLinAux,nCol17,STR0018,oFont08N,2100,,,2)  					// "Descontos"
oRelDocFis :Say(nLinAux,nCol18,STR0019,oFont08N,2100,,,2)   				// "Incid๊ncia"
oRelDocFis :Say(nLinAux,nCol19,STR0020,oFont08N,2100,,,2)    				// "Valor IVA"
oRelDocFis :Say(nLinAux,nCol20,STR0021,oFont08N,2100,,,2)          			// "Taxa"
oRelDocFis :Say(nLinAux,nCol21,STR0022,oFont08N,2100,,,2)  					// "Valor Total"


nLinAux    += 55
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+300,nColFin)  // Box 8
nLinAux    += 310
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+60,nColFin)  // Box 9
oRelDocFis :line(nLinAux,nColIni+200,nLinAux,700)     //linha
oRelDocFis :Say(nLinAux+3,nColIni+365,STR0023,oFont10,2100,,,0)      // "Rubrica"
nLinAux    += 65
oRelDocFis :Box(nLinAux,nColIni+805,nLinAux+60,nColFin)  // Box 10
nLinAux    += 5
oRelDocFis :Say(nLinAux,nCol22,STR0024,oFont10N,2100,,,2) 

nLinAux    += 70
oRelDocFis :Say(nLinAux,nColIni,STR0025,oFont10,2100,,,0) 	// "Ao abrigo do art. 36. no. 5, alinea f) do CIVA: Os artigos facturados foram colocados เ disposicao do adquirente na(s) data(s) do(s) documento(s) acima mencionado(s)"
nLinAux    += 50
oRelDocFis :Say(nLinAux,nColIni,STR0026,oFont10,2100,,,0)   // "Reservamo-nos o direito de debitar encargos financeiros se as condi็๕es de pagamento nใo forem cumpridas (Portaria 807-UI/83)"
nLinAux    += 40
oRelDocFis :Say(nLinAux,nColIni,STR0028,oFont10,2100,,,0)  	// "O valor deste documento ้ de: "
nLinAux    += 50
oRelDocFis :line(nLinAux,nColIni,nLinAux,nColFin)    						 //linha
nLinAux    += 30
If cDuplicado $ "Quadriplicado|Quintuplicado"
	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda+cDuplicado,oFont10,2100,,,0)		
	oRelDocFis :Say(nLinAux,nColFin,STR0030,oFont10,2100,,,1)					// "TOTVS - Microsiga Protheus - www.totvs.com"
	nLinAux    += 40
	oRelDocFis :Say(nLinAux,nCol18+450,UPPER(STR0083),oFont10N,2100,,,1)      
Else
	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda+cDuplicado,oFont10,2100,,,0)		
	oRelDocFis :Say(nLinAux,nColFin,STR0030,oFont10,2100,,,1)
EndIf	

RestArea(aSaveArea)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1	 บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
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
## STR0057 - "Nota de Cr้dito de ?"
## STR0058 - "Nota de Cr้dito at้ ?"
"Da Serie?"
"Ate Serie?" 
"Nบ Dupl.?"
"Notas de Cr้dito Anuladas?"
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
ฑฑบPrograma  ณR465AVldP	 บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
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
Static Function R465AVldP()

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
ฑฑบPrograma  ณR465ACabec บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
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
Static Function R465ACabec()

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

aDadosEmp := R465AEmpr() //Dados da empresa

//Se o nome da empresa for maior que 43, entใo a String serแ quebrada e impressa em 2 LINHAS no maximo
If Len(aDadosEmp[1]) > 50
	aAuxString := R465ABrkStr(aDadosEmp[1],50,2)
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
oRelDocFis :Say(nLinhaAux,nColIni,STR0056+": "+cCapSoc ,oFont08)								// "Capital Social" 
nLinhaAux +=  30        
oRelDocFis :Say(nLinhaAux,nColIni,STR0070+cCidade+" "+STR0071+": "+cCRC,oFont08)
RestArea(aSaveArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR465AEmpr	 บAutor  ณTOTVS			      บ Data ณ  01/02/12 บฑฑ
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
Static Function R465AEmpr()

Local aSaveArea	:= GetArea()
Local aDadosEmp	:= {}

DbSelectArea("SM0")
DbSetOrder(1)
DbSeek(cEmpAnt+cFilAnt)
Aadd(aDadosEmp, Capital(ALLTRIM(SM0->M0_NOMECOM))) 							// Nome da Empresa
Aadd(aDadosEmp, Capital(SM0->(ALLTRIM(M0_ENDCOB)+' '+ALLTRIM(M0_BAIRCOB))) ) // Endere็o cobranca
Aadd(aDadosEmp, SM0->(M0_CEPCOB+' '+Capital(ALLTRIM(M0_CIDCOB)))) 			// Codigo postal + Concelho cobranca
Aadd(aDadosEmp, SUBSTR(SM0->M0_CGC,1,9)) 							// Identifica็ใo Fiscal
Aadd(aDadosEmp, ALLTRIM(SM0->M0_TEL) ) 								// Telefone
Aadd(aDadosEmp, ALLTRIM(SM0->M0_FAX) ) 								// Fax

RestArea(aSaveArea)
Return aDadosEmp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR465ADados บAutor  ณTOTVS			      บ Data ณ  01/02/12   บฑฑ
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
Static Function R465ADados(cArqTmp,cArqIdx)

Local aSaveArea		:= GetArea()
Local cQuery		:= ""
Local cArqTrb		:= ""
Local cChave		:= ""
Local cAliasSF1		:= IIF(MV_PAR06 == 1,RetSqlName("SF1")+"_CANC",RetSqlName("SF1"))
Local cAliasSD1		:= IIF(MV_PAR06 == 1,RetSqlName("SD1")+"_CANC",RetSqlName("SD1"))

#IFDEF TOP
	If TcSrvType() <> "AS/400"
		cArqTrb := GetNextAlias()
		
		cQuery := "SELECT SF1.F1_DOC DOCTO,       SF1.F1_SERIE SERIE,     SF1.F1_FORNECE CLIENTE,  SF1.F1_LOJA LOJA,   	SF1.F1_PREFIXO PREFIXO, SD1.D1_COD ARTIGO, SD1.D1_MENPAD MENPAD, SD1.D1_VALDESC D1_VALDESC, "
		cQuery += "   	  SD1.D1_ITEM ITEM,       SD1.D1_QUANT QUANT,     SD1.D1_VUNIT PRECO,      SD1.D1_TOTAL TOTAL, 	SD1.D1_DESC PERCDESC, SF1.F1_DESCONT DESCONTO, SD1.D1_ALQIMP1 IVA, SD1.D1_BASIMP1 BASEIVA, SD1.D1_LOTECTL D1_LOTECTL, SD1.D1_DTVALID D1_DTVALID, SD1.D1_NUMLOTE D1_NUMLOTE, "
		cQuery += "       SD1.D1_VALIMP1 VALORIVA, ( CASE WHEN D1_NFORI <> ' ' THEN D1_NFORI ELSE D1_REMITO END ) AS NFORI, ( CASE WHEN D1_NFORI <> ' ' THEN D1_SERIORI ELSE D1_SERIREM END ) AS SERIEORI, SA1.A1_NOME NOME, SA1.A1_BAIRRO FREG, SA1.A1_NEND NUMPOL,    "
		cQuery += "       SF1.F1_ESPECIE ESPECIE, SA1.A1_END MORADA,      SA1.A1_CEP CODPOSTAL,    SA1.A1_ESTADO CONCELHO, SA1.A1_MUN MUNIC, SA1.A1_PAIS PAIS, SA1.A1_COMPLEM COMPLEM, "
		cQuery += "       SF1.F1_EMISSAO EMISSAO, SF1.F1_EMIMAN EMIMAN, SA1.A1_CGC CONTRIBUIN,  SA1.A1_LOCALI LOCALI,    SA1.A1_CONTATO CONTATO, SB1.B1_DESC DESCR_ART,   "
		cQuery += "       SF1.F1_HASH HASH,       SF1.R_E_C_N_O_ REGSF1,  SF1.F1_FORMUL FORMUL, SF1.F1_MOEDA MOEDA, SF1.F1_TXMOEDA TXMOEDA, SF1.F1_SERMAN SERMAN, SF1.F1_DOCMAN DOCMAN, "
		cQuery += "      ( SELECT SA5.A5_NOMPROD "
		cQuery += "		     FROM "+RetSqlName("SA5") +" SA5 "
		cQuery += "			WHERE SA5.D_E_L_E_T_ = ' ' "
		cQuery += "			  AND SA5.A5_FILIAL  = '"+xFilial("SA5")+"'"
		cQuery += "           AND SA5.A5_FORNECE = SF1.F1_FORNECE "
		cQuery += "			  AND SA5.A5_LOJA    = SF1.F1_LOJA    "
		cQuery += "			  AND SA5.A5_PRODUTO = SD1.D1_COD ) ARTCLI, "
		cQuery += "		 ( SELECT SE4.E4_DESCRI  "
		cQuery += "			 FROM "+RetSqlName("SE4") +" SE4 "
		cQuery += "         WHERE SE4.D_E_L_E_T_ = ' '  "
		cQuery += "           AND SE4.E4_FILIAL  = '"+xFilial("SE4")+"'"
		cQuery += "			  AND SE4.E4_CODIGO  = SF1.F1_COND ) CONDPAG  "
		cQuery += " FROM "+cAliasSF1+" SF1 JOIN "+cAliasSD1+" SD1 "
		cQuery += "   ON (     SD1.D1_FILIAL  = SF1.F1_FILIAL  "
		cQuery += "        AND SD1.D1_DOC     = SF1.F1_DOC     "
		cQuery += "        AND SD1.D1_SERIE   = SF1.F1_SERIE   "
		cQuery += "        AND SD1.D1_FORNECE = SF1.F1_FORNECE "
		cQuery += "        AND SD1.D1_LOJA    = SF1.F1_LOJA    " 
		cQuery += "        AND SD1.D_E_L_E_T_ = ' ' ) "
		cQuery += "  JOIN "+RetSqlName("SA1")+" SA1 ON "
		cQuery += "      (     SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
		cQuery += "		   AND SA1.A1_COD    = SF1.F1_FORNECE "
		cQuery += "        AND SA1.A1_LOJA   = SF1.F1_LOJA    "
		cQuery += "        AND SA1.D_E_L_E_T_ = ' ' ) "
		cQuery += "  JOIN "+RetSqlName("SB1")+" SB1 ON "
		cQuery += "      (     SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
		cQuery += "        AND SB1.B1_COD    = SD1.D1_COD "
		cQuery += "        AND SB1.D_E_L_E_T_ = ' ' ) "
		cQuery += " WHERE SF1.F1_FILIAL = '"+xFilial("SF1")+"'"
		cQuery += "   AND SF1.F1_DOC BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
		cQuery += "   AND SF1.F1_SERIE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		cQuery += "   AND SF1.F1_TIPODOC = '04' "  
		cQuery += "   AND SF1.F1_IMP <> '1' "
		cQuery += "   AND SF1.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY DOCTO, SERIE, CLIENTE, LOJA, ITEM "
	
		cQuery := ChangeQuery(cQuery)
		
		IIF(Select(cArqTrb) > 0,(cArqTrb)->(DbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqTrb,.T.,.F.)
		
		cArqTmp := CriaTrab(Nil,.F.)
		COPY TO &cArqTmp
		IIF(Select(cArqTrb) > 0,(cArqTrb)->(DbCloseArea()),Nil)
		DbUseArea(.T.,,cArqTmp,cArqTrb,.F.,.F.)
		cArqIdx := cArqTmp+OrdBagExt()
		cChave	:= "DOCTO+SERIE+CLIENTE+LOJA+NFORI+SERIEORI+ITEM+FORMUL"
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
ฑฑบPrograma  ณR465ABrkStrบAutor  ณTOTVS			      บ Data ณ  01/02/12   บฑฑ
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
Static Function R465ABrkStr(cStr,nTam,nLin) 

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
