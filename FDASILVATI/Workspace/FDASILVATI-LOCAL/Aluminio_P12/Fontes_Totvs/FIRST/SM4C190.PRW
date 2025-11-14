#INCLUDE "SM4C190.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"
#DEFINE SEPARADOR Space(1)   
#DEFINE DESCRI			01
#DEFINE LOTE    		02
#DEFINE QUANT    		03
#DEFINE DOC      		04
#DEFINE OBS		      	05
#DEFINE ASPECTO1      	06
#DEFINE TONALIDADE1     07
#DEFINE CONCENTRACAO1   08
#DEFINE ASPECTO2      	09
#DEFINE TONALIDADE2     10  				                                          
#DEFINE CONCENTRACAO2   11
#DEFINE DIASFABRICACAO  12
#DEFINE DIASVALIDADE    13

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C190
Impressão do Laudo de Análise
@author Raphael Augustos Ferreira
@since 20/12/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4C190()
Local cPerg      := "M4C190"
Local aPerg      := {}
Private aCadFil    := FWFilManut( cFilAnt )  
Private nX1Box     := 0 //Posição Horizontal Inicial do Box
Private nY1Box     := 0 //Posição Vertical Inicial do Box
Private nX2Box     := 0 //Posição Horizontal Final do Box
Private nY2Box     := 0 //Posição Vertical Final do Box
Private nLin       := 0
Private oFont      := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
Private oFont2     := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFont3     := TFont():New("Courier New",,10,,.F.,,,,,.F.)
Private oFont3N    := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFont14N   := TFont():New("Arial",,14,,.T.,,,,,.F.)
Private oFont14	   := TFont():New("Arial",,14,,.F.,,,,,.F.)
Private oFontTit2  := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
Private oFontContN := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
Private oFontCont  := TFont():New("Times New Roman",,12,,.F.,,,,,.F.)
Private oPrint

Aadd(aPerg,{cPerg,"01",STR0001,"","","mv_chA","C",3,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02",STR0002,"","","mv_ch8","C",09,0,0,"G"," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"03",STR0003,"","","mv_ch8","C",40,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
CreateSX1(aPerg)

If Pergunte(cPerg,.T.)
	oPrint:= TMSPrinter():New( STR0004 ) //Laudo de análise
	oPrint:SetPortrait() //Seta como retrato
	oPrint:Setup()
	Processa({|lEnd| FImpRel(@lEnd)},STR0005,STR0006) //"Impressão do Laudo de análise"  -  "Aguarde..."
	oPrint:Preview()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FImpRel
Impressão do Laudo de Análise
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FImpRel(lEnd)
Local nValTot    := 0
Local nX         := 0
Local nY         := 0            
Local nPuloPag   := 2950 //Determina o salto da página qdo os itens ultrapassar o tamanho da página
Local nMaxNome   := 50  //Tamanho máximo de nome.  
Local lCabeNome  := .T. //Indica se o nome (empresa/cliente cabe na linha)
Local aDescPro   := {}
Local aObs       := {}
Local aCabec	 := {}

DbSelectArea("SB1")
DbSetOrder(1)

DbSelectArea("SBM")
DbSetOrder(1)

DbSelectArea("SD2")
DbSetOrder(1)

DbSelectArea("SF2")
DbSetOrder(1)
DbSeek(xFilial("SF2")+MV_PAR02+MV_PAR01,.T.)
While SF2->(!Eof()) .And. SF2->F2_FILIAL == xFilial("SF2") .And. SF2->F2_DOC <= MV_PAR02 .And. SF2->F2_SERIE == MV_PAR01

	SD2->( DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE) )
	While SD2->(!Eof()) .And. SD2->D2_FILIAL == xFilial("SD2") .And. SD2->D2_DOC == SF2->F2_DOC .And. SD2->D2_SERIE == SF2->F2_SERIE
		 
		AADD(aCabec,AllTrim(Substr(SD2->D2_DESCRI,0,57)))
		AADD(aCabec,SD2->D2_LOTE)
		AADD(aCabec,SD2->D2_QUANT)
		AADD(aCabec,SF2->F2_DOC)					
		If SB1->( DbSeek(xFilial("SB1") + SD2->D2_CODPROD) )   		
			If SBM->( DbSeek (xFilial("SBM")+ SB1->B1_CODGRP) ) 						
				AADD(aCabec,GetObs())
				AADD(aCabec,SBM->BM_ASPECTA)
				AADD(aCabec,SBM->BM_TONALA)
				AADD(aCabec,SBM->BM_CONCENA)
				AADD(aCabec,SBM->BM_ASPECTB)
				AADD(aCabec,SBM->BM_TONALB)
				AADD(aCabec,SBM->BM_CONCENB)
				AADD(aCabec,SBM->BM_DTFABRI)
				AADD(aCabec,SBM->BM_DTVALID)
			EndIf  		  		
		EndIf  
		
		FImpCab() 				//Cabeçalho Empresa	e partes fixas do relatorio
		FCabecCli(aCabec)		//Cliente e produto
		aCabec := {}
		SD2->( DbSkip() )
	EndDo
	SF2->( DbSkip() )
EndDo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FImpCab
Impressão Cabelho do relatório
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FImpCab()
Local nMaxEnder  := 300 //Tamanho máximo do espaço dedicado ao endereço
Local cEnder     := ""
Local cDDD       := ""
Local cTel       := ""
Local cFax       := ""
Local cFantasia  := ""
Local lCabeEnde  := .T.
 
nX1Box     := 40   //Posição Horizontal Inicial do Box
nY1Box     := 35   //Posição Vertical Inicial do Box
nX2Box     := 440  //Posição Horizontal Final do Box
nY2Box     := 2350 //Posição Vertical Final do Box 4850
nLin       := 50

oPrint:EndPage()
oPrint:StartPage()

cDDD       := (Str(FisGetTel(aCadFil[3][1][5])[2],3))
cTel       := cDDD + allTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))
cFax       := cDDD + AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))
cFantasia  := aCadFil[3][1][14]        
cEnder     := AllTrim(aCadFil[3][1][3])+  " - " + Alltrim(aCadFil[3][1][10]) + " - " + AllTrim(aCadFil[3][1][9])
lCabeEnde  := Len(cEnder) <= nMaxEnder //Se o endereço cabe n o espaço dedicado a ele		

