#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR662B.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณMATR662B 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de Guia de Transporte localizado para Portugal.	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function MATR662B()

Local aSaveArea		:= GetArea()
Local cPerg			:= "MTA662B"
Local cArqTemp  := GetNextAlias() 
Local cLocNF	 := "\"+StrTran(GetNewPar("MV_LOCNF",""),"\","")+"\"
Local nInd		 := 0


Private oRelDocFis
Private	nLinha	:= 3000
Private nColIni := 0200
Private nColFin := 2200
Private nLinIni := 0500
Private nLinFin := 3000
Private nCol1	:= nColIni + 240
Private nCol2	:= nColFin-1180
Private nCol3	:= nColIni + 60
Private nCol4	:= nCol3 + 480
Private nCol5	:= nCol4 + 330
Private nCol6	:= nCol5 + 510
Private nCol7	:= nCol6 + 400
Private nCol8	:= nCol7 + 300
Private nCol9	:= nCol8 + 300
Private nCol10	:= nCol3 + 370
Private nCol11	:= nCol10 + 150
Private nCol12	:= nCol11 + 900
Private nCol13	:= nCol12 + 100
Private nCol14	:= nCol13 + 180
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
Private aArqNF  := {} 
Private aDesCab := {STR0068,STR0069,STR0070,STR0071,STR0072,STR0073} 	//##'Original'##'Duplicado'##'Triplicado'##'Quadriplicado'##'Nao definido'

//Parametros de perguntas para o relatorio
//+--------------------------------------+
//| mv_par01 - Da Guia de Transporte?    |
//| mv_par02 - Ate a Nota Fiscal?        |
//| mv_par03 - Da Serie?                 |
//| mv_par04 - Ate Serie?                |
//| mv_par05 - Nr. de duplicados         |
//| mv_par06 - Considera NF Canceladas?  |     
//+--------------------------------------+  

CriaSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	oRelDocFis	:= TNewMsprinter():New(STR0001+" - "+DtoC(dDataBase)) // "Guia de Transporte"
	oRelDocFis:SetPortrait()  
	If MV_PAR05 > 4
		MsgAlert("Informar o numero de copias menor que 5")
		Return
	EndIf

	If R662BVldP()

		If R662BImp(cLocNF)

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

			oRelDocFis:Preview()

		EndIf
		
	EndIf
Endif

RestArea(aSaveArea)
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662BImp 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao da Guia de Transporte.							 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662BImp(cLocNF)

Local aSaveArea	:= GetArea()
Local cDoc      := ""
Local cSerie    := "" 
Local cCliente  := ""
Local cLoja     := ""
Local cArqTmp 	:= ""
Local cArqIDX	:= ""
Local nLinha    := 0
Local nTotLiqu 	:= 0
Local nTotDesc 	:= 0
Local nTotInci 	:= 0
Local nTotTot	:= 0
Local nCopias   := 0
Local nPosDoc   := 0
Local cPedido   := " "
Local cPedCli   := " "
Local lRef		:= .F.         
Local nRegSF2    := 0
Local nPagDoc    := 0  
Local nItensPag  := 0
Local nTamMsg 	 := 0
Local nMenPad	 := 1
Local nContX	 := 0    
Local nMsgPad	 := 0          
Local aMsgPedido := {}
Local cMPedAnt   := " "                 
Local nContMsg	 := 0
Local cPeso   	 := ""
Local cMopc		 := " "
Local lRet		 := .F.
Local nPesoL   	 := 0
Local nPesoB   	 := 0
Local lIVA       := .f.
Local nTaxaIVA   := 0
Local cRegTrib   := ""
Local dEmissao   := CTOD("")
Local cLocDesc   := ""
Local cMunDesc   := ""
Local cCepDesc   := ""
Local cDtSaida 	 := " "
Local cHrSaida 	 := " "
Local cContrib	:= " "
Local cContribNulo := Replicate("#",Len(SA1->A1_CGC))
Local cTxtLote  := " "
Local cSeqNF       := ""

Private oFont06		:= TFont():New("Arial",6,6,,.F.,,,,.T.,.F.)
Private oFont08		:= TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
Private oFont09		:= TFont():New("Arial",9,9,,.F.,,,,.T.,.F.)
Private oFont10		:= TFont():New("Arial",8.5,8.5,,.F.,,,,.T.,.F.)
Private oFont06n	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private oFont07n	:= TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
Private oFont10n	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont08n	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oFont16n	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Private oFont17n	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.T.)
Private oFont25N	:= TFont():New("Arial",25,25,,.T.,,,,.T.,.F.)
Private oBrR 		:= TBrush():New(,RGB(228,224,224),,)
                       
cArqTemp := R662BDados(@cArqTmp,@cArqIdx)

DbSelectArea(cArqTemp)
DBSetIndex(cArqIdx)

lRet := !((cArqTemp)->(Eof()))

