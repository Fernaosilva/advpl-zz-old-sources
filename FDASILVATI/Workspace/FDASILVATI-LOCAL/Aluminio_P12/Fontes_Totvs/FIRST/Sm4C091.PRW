#INCLUDE "sm4c091.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"
#DEFINE SEPARADOR Space(1)


//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C091
Impressão do Pedido Venda
@author David Araujo de Moraes
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4C091(cPedIniAux,cPedFinAux,dDataIni,dDataFim,nImpImpAux,nImpEmpAux,lAutoAux)

Private cPedIni   := cPedIniAux
Private cPedFin   := cPedFinAux
Private nImpImp   := nImpImpAux
Private nImpEmp   := nImpEmpAux
Private nX1Box    := 0 //Posição Horizontal Inicial do Box
Private nY1Box    := 0 //Posição Vertical Inicial do Box
Private nX2Box    := 0 //Posição Horizontal Final do Box
Private nY2Box    := 0 //Posição Vertical Final do Box
Private nLin      := 0
Private lAuto     := lAutoAux
Private oFont     := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
Private oFont2    := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFont3    := TFont():New("Courier New",,10,,.F.,,,,,.F.)
Private oFont3N   := TFont():New("Courier New",,10,,.T.,,,,,.F.)
Private oFont14N  := TFont():New("Arial",,14,,.T.,,,,,.F.)
Private oFont14	  := TFont():New("Arial",,14,,.F.,,,,,.F.)
Private oFontTit2 := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
Private oFontContN:= TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
Private oFontCont := TFont():New("Times New Roman",,12,,.F.,,,,,.F.)
Private oPrint
Private aCadFil   := FWFilManut( cFilAnt )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta configurações gráficas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:= TMSPrinter():New( STR0091 ) //"Emissão do Pedido de Venda"
oPrint:SetPortrait() //Seta como retrato
oPrint:Setup()

Processa({|lEnd| FImpRel(@lEnd,dDataIni,dDatafim)},STR0001,STR0092) //"Impressao do Pedido de Venda" //"Aguarde..."

oPrint:Preview()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FImpRel
Impressão do Pedido Venda
@author David Araujo de Moraes
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FImpRel(lEnd,dDataIni,dDataFim)
Local nValTot     := 0
Local nX          := 0
Local nY          := 0            
Local nPuloPag    := 2950 //Determina o salto da página qdo os itens ultrapassar o tamanho da página
Local aDescPro    := {}
Local aObs        := {}
Local lCabeNome   := .T. //Indica se o nome (empresa/cliente cabe na linha)
Local nMaxNome    := 50  //Tamanho máximo de nome.