oPrint:Say(nLin,55,Left(cFantasia,nMaxEnder),oFont14N,100)	
	
nLin+=50
oPrint:Say(nLin,55,Left(cEnder,nMaxEnder),oFont,100)
	
nLin+=50
If(!lCabeEnde)
	oPrint:Say(nLin,55,Substr(cEnder,nMaxEnder+1),oFont,100)
	nLin+=50
EndIf		
oPrint:Say(nLin,55,STR0007 + cTel + "  -  " + STR0008 + cFax,oFont,100) // Tel : xxxxxxxx - Fax : xxxxxxxx
	
nLin+=50   	
oPrint:Say(nLin,55,STR0009,oFont,100)//HOME PAGE
oPrint:Say(nLin,220,MV_PAR03,oFont,100)
	
nLin+=50
oPrint:Say(nLin,55,STR0010,oFont,100)//E-MAIL
oPrint:Say(nLin,220,aCadFil[3][1][13],oFont,100)		

nLin += 200
oPrint:Say(nLin,1000,STR0011,oFont14N,100) //LAUDO DE ANÁLISE
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FCabecCli
Impressão Cabelho do Cliente
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FCabecCli(aCabec)
Local cEnd       := ""
Local cBairro    := ""
Local cCidade    := ""
Local cEst       := ""
Local cCep       := "" 
Local cNome      := ""
Local nMaxNome   := 100 //Tamanho máximo do nome no cabeçalho
Local nY         := 0    
Local lCabeNome  := .T.

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+SF2->F2_PESSOA)
	cEnd       := A1_END
	cBairro    := A1_BAIRRO
	cCidade    := A1_MUN
	cEst       := A1_EST
	cCep       := Transform(A1_CEP,"@R 99999-999")
	cNome      := AllTrim(A1_NOME) + " ( " + Alltrim(SF2->F2_PESSOA) + " ) "
	lCabeNome  := Len(cNome) <= nMaxNome //Se o nome cabe no espaço
EndIf