While !((cArqTemp)->(Eof()))
	
	nPosDoc    := (cArqTemp)->(RECNO())
    cSeqNF := " "   
				
	For nCopias := 0 to MV_PAR05    
	
		(cArqTemp)->(dbGoTo(nPosDoc))
		
		cDoc       := (cArqTemp)->DOCTO
		cSerie     := (cArqTemp)->SERIE
		cCliente   := (cArqTemp)->CLIENTE
		cLoja	   := (cArqTemp)->LOJA
		cEspecie   := (cArqTemp)->ESPECIE
		nPesoL	 := 0
		nPesoB	 := 0
		nLinha     := nLinIni
		lPrtCli    := .t.
		nTotLiqu   := 0
		nTotDesc   := 0
		nTotInci   := 0
		nTotTot	   := 0
		cPedido	   := " "
		cPedCli	   := " "
		nItensPag  := 0
		aMsgPedido := {}
		cMPedAnt   := " "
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
		
		cImpDT   := SubStr(cDtSaida,1,4)+"-"+SubStr(cDtSaida,5,2)+"-"+SubStr(cDtSaida,7,2)+" เs "+cHrSaida+" horas."						
		
		If nCopias == 0 
			nPagDoc:=0  
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPosiciona na tabela SFP	ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		PosSerForm(cSerie,cEspecie)
		While (cArqTemp)->( !Eof() .and. cDoc == DOCTO .and. cSerie == SERIE )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImpressao dos dados do cliente/fornecedor ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If lPrtCli
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณmonta o layout do cabe็alho e colunas do relatorio ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
				R662BLayout(aDesCab[nCopias+1])
				R662BCabec()
				//Alterado por Paulo Eduardo para adicionar informa็๕es do cliente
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

				nLinha := 955
				oRelDocFis :Say(nLinha,nCol1-170,AllTrim((cArqTemp)->SERIE)+"/"+(cArqTemp)->DOCTO,oFont08N,2100,,,0) //Paulo Eduardo
				oRelDocFis :Say(nLinha,nCol5-60,SubStr(dEmissao,1,4)+"-"+SubStr(dEmissao,5,2)+"-"+SubStr(dEmissao,7,2),oFont08N,2100,,,0) //Paulo Eduardo - Altera็ใo da data para padrใo europeu AAAA/MM/DD
				oRelDocFis :Say(nLinha,nCol6-65,(cArqTemp)->CLIENTE+(cArqTemp)->LOJA,oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol7-79,cContrib,oFont08N,2100,,,0)

				nLinha := 2625
				If !Empty((cArqTemp)->CHAPA)
					oRelDocFis:Say(nLinha+=30,nColIni+10,STR0015,oFont08N,2100,,,0)			// "Viatura Matricula: "
		   	   		oRelDocFis:Say(nLinha,nColIni+260,(cArqTemp)->CHAPA,oFont08,2100,,,0)	
				EndIf
				
				If !Empty((cArqTemp)->LOCCARG+(cArqTemp)->MUNCARG+(cArqTemp)->CEPCARG)
					oRelDocFis:Say(nLinha+=30,nColIni+10,STR0016,oFont08N,2100,,,0)			// "Local de Carga: "
		   	   		oRelDocFis:Say(nLinha+=30,nColIni+10,(cArqTemp)->LOCCARG,oFont08,2100,,,0)	
					oRelDocFis:Say(nLinha+=30,nColIni+10,If( !Empty( (cArqTemp)->CEPCARG ),Transform((CEPCARG),PesqPict("SA1","A1_CEP"))+"  ","")+AllTrim((cArqTemp)->MUNCARG),oFont08,2100,,,0)      
				EndIf

				If !Empty((cArqTemp)->LOCDESC)
					cLocDesc   := (cArqTemp)->LOCDESC
					cMunDesc   := (cArqTemp)->MUNDESC
					cCepDesc   := (cArqTemp)->CEPDESC
				Else
					SA1->(DbSetOrder(1))
					If SA1->(DbSeek(xFilial("SA1")+(cArqTemp)->CLIENTE+(cArqTemp)->LOJA))
						cLocDesc  := AllTrim(SA1->A1_ENDENT)+", "+AllTrim(SA1->A1_NENDENT)
						cMunDesc  := SA1->A1_MUNE
						cCepDesc  := SA1->A1_CEPE
					EndIf
				EndIf	

				If !Empty(cLocDesc+cMunDesc+cCepDesc)
					oRelDocFis:Say(nLinha+=30,nColIni+10,STR0077,oFont08N,2100,,,0)			// "Local de Descarga: "
		   	   		oRelDocFis:Say(nLinha+=30,nColIni+10,cLocDesc,oFont08,2100,,,0)	
					oRelDocFis:Say(nLinha+=30,nColIni+10,If(!Empty(cCepDesc),Transform((cCepDesc),PesqPict("SA1","A1_CEP"))+"  ","")+AllTrim(cMunDesc),oFont08,2100,,,0)  
	   		   	EndIf

				nLinha := 1055
				lPrtCli := .F.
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
			
			// Paulo Eduardo - Adicionada informa็ใo da referencia
			If !Empty((cArqTemp)->PEDIDO) .or. !Empty((cArqTemp)->PEDCLI)

				lRef := .F.
				
				If !Empty((cArqTemp)->PEDIDO)
					If cPedido <> (cArqTemp)->PEDIDO
						cPedido := (cArqTemp)->PEDIDO
						oRelDocFis :Say(nLinha+2,nCol11+10,STR0054+(cArqTemp)->PEDIDO,oFont08N,2100,,,0) //##"Encom.Orig.: "
						lRef := .T.
					EndIf
				EndIf	
			
				If !Empty((cArqTemp)->PEDCLI)
					If cPedCli <> (cArqTemp)->PEDCLI
						oRelDocFis :Say(nLinha+2,nCol11+IIF(Empty((cArqTemp)->PEDIDO),10,450),STR0057+(cArqTemp)->PEDCLI ,oFont08N,2100,,,0) 	// V/ Referencia
						cPedCli := (cArqTemp)->PEDCLI
						lRef := .T.
					EndIf	
				EndIf
				
				If lRef
					nLinha += 35
					nItensPag++
				EndIf	
			EndIf
			
			nTaxaIVA := 0
			lIVA     := .t.

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณBusca taxa referente ao imposto relacionado a TES ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			SFC->(dbSetOrder(1))	// Impostos Variaveis - Ordem: FC_FILIAL+FC_TES+FC_SEQ+FC_IMPOSTO
			SFC->(dbSeek(xFilial("SFC")+(cArqTemp)->TES))
			
			While SFC->(SFC->FC_FILIAL+SFC->FC_TES) == xFilial("SFC")+(cArqTemp)->TES
			    
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณConsidera somente imposto principal determinado pelo codigo do livro=1 ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
				If Posicione("SFB",1,xFilial("SFB")+SFC->FC_IMPOSTO,"FB_CPOLVRO") == "1"
				
					If (cArqTemp)->PAISEMP == "1"
						cRegTrib := SUPERGETMV("MV_GRPTRIB",,"")	
					Else
						cRegTrib := (cArqTemp)->REGTRIB
					Endif

					SFF->(dbSetOrder(14))	// Plano IVA - Ordem: FF_FILIAL+FF_IMPOSTO+FF_REGIAO+FF_GRPPRD

					If SFF->(dbSeek(xFilial("SFF")+SFC->FC_IMPOSTO+cRegTrib+(cArqTemp)->GRPTRIB))	

						nTaxaIVA := SFF->FF_ALIQ

						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se existe aliquota de imposto especifica do na tabela CE8 para o periodo de emissao da Guia ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
						CE8->(dbSetOrder(2))	// Impostos Variaveis - Ordem: CE8_FILIAL+CE8_CODIMP+CE8_EST+CE8_TIPO
						CE8->(dbSeek(xFilial("CE8")+SFC->FC_IMPOSTO+cRegTrib+SFF->FF_TIPO))
						
						While CE8->(CE8->CE8_FILIAL+CE8->CE8_CODIMP+CE8->CE8_EST+CE8->CE8_TIPO) == (xFilial("CE8")+SFC->FC_IMPOSTO+cRegTrib+SFF->FF_TIPO)
						   
							If (STOD((cArqTemp)->EMISSAO) >= CE8->CE8_DATINI .and. STOD((cArqTemp)->EMISSAO) <= CE8->CE8_DATFIN )					 
								nTaxaIVA := CE8->CE8_ALIQ															
							EndIf
							
							CE8->(dbSkip())
							
						EndDo
						
						(cArqTemp)->EMISSAO
									    
					Else	
						nTaxaIVA := SFB->FB_ALIQ			    
					EndIf
						
					lIVA := .t.
					
					Exit
					
				EndIf
							       
				SFC->(dbSkip())				
				
			EndDo
   
			nTaxaIVA := Iif(lIVA,nTaxaIVA,0)
						
			oRelDocFis :Say(nLinha,nCol1-180,(cArqTemp)->ARTIGO,oFont08N,2100,,,0) 									// codigo do artigo
			oRelDocFis :Say(nLinha,nCol10+40,Transform((cArqTemp)->QUANT,PesqPict("SD2","D2_QUANT")),oFont08N,2100,,,0) 		// quantidade
			oRelDocFis :Say(nLinha,nCol11+10,(cArqTemp)->DESCR_ART,oFont08N,2100,,,0) 								// descricao 
			If !Empty((cArqTemp)->D2_LOTECTL)
				nLinha += 40  				   		// Lote				
				cTxtLote := 	STR0079 + " " + AllTrim((cArqTemp)->D2_LOTECTL)+ " "+;
									Iif(!Empty((cArqTemp)->D2_NUMLOTE),STR0081+" "+AllTrim((cArqTemp)->D2_NUMLOTE)+ " "," ") +;
									STR0080+" "+SubSTR(D2_DTVALID,1,4)+"-"+SubSTR(D2_DTVALID,5,2)+"-"+SubSTR(D2_DTVALID,7,2)
					oRelDocFis :Say(nLinha,nCol11+10,cTxtLote,oFont06,2100,,,0)			   
			EndIf 
			oRelDocFis :Say(nLinha,nCol12+290,(cArqTemp)->UM,oFont08N,2100,,,0) 									// preco unitario
			oRelDocFis :Say(nLinha,nCol12+410,Transform(nTaxaIVA, '@e 999.99%'),oFont08N,2100,,,0) 		 			// IVA 
			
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
			               
			nItensPag++
			
			If !Empty((cArqTemp)->PEDIDO)
			
				If cMPedAnt <> (cArqTemp)->PEDIDO
					Aadd(aMsgPedido,{(cArqTemp)->MENNOTA,(cArqTemp)->C5MENPAD})
				EndIf
				
			EndIf
			
            //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAcumula o peso liquido e peso bruto dos itens da nota posicionada  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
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
			cPeso := If(nPesoL > 0,STR0066+AllTrim(Transform(nPesoL,PesqPict("SB1","B1_PESO")))+"   ","")+; //##"Peso Liquido: "
					 If(nPesoB > 0,STR0067+AllTrim(Transform(nPesoB,PesqPict("SB1","B1_PESBRU"))),"")		 //##"Peso Bruto: "
        EndIf
            	
		If Len(aMsgPedido) > 0
			nLinha := 2630              
			nContMsg := 1
			For nMsgPad := 1 To Len(aMsgPedido)
				For nContX := 1 To Len(aMsgPedido[nMsgPad])
					If !Empty(aMsgPedido[nMsgPad][nContX])
						If nContX == 2
							cMenPad := &(POSICIONE("SM4",1,xFilial("SM4")+aMsgPedido[nMsgPad][nContX],"M4_FORMULA"))
						Else 
							cMenPad := aMsgPedido[nMsgPad][nContX]
						EndIf	
							
						If Len(AllTrim(cMenPad)) > 0 .and. Len(AllTrim(cMenPad)) > 60        
							nTamMsg := IIF( ( ( Len( AllTrim(cMenPad) ) / 60 ) - Int( ( Len( AllTrim(cMenPad) ) / 60 ) ) ) <> 0,Int( ( Len( AllTrim(cMenPad) ) / 60 ) )+1,Int( ( Len( AllTrim(cMenPad) ) / 60 ) ))
							For nMenPad:=1 To nTamMsg
								If nContMsg <= 14
									nLinha += 30
									oRelDocFis :Say(nLinha,nCol1+945,MemoLine(cMenPad,60,nMenPad),oFont08N,2100,,,0)
									nContMsg++
								Else
									Exit	
								EndIf	
							Next	
						Else
						nTamMsg := IIF( ( ( Len( AllTrim(cMenPad) ) / 55 ) - Int( ( Len( AllTrim(cMenPad) ) / 55 ) ) ) <> 0,Int( ( Len( AllTrim(cMenPad) ) / 55 ) )+1,Int( ( Len( AllTrim(cMenPad) ) / 55 ) )) 
					   	For nMenPad:=1 To nTamMsg        
							If nContMsg <= 14
								nLinha += 30
								oRelDocFis :Say(nLinha,nCol1+945,MemoLine(cMenPad,45,nMenPad),oFont08N,2100,,,0)    
								nContMsg++
							Else
								Exit	
							EndIf
						Next		
						EndIf	
					EndIf	
				Next	
				If nContMsg > 14
					Exit
				EndIf
			Next	            
		Endif 
		
		If  Len(aMsgPedido) > 0
	   	 	nLinha += 90
 		 	oRelDocFis :Say(nLinha+=30,nColIni+10,"Data e Hora",oFont08N,2100,,,0)	
		 	oRelDocFis :Say(nLinha+=30,nColIni+10,cImpDT,oFont08,2100,,,0)
		Else
			nLinha = 2840
 		 	oRelDocFis :Say(nLinha+=30,nColIni+10,"Data e Hora",oFont08N,2100,,,0)	
		 	oRelDocFis :Say(nLinha+=30,nColIni+10,cImpDT,oFont08,2100,,,0)
		EndIf 	

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณApresentacao de informacoes referentes a peso liquido e peso bruto ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If !Empty(cPeso) 

			If Len(aMsgPedido) > 0
				nLinha -= 40
			Else 
				nLinha := 2660              
			EndIf	
			oRelDocFis :Say(nLinha,nCol1+945,cPeso,oFont08N,2100,,,0)
		EndIf	

		oRelDocFis:EndPage()  

		If nCopias == 0

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualizao flag de impressao da NF ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			AtuFlagImp(nRegSF2)
			
		EndIf

		cArqNF := cLocNF+EliminaCaracEsp(AllTrim(xFilial("SF2")+cDoc+cSerie+cCliente+cLoja+aDesCab[nCopias+1]+cSeqNF+".JPG"))
		Aadd(aArqNF,cArqNF)	
		nPagDoc:=0
      cSeqNF := " "
		
	Next nCopias
	