DbSelectArea("SC5")
DbSetOrder(1)
DbSeek(xFilial("SC5")+MV_PAR01,.T.)
While SC5->(!Eof()) .And. SC5->C5_NUM <= mv_par02 .And. SC5->C5_FILIAL == xFilial("SC5")
	IncRegua()
	
	If SC5->C5_EMISSAO < dDataIni .Or. SC5->C5_EMISSAO > dDataFim
		SC5->( DbSkip() )
		Loop
	EndIf
	
	FImpCab() //Cabeçalho Empresa
	
	FCabecCli()//Cabeçalho Cliente
	
	oPrint:Say(nLin,2600,SC5->C5_NUM,oFont14,100)
	
	DbSelectArea("SC6")
	DbSetOrder(1)
	DbSeek(xFilial("SC6")+SC5->C5_NUM)

	While SC6->(!Eof()) .And. SC6->C6_NUM == SC5->C5_NUM .And. SC6->C6_FILIAL == SC5->C5_FILIAL
		If nLin > nPuloPag
			nLin+=50
			oPrint:Line(nLin,51,nLin,2400)//ThinLine()			
			nLin+=50
			oPrint:Say(nLin,055,PadL(STR0093,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina" //"Pedido Continua na Proxima Pagina"
			nLin+=50
			oPrint:Line(nLin,51,nLin,2400)//ThinLine()
			FImpCab() //Cabeçalho Empresa
			FCabecCli()//Cabeçalho Cliente
		EndIf
		nLin+=50                       
		
		nValTot += 	SC6->C6_TOTAL
		
		If MV_PAR08 == 1 //Imprime Auxiliar
			aDescPro := QuebraTexto(Alltrim(SC6->C6_DESCRI)+" "+Alltrim(POSICIONE("SB1",1,SC6->C6_CODPROD,"B1_DESCAUX")), 70, Space(1))
		Else
			aDescPro := QuebraTexto(SC6->C6_DESCRI, 70, Space(1))
		EndIf
		
		oPrint:Say(nLin,55,Transform(SC6->C6_QUANT,"@E 99,999,999"),oFont3,100)//Quantidade
		oPrint:Say(nLin,300,SC6->C6_CODUM,oFont3,100)//Unidade
		oPrint:Say(nLin,500,aDescPro[1],oFont3,100)//Descricao
      	oPrint:Say(nLin,1800,Transform(SC6->C6_PRCUNI,"@E 99,999,999.99"),oFont3,100)//"Vlr unitário"
		oPrint:Say(nLin,2100,Transform(SC6->C6_TOTAL,"@E 99,999,999.99"),oFont3,100)// "Vlr Total"
		
  		If Len(aDescPro) > 1
			For nX := 2 TO Len(aDescPro)
				nLin+=50
				oPrint:Say(nLin,500,aDescPro[nX],oFont,100)			
			Next nX
		EndIf

		SC6->(	DbSkip())
	EndDo
	nLin+=50

	If nLin > nPuloPag
		nLin+=50
		oPrint:Line(nLin,51,nLin,2400)//ThinLine()
		nLin+=50
		oPrint:Say(nLin,055,PadL(STR0093,90),oFontTit2,100)  // "Pedido Continua na Proxima Pagina" //"Pedido Continua na Proxima Pagina"
		nLin+=50
		oPrint:Line(nLin,51,nLin,2400)//ThinLine()
		FImpCab() //Cabeçalho Empresa
		FCabecCli()//Cabeçalho Cliente
	EndIf
	oPrint:Line(nLin,51,nLin,2400)//ThinLine()
    
	nLin+=50
	oPrint:Say(nLin,55,STR0094,oFont,100)//Vendedor //"Vendedor(a):"
	oPrint:Say(nLin,250,SUBSTR(POSICIONE("SA1",1,SC5->C5_VEND1,"A1_NOME"),1,50),oFont,100)
	
	oPrint:Say(nLin,1815,STR0095,oFont3N,100)//Valor Total //"Valor Total:"
	oPrint:Say(nLin,2100,Transform(nValTot,"@E 99,999,999.99"),oFont3,100)
	
	nLin+=50
	
	oPrint:Say(nLin,55,STR0096,oFont14N,100)//Observacao //"OBERVAÇÕES:"
	nLin+=50
	
	aObs := QuebraTexto(SC5->C5_MENNOTA, 100, Space(1))
	
	oPrint:Say(nLin,55,aObs[01],oFont,100)
	
	For nY := 2 To Len(aObs)
		nLin += 50
		oPrint:Say(nLin,55,aObs[nY],oFont,200)		
	Next nY

	nLin+=100

	oPrint:Say(nLin,55,STR0097,oFontCont,100)//"Declaro ter recebido os itens acima relacionados" //"Declaro ter recebido o(s) item(ns) acima relacionado(s)"
	oPrint:Say(nLin,1300,STR0097,oFontCont,100)//"Declaro ter recebido os itens acima relacionados" //"Declaro ter recebido o(s) item(ns) acima relacionado(s)"
	
	nLin+=100	
	oPrint:Say(nLin,55,STR0098,oFontCont,100)// //"DATA: ___/___/___       HORA: __________ "
	oPrint:Say(nLin,1300,STR0098,oFontCont,100)// //"DATA: ___/___/___       HORA: __________ "

	nLin+=200		
	oPrint:Line(nLin,51,nLin,1000)//ThinLine()
	oPrint:Line(nLin,1300,nLin,2249)//ThinLine()

	nLin+=50
	
	lCabeNome := (Len(AllTrim(aCadFil[3][1][1]))<= nMaxNome .And. Len(AllTrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")))<= nMaxNome)	
		
	oPrint:Say(nLin,55,Left(aCadFil[3][1][1],nMaxNome),oFontCont,100)//NOME DA EMPRESA
	oPrint:Say(nLin,1300,Left(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME"),nMaxNome),oFontCont,100)//NOME DO CLIENTE
	
	nLin+=50
	
	//Se o nome não cabe em uma única linha imprime o restante do nome na linha de baixo.
	If(!lCabeNome)
		oPrint:Say(nLin,55,Substr(aCadFil[3][1][1],nMaxNome+1),oFontCont,100)//NOME DA EMPRESA
		oPrint:Say(nLin,1300,Substr(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME"),nMaxNome+1),oFontCont,100)//NOME DO CLIENTE
		nLin+=50
	EndIf
	
	

	oPrint:Line(nLin,51,nLin,2400)//ThinLine()

	nLin+=50

	oPrint:Say(nLin,55,STR0099,oFont,100)//"RELATÓRIO IMPRESSO" //"RELATÓRIO IMPRESSO:"
	oPrint:Say(nLin,500,DtoC(dDataBase)+SPACE(10)+Time(),oFont2,100)//"RELATÓRIO IMPRESSO"
	
	nLin+=50
	
	oPrint:Say(nLin,55,STR0100+STR0101,oFontContN,100)//"RELATÓRIO IMPRESSO"	 //"Declaro ter recebido:__________ "###"Cupom(ns) das seguintes numerações:______________________________________________"

	SC5->(	DbSkip())
EndDo


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FImpCab
Impressão Cabelho do relatório
@author David Araujo de Moraes
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FImpCab()

Local nMaxEnder  := 65 //Tamanho máximo do espaço dedicado ao endereço
Local cEnder     := ""
Local lCabeEnde  := .T.
 
nX1Box := 40   //Posição Horizontal Inicial do Box
nY1Box := 35   //Posição Vertical Inicial do Box
nX2Box := 440  //Posição Horizontal Final do Box
nY2Box := 2350 //Posição Vertical Final do Box 4850
nLin   := 50

oPrint:EndPage()
oPrint:StartPage()

//Imprime Logotipo
If Empty(GetMv("MV_LOGPDV"))
	oPrint:SayBitmap(0100,0250,GetLogoFst(), 0360, 0260)
Else
	oPrint:SayBitmap(0100,0250,GetMv("MV_LOGPDV"), 0360, 0260)
EndIf

//Box Cabeçalho PDV
oPrint:Box(130,1300,230,1400)
oPrint:Box(270,1300,370,1400)
oPrint:Say(150,1430,STR0102,oFont14N,100)//"COLETAR" //"COLETAR"
oPrint:Say(290,1430,STR0103,oFont14N,100)//"ENTREGAR" //"ENTREGAR"

oPrint:Say(150,1900,STR0104,oFont,100)//"DATA PEDIDO: //"Data Pedido:"
oPrint:Say(150,2200,DTOC(SC5->C5_EMISSAO),oFont,100)

nLin+=200

//Imprime Empresa
If nImpEmp == 1
	cEnder := AllTrim(aCadFil[3][1][3])+" "+AllTrim(aCadFil[3][1][9])
	lCabeEnde := Len(cEnder) <= nMaxEnder //Se o endereço cabe n o espaço dedicado a ele
	
	nLin+=100
	
	oPrint:Say(nLin,55,Left(cEnder,nMaxEnder),oFont,100)
	nLin+=50
	
	If(!lCabeEnde)
		oPrint:Say(nLin,55,Substr(cEnder,nMaxEnder+1),oFont,100)
		nLin+=50
	EndIf
		
	oPrint:Say(nLin,55,AllTrim(aCadFil[3][1][7])+"/"+AllTrim(aCadFil[3][1][8]) + "     CEP: "+ AllTrim(aCadFil[3][1][10]),oFont,100)
	nLin+=50
	oPrint:Say(nLin,55,AllTrim(STR0105+aCadFil[3][1][5]),oFont,100) //"TEL: "
Else
	nLin+=100
EndIf

oPrint:Say(nLin,1900,STR0106,oFont14N,100) //"PEDIDO: "
oPrint:Say(nLin,2200,SC5->C5_NUM,oFont14,100)

oPrint:Line(nLin+50,51,nLin+50,2400)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} FCabecCli
Impressão Cabelho do Cliente
@author David Araujo de Moraes
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FCabecCli()
Local cEnd       := ""
Local cBairro    := ""
Local cCidade    := ""
Local cEst       := ""
Local cCep       := "" 
Local cNome      := ""
Local cEnder     := ""
Local nMaxNome   := 65 //Tamanho máximo do nome no cabeçalho
Local nMaxEnder  := 65 //Tamanho máximo do endereço
Local lCabeNome  := .T.
Local lCabeEnder := .T.

nLin+= 100
oPrint:Say(nLin,55,STR0107,oFont2,100)//Cliente //"Cliente:"

cNome := AllTrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME"))

lCabeNome := Len(cNome)<=nMaxNome //Se o nome cabe no espaço

oPrint:Say(nLin,300,Left(cNome,nMaxNome),oFont,100)

oPrint:Say(nLin,1500,STR0108,oFont2,100)//Cond. Pagto: //"Cond. Pagto:"
oPrint:Say(nLin,1800,POSICIONE("SE6",1,SC5->C5_COND,"E6_DESCRI"),oFont,100)

nLin+=50
//Se não coube
If(!lCabeNome)
	oPrint:Say(nLin,300,Substr(cNome,nMaxNome+1),oFont,100)
	nLin+=50
EndIf

cEnd    := Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))
cBairro := Alltrim(SA1->A1_BAIRRO)
cCidade := Alltrim(SA1->A1_MUN)
cEst    := SA1->A1_EST
cCep    := Transform(SA1->A1_CEP,"@R 99999-999")

oPrint:Say(nLin,55,STR0109,oFont2,100)//Endereço //"Endereço:"

cEnder :=AllTrim(cEnd+" - "+cBairro+" - "+cCidade+" - "+cEst+" - "+cCep)
lCabeEnder := Len(cEnder)<= nMaxEnder  //Se endeço cabe em uma linha

oPrint:Say(nLin,300,Left(cEnder,nMaxEnder),oFont,100)

oPrint:Say(nLin,1500,STR0110,oFont2,100)//Contato //"Contato:"
oPrint:Say(nLin,1800,SC5->C5_CONTATO,oFont,100)
nLin+=50	

//Caso sobrou um pedaço do endereço a ser impresso:
If(!lCabeEnder)
	oPrint:Say(nLin,300,Substr(cEnder,nMaxEnder+1),oFont,100)
	nLin+=50
EndIf

nX1Box:=nX2Box+100
nX2Box+=100

//Cabec Itens
oPrint:Line(nLin,51,nLin,2400)
oPrint:Say(nLin,180,STR0019,oFont3N,100) 		//"Qtde"
oPrint:Say(nLin,300,STR0111,oFont3N,100)		//"Unid."
oPrint:Say(nLin,500,STR0112,oFont3N,100)		//"Descrição"
oPrint:Say(nLin,1820,STR0113,oFont3N,100)		//"Vlr unitário"
oPrint:Say(nLin,2180,STR0114,oFont3N,100)		//"Vlr Total"
oPrint:Line(nLin+50,51,nLin+50,2400)

Return