nLin+= 100	
oPrint:Say(nLin,55,STR0012,oFont2,100)//Produto: 	
oPrint:Say(nLin,300,aCabec[DESCRI],oFont,100)	
oPrint:Say(nLin,1650,STR0013,oFont2,100)// Lote: 
oPrint:Say(nLin,1850,aCabec[LOTE],oFont,100)

nLin+=50
oPrint:Say(nLin,55,STR0014,oFont2,100) //Quantidade:
oPrint:Say(nLin,300,transform(alltrim(STR(aCabec[QUANT])),"@ 99999999,99999") + " " + SD2->D2_CODUM,oFont,100)
oPrint:Say(nLin,1650,STR0015,oFont2,100) // N.F:
oPrint:Say(nLin,1850,aCabec[DOC],oFont,100)

nLin+=50	
oPrint:Say(nLin,55,STR0016,oFont2,100)//Cliente:
oPrint:Say(nLin,300,cNome,oFont,100)

nLin += 150       
oPrint:Line(nLin,51,nLin,2400) 

nLin += 50
oPrint:Say(nLin,150,STR0017,oFontContN,100) // PROPRIEDADES COLUNA
oPrint:Say(nLin,650,STR0018,oFontContN,100)//ESPECIFICAÇÕES COLUNA
oPrint:Say(nLin,1550,STR0019,oFontContN,100) //RESULTADOS COLUNA

nLin +=100
oPrint:Line(nLin,51,nLin,2400)

nLin +=90
oPrint:Say(nLin,150,PADR(STR0020,20)+":",oFontContN,100) // ASPECTO LINHA

If Len(aCabec) > 4
	oPrint:Say(nLin,650,aCabec[ASPECTO1],oFont3,100) // ASPECTO ESPECIFICAÇÕES
	oPrint:Say(nLin,1550,aCabec[ASPECTO2],oFont3,100) // ASPECTO RESULTADOS
EndIf

nLin +=320
oPrint:Say(nLin,150,PADR(STR0021,20)+":",oFontContN,100)//ESPECIFICAÇÕES LINHA 

If Len(aCabec) > 4
	oPrint:Say(nLin,650,aCabec[TONALIDADE1],oFont3,100)//ESPECIFICAÇÕES - ESPECIFICAÇÕES
	oPrint:Say(nLin,1550,aCabec[TONALIDADE2],oFont3,100)//ESPECIFICAÇÕES - RESULTADOS
EndIf

nLin +=320
oPrint:Say(nLin,150,PADR(STR0022,20)+":",oFontContN,100)//RESULTADOS LINHA

If Len(aCabec) > 4
	oPrint:Say(nLin,650,aCabec[CONCENTRACAO1],oFont3,100)//ESPECIFICAÇÕES - ESPECIFICAÇOES	
	oPrint:Say(nLin,1550,aCabec[CONCENTRACAO2],oFont3,100)//ESPECIFICAÇÕES - RESULTADOS 
EndIf

nLin += 200 
oPrint:Line(nLin,51,nLin,2400)			

nLin+=200		
oPrint:Line(nLin,51,nLin,2400)//ThinLine()	

nLin+=100		
oPrint:Say(nLin,55,STR0023,oFont14N,100) //"OBERVAÇÕES:"

nLin+= 100	
oPrint:Say(nLin,55,PADR(STR0024,30),oFont,100) // Data de fabricação:

If Len(aCabec) > 4
	oPrint:Say(nLin,400,DTOC(SF2->F2_EMISSAO - aCabec[DIASFABRICACAO]),oFont,100)   
EndIf

nLin+= 50	
oPrint:Say(nLin,55,PADR(STR0025,30),oFont,100) // Data de validade:		

If Len(aCabec) > 4
	oPrint:Say(nLin,400,DTOC(SF2->F2_EMISSAO + aCabec[DIASVALIDADE]),oFont,100)
EndIf

nLin+=200	
If Len(aCabec) > 4
	aObs := QuebraTexto(aCabec[OBS], 150, Space(1))	       
	oPrint:Say(nLin,55,aObs[01],oFont,300)	
	
	For nY := 2 To Len(aObs)
		nLin += 50
		oPrint:Say(nLin,55,aObs[nY],oFont,200)		
	Next nY