EndDo

(cArqTemp)->(DbCloseArea())
Ferase(cArqTmp)
Ferase(cArqIdx)

RestArea(aSaveArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662BLayout บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Layout.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                 บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function R662BLayout(cDuplicado)
Local aSaveArea	:= GetArea()
Local nLinAux   := nLinIni
Local cDGCI      := GetNewPar("MV_NUMDGCI","0")
Local cCplTxt    := Substr((Alias())->HASH,1,1)+Substr((Alias())->HASH,11,1)+Substr((Alias())->HASH,21,1)+Substr((Alias())->HASH,31,1)+"-"
Local cTxtRoda   := "DO - MATR662B - "+cDuplicado+Iif(!Empty((Alias())->CODEID),"   Cod. Autoriza็ใo AT: "+AllTrim((Alias())->CODEID),"")
Local cTxtAssDig := cCplTxt+STR0055+"nบ "+cDGCI+"/AT " //##"Processado por programa certificado "
Local cFileLogo	 := GetSrvProfString('Startpath','')+'LGDOCFAT.BMP' //Alterado por Paulo Eduardo em 08/04/2012 para apresentar o logotipo na fatura
Local cMsgNF	 := ""
Local cMsgNF1	 := ""
Local nColCpl	 := 0
Local cEspKey    := ""	// Codigo da especie utilizada na chave de controle de versao para documento emitido manualmente
Local cKeyCtrl   := ""	// Chave de controle de versao para documento emitido manualmente

oRelDocFis :StartPage()

//Impressao do LOGO
oRelDocFis :SayBitmap(50,200,cFileLogo,400,450) 							//Alterado por Paulo Eduardo em 08/04/2012 para apresentar o logotipo na fatura
oRelDocFis :Say(200,1700,STR0001+" ( "+cDuplicado+" ) ",oFont16N,2100,,,2)	// "Guia de Transporte"

//Cabe็alho do relatorio
oRelDocFis :Box(nLinIni,nColFin-1200,nLinIni+300,nColFin) 					// Box 1
oRelDocFis :Say(nLinIni+20,nCol2,STR0002,oFont08N,2100,,,0)					// "Exmo(s) Senhor(es): "
nLinAux    += 380

oRelDocFis :Say(nLinIni+340,nCol1+900,cTxtAssDig,oFont08N,2100,,,2)		

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 						// Box 2
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol1-57,STR0003,oFont08N,2100,,,2)    				// "Nบ Documento"		 
oRelDocFis :Say(nLinAux,nCol4+340,STR0004,oFont08N,2100,,,2)  	   			// "Data"	
oRelDocFis :Say(nLinAux,nCol5+510,STR0005,oFont08N,2100,,,2)	   			// "Nบ Cliente"
oRelDocFis :Say(nLinAux,nCol6+400,STR0006,oFont08N,2100,,,2)       			// "Nบ Contribuinte"
nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 						// Box 3
nLinAux    += 65

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) 						// Box 4

nLinAux    += 10      

oRelDocFis :Say(nLinAux,nCol3 ,PadC(STR0008,40),oFont08N,2100,,,0)     		// "C๓digo"
oRelDocFis :Say(nLinAux,nCol10,PadC(STR0009,23),oFont08N,2100,,,0)	   		// "Qtd"
oRelDocFis :Say(nLinAux,nCol11,PadC(STR0010,115),oFont08N,2100,,,0)    		// "Descri็ใo"
oRelDocFis :Say(nLinAux,nCol12+250,PadC(STR0011,12),oFont08N,2100,,,0)  	// "UN"
oRelDocFis :Say(nLinAux,nCol12+400,PadC("IVA",12),oFont08N,2100,,,0)   	
 
If MV_PAR06 == 1
	oRelDocFis :Say(1500,nCol11+400,STR0059,oFont25N,2100,CLR_HGRAY,,2)		// "GUIA ANULADA"
EndIf

nLinAux += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+1400,nColFin) 						// Box 5
oRelDocFis :line(nLinAux,nCol10,nLinAux+1400,nCol10)     					//coluna divisoria 1
oRelDocFis :line(nLinAux,nCol11,nLinAux+1400,nCol11)     					//coluna divisoria 2
oRelDocFis :line(nLinAux,nCol12+200,nLinAux+1400,nCol12+200)   				//coluna divisoria 3
oRelDocFis :line(nLinAux,nCol14+100,nLinAux+1400,nCol14+100)       			//coluna divisoria 5