EndIf
nLin+=200	
oPrint:Line(nLin,51,nLin,2400)//ThinLine()	

nLin+=200
oPrint:Say(nLin,55,STR0026,oFont,100)//"DATA DE EMISSÃO:
oPrint:Say(nLin,500,Alltrim(DtoC(dDataBase())),oFont2,100)     		
oPrint:Say(nLin,1800,STR0027,oFont,100)//"Emitido eletronicamente

nLin+=50
oPrint:Say(nLin,1840,STR0028,oFont,100)//Dispensa assinatura	

nLin+=50
oPrint:Line(nLin,51,nLin,2400)//ThinLine()			
							
nX1Box:=nX2Box+100
nX2Box+=100

Return    

//-------------------------------------------------------------------
/*/{Protheus.doc} GetObs
Tela como dados do relatório para informar observação para ser impresso
@return  cObs  Retorna a observação do item que será exibido no Relatório
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetObs()
Local cObs       := ""
Local aTela      := {}
Local oMultGet  
Local oDlg

oDlg := MSDialog():New(180,180,630,650,'Laudo de análise',,,,,CLR_BLACK,CLR_WHITE,,,.T.)
aTela := 	{SF2->F2_DOC,;
			SF2->F2_SERIE,;
			AllTrim(SD2->D2_CODPROD) + " - " + AllTrim(SD2->D2_DESCRI) ,;
			SF2->F2_EMISSAO,;
			"FABRICACAO",;
			"LOTE",;
			SD2->D2_LOTE}

TSay():New(01,01,{||STR0029},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //Série:
TGet():Create( oDlg,{||aTela[2]},01,50,005,009,"@!",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,aTela[2],,,, )

TSay():New(15,01,{||STR0030},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //Nota Fiscal:
TGet():Create( oDlg,{||aTela[1]},15,50,010,009,"@!",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,aTela[1],,,, )

TSay():New(30,01,{||STR0031},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)//Produto:
TGet():Create( oDlg,{||aTela[3]},30,50,170,009,"@!",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,aTela[3],,,, )

TSay():New(45,01,{||STR0032},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)//Data de emissão:
TGet():Create( oDlg,{||DTOC(aTela[4])},45,50,008,009,"@ 99/99/99",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,DTOS(aTela[4]),,,, )

cDtfabri := DTOC(aTela[4] - SBM->BM_DTFABRI)
TSay():New(60,01,{||STR0033},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)//Data de fabricação
TGet():Create( oDlg,{||cDtfabri},60,50,008,009,"@ 99/99/99",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,cDtfabri,,,, )
  
cDtvali :=  DTOC(aTela[4] + SBM->BM_DTVALID)
TSay():New(75,01,{||STR0034},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //Data de validade:
TGet():Create( oDlg,{||cDtvali},75,50,008,009,"@ 99/99/99",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,cDtvali,,,, )

TSay():New(90,01,{||STR0035},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //Lote
TGet():Create( oDlg,{||aTela[7]},90,50,039,009,"@!",,0,,,.F.,,.T.,,,,,,,.T.,.F.,,aTela[7],,,, )

TSay():New(105,01,{||STR0036},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)//Observação:
oMultGet := TMultiget():Create(oDlg,{|u|if(Pcount()>0,cObs:=u,cObs)},115,03,180,079,,,,,,.T.,,,,,,,{|| ValTamObs(cObs)})  
oMultGet:SetFocus()

TSay():New(195,03,{||STR0037},oDlg,,oFont,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //"Máximo de 180 Caracteres"
TButton():Create( oDlg,195,140,STR0038,{||oDlg:End()},40,10,,,,.T.,,,,,,) // OK
oDlg:Activate()

Return alltrim(strtran(alltrim(cObs),CHR(13)+chr(10)," "))

//-------------------------------------------------------------------
/*/{Protheus.doc} ValTamObs
Valida tamanho do texto da função GetObs
@return  lRet  Retorna verdadeiro se o texto for menor que 180 caracteres
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValTamObs(cObs)
Local lRet       := .T.
DEFAULT cObs       := ""

If Len(cObs) <= 180
	lRet := .T.
Else             
	msgalert(STR0037) //"Máximo de 180 Caracteres"
	lRet := .F.
EndIf

Return lRet