nLinAux    += 1500

oRelDocFis :Say(nLinAux+5,nColIni+390,STR0014,oFont17N,2100,,,2)			// "Transporte"
oRelDocFis :Box(nLinAux+80,nColIni,nLinAux+350,nColIni+830) 				// Box 6  

oRelDocFis :Say(nLinAux+5,nColIni+1590,STR0019,oFont17N,2100,,,2)  			// "Observa็๕es" 
oRelDocFis :Box(nLinAux+80,nColIni+1165,nLinAux+315,nColFin) 				// Box 6
oRelDocFis :Say(nLinAux+325,nColIni+1150,STR0020,oFont09,2100,,,0)   		// "Recebemos a(s) mercadoria(s) constantes deste documento."
oRelDocFis :line(nLinAux+450,nColIni+1430,nLinAux+450,nColFin-280)

nLinAux    += 550

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona a serie utilizada pelo documento na tabela SFP ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
PosSerForm((Alias())->SERIE,(Alias())->ESPECIE)

cEspKey  :=IIF(Left((Alias())->ESPECIE,2)$"FT/ND/NC/VD/TV/TD/AA/DA/RP/RE/CS/LD/RA",Left((Alias())->ESPECIE,2),"GT")
cKeyCtrl := Alltrim(cEspKey)+Iif(SFP->FP_RESTBKP=="1","D ","M ")+AllTrim((Alias())->SERMAN)+"/"+AllTrim((Alias())->DOCMAN)

IF(SFP->FP_CAPACIT=="1" .And. ( SFP->FP_PROCMAN=="1" .or. SFP->FP_RESTBKP=="1") )
	cMsgNF  := STR0056                                                  // ## "ESTE DOCUMENTO NรO SERVE COMO FATURA"
	cMsgNF1	:= STR0064 +" - "+ STR0065 +"-"+cKeyCtrl 					// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"##"C๓pia do documento original-FTM abc/0001" 
ElseIf (SFP->FP_CAPACIT=="1")
	cMsgNF  := STR0064 +" - "+STR0056									// ##"DOCUMENTO EMITIDO PARA FINS DE FORMAวรO"## "ESTE DOCUMENTO NรO SERVE COMO FATURA"
ElseIf (SFP->FP_PROCMAN=="1" .or. SFP->FP_RESTBKP=="1" )
	cMsgNF  := STR0056+" - "+STR0065+"-"+cKeyCtrl 						//## "ESTE DOCUMENTO NรO SERVE COMO FATURA" ##"C๓pia do documento original-FTM abc/0001" 
Else
    cMsgNF  := STR0056 													//## "ESTE DOCUMENTO NรO SERVE COMO FATURA"
EndIf			 

nColCpl := Iif(SFP->FP_PROCMAN=="1" .Or. SFP->FP_CAPACIT=="1",350,720)
IF(SFP->FP_CAPACIT=="1" .And. SFP->FP_PROCMAN=="1")
	oRelDocFis :Say(nLinAux-30,nColIni+600,"** "+Upper(cMsgNF)+" **",oFont08N,2100,,,0)
	oRelDocFis :Say(nLinAux,nColIni+nColCpl,"** "+Upper(cMsgNF1)+" **",oFont08N,2100,,,0)	
Else
    oRelDocFis :Say(nLinAux,nColIni+nColCpl,"** "+Upper(cMsgNF)+" **",oFont08N,2100,,,0)
EndIf
nLinAux    += 35
oRelDocFis :line(nLinAux,nColIni,nLinAux,nColFin)     						//linha
nLinAux    += 10
If cDuplicado $ "Quadruplicado|Quintuplicado"
	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda,oFont10,2100,,,0) 	
	oRelDocFis :Say(nLinAux,nColFin,STR0022,oFont10,2100,,,1)  		   			// "TOTVS - Microsiga Protheus - www.totvs.com"
	nLinAux    += 40
	oRelDocFis :Say(nLinAux,nCol18+350,UPPER(STR0078),oFont10N,2100,,,1)
Else
	oRelDocFis :Say(nLinAux,nColIni,cTxtRoda,oFont10,2100,,,0) 	
	oRelDocFis :Say(nLinAux,nColFin,STR0022,oFont10,2100,,,1)  		   			// "TOTVS - Microsiga Protheus - www.totvs.com"	
EndIf	

RestArea(aSaveArea)     

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662BVldP	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณValidacao do grupo de pergutas.							 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro / Falso		                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  R662BVldP()

Local aSaveArea	:= GetArea()
Local lRet := .T.

If Empty(MV_PAR01) .And. Empty(MV_PAR02)
	lRet := .F.
	Help(" ",1,"NONFIN",,STR0025,1,0)	 		// "Nao indicado documento fiscal e inicial. Para todos indicar '       ' e 'ZZZZZZZZ'"
ElseIf Empty(MV_PAR03) .And. Empty(MV_PAR04)
	lRet := .F.
	Help(" ",1,"NOSRIN",,STR0026,1,0)	 		//"Nao indicado serie d documento fiscal inicial e final . Para todos indicar '       ' e 'ZZZZZZZZ'"
EndIf

RestArea(aSaveArea)

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662BCabec บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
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
Static Function R662BCabec()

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

aDadosEmp := R662BEmpr() //Dados da empresa

//Se o nome da empresa for maior que 43, entใo a String serแ quebrada e impressa em 2 LINHAS no maximo
If Len(aDadosEmp[1]) > 50
	aAuxString := R662BrkStr(aDadosEmp[1],50,2)
	For nI := 1 To Len(aAuxString)
		oRelDocFis :Say(nLinhaAux,nColIni,aAuxString[nI],oFont08)  							//Nome da Empresa
		nLinhaAux +=  30
	Next
Else
	oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[1],oFont08)									//Nome da Empresa
	nLinhaAux +=  30
EndIF
oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[2],oFont08) 									//Morada
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,aDadosEmp[3],oFont08) 									//Codigo Postal
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0027+aDadosEmp[4],oFont08) 							//##"Contribuinte: "
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0023+aDadosEmp[5]+'  '+STR0024+aDadosEmp[6] ,oFont08) 	//##"Telefone: "#"Fax: "
nLinhaAux +=  30
oRelDocFis :Say(nLinhaAux,nColIni,STR0028+": "+cCapSoc,oFont08) 							//##"Capital Social"
nLinhaAux +=  30                                    
oRelDocFis :Say(nLinhaAux,nColIni,STR0052+cCidade+" "+STR0053+": "+cCRC,oFont08)			//##"Matr. na C.R.C de Anadia sob nบ "

RestArea(aSaveArea)
Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR662BDados บAutor  ณVendas CRM          บ Data ณ  03/09/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria uma tabela temporaria para impressao da guia de remessa.บฑฑ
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
Static Function R662BDados(cArqTmp,cArqIdx)

Local aSaveArea		:= GetArea()
Local cQuery		:= ""
Local cArqTrb		:= ""
Local cAliasSF2		:= IIF(MV_PAR06 == 1,RetSqlName("SF2")+"_CANC",RetSqlName("SF2"))
Local cAliasSD2		:= IIF(MV_PAR06 == 1,RetSqlName("SD2")+"_CANC",RetSqlName("SD2"))


DbSelectArea("SF2")
DbSetOrder(1)

#IFDEF TOP       
                                                       
	If TcSrvType() <> "AS/400"   
	
		cArqTrb := GetNextAlias()
		
		cQuery := "SELECT SF2.F2_DOC DOCTO, SF2.F2_SERIE SERIE, SF2.F2_ESPECIE ESPECIE, SF2.F2_CLIENTE CLIENTE, SF2.F2_LOJA LOJA, F2_HASH HASH, SD2.D2_COD ARTIGO, D2_TES TES, "
		cQuery += "SD2.D2_ITEM ITEM, SD2.D2_QUANT QUANT, SD2.D2_PEDIDO PEDIDO, SD2.D2_ALQIMP1 IVA, SF2.F2_SERMAN SERMAN, SF2.F2_DOCMAN DOCMAN, SF2.R_E_C_N_O_ REGSF2, "
		cQuery += "SA1.A1_NOME NOME, SA1.A1_END MORADA, SA1.A1_CEP CODPOSTAL,SA1.A1_PAISEMP PAISEMP, SA1.A1_GRPTRIB REGTRIB, SF2.F2_EMISSAO EMISSAO, SF2.F2_EMIMAN EMIMAN, SA1.A1_COMPLEM COMPLEM, SA1.A1_ESTADO CONCELHO, SA1.A1_LOCALI LOCALI, SA1.A1_CONTATO CONTATO, "
		cQuery += "SA1.A1_CGC CONTRIBUIN, SA1.A1_MUN MUNIC, SA1.A1_PAIS PAIS, SA1.A1_BAIRRO FREG, SA1.A1_NEND NUMPOL, SB1.B1_DESC DESCR_ART, SB1.B1_UM UM, SB1.B1_PESO PESLIQPROD, SB1.B1_PESBRU PESBRUPROD, SB1.B1_GRTRIB GRPTRIB,SD2.D2_LOTECTL D2_LOTECTL, SD2.D2_NUMLOTE D2_NUMLOTE, SD2.D2_DTVALID D2_DTVALID, "
		cQuery += "SC6.C6_PEDCLI PEDCLI, SC6.C6_ITEM ITEMPV, SC6.C6_DESCRI DESCRI, SC5.C5_MENPAD C5MENPAD, SC5.C5_MENNOTA MENNOTA, "
		cQuery += "SF2.F2_CHAPA CHAPA, SF2.F2_LOCCARG LOCCARG, SF2.F2_LOCDESC LOCDESC, SF2.F2_DTSAIDA DTSAIDA, SF2.F2_HORA HORA,SF2.F2_MUNCARG MUNCARG, SF2.F2_CEPCARG CEPCARG, SF2.F2_MUNDESC MUNDESC, SF2.F2_CEPDESC CEPDESC, SF2.F2_CODEID CODEID,SC5.C5_DTSAIDA C5DTSAIDA,SC5.C5_HORA C5HORA "
		cQuery += "FROM "+ cAliasSF2 +" SF2 JOIN "+ cAliasSD2 + " SD2 "
		cQuery += "ON ( SD2.D2_FILIAL = SF2.F2_FILIAL AND SD2.D2_DOC = SF2.F2_DOC "
		cQuery += "AND SD2.D2_SERIE = SF2.F2_SERIE AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
		cQuery += "AND SD2.D2_LOJA = SF2.F2_LOJA AND SD2.D_E_L_E_T_ = ' ' ) "
		cQuery += "JOIN "+RetSqlName("SA1")+" SA1 ON ( SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
		cQuery += "AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA AND SA1.D_E_L_E_T_ = ' ' ) "
		cQuery += "JOIN "+RetSqlName("SB1")+" SB1 ON ( SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
		cQuery += "AND SB1.B1_COD = SD2.D2_COD AND SB1.D_E_L_E_T_ = ' ' ) "
		cQuery += "LEFT JOIN "+RetSqlName("SC6")+" SC6 ON ( SC6.C6_FILIAL = '"+xFilial("SC6")+"' "+Chr(13)
		cQuery += "AND SC6.C6_NUM = SD2.D2_PEDIDO AND SC6.C6_ITEM = SD2.D2_ITEM AND SC6.D_E_L_E_T_ = ' ' ) " +Chr(13)
		cQuery += "LEFT JOIN "+RetSqlName("SC5")+" SC5 ON (SC5.C5_FILIAL = '"+xFilial("SC5")+"' AND SC5.C5_NUM = SD2.D2_PEDIDO AND SC6.D_E_L_E_T_ = ' ' ) " +Chr(13)
		cQuery += "WHERE SF2.F2_FILIAL = '"+xFilial("SF2")+"' "
		cQuery += "AND SF2.F2_DOC BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
		cQuery += "AND SF2.F2_SERIE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		cQuery += "AND F2_FIMP <> '1' "
		cQuery += "AND SF2.F2_TIPODOC = '50' "
		cQuery += "AND SF2.F2_CODEID <> ' ' "
		cQuery += "AND SF2.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY DOCTO, SERIE, CLIENTE, LOJA , ITEM "
		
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

		If ((cArqTrb)->(Eof()))	
			Aviso(STR0075,STR0076,{"OK"})	//##Aten็ใo##"Nใo foi encontrada nenhuma Guia a ser impressa em rela็ใo aos parโmetros informados, possivelmente podem existir Guias ainda nใo autorizadas pela AT. Verifique."			
		EndIf
		
	EndIf
	
#ENDIF

RestArea(aSaveArea)     

Return(cArqTrb)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662BEmpr	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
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

Static Function R662BEmpr()

Local aSaveArea	:= GetArea()
Local aDadosEmp	:= {}

DbSelectArea("SM0")
DbSetOrder(1)
DbSeek(cEmpAnt+cFilAnt)
Aadd(aDadosEmp, Capital(ALLTRIM(SM0->M0_NOMECOM))) 										// Nome da Empresa
Aadd(aDadosEmp, Capital(SM0->(ALLTRIM(M0_ENDCOB)+' '+ALLTRIM(M0_BAIRCOB))) )  	// Endere็o cobranca
Aadd(aDadosEmp, SM0->(M0_CEPCOB+' '+Capital(ALLTRIM(M0_CIDCOB)))) 						// Codigo postal + Concelho cobranca
Aadd(aDadosEmp, SUBSTR(SM0->M0_CGC,1,9)) 									 	// Identifica็ใo Fiscal
Aadd(aDadosEmp, ALLTRIM(SM0->M0_TEL) )										    // Telefone
Aadd(aDadosEmp, ALLTRIM(SM0->M0_FAX) ) 										    // Fax


RestArea(aSaveArea)
Return (aDadosEmp)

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
Local nTamSX1   := Len(SX1->X1_GRUPO)

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2",;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4",;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

aTam := TamSx3("F2_DOC")
Aadd(aPergs,{cPergunta,"01",STR0029,STR0029	,STR0029,"mv_ch1","C",aTam[1],aTam[2],1,"C","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})	//##"Da Guia de Transporte?"
Aadd(aPergs,{cPergunta,"02",STR0030,STR0030,STR0030,"mv_ch2","C",aTam[1],aTam[2],1,"C","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})	//##"Ate Guia de Trasporte?"

aTam := TamSx3("F2_SERIE")
Aadd(aPergs,{cPergunta,"03",STR0031	,STR0031,STR0031,"mv_ch3","C",aTam[1],aTam[2],1,"C","","mv_par03","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})	//##"Da Serie?"
Aadd(aPergs,{cPergunta,"04",STR0032,STR0032,STR0032,"mv_ch4","C",aTam[1],aTam[2],1,"C","","mv_par04","","","","","","","","","","","",""	,"","","","","","","","","","","","","","","S"})	//##"Ate Serie?"

Aadd(aPergs,{cPergunta,"05",STR0033	,STR0033,STR0033,"mv_ch5","N",1	,0,1,"G","","mv_par05","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})	//##"Nบ Dupl.?"
Aadd(aPergs,{cPergunta,"06",STR0058	,STR0058,STR0058,"mv_ch6","N",1	,0,1,"C","","mv_par06","1-Sim"	,"1-Sim"	,"1-Sim"	,"","","2-Nao"	,"2-Nao"		,"2-Nao"		,"","",""	,""	,""	,"","","","",""	,"","","","",""	,"","","","S"})	//##"Considera Guias Canceladas?"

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
				IncProc(STR0034+"...") //"Adicionando Parametros"
			EndIf
		EndIf
	Next nI
Else
    If FunName() <> "MATR662B"
		If dbSeek(PADR(cPergunta,nTamSX1)+"01")
			Reclock("SX1",.F.)    
			SX1->X1_CNT01 := (aCfgNF[4])->F2_DOC
			MsUnLock()
		EndIf            
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ@ฟ
		//ณAtualiza os parametros com dados da guia posicionadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ@ู
		If dbSeek(PADR(cPergunta,nTamSX1)+"02")
			Reclock("SX1",.F.)    
			SX1->X1_CNT01 := (aCfgNF[4])->F2_DOC
			MsUnLock()
		EndIf            
	
		If dbSeek(PADR(cPergunta,nTamSX1)+"03")
			Reclock("SX1",.F.)    
			SX1->X1_CNT01 := (aCfgNF[4])->F2_SERIE
			MsUnLock()
		EndIf            
	
		If dbSeek(PADR(cPergunta,nTamSX1)+"04")
			Reclock("SX1",.F.)    
			SX1->X1_CNT01 := (aCfgNF[4])->F2_SERIE
			MsUnLock()
		EndIf
	EndIf	            

Endif

AHelpPor	:= {STR0035,STR0036}  // "Informe a Guia de Transporte inicial"/"para filtrar os dados do relat๓rio."
AHelpSpa	:= {STR0035,STR0036}  // "Informe a Guia de Transporte inicial"/"para filtrar os dados do relat๓rio."
AHelpEng	:= {STR0035,STR0036}  // "Informe a Guia de Transporte inicial"/"para filtrar os dados do relat๓rio."

PutSX1Help("P." + cPergunta + "01.",aHelpPor,aHelpEng,aHelpSpa,.T.) 

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}
                   
AHelpPor	:= {STR0038,STR0039}  // "Informe a Guia de Transporte final/"para filtrar os dados do relat๓rio."
AHelpSpa	:= {STR0038,STR0039}  // "Informe a Guia de Transporte final/"para filtrar os dados do relat๓rio."
AHelpEng	:= {STR0038,STR0039}  // "Informe a Guia de Transporte final/"para filtrar os dados do relat๓rio."

PutSX1Help("P." + cPergunta + "02.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}

AHelpPor	:= {STR0041,STR0042}  // "Informe a Serie inicial da Guia para"/"filtrar os dados do relat๓rio."
AHelpSpa	:= {STR0041,STR0042}  // "Informe a Serie inicial da Guia para"/"filtrar os dados do relat๓rio."
AHelpEng	:= {STR0041,STR0042}  // "Informe a Serie inicial da Guia para"/"filtrar os dados do relat๓rio."

PutSX1Help("P." + cPergunta + "03.",aHelpPor,aHelpEng,aHelpSpa,.T.)  

AHelpPor	:= {}
AHelpEng 	:= {}
AHelpSpa	:= {}

AHelpPor	:= {STR0044,STR0045}    //"Informe a Serie final da Guia para"/"filtrar os dados do relat๓rio."
AHelpSpa	:= {STR0044,STR0045}    //"Informe a Serie final da Guia para"/"filtrar os dados do relat๓rio."
AHelpEng	:= {STR0044,STR0045}    //"Informe a Serie final da Guia para"/"filtrar os dados do relat๓rio."


PutSX1Help("P." + cPergunta + "04.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}

AHelpPor	:= {STR0047,STR0048,STR0049}    //"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir." 
AHelpSpa 	:= {STR0047,STR0048,STR0049}    //"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir." 
AHelpEng	:= {STR0047,STR0048,STR0049}    //"Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir." 

PutSX1Help("P." + cPergunta + "05.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor 	:= {}
AHelpEng 	:= {}
AHelpSpa 	:= {}

AHelpPor 	:= {STR0060,STR0061,STR0062,STR0063}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."     
AHelpEng 	:= {STR0060,STR0061,STR0062,STR0063}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."     
AHelpSpa 	:= {STR0060,STR0061,STR0062,STR0063}	//"1 - Sim -> Considerar na impressใo os "/"documentos fiscais cancelados/anulados."/"2 - Nao -> Nao considerar na impressใo os "/"documentos fiscais cancelados/anulados."     

PutSX1Help("P." + cPergunta + "06.",aHelpPor,aHelpEng,aHelpSpa,.T.)


AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

RestArea(aSaveArea)
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR662BrkStr บAutor  ณVendas CRM          บ Data ณ  03/09/11   บฑฑ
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

Static Function R662BrkStr(cStr,nTam,nLin)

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
Static Function AtuFlagImp(nReg)
Local aArea     := GetArea()		// Salva araea atual para posterior restauracao
Local cQuery    := ""				// Auxiliar para execucao de query
Local lRet      := .T.				// Conteudo de retorno

If MV_PAR06 == 2

	SF2->(dbGoTo(nReg))
	SF2->(RecLock("SF2",.F.))
	SF2->F2_FIMP := "1"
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
		Aviso(STR0075,STR0074,{"OK"}) //##Aten็ใo##Falha na tentativa de inserir dados na tabela espelho
		lRet := .F.
	EndIf     
	
EndIf

RestArea(aArea)

Return(lRet)
