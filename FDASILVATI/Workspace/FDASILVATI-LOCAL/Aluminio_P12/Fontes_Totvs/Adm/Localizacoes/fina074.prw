#INCLUDE "fina074.ch"
#include 'protheus.ch'
#include 'tcbrowse.ch'

#DEFINE _RECSE1 		1
#DEFINE _BAIXAS 		2
#DEFINE _SALDO  		3
#DEFINE _MARCADO		"LBTIK"
#DEFINE _DESMARCADO		"LBNO"
#DEFINE _PRETO   		"BR_PRETO"
#DEFINE _AMARELO    	"BR_AMARELO"
#DEFINE _AZUL       	"BR_AZUL"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA074   ºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para geracao de diferencias de cambio no contas a    º±±
±±º          ³pagar.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jonathan Glez ³10/05/16³TURWBP³Se agrega filtro en la funcion Fa074GDif³±±
±±³              ³        ³      ³para no procesar los documentos con TRM ³±±
±±³              ³        ³      ³pactada. Cambios para Colombia          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fina074()

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFiltro	:=	""
Local bFiltro
Local nA		:= 0

Private aIndices		:=	{} //Array necessario para a funcao FilBrowse
Private bFiltraBrw := {|| .T. }
Private aRecSE1		:={}
Private cMoedaTx,nC	:=	MoedFin()
//Declaracao de variaveis Multimoeda
Private aTxMoedas	:=	{}
Private lCmpMda	:=	SFR->(FieldPos("FR_MOEDA")) > 0
Private aExecLog	:=	{}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restringe o uso do programa ao Financeiro e Sigaloja			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(AmIIn(6,12,17,72))		// S¢ Fin e Loja e EIC e SIGAPHOTO
	Return
Endif

Private aRotina := MenuDef()

If SFR->(FieldPos("FR_MOEDA"))<>0
	Aadd(aRotina,{ OemToAnsi(STR0025),"FA074SETMOE()",0,1})		// Modificar tasas }
	Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
	For nA	:=	2	To nC
		cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
		If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
			Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
		Else
			Exit
		Endif
	Next
EndIf
AjustaSX1("FIN74A")
Pergunte("FIN74A",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica o numero do Lote 											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cLote
LoteCont( "FIN" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabe‡alho da tela de baixas								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0007) //"Diferencia de cambio cuentas a cobrar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para pre-validar os dados a serem  ³
//³ exibidos.                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ExistBlock("F074BROW")
	cFiltro	:=	ExecBlock("F074BROW",.F.,.F.,cFiltro)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So devem ser exibidos os titulos em moeda diferente ³
//³ da corrente.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cFiltro)
	cFiltro	:=	"E1_FILIAL='"+xFilial('SE1')+"' "+Iif(Empty(cFiltro),"",".And.("+ cFiltro + ")")
	bFiltro	:=	{|| FilBrowse("SE1",@aIndices,cFiltro )}
If mv_par09 == 1
		bFiltraBrw	:= bFiltro
		Eval( bFiltraBrw )
	Endif
Endif
//SetKey (VK_F12,{|a,b| AcessaPerg("FIN74A",.T.),F074SetFBrw(bFiltro)})
SetKey (VK_F12,{|a,b| AcessaPerg("FIN74A",.T.)})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endere‡a a Fun‡„o de BROWSE											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"SE1",,,,,, Fa074Legenda("SE1"))

dbSelectArea("SE1")
If !Empty(cFiltro)
If mv_par09 == 1
		EndFilBrw("SE1",@aIndices)
	Endif
Endif
dbSetOrder(1)

Set key VK_F12  To
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074Vis  ºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Visualiza o detalhe de uma diferencia de cambio             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa074Vis()
Local nRecSE1		:=	SE1->(Recno())
Local aCampos	:=	{}
Local nTotAjuste	:=	0
If SE1->E1_CONVERT <> "N"
	Help('',1,'FA074008')
	Return
Endif

Fa074GerTRB(@aCampos,@nTotAjuste)

DbSelectArea('TRB')
DbGoTop()
SE1->(MsGoTo(nRecSE1))
Fa074Tela(2,nTotAjuste,aCampos,.F.)
SE1->(DbGoTo(nRecSE1))
DbSelectArea('TRB')
DbCloseArea()
If bFiltraBrw <> Nil
	Eval(bFiltraBrw)
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074GDif ºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a diferencia de cambio para um titulo.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa074GDif(lMultiplo,aCorrecoes,lMarcados,lExterno,nMoedaCor,nTxaAtual,nMdaTit)
Local nTaxaAtu	:=	0
Local nX	:=nY	:=	0
Local nTotAjuste	:=	0
Local aStruTRB	:=	{}
Local aCampos 	:=	{}
Local nOpca		:=	2
Local cArquivo		:=	""
Local nShowCampos	:=	0
Local nIniLoop	:=	0


Local nX :=1
Local nY:= 1
Private lCmpMda:= SFR->(FieldPos("FR_MOEDA")) > 0
DEFAULT aCorrecoes	:=	{}
DEFAULT lMarcados 	:=	.F.
DEFAULT lExterno 	:=	.F.

//Verifica si tienen TRM Pactada
If cPaisLoc == "COL"
	If SE1->E1_TRMPAC == "1"
		MSGINFO( STR0058 ,STR0059 )// "No se puede ejecutar esta opcion, porque el documento tiene TRM pactada" ##INFO
		Return
	EndIf
Endif

If SFR->(FieldPos("FR_MOEDA"))==0
	mv_par10:= 1
EndIf

//Verifica se a moeda selecionada para a geracao do titulo existe.
If Empty(GetMv("MV_MOEDA"+ALLTRIM(STR(MV_PAR10))))
	Help("",1,"NMOEDADIF")
	Return
Endif

// Verifica se pode ser incluido mov. com essa data
If !(dtMovFin(dDataBase) )
	Return  .F.
EndIf
If !lMultiplo
	aRecSE1	:=	{}
	If SE1->E1_CONVERT == "N"
		Help('',1,'FA074005')
		Return
	Endif
	If SE1->E1_MOEDA  == mv_par10
	  If !lExterno
			Help('',1,'FA074011')
		EndIf
		Return
	Endif
	IF SE1->E1_EMISSAO > dDataBase
		Help('',1,'FA074009')
		Return
	Endif



	If !lCmpMda .Or. mv_par10 == 1
		nTaxaAtu	:= If(mv_par01==0,RecMoeda(dDataBase,SE1->E1_MOEDA),mv_par01)
	Else
		nTaxaAtu	:= If(mv_par01==0,RecMoeda(dDataBase,mv_par10),mv_par01)
    EndIf
	AADD(aCorrecoes,Fa074CDif(@nTaxaAtu,lExterno))
	AAdD(aRecSE1,SE1->(RECNO()))
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar se ja foi ajustado ate esta data³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*If SE1->E1_DTDIFCA >= dDataBase
	Help('',1,'FA074001')
 	Return
Endif
  */
//Monta estrutura do trb
If lMultiplo
	aadd(aStruTrb,{"TRB_MARCA"		,"C",12,0})
Endif
aadd(aStruTrb,{"TRB_ORIGEM"	,"C",10,0})
aadd(aStruTrb,{"E1_CLIENTE"	,"C",TamSx3("E1_CLIENTE")[1],TamSx3("E1_CLIENTE")[2]})
aadd(aStruTrb,{"E1_LOJA"  		,"C",TamSx3("E1_LOJA"   )[1],TamSx3("E1_LOJA"   )[2]})
aadd(aStruTrb,{"E1_PREFIXO"	,"C",TamSx3("E1_PREFIXO")[1],TamSx3("E1_PREFIXO")[2]})
aadd(aStruTrb,{"E1_NUM"			,"C",TamSx3("E1_NUM"    )[1],TamSx3("E1_NUM"    )[2]})
aadd(aStruTrb,{"E1_PARCELA"	,"C",TamSx3("E1_PARCELA")[1],TamSx3("E1_PARCELA")[2]})
aadd(aStruTrb,{"E1_TIPO"		,"C",TamSx3("E1_TIPO"   )[1],TamSx3("E1_TIPO"   )[2]})
aadd(aStruTrb,{"E1_RECIBO"		,"C",TamSx3("E1_RECIBO" )[1],TamSx3("E1_RECIBO" )[2]})
aadd(aStruTrb,{"E1_EMISSAO"	,"D",TamSx3("E1_EMISSAO")[1],TamSx3("E1_EMISSAO")[2]})
//aadd(aStruTrb,{"E1_VALOR"		,"N",TamSx3("E1_VALOR"  )[1],TamSx3("E1_VALOR"  )[2]})
aadd(aStruTrb,{"TRB_VALDIF"	,"N",TamSx3("E1_VLCRUZ" )[1],TamSx3("E1_VLCRUZ" )[2]})

nShowCampos	:=	Len(aStruTRB)

aadd(aStruTrb,{"TRB_VALOR1" 	,"N",TamSx3("E1_VALOR"  )[1],TamSx3("E1_VALOR"  )[2]})
aadd(aStruTrb,{"TRB_VALCOR"	,"N",TamSx3("E1_VLCRUZ" )[1],TamSx3("E1_VLCRUZ" )[2]})
aadd(aStruTrb,{"TRB_TIPODI"	,"C",1                      ,0                      })
aadd(aStruTrb,{"TRB_TXATU"	   ,"N",TamSx3("FR_TXATU" )[1],TamSx3("FR_TXATU" )[2]})
aadd(aStruTrb,{"TRB_TXORI"	   ,"N",TamSx3("FR_TXATU" )[1],TamSx3("FR_TXATU" )[2]})
aadd(aStruTrb,{"TRB_DTAJUS"	,"D",TamSx3("E1_EMISSAO")[1],TamSx3("E1_EMISSAO")[2]})
aadd(aStruTrb,{"E5_SEQ"	   ,"C",TamSx3("E5_SEQ" )[1],TamSx3("E5_SEQ" )[2]})

SX3->(DbSetOrder(2))
If lMultiplo
	AAdd(aCampos,{' ','TRB_MARCA' ,aStruTRB[1][2],aStruTRB[1][3],aStruTRB[1][4],"@BMP"})
	AAdd(aCampos,{' ','TRB_ORIGEM',aStruTRB[2][2],aStruTRB[2][3],aStruTRB[2][4],"@BMP"})
Else
	AAdd(aCampos,{' ','TRB_ORIGEM',aStruTRB[1][2],aStruTRB[1][3],aStruTRB[1][4],"@BMP"})
Endif
nIniLoop	:=	Len(aCampos)+1
For nX := nIniLoop To nShowCampos
	If !(aStruTRB[nX][1]$"TRB_VALDIF")
		SX3->(DbSeek(aStruTRB[nX][1]))
		AAdd(aCampos,{X3TITULO(aStruTRB[nX][1]),aStruTRB[nX][1],aStruTRB[nX][2],aStruTRB[nX][3],aStruTRB[nX][4],PesqPict("SE1",aStruTRB[nX][1])})
	Else
		AAdd(aCampos,{STR0008,aStruTRB[nX][1],aStruTRB[nX][2],aStruTRB[nX][3],aStruTRB[nX][4],PesqPict("SE1","E1_VLCRUZ")}) //"Diferencia"
	Endif
Next

cArquivo := CriaTrab(aStruTrb,.T.)
dbUseArea(.T.,__localDriver,cArquivo,"TRB",.F.,.F.)
IndRegua("TRB",cArquivo,"E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO")
For nY:= 1 To Len(aCorrecoes)
	For nX:=1 To Len(aCorrecoes[nY][_BAIXAS])
		If aCorrecoes[nY][_BAIXAS][nX][2] <> 0
			SE5->(MsGoTo(aCorrecoes[nY][_BAIXAS][nX][1]))
			Reclock('TRB',.T.)
			Replace E1_CLIENTE With SE5->E5_CLIFOR
			Replace E1_LOJA 	 With SE5->E5_LOJA
			Replace E1_PREFIXO With SE5->E5_PREFIXO
			Replace E1_NUM     With SE5->E5_NUMERO
			Replace E1_PARCELA With SE5->E5_PARCELA
			Replace E1_TIPO    With SE5->E5_TIPO
			Replace E1_EMISSAO With SE5->E5_DATA
			Replace E1_RECIBO	 With SE5->E5_ORDREC
			Replace TRB_ORIGEM With _AMARELO
			Replace TRB_VALDIF With aCorrecoes[nY][_BAIXAS][nX][2]
			//		Replace E1_VALOR   With aCorrecoes[nY][_BAIXAS][nX][3]
			Replace TRB_VALOR1 With aCorrecoes[nY][_BAIXAS][nX][3]*aCorrecoes[nY][_BAIXAS][nX][5]
			Replace TRB_VALCOR With aCorrecoes[nY][_BAIXAS][nX][3]*aCorrecoes[nY][_BAIXAS][nX][4]
			Replace TRB_TXATU  With aCorrecoes[nY][_BAIXAS][nX][4]
			Replace TRB_TXORI  With aCorrecoes[nY][_BAIXAS][nX][5]
			Replace TRB_DTAJUS With dDataBase
			Replace TRB_TIPODI With "B"
			Replace E5_SEQ With SE5->E5_SEQ
			If lMultiplo
				TRB_MARCA	:=	IIf(lMarcados,_MARCADO,_DESMARCADO)
			Endif
			MsUnLOck()
			If !lMultiplo .Or. (lMultiplo .And. lMarcados)
				If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
					nTotAjuste	-=	TRB_VALDIF
				Else
					nTotAjuste	+=	TRB_VALDIF
				EndIf
			EndIf
		Endif
	Next

	If aCorrecoes[nY][_SALDO][1] <> 0
		SE1->(MsGoTo(aCorrecoes[nY][_RECSE1]))
		Reclock('TRB',.T.)
		Replace E1_CLIENTE With SE1->E1_CLIENTE
		Replace E1_LOJA 	 With SE1->E1_LOJA
		Replace E1_PREFIXO With SE1->E1_PREFIXO
		Replace E1_NUM     With SE1->E1_NUM
		Replace E1_PARCELA With SE1->E1_PARCELA
		Replace E1_TIPO    With SE1->E1_TIPO
		Replace E1_EMISSAO With SE1->E1_EMISSAO
		Replace TRB_ORIGEM With _AZUL
		Replace TRB_VALDIF With aCorrecoes[nY][_SALDO][1]
		//		Replace E1_VALOR   With aCorrecoes[nY][_SALDO][2]
		Replace TRB_VALOR1 With aCorrecoes[nY][_SALDO][2]*aCorrecoes[nY][_SALDO][4]
		Replace TRB_VALCOR With aCorrecoes[nY][_SALDO][2]*aCorrecoes[nY][_SALDO][3]
		Replace TRB_TXATU  With aCorrecoes[nY][_SALDO][3]
		Replace TRB_TXORI  With aCorrecoes[nY][_SALDO][4]
		Replace TRB_DTAJUS With dDataBase
		Replace TRB_TIPODI With "S"
		If lMultiplo
			TRB_MARCA	:=	IIf(lMarcados,_MARCADO,_DESMARCADO)
		Endif
		MsUnLock()
		If !lMultiplo .Or. (lMultiplo .And. lMarcados)
			If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
				nTotAjuste	-=	TRB_VALDIF
			Else
				nTotAjuste	+=	TRB_VALDIF
			EndIf
		EndIf
	Endif
Next
DbGoTop()
If !lExterno
	nOpca	:=	Fa074Tela(3,nTotAjuste,aCampos,lMultiplo)
Else
	nOpca	:= 1
EndIf
If nOpca == 1
	Begin Transaction
	Processa({|| F074Grava(aRecSE1,lMultiplo,lExterno)},STR0009) //"Grabando documentos"
	End Transaction
Endif

DbSelectArea('TRB')
DbCloseArea()
Pergunte("FIN74A",.F.)
SetKey (VK_F12,{|a,b| AcessaPerg("FIN74A",.T.)})
If !lExterno .And. bFiltraBrw <> Nil
	Eval(bFiltraBrw)
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074GDifMºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a diferencia de cambio para varios titulos             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Fa074GDifM()
Local nTaxaAtu	:=	0

Local aCorrecoes	:=	{}
Local aMV_PAR		:= Array(9)
aRecSE1	:=	{}
// Verifica se pode ser incluido mov. com essa data
If !(dtMovFin(dDataBase) )
	Return  .F.
EndIf

//AjustaSX1("FIN74B")
If Pergunte("FIN74B",.T.)
	aMV_PAR[01]	:=	MV_PAR01
	aMV_PAR[02]	:=	MV_PAR02
	aMV_PAR[03]	:=	MV_PAR03
	aMV_PAR[04]	:=	MV_PAR04
	aMV_PAR[05]	:=	MV_PAR05
	aMV_PAR[06]	:=	MV_PAR06
	aMV_PAR[07]	:=	MV_PAR07
	aMV_PAR[08]	:=	MV_PAR08
	aMV_PAR[09]	:=	MV_PAR09
Else
	Pergunte("FIN74A",.F.)
	Return
Endif
Pergunte("FIN74A",.F.)

//Verifica se a moeda selecionada para a geracao do titulo existe.
If Empty(GetMv("MV_MOEDA"+ALLTRIM(STR(MV_PAR10))))
	Help("",1,"NMOEDADIF")
	Return
Endif

Processa({|| F074DifMulti(@aRecSE1,@aCorrecoes,aMV_PAR)}, STR0027) //'Calculando diferencias de cambio'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia de registros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aRecSE1) > 0
	Fa074GDif(.T.,aCorrecoes,aMV_PAR[09]==1)
Else
	If Len(aExecLog) == 0
		Help(" ",1,"RECNO")
	EndIf
EndIf

DbSelectArea('SE1')
If bFiltraBrw <> Nil
	Eval(bFiltraBrw)
Endif

FA074EXLOG(aExecLog)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074DifMuºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula as correcoes para varios titulos.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F074DifMulti(aRecSE1,aCorrecoes,aMV_PAR)
Local nTaxaAtu	:=	0
Local nCounter	:=	0
Local cAliasSE1:=	'SE1'

#IFDEF TOP
	Local lFa074Qry	:=	ExistBlock("FA074QRY")
	Local cQuery		:=	''
	Local aStru			:=	{}
	LOCAL	cQueryADD	:=	''
	Local ni := 1
#ENDIF

aExecLog := {}

ProcRegua(500)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria‡Æo da estrutura de TRB com base em SE1.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
dbSetOrder(2)
#IFDEF TOP
If TcSrvType() != "AS/400"
	aStru := dbStruct()
	cQuery := "SELECT SE1.*,"
	cQuery += "R_E_C_N_O_ RECNO "
	cQuery += "  FROM "+	RetSqlName("SE1") + " SE1 "
	cQuery += " WHERE E1_FILIAL ='" +xFilial('SE1')+ "'"
	cQuery += "   AND E1_CLIENTE Between '" + aMv_par[01] + "' AND '" + aMv_par[02] + "'"
	cQuery += "   AND E1_LOJA    Between '" + aMv_par[03] + "' AND '" + aMv_par[04] + "'"
	cQuery += "   AND E1_PREFIXO Between '" + aMv_par[05] + "' AND '" + aMv_par[06] + "'"
	cQuery += "   AND E1_NUM between '"     + aMv_par[07] + "' AND '" + aMv_par[08] + "'"
	cQuery += "   AND E1_MOEDA <> " + Alltrim(Str(mv_par10)) + ""
	cQuery += "   AND E1_CONVERT <> 'N'"
	cQuery += "   AND E1_EMISSAO <= '"+Dtos(dDataBase)+"'"
	cQuery += "   AND E1_EMIS1   <= '"+Dtos(dDataBase)+"'"
  //	cQuery += "   AND E1_DTDIFCA <'"+Dtos(dDataBase)+"'"
	cQuery += "   AND D_E_L_E_T_ <> '*' "

	// Permite a inclusão de uma condicao adicional para a Query
	// Esta condicao obrigatoriamente devera ser tratada em um AND ()
	// para nao alterar as regras basicas da mesma.
	IF lFa074Qry
		cQueryADD := ExecBlock("FA074QRY",.F.,.F.)
		IF ValType(cQueryADD) == "C".And.Len(cQueryADD) >0
			cQuery += " AND (" + cQueryADD + ")"
		ENDIF
	ENDIF

	cQuery += " ORDER BY "+ SqlOrder(SE1->(IndexKey()))

	cQuery := ChangeQuery(cQuery)


	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE1QRY', .F., .T.)

	For ni := 1 to Len(aStru)
		If aStru[ni,2] != 'C' .AND. aStru[ni,2] != "M"
			TCSetField('SE1QRY', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
		Endif
	Next
	dbSelectArea("SE1QRY")
	cAliasSE1	:=	'SE1QRY'

Else
#Endif

DbSeek(xFilial('SE1')+aMV_PAR[01]+aMV_PAR[03]+aMV_PAR[05]+aMV_PAR[07],.T.)

#IFDEF TOP

Endif
#ENDIF
While SE1QRY->(!Eof()) .And. SE1QRY->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM)<=;
	xFilial('SE1')+aMv_par[02]+aMv_par[04]+aMv_par[06]+aMv_par[08]
	#IFDEF TOP
	If TcSrvType() == "AS/400"
	#ENDIF
		If	SE1QRY->E1_MOEDA <> mv_par10
			DbSkip()
			Loop
		Endif
	#IFDEF TOP
	EndIf
	SE1->(MsGoTo(SE1QRY->RECNO))
	If Fa074TemDC(.T.)
		SE1QRY->(DbSkip())
		Loop
	EndIf

	If TcSrvType() != "AS/400"
		SE1->(MsGoTo(SE1QRY->RECNO))
	Endif
	#ENDIF
	nTaxaAtu	:= If(mv_par01==0,RecMoeda(dDataBase,(cAliasSE1)->E1_MOEDA),mv_par01)
	IncProc(STR0028+' '+(cAliasSE1)->E1_PREFIXO+"/"+(cAliasSE1)->E1_NUM) //Calculando dif. de cambio del titulo
	nCounter++
	If nCounter == 500
		nCounter	:=	0
		ProcRegua(500)
	Endif
	Aadd(aRecSE1,SE1->(Recno()))
	AADD(aCorrecoes,Fa074CDif(@nTaxaAtu))
	DbSelectArea('SE1')
	DbSetOrder(2)
	MsGoto(aRecSE1[Len(aRecSE1)])
	DbSelectArea(cAliasSE1)
	DbSkip()
Enddo
#IFDEF TOP
	If TcSrvType() != "AS/400"
		DbSelectArea(cAliasSE1)
		DbCloseArea()
		DbSelectArea('SE1')
	Endif
#ENDIF

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074Canc ºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apaga uma nota de diferencia de cambio.                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa074Canc()
Local nTotAjuste	:=	0
Local aCampos 		:=	{}
Local nX				:=	0
Local nRecSE1		:=	SE1->(Recno())
Local nIndex		:=	SE1->(IndexOrd())
Local dData
If SE1->E1_CONVERT <> "N"
	Help('',1,'FA074008')
	Return
Endif
// Verifica se pode ser incluido mov. com essa data
If !(dtMovFin(dDataBase) )
	Return  .F.
EndIf
IF SE1->E1_EMISSAO > dDataBase
	Help('',1,'FA074009')
	Return
Endif

DbSelectArea('SFR')
DbSetOrder(2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar se tem algum ajuste             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !DbSeek(xFilial()+"1"+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
	Help('',1,'FA074006')
	Return
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se algum dos titulos ajustados, tem ³
	//³algum ajuste posterior.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	dData		:=	SE1->E1_EMISSAO
	cChave	:=	PADR(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO, len(FR_CHAVDE))
	DbSelectArea('SFR')
	DbSetOrder(1)
	While !EOF() .And. FR_CARTEI=="1" .AND. FR_CHAVDE ==	cChave
      If SFR->FR_DATADI > SE1->E1_EMISSAO
			Help('',1,'FA074007')
			Return
		Endif
		DbSkip()
	Enddo
Endif

Fa074GerTRB(@aCampos,@nTotAjuste)
DbSelectArea('TRB')
DbGoTop()
SE1->(MsGoTo(nRecSE1))
nOpca	:=	Fa074Tela(5,nTotAjuste,aCampos,.F.)
SE1->(DbGoTo(nRecSE1))
If nOpca == 1
	Begin Transaction
	Processa({|| FA074Dele(nRecSE1)},STR0010) //"Borrando documentos"
	End Transaction
Endif
DbSelectArea('TRB')
DbCloseArea()
Pergunte("FIN74A",.F.)
SetKey (VK_F12,{|a,b| AcessaPerg("FIN74A",.T.)})
DbSelectArea('SE1')
DbSetOrder(nIndex)
/*
If bFilBrw <> Nil
	Eval(bFilBrw)
Endif
*/
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074CDif ºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula a diferencia de cambio para um titulo.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fa074CDif(nTaxaAtu,lExterno)
Local nValor	:=	0
Local nTotComp	:=	0
Local dUltDif	:=	Ctod('')
Local nX			:=	0
Local aBaixas	:=	{}
Local nTxOrig	:=	0
//Local	aSaldoInv:={0,0,0,0,0,Nil}
Local	aSaldo   :={0,0,0,0}
Local nI := 1
Local nTxBaixa:=0
Local lAchouSFR := .F.
Local lAchouDt:=.f.
Local nTxAt:=0
Local lRet := .T.
Private aBaixaSE5	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega a taxa da ultima correcao, e os titulos do SIGAEIC para os que mudou ³
//³o VLCRUZ, para recorregir estes valores e a data do ultimo ajuste.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cPaisLoc == "ARG" .And. FunName() == "FINA074"
	If SE1->E1_SALDO == 0 .And. !Empty(SE1->E1_DTDIFCA) .And. !Empty(SE1->E1_BAIXA) .And. (SE1->E1_DTDIFCA >= SE1->E1_BAIXA)
		Return {SE1->(RECNO()),aBaixas,aSaldo}
	EndIf
EndIf

F074GetTx(@nTxOrig,@dUltDif,@lAchouSFR,@lAchouDt,@nTxAt)

If mv_par08==1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcular as correcoes das Baixas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Sel070Baixa( "VL /BA /CP /",SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA,SE1->E1_TIPO,@nTotComp,Nil,SE1->E1_CLIENTE,SE1->E1_LOJA)
	For nX:= 1 To Len(aBaixaSE5)
		dBaixa		:= aBaixaSE5[nX,07]
		cSequencia 	:= aBaixaSE5[nX,09]
		cChave      := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+Dtos(dBaixa)+SE1->E1_CLIENTE+SE1->E1_LOJA+cSequencia
		If dBaixa >= dUltDif .And. dBaixa <= dDataBase
			dbSelectArea("SE5")
			dbSetOrder(2)
			cTipoDoc := "BA/VL/CP"
			If ( MV_PAR06 == 3 ) .AND. ( aBaixaSE5[nX][7] == SE2->E2_EMISSAO )
				Loop // de acordo com Juan (consultor), caso parametro mv_par06 = documento, não deve-se gerar DC para baixas com mesma data da emissao do titulo
			Endif
			For nI := 1 to len( cTipoDoc) Step 3
				If dbSeek(xFilial("SE5")+substr(cTipoDoc,nI,2)+cChave)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verificar se o movimento ja foi corrigido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lAtuaBx:=.T.
					SFR->(DbSetOrder(3))
				/*	If SFR->(FieldPos("FR_MOEDA"))<>0
						If SFR->FR_MOEDA==MV_PAR10
							lRet:=.T.
						Else
							lRet:=.F.
						EndIf
					Endif	  */
					IF !SFR->(MsSeek(xFilial('SFR')+"1"+"B"+cSequencia+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))//.and. lRet
						lAtuaBx:=.T.
					  //	nTxBaixa:=0
					Else
					   While !EOF() .And. SFR->FR_CHAVOR==PADR(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO, len(SFR->FR_CHAVOR)) .And. lAtuaBx
					   	//If lRet .And. SE5->E5_DATA==SFR->FR_DATADI
					   		If SE5->E5_DATA==SFR->FR_DATADI
					   			If SFR->(FieldPos("FR_MOEDA"))<>0
					   			  	If SFR->FR_MOEDA==MV_PAR10
		                   		 	    lAtuaBx:=.F.
		                   			 Else
	                       			 	lAtuaBx:=.T.
							  		 	SFR->(DbSkip())
                        			EndIf
                        	   //	Else
					   			//	lAtuaBx:=.F.
					   			EndIf
					   		Else
					   			lAtuaBx:=.T.
							   	SFR->(DbSkip())
					   		EndIf
					   EndDo
					Endif
					If lAtuaBx
						If !Empty(SE5->E5_ORDREC)
							If ( SEL->(FieldPos("EL_TXMOE"+StrZero(MV_PAR10,2))) > 0 ) .And. MV_PAR10>1
								SEL->(DbSetOrder(1))
								SEL->(DbSeek(xFilial("SEL")+SE5->E5_ORDREC+"TB"+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))
								nTxBaixa	:=	SEL->&("EL_TXMOE"+StrZero(MV_PAR10,2))
								//Iif(SE1->E1_MOEDA==MV_PAR10,SEL->&("EL_TXMOE"+StrZero(SE1->E1_MOEDA,2)),RecMoeda(SE5->E5_DTDIGIT,SE1->E1_MOEDA))
							EndIf
						Else
							nTxBaixa	:=	(SE5->E5_VALOR/SE5->E5_VLMOED2)
						EndIf

						If nTxBaixa	== 0
							If lCmpMda .And. MV_PAR10 <> 1
								nTxBaixa	:= RecMoeda(dDataBase,MV_PAR10)
							Else
								nTxBaixa	:= RecMoeda(SE5->E5_DTDIGIT,SE1->E1_MOEDA)
							EndIf
						EndIf

						//Caso seja executado por recebimento
						//diversos a taxa atual será a taxa in formada no momento da geração do recibo
						If lExterno
							nTxBaixa:=nTxaAtual

						EndIf

						 If mv_par01 <>0
					   	nTxBaixa:=mv_par01
						EndIf

						//Verifica se a taxa contratada foi preenchida
						If !lAchouSFR
							nTxAt := Iif(SE1->E1_TXMOEDA > 0,SE1->E1_TXMOEDA,nTxAt)
						EndIf

						nVlOrig	:=Round(xMoeda(SE5->E5_VLMOED2,SE1->E1_MOEDA,MV_PAR10,dUltDif,5,nTxAt,nTxOrig),TamSx3("E1_VLCRUZ" )[2])
						nValorAtual:=Round(xMoeda(SE5->E5_VLMOED2,SE1->E1_MOEDA,MV_PAR10,SE5->E5_DATA,5,SE5->E5_TXMOEDA,nTxBaixa),TamSx3("E1_VLCRUZ" )[2])
						If lExterno
							nValorAtual	:=Round(xMoeda(SE5->E5_VLMOED2,SE1->E1_MOEDA,MV_PAR10,SE5->E5_DATA,8,nMdaTit,nTxBaixa) ,TamSx3("E1_VLCRUZ" )[2])
						EndIf
						nValor:= nValorAtual - nVlOrig
						AAdd(aBaixas,{SE5->(Recno()),nValor,SE5->E5_VLMOED2,nTxBaixa, nTxOrig})
					Endif
				Endif
			Next
		Endif
	Next
Endif
If mv_par07 ==1
	Fa074TemDC(.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcular a correcao do saldo    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCmpMda
		nSaldo := SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, "R", SE1->E1_CLIENTE, SE1->E1_MOEDA, dDataBase, ;
		dDataBase, SE1->E1_LOJA ) +SE1->E1_ACRESC - SE1->E1_DESCONT

		If lAchouSFR
			nTxMdOrig	:= nTxOrig
		ElseIf dUltDif	==	SE1->E1_EMIS1
			nTxMdOrig	:= SE1->E1_VLCRUZ/SE1->E1_VALOR
		Else
			nTxMdOrig	:=	RecMoeda(dUltDif, SE1->E1_MOEDA)
		Endif
		If lAchouSFR
			nTxMda:=nTxAt
	  	ElseIf dUltDif	==	SE1->E1_EMIS1
			nTxMda	:= SE1->E1_VLCRUZ/SE1->E1_VALOR
	  	Else
		  	nTxMda	:=	Iif(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA, RecMoeda(dUltDif, SE1->E1_MOEDA))
	  	EndIf
		If !lAchouDt
			nTxAtu:=  If(mv_par01==0,aTxMoedas[SE1->E1_MOEDA][2],mv_par01)
			nSldOrig	:=Round(xMoeda(nSaldo,SE1->E1_MOEDA,MV_PAR10,dUltDif,5,nTxMda,nTxOrig),TamSx3("E1_VLCRUZ" )[2])    //nTaxaAtu
			nSaldoAt:= Round(xMoeda(nSaldo,SE1->E1_MOEDA,MV_PAR10,dDataBase,5,nTxAtu,aTxMoedas[MV_PAR10][2]) ,TamSx3("E1_VLCRUZ" )[2])- nSldOrig
		Else
			nSaldoAt:=0
		EndIf

		aSaldo	:=	{nSaldoAt,nSaldo,aTxMoedas[SE1->E1_MOEDA][2], aTxMoedas[MV_PAR10][2]}
	Else
		nSaldo := SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, "R", SE1->E1_CLIENTE, SE1->E1_MOEDA, dDataBase, ;
		dDataBase, SE1->E1_LOJA ) +SE1->E1_ACRESC - SE1->E1_DESCONT
		aSaldo	:=	{nSaldo *(nTaxaAtu-nTxOrig),nSaldo,nTaxaAtu, nTxOrig}
	EndIf
Endif
Return {SE1->(RECNO()),aBaixas,aSaldo}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074GetTxºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega a taxa que sera considerada como a taxa original (e a  º±±
±±º          ³taxa da ultima correcao, ou a do titulo)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍ'ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F074GetTx(nTaxa,dUltDif,lAchouSFR,lAchouDt,nTaxaAt)
Local cSequencia	:=	Space(TamSx3('FR_SEQUEN')[1])
Local cTipoMov		:=	"S"

dUltDif := SE1->E1_EMIS1
If lCmpMda .And. mv_par10 <> 1
	nTaxa	:= If(mv_par01==0,RecMoeda(SE1->E1_EMIS1,mv_par10),mv_par01) //RecMoeda(SE1->E1_EMIS1,mv_par10)
Else
	nTaxa	:=	SE1->E1_VLCRUZ/SE1->E1_VALOR
EndIf
DbSelectArea('SFR')
DbSetOrder(3)
DbSeek(xFilial()+"1"+cTipoMov+cSequencia+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,.T.)
//DbSkip(-1)
While ( FR_FILIAL==xFilial() .And. FR_CARTEI=="1".And. FR_CHAVOR==PADR(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO, len(FR_CHAVOR)) ) .And. !EOF()
	If FR_FILIAL==xFilial() .And. FR_CARTEI=="1".And. FR_CHAVOR==PADR(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO, len(FR_CHAVOR))
		If FR_TIPODI=='S'
			If SFR->(FieldPos("FR_MOEDA"))>0 //.And. SFR->FR_MOEDA <> mv_par10
		 	  nTaxa:=Iif( SFR->FR_MOEDA == mv_par10,IIf(SFR->FR_MOEDA==0,RecMoeda(SFR->FR_DATADI,mv_par10), SFR->FR_TXORI),nTaxa)
		   //	nTaxa	:=	Iif(SFR->FR_MOEDA==0 .Or. SFR->FR_MOEDA == mv_par10,SFR->FR_TXATU,RecMoeda(SFR->FR_DATADI,mv_par10) )
				lAchouSFR:=.T.
			Else
				nTaxa:=SFR->FR_TXATU
			EndIf

			If SFR->(FieldPos("FR_MOEDA"))>0 .AND. SFR->FR_MOEDA == mv_par10
				dUltDif	:=	SFR->FR_DATADI
				lAchouDt:= Iif(SFR->FR_DATADI ==dDataBase,.T.,.F.)
				nTaxa:= SFR->FR_TXORI
				nTaxaAt:=SFR->FR_TXATU
			EndIf
		EndIf
	Endif
SFR->(DbSKip())
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa074GravaºAutor  ³Bruno Sobieski      ºFecha ³  10-14-04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera os titulos de diferencia de cambio.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function F074Grava(aRecSE1,lMultiplo,lExterno)
Local aTitulo	:=	{}
Local	nOpc		:= 3    // Inclusao
Local aNum		:=	{}
Local lRet		:=	.T.
Local cPrefixo	:=	mv_par02
Local cTipDeb 	:=	mv_par03
Local cTipCred	:=	mv_par04
Local cNatureza:=	mv_par05
Local nSepara  :=	mv_par06
Local lGravaData:=Iif(mv_par07==1,.T.,.F.)
Local aGerar	:=	{}
Local aBaixa	:=	{}
//Local nX:= 0
//Local nY:=	0
Local nRecSX5	:=	0
Local nY:=1
Local nX:=1
Local aSE1:={}
Local nMoedaTit := mv_par10
Local cChaveLbn := ""
Local cPrefOri  := ""
Private lMsErroAuto	:=	.F.
Private cProvent := ""
Default lExterno := .F.
If cPaisLoc $ "ARG|URU|BOL"
	nGerDocFis := MV_PAR12
EndIf
DbSelectArea("TRB")
DbGoTop()

If cPaisloc $ "ARG|BOL" .And. nGerDocFis == 1 .And. nMoedaTit == 1
	cTipDeb  := "NDC"
	cTipCred := "NCC"
EndIf

While !TRB->(EOF())
	If !lMultiPlo .Or. (Alltrim(TRB->TRB_MARCA)==_MARCADO)
		If nSepara == 1
			If (nPos	:=	Ascan(aGerar,{|x| x[2]==TRB->E1_CLIENTE+TRB->E1_LOJA}))==0
				AAdd(aGerar,{{TRB->(Recno())},TRB->E1_CLIENTE+TRB->E1_LOJA,Iif(TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG,(TRB->TRB_VALDIF*-1),TRB->TRB_VALDIF),dDataBase,TRB->E1_CLIENTE,TRB->E1_LOJA,'DC '+Dtoc(dDataBase)})
			Else
				AAdd(aGerar[nPos][1],	TRB->(Recno()))
				If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
					aGerar[nPos][3]	-=	TRB->TRB_VALDIF
				Else
					aGerar[nPos][3]	+=	TRB->TRB_VALDIF
				EndIf
			Endif
		ElseIf nSepara == 2
			If (nPos	:=	Ascan(aGerar,{|x| x[2]==TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO+TRB->E1_CLIENTE+TRB->E1_LOJA}))==0
				AAdd(aGerar,{{TRB->(Recno())},TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO+TRB->E1_CLIENTE+TRB->E1_LOJA,Iif(TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG,(TRB->TRB_VALDIF*-1),TRB->TRB_VALDIF),dDataBase,TRB->E1_CLIENTE,TRB->E1_LOJA,"DC"+TRB->E1_PREFIXO+"/"+TRB->E1_NUM})
			Else
				AAdd(aGerar[nPos][1],	TRB->(Recno()))
				If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
					aGerar[nPos][3]	-=	TRB->TRB_VALDIF
				Else
					aGerar[nPos][3]	+=	TRB->TRB_VALDIF
				ENdIf
			Endif
		Else
	   //		AAdd(aGerar,{{TRB->(Recno())},'',Iif(TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG,(TRB->TRB_VALDIF*-1),TRB->TRB_VALDIF),TRB->TRB_DTAJUS,TRB->E1_CLIENTE,TRB->E1_LOJA,TRB->E1_PREFIXO+TRB->E1_NUM+iIF(empty(TRB->E1_RECIBO),"Seq:"+TRB->E5_SEQ," RC:"+TRB->E1_RECIBO)})
	 	    AAdd(aGerar,{{TRB->(Recno())},'',Iif(TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG,(TRB->TRB_VALDIF*-1),TRB->TRB_VALDIF),TRB->TRB_DTAJUS,TRB->E1_CLIENTE,TRB->E1_LOJA,"/"+TRB->E1_PREFIXO+TRB->E1_NUM+"/"+iIF(empty(TRB->E1_RECIBO),"Seq:"+TRB->E5_SEQ," RC:"+TRB->E1_RECIBO)})
		Endif
	Endif
	TRB->(DbSkip())
Enddo
ProcRegua(Len(aGerar)*2)
For nX:=1 To Len(aGerar)
	cTipoDoc:= If(aGerar[nX][3]>0,cTipDeb,cTipCred)
	DbSelectArea('SX5')
	DbSetOrder(1)
	If cPaisloc $ "ARG|BOL".And.nGerDocFis == 1 .And. nMoedaTit == 1
		If ExistBlock("FinAltSe")
			cPrefixo:= ExecBlock("FinAltSe",.F.,.F.,{cTipoDoc})
			cPrefOri:= cPrefixo
	   	ElseIf cPaisloc $ "ARG"
			cPrefixo := LocXTipSer("SA1",cTipoDoc)
		EndIf

		If !SX5->(DbSeek(xFilial("SX5")+"01"+cPrefixo)) .And. cPaisloc $ "ARG"
			cPrefixo := LocXTipSer("SA1",cTipoDoc)
			If !MsgYesNo(STR0048 + cPrefOri + STR0049 + " "+ cPrefixo +"."+ STR0050,"Confirmación")
				Exit
			EndIf
		EndIf
	EndIf
	If SX5->(DbSeek(xFilial()+'01'+ALLTRIM(cPrefixo)))
		nTimes := 0
		While !MsRLock() .and. nTimes < 10
			nTimes++
			Inkey(.1)
			DbSeek( xFilial("SX5")+"01"+ALLTRIM(cPrefixo),.F. )
		EndDo
		If MsRLock()
			cNum	:=	Substr(X5Descri(),1,TamSX3('E1_NUM')[1])
			nRecSX5	:=	Recno()
		Else
		    If lExterno
			     lTrava:=.F.
			     lCont:=.T.
				While !lTrava // .And. lCont
					nTimes:=1
					While !MsRLock() .and. nTimes < 20
						nTimes++
						Inkey(.1)
						DbSeek( xFilial("SX5")+"01"+ALLTRIM(cPrefixo),.F. )
					EndDo
					If MsRLock()
						cNum	:=	Substr(X5Descri(),1,TamSX3('E1_NUM')[1])
						nRecSX5	:=	Recno()
						lTrava:=.T.
				//	Else
				  //		lCont:=MsgYesNo("Registro em uso por outra usuario.Deseja tentar novamente. ","Trava Registro")
					EndIf
				EndDo
			/*	If !lCont
					HELP('',1,'FA074004')
					Exit
				EndIf
	          */
			Else
				HELP('',1,'FA074004')
					Exit
			EndIf
		Endif
	Else
		HELP('',1,'FA074003')
		Exit
	Endif
	If cPaisloc $ "ARG|BOL".And. nGerDocFis == 1 .And. nMoedaTit == 1
		F74ValidNum(ALLTRIM(cPrefixo),@cNum,cTipoDoc,.F.)
	Else
		DbSelectArea("SE1")
		DbSetOrder( 1 )
		If  DbSeek( xFilial("SE1")+ALLTRIM(cPrefixo)+cNum+Space(TamSX3('E1_PARCELA')[1])+cTipoDoc)
			lRet:= .F.
		EndIf
	EndIf
	cProvent:= ""
	If lRet
		If cPaisloc == "ARG" .And. SF2->(FieldPos("F2_PROVENT"))>0
				DbSelectArea("SF2")
				dbSetOrder(1)
   				If DbSeek(xFilial("SF2")+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE+SE1->E1_LOJA)
   					cProvent:= SF2->F2_PROVENT
   				EndIf
   		EndIf
		IncProc(STR0011+ALLTRIM(cPrefixo)+"/"+cNum) //'Grabando documento : '
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclusao de documento no contas a cobrar³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aTitulo := { 	{"E1_PREFIXO"	, ALLTRIM(cPrefixo) 			,	Nil},;
		{"E1_NUM"		, cNum				, 	Nil},;
		{"E1_PARCELA"	, ''					,	Nil},;
				{"E1_TIPO"		, cTipoDoc, Nil},;
		{"E1_NATUREZ"	, cNatureza			,	Nil},;
		{"E1_CLIENTE"	, aGerar[nX][5]	,  Nil},;
		{"E1_LOJA"		, aGerar[nX][6]	,	Nil},;
		{"E1_EMISSAO"	, aGerar[nX][4]  	,  NIL},;
		{"E1_VENCTO"	, aGerar[nX][4]	,  NIL},;
		{"E1_VENCREA"	, aGerar[nX][4] 	,  NIL},;
		{"E1_ORIGEM"	, 'FINA074'			,	NIL},;
		{"E1_MOEDA"		, nMoedaTit			,	NIL},;
		{"E1_CONVERT"	, 'N'					,	NIL},;
		{"E1_HIST"		, aGerar[nX][7]	,Nil},;
		{"E1_VALOR"		, Abs(aGerar[nX][3])	,	Nil}}

		If ExistBlock('FA074CPO')
			aTitulo	:=	ExecBlock('FA074CPO',.F.,.F.,aTitulo)
		Endif
		lMsErroAuto := .F.
		If Abs(aGerar[nX][3]) > 0
			MSExecAuto({|x,y,z| FINA040(x,y,z)},aTitulo,3)
			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
			Else
				If SE1->E1_CONVERT <> 'N'
					dbSelectArea( "SE1" )
					RecLock("SE1",.F.)
					Replace E1_CONVERT With 'N'
					MsUnLock()
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de amarracao Titulo x Dif Cambio ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nY:=1 TO LEN(aGerar[nX][1])
					TRB->(dbGoTo(aGerar[nX][1][nY]))
					dbSelectArea( "SFR" )
					RecLock("SFR",.T.)
					REPLACE FR_FILIAL 	WITH	xFilial()
					Replace FR_CHAVDE	WITH	SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
					Replace FR_CHAVOR	WITH	TRB->E1_CLIENTE+TRB->E1_LOJA+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO
					Replace FR_CARTEI	WITH	"1"
					Replace FR_TIPODI	WITH	TRB->TRB_TIPODI
					Replace FR_DATADI	WITH	TRB->TRB_DTAJUS
					Replace FR_TXATU 	WITH	TRB->TRB_TXATU
					Replace FR_TXORI 	WITH	TRB->TRB_TXORI
					Replace FR_CORANT	WITH	TRB->TRB_VALCOR //CORRECOES ANT.
					Replace FR_VALOR 	WITH	TRB->TRB_VALDIF //CORRECAO (MOEDA1)
					Replace FR_GEROU 	WITH	"1"
					Replace FR_RECIBO	WITH	TRB->E1_RECIBO
					Replace FR_SEQUEN	WITH	TRB->E5_SEQ
					If SFR->(FieldPos("FR_MOEDA"))>0
						Replace FR_MOEDA With nMoedaTit
					EndIf
					MsUnLock()
				Next nY
				SX5->(DbSeek(xFilial()+'01'+ALLTRIM(cPrefixo)))
				IF RecLock("SX5",.F.)
					Replace X5_DESCRI  With Soma1(cNum)
					Replace X5_DESCENG With Soma1(cNum)
					Replace X5_DESCSPA With Soma1(cNum)
					MsUnlock()
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada p/ gravacao dos campos criados pelo usuario ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("FA074GRV")
					EXECBLOCK("FA074GRV",.F.,.F.)
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Baixa do titulo                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IncProc(STR0012+ALLTRIM(cPrefixo)+"/"+cNum) //'Bajando documento : '
				aBaixa	:=	{}
				AADD( aBaixa, { "E1_PREFIXO" 	, SE1->E1_PREFIXO		, Nil } )	// 01
				AADD( aBaixa, { "E1_NUM"     	, SE1->E1_NUM		 	, Nil } )	// 02
				AADD( aBaixa, { "E1_PARCELA" 	, SE1->E1_PARCELA		, Nil } )	// 03
				AADD( aBaixa, { "E1_TIPO"    	, SE1->E1_TIPO			, Nil } )	// 04
				AADD( aBaixa, { "E1_CLIENTE"	, SE1->E1_CLIENTE		, Nil } )	// 05
				AADD( aBaixa, { "E1_LOJA"    	, SE1->E1_LOJA			, Nil } )	// 06
				AADD( aBaixa, { "AUTMOTBX"  	, "DIF"					, Nil } )	// 07
				AADD( aBaixa, { "AUTBANCO"  	, ""					, Nil } )	// 08
				AADD( aBaixa, { "AUTAGENCIA"  	, ""					, Nil } )	// 09
				AADD( aBaixa, { "AUTCONTA"  	, ""					, Nil } )	// 10
				AADD( aBaixa, { "AUTDTBAIXA"	, SE1->E1_EMISSAO		, Nil } )	// 11
				AADD( aBaixa, { "AUTHIST"   	, STR0020				, Nil } )	// 12 //"Diferencia de cambio"
				AADD( aBaixa, { "AUTDESCONT" 	, 0						, Nil } )	// 13
				AADD( aBaixa, { "AUTMULTA"	 	, 0						, Nil } )	// 14
				AADD( aBaixa, { "AUTJUROS"		, 0						, Nil } )	// 15
				AADD( aBaixa, { "AUTOUTGAS" 	, 0						, Nil } )	// 16
				AADD( aBaixa, { "AUTVLRPG"  	, 0        				, Nil } )	// 17
				AADD( aBaixa, { "AUTVLRME"  	, 0						, Nil } )	// 18
				AADD( aBaixa, { "AUTCHEQUE"  	, ""					, Nil } )	// 19
				lMsErroAuto := .F.
				MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)
				If lMsErroAuto
					DisarmTransaction()
					MostraErro()
				Else
					If lGravaData
						aSE1:=GetaRea()
						For nY:=1 TO LEN(aGerar[nX][1])
							TRB->(dbGoTo(aGerar[nX][1][nY]))
						    SE1->(DbSetOrder(2))
							If SE1->(DbSeek(xFilial("SE1")+TRB->E1_CLIENTE+TRB->E1_LOJA+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO ))
								RecLock('SE1',.F.)
								Replace E1_DTDIFCA	With dDataBase
								MsUnLock()
							EndIf
						Next
						RestArea(aSE1)
					Endif
		        If  cPaisloc $ "ARG|BOL".And.nGerDocFis == 1 .And. nMoedaTit == 1 // Verifica se gera documento fiscal  e se a dif será em moeda 1
					F074GeraNF(aGerar[nX][3],TRB->E1_EMISSAO)
		 		EndIf

				EndIf
			EndIf
		EndIf
	Else
		Help('',1,'FA074002')
	Endif
Next

If nRecSX5 > 0
	SX5->(MsGoTo(nRecSX5))
	MsUnLock()
Endif
If !lExterno
	Pergunte("FIN74A",.F.)
//SetKey (VK_F12,{|a,b| AcessaPerg("FIN74A",.T.)})
EndIf
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa074Tela   ³ Autor ³ Bruno Sobieski      ³ Data ³ 22.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta a tela para mostrar os dados                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fina074                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa074Tela(nOpc,nTotAjuste,aCampos,lMultiplo)
Local aObjects := {}
LOCAL aPosObj  :={}
LOCAL aSize		:=MsAdvSize()
LOCAL aInfo    :={aSize[1],aSize[2],aSize[3],aSize[4],0,0}
Local nOpca		:=	2
Local oCol		:= Nil
Local oLbx
Local nX			:=	0
Local bOk,bCanc
Local nBitMaps	:=	1
Local oTotAjuste
Local aButtons	:=	{}
Local bMarkAll
Local bUnMarkAll
Local bInverte
Local lVisual 	:=	(nOpc == 2)
Local lInclui	:=	(nOpc == 3)
Local lDeleta	:=	(nOpc == 5)
Local oFont
Local nmoeda:= mv_par10

DEFINE FONT oFont NAME "Arial" BOLD

DEFAULT lMultiplo	:=	.F.

If nOpc == 2 //Chamada a visualização da Dif. de Câmbio
	nMoeda := SFR->FR_MOEDA
EndIf

If lMultiplo
	nBitMaps := 2
Endif

If !lDeleta
	bOk	:=	{|| nOpca:=	1,oDlg:End()}
	bCanc	:=	{|| nOpca:=	2,oDlg:End()}
Else
	bOk	:=	{|| IIf(Fa074DelOk(),(nOpca:=1,oDlg:End()),Nil)}
	bCanc	:=	{|| nOpca:=	2,oDlg:End()}
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Passo parametros para calculo da resolucao da tela                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aadd( aObjects, { 100, 015, .T., .T. } )
aadd( aObjects, { 100, 085, .T., .T. } )
aPosObj  := MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlg FROM aSize[7], 000 TO aSize[6], aSize[5] TITLE OemToAnsi(Iif(lDeleta,STR0014,IIf(lInclui,STR0015,STR0023))+" "+STR0024) PIXEL //"Borrado de "###"Generacion de"###"Visualizacion de"###" ajuste por diferencia de cambio"
@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4]-83 LABEL "" OF oDlg  PIXEL
@ aPosObj[1,1]+005,10 SAY OemToAnsi(STR0029+' (' + GetMv("MV_SIMB"+Alltrim(Str(nMoeda)))+')') SIZE 80, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Valor Del Ajuste
@ aPosObj[1,1]+005,080 SAY oTotAjuste VAR nTotAjuste   PICTURE PesqPict("SE1","E1_VLCRUZ",18) SIZE 65, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE
If !lInclui
	@ aPosObj[1,1]+015,010 SAY OemToAnsi(STR0030+' :  '+Dtoc(SE1->E1_EMISSAO)) SIZE 60, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Emision
	@ aPosObj[1,1]+015,072 SAY OemToAnsi(STR0031+' : '+SE1->E1_TIPO) SIZE 35, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Tipo
	@ aPosObj[1,1]+015,105 SAY OemToAnsi(STR0032+' : '+SE1->E1_PREFIXO) SIZE 40, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Prefijo
	@ aPosObj[1,1]+015,145 SAY OemToAnsi(STR0033+' : '+SE1->E1_NUM) SIZE 100, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Numero
	@ aPosObj[1,1]+025,010 SAY OemToAnsi(STR0034+' : '+Posicione('SA1',1,xFilial('SA1')+SE1->E1_CLIENTE+SE1->E1_LOJA,"SA1->A1_NOME")) SIZE 150, 7 OF oDlg PIXEL FONT oFont COLOR CLR_BLUE //Cliente
Endif
@ aPosObj[1,1],aPosObj[1,4]-82 TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg  PIXEL
@ aPosObj[1,1]+005,aPosObj[1,4]-80 BITMAP RESOURCE _AMARELO	NO BORDER SIZE 10,7 OF oDlg PIXEL
@ aPosObj[1,1]+005,aPosObj[1,4]-70 SAY STR0035  SIZE 20, 7 OF oDlg PIXEL //Recibos
@ aPosObj[1,1]+015,aPosObj[1,4]-80 BITMAP RESOURCE _AZUL	NO BORDER 	SIZE 10,7 OF oDlg PIXEL
@ aPosObj[1,1]+015,aPosObj[1,4]-70 SAY STR0036  SIZE 20, 7 OF oDlg PIXEL //Saldo

oLbx := TCBROWSE():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3]-55, , , , , , , , , , ,, , , , , .T., , .T., , .F.,,)
If lMultiplo
	oLbx:BLDblClick := {|| Fa074Mark(oLbx,@nTotAjuste,@oTotAjuste,1)}

	bMarkAll	:= { || CursorWait() ,;
	Fa074Mark(oLbx,@nTotAjuste,@oTotAjuste,2),;
	CursorArrow();
	}
	bUnMarkAll	:= { || CursorWait() ,;
	Fa074Mark(oLbx,@nTotAjuste,@oTotAjuste,3),;
	CursorArrow();
	}
	bInverte		:= { || CursorWait() ,;
	Fa074Mark(oLbx,@nTotAjuste,@oTotAjuste,4),;
	CursorArrow();
	}
	SetKey( VK_F4 , bMarkAll )
	SetKey( VK_F5 , bUnMarkAll )
	SetKey( VK_F6 , bInverte )
	aAdd( aButtons ,	{;
	"CHECKED"						,;
	bMarkAll							,;
	OemToAnsi( STR0037 + "...<F4>" )	,;			//"Marca Todos"
	OemToAnsi( STR0038 )				 ;			//"Marca"
	})

	aAdd( aButtons ,	{;
	"UNCHECKED"						,;
	bUnMarkAll							,;
	OemToAnsi( STR0039 + "...<F5>" )	,;			//"Desmarca todos"
	OemToAnsi( STR0040 )				 ;			//"Desmarca"
	})
	aAdd( aButtons ,	{;
	"PENDENTE"						,;
	bInverte							,;
	OemToAnsi( STR0041 + "...<F6>" )	,;			//"Inverte todos"
	OemToAnsi( STR0042 )				 ;			//"Inverte"
	})
Endif
For nX:=1 To nBitMaps
	//Definir colunaa com o BITMAP
	DEFINE COLUMN oCol DATA FIELDWBlock(aCampos[nX][2],Select('TRB')) BITMAP HEADER OemToAnsi(aCampos[nX][1]) PICTURE  aCampos[nX][6] ALIGN LEFT SIZE CalcFieldSize(aCampos[nX,3],aCampos[nX,4],aCampos[nX,5],aCampos[nX,2],aCampos[nX,1]) PIXELS
	oLbx:AddColumn(oCol)
Next

//Definir as demais colunas
For nX:=(nBitMaps+1) To Len(aCampos)
	DEFINE COLUMN oCol DATA FIELDWBlock(aCampos[nX][2],Select('TRB')) HEADER OemToAnsi(aCampos[nX][1]) PICTURE  aCampos[nX][6] ALIGN LEFT SIZE CalcFieldSize(aCampos[nX,3],aCampos[nX,4],aCampos[nX,5],aCampos[nX,2],aCampos[nX,1]) PIXELS
	oLbx:AddColumn(oCol)
Next

ACTIVATE MSDIALOG oDlg On INIT EnchoiceBar(oDlg,bOk,bCanc,,aButtons)


Set key VK_F4  To
Set key VK_F5  To
Set key VK_F6  To

Return nOpca

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa074Dele   ³ Autor ³ Bruno Sobieski      ³ Data ³ 22.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apaga o ajuste por diferencia de cambio                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fina074                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FA074Dele(nRecSE1)
Local aBaixa	:=	{}
Local aDifs	:=	{}
Local nX:=1
Local dUltDif
Local cSequencia	:=	Space(TamSx3('FR_SEQUEN')[1])
Local cTipoMov		:=	"S"
local nMoedaTit := mv_par10
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Baixa do titulo                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(dBGoTo(nRecSE1))
If cPaisloc $ "ARG|BOL" .And. SE1->E1_TIPO $ "NDC|NCC"
	If SE1->E1_TIPO == "NDC"
		cAlias := "SF2"
	ElseIf SE1->E1_TIPO == "NCC"
		cAlias := "SF1"
	EndIf
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If DbSeek(xFilial(cAlias)+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE+SE1->E1_LOJA)
		F074CancelNF(cAlias)
	EndIf
EndIf
IncProc(STR0043+' : '+SE1->E1_PREFIXO+"/"+SE1->E1_NUM) //Borrando baja de documento
aBaixa	:=	{}
AADD(aBaixa,{"E1_PREFIXO" 	,SE1->E1_PREFIXO		, Nil})	// 01
AADD(aBaixa,{"E1_NUM"     	,SE1->E1_NUM			, Nil})	// 02
AADD(aBaixa,{"E1_PARCELA" 	,SE1->E1_PARCELA		, Nil})	// 03
AADD(aBaixa,{"E1_TIPO"    	,SE1->E1_TIPO			, Nil})	// 04
AADD(aBaixa,{"E1_MOEDA"   	,SE1->E1_MOEDA			, Nil})	// 05
AADD(aBaixa,{"E1_TXMOEDA"	,SE1->E1_TXMOEDA		, Nil})	// 06
AADD(aBaixa,{"E1_CLIENTE" 	,SE1->E1_CLIENTE		, Nil})	// 07
AADD(aBaixa,{"E1_LOJA"		,SE1->E1_LOJA   		, Nil})	// 08
lMsErroAuto := .F.
MSExecAuto({|x,y| Fina070(x,y)},aBaixa,5)
If lMsErroAuto
	DisarmTransaction()
	MostraErro()
Else
	DbSelectArea('TRB')
	DbGoTop()
	While !EOF()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Delecao de amarracao Titulo x Dif Cambio  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SFR" )
		SFR->(dbGoTo(TRB->TRB_RECSFR))
		If FA074EstDC()
			AAdd(aDifs,SFR->FR_CHAVOR)
			RecLock("SFR",.F.)
			DbDelete()
			MsUnLock()
		EndIf
		DbSelectArea('TRB')
		DbSkip()
	Enddo
	IncProc(STR0044+' : '+SE1->E1_PREFIXO+"/"+SE1->E1_NUM) //Borrando documento
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Delecao de documento no contas a cobrar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitulo := { 	{"E1_PREFIXO"	, SE1->E1_PREFIXO	,	Nil},;
	{"E1_NUM"		, SE1->E1_NUM		, 	Nil},;
	{"E1_PARCELA"	, SE1->E1_PARCELA	,	Nil},;
	{"E1_TIPO"		, SE1->E1_TIPO		, 	Nil},;
	{"E1_NATUREZ"	, SE1->E1_NATUREZA,	Nil},;
	{"E1_CLIENTE"	, SE1->E1_CLIENTE	,  Nil},;
	{"E1_LOJA"		, SE1->E1_LOJA		,	Nil},;
	{"E1_MOEDA"		, nMoedaTit			,	NIL}}
	lMsErroAuto := .F.
	MSExecAuto({|x,y,z| FINA040(x,y,z)},aTitulo,5)
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Regravar a data de ultima diferencie de cambio calculada, com³
		//³a ultima data de DC.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX:=1 To Len(aDifs)
			dUltDif	:=	Ctod('')
			DbSelectArea('SFR')
			DbSetORder(3)
			DbSeek(xFilial()+"1"+cTipoMov+cSequencia+aDifs[nX]+'zzzzzz',.T.)
			DbSkip(-1)
			If FR_FILIAL==xFilial() .And. FR_CARTEI=="1" .And. FR_CHAVOR==PADR(aDifs[nX],len(FR_CHAVOR)) .And. FR_TIPODI=='S'
				dUltDif	:=	SFR->FR_DATADI
			EndIf
			DbSelectArea('SE1')
			DbSetOrder(2)
			MsSeek(xFilial()+aDifs[nX])
			RecLock('SE1',.F.)
			Replace E1_DTDIFCA With dUltDif
			MsUnLock()
		Next
	Endif
Endif

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa074DelOk  ³ Autor ³ Bruno Sobieski      ³ Data ³ 22.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a exclusao da diferencia de cambio                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fina074                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa074DelOk()
Local	lRet	:=	.T.

lRet	:=	(Aviso(STR0045,STR0046+CRLF+STR0017,{STR0018,STR0005})==1) //"Confirmacion"###Seran borrados todos los movimientos de diferencia de cambio visualizados.###"Confirmar"###"Cancelar"


Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa074GerTRB ³ Autor ³ Bruno Sobieski      ³ Data ³ 22.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo de trabalho para a visualizacao e delecao     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fina074                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Fa074GerTRB(aCampos,nTotAjuste)
Local aStruTRB	:=	{}
Local nX	:=	0
Local cArquivo	:=	''
Local cChave	:=	''
//Monta estrutura do trb
aadd(aStruTrb,{"TRB_ORIGEM"	,"C",10,0})
aadd(aStruTrb,{"E1_CLIENTE"	,"C",TamSx3("E1_CLIENTE")[1],TamSx3("E1_CLIENTE")[2]})
aadd(aStruTrb,{"E1_LOJA"  		,"C",TamSx3("E1_LOJA"   )[1],TamSx3("E1_LOJA"   )[2]})
aadd(aStruTrb,{"E1_PREFIXO"	,"C",TamSx3("E1_PREFIXO")[1],TamSx3("E1_PREFIXO")[2]})
aadd(aStruTrb,{"E1_NUM"			,"C",TamSx3("E1_NUM"    )[1],TamSx3("E1_NUM"    )[2]})
aadd(aStruTrb,{"E1_PARCELA"	,"C",TamSx3("E1_PARCELA")[1],TamSx3("E1_PARCELA")[2]})
aadd(aStruTrb,{"E1_TIPO"		,"C",TamSx3("E1_TIPO"   )[1],TamSx3("E1_TIPO"   )[2]})
aadd(aStruTrb,{"E1_RECIBO"		,"C",TamSx3("E1_RECIBO" )[1],TamSx3("E1_RECIBO" )[2]})
aadd(aStruTrb,{"E1_EMISSAO"	,"D",TamSx3("E1_EMISSAO")[1],TamSx3("E1_EMISSAO")[2]})
//aadd(aStruTrb,{"E1_VALOR"		,"N",TamSx3("E1_VALOR"  )[1],TamSx3("E1_VALOR"  )[2]})
aadd(aStruTrb,{"TRB_VALDIF"	,"N",TamSx3("E1_VLCRUZ" )[1],TamSx3("E1_VLCRUZ" )[2]})
aadd(aStruTrb,{"TRB_RECSFR"	,"N",10,0})

SX3->(DbSetOrder(2))
AAdd(aCampos,{' ','TRB_ORIGEM',aStruTRB[1][2],aStruTRB[1][3],aStruTRB[1][4],"@BMP"})
For nX := 2 To (Len(aStruTRB)-1)
	If !(aStruTRB[nX][1]$"TRB_VALDIF")
		SX3->(DbSeek(aStruTRB[nX][1]))
		AAdd(aCampos,{X3TITULO(aStruTRB[nX][1]),aStruTRB[nX][1],aStruTRB[nX][2],aStruTRB[nX][3],aStruTRB[nX][4],PesqPict("SE1",aStruTRB[nX][1])})
	Else
		AAdd(aCampos,{STR0008,aStruTRB[nX][1],aStruTRB[nX][2],aStruTRB[nX][3],aStruTRB[nX][4],PesqPict("SE1","E1_VLCRUZ")}) //"Diferencia"
	Endif
Next

cArquivo := CriaTrab(aStruTrb,.T.)
dbUseArea(.T.,__localDriver,cArquivo,"TRB",.F.,.F.)

SE1->(DbSetOrder(2))
cChave	:=	PADR(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,len(SFR->FR_CHAVDE))
DbSelectArea('SFR')
DbSetOrder(2)
DbSeek(xFilial()+"1"+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
While !EOF() .And. FR_CARTEI=="1" .AND. FR_CHAVDE ==	cChave
	SE1->(DbSeek(xFilial()+left(SFR->FR_CHAVOR,len(SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))))
	Reclock('TRB',.T.)
	Replace E1_CLIENTE With SE1->E1_CLIENTE
	Replace E1_LOJA 	 With SE1->E1_LOJA
	Replace E1_PREFIXO With SE1->E1_PREFIXO
	Replace E1_NUM     With SE1->E1_NUM
	Replace E1_PARCELA With SE1->E1_PARCELA
	Replace E1_TIPO    With SE1->E1_TIPO
	Replace E1_EMISSAO With SFR->FR_DATADI
	Replace E1_RECIBO  With SFR->FR_RECIBO
	Replace TRB_ORIGEM With Iif(SFR->FR_TIPODI=="S",_AZUL,_AMARELO)
	Replace TRB_VALDIF With SFR->FR_VALOR
	Replace TRB_RECSFR With SFR->(Recno())
	MsUnLock()
	If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
		nTotAjuste	-=	SFR->FR_VALOR
	Else
		nTotAjuste	+=	SFR->FR_VALOR
	EndIf
	DbSelectArea('SFR')
	DbSkip()
EndDo

DbGotop()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa074Legenda³ Autor ³ Bruno Sobieski      ³ Data ³ 22.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Fina074 e Fina074                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa074Legenda(cAlias, nReg)
Local aLegenda := { 	{"BR_VERDE", STR0018 },;	 //"Titulo en abierto"
{"BR_AZUL" , STR0019 },;	 //"Bajado parcialmente"
{"BR_AMARELO" , STR0020 },;	 //"Diferencia de cambio"
{"BR_VERMELHO", STR0021} ,;	 //"Bajado totalmente"
{"BR_PRETO"  , STR0047} } //"Ya ajustado"

Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { 'E1_CONVERT=="N"', aLegenda[3][1] } )
	Aadd(uRetorno, { 'E1_DTDIFCA>=dDataBase  ', aLegenda[5][1] } )
	Aadd(uRetorno, { 'ROUND(E1_SALDO,2) = 0', aLegenda[4][1] } )
	Aadd(uRetorno, { 'ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2)', aLegenda[2][1] } )
	Aadd(uRetorno, { '.T.', aLegenda[1][1] } )
Else
	BrwLegenda(cCadastro, STR0006 , aLegenda) //"Leyenda"
Endif

Return uRetorno

Static Function Fa074Mark(oLbx,nTotAjuste,oTotAjuste,nOpc)
Local	cChave	:=	TRB->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
Local nRecno	:=	TRB->(Recno())
Local cMarca	:=	IIf(TRB->TRB_MARCA  <> _DESMARCADO,_DESMARCADO,_MARCADO)
Local bWhile

DbSelectArea('TRB')
//Inverte o atual
If nOpc == 1
	bWhile	:=	{|| cChave==TRB->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)}
	DbSeek(cChave)
	//Marcar todos
ElseIf nOpc == 2
	bWhile	:=	{|| .T.}
	DbGoTop()
	cMarca	:=	_MARCADO
	//DesMarcar todos
ElseIf nOpc == 3
	bWhile	:=	{|| .T.}
	DbGoTop()
	cMarca	:=	_DESMARCADO
	//Inverte todos
ElseIf nOpc == 4
	bWhile	:=	{|| .T.}
	DbGoTop()
Endif
While !Eof() .And. Eval(bWhile)
	If nOpc == 1 .Or. nOpc==4 //Inverte
		cMarca	:=	IIf(TRB->TRB_MARCA  <> _DESMARCADO,_DESMARCADO,_MARCADO)
	Endif
	cMarcaAnt := TRB_MARCA
	RecLock('TRB',.F.)
	Replace TRB_MARCA  With cMarca
	MsUnlock()
	If cMarcaAnt <> cMarca
		If TRB->E1_TIPO$ MVRECANT+"/"+MV_CRNEG
			nTotAjuste	+=	(TRB->TRB_VALDIF * IIf(cMarca  <> _DESMARCADO,-1,+1))
	    Else
	    	nTotAjuste	+=	(TRB->TRB_VALDIF * IIf(cMarca  <> _DESMARCADO,1,-1))
	    eNDiF
	Endif
	DbSkip()
Enddo
DbGoTo(nRecno)
oLbx:Refresh()
oTotAjuste:Refresh()

Return
/*
Static Function F074SetFBrw(bFiltro)
If mv_par09==2.And.bFilBrw<>Nil
	EndFilBrw("SE1",@aIndices)
	bFilBrw	:=	Nil
ElseIf (mv_par09==1.And.bFilBrw==Nil)
	bFilBrw	:=	bFiltro
   Eval(bFilBrw)
Endif
Return
*/

Static Function MenuDef()
Local aRotina := { { OemToAnsi(STR0001), "PesqBrw" , 0 , 1},; //"Pesquisar" //"Busqueda"
{ OemToAnsi(STR0002)	, "AxVisual" 	, 0 , 2},; //"Visualizar" //"Visualizar"
{ OemToAnsi(STR0003)	, "Fa074Vis" 	, 0 , 2},; //"Visualizar" //"vis. Dif. cambio"
{ OemToAnsi(STR0022)	, "Fa074GDifM" , 0 , 4},;
{ OemToAnsi(STR0004)	, "Fa074GDif(.F.)" , 0 , 4},;
{ OemToAnsi(STR0005)	, "FA074CanC" 	 ,0 , 5},; //"Cancelar" //"Cancelar"
{ OemToAnsi(STR0006)	, "Fa074Legenda",0 , 6} } //"Le&genda" //"Leyenda"

Return(aRotina)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA085SetMoºAutor  ³Alexandre Silva     º Data ³  11.01.02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Configura as taxas das moedas.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA085A                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa074SetMo()

Local   lConfirmo   :=	 .F.
Local   aCabMoed	  :=	{}
Local   aTamMoed	  := {23,25,30,30}
Local   aCpsMoed    := {"cMoeda","nTaxa"}
Local	  aTmp1	     := aTxMoedas[1]
Private nQtMoedas   := Moedfin()
Private aLinMoed    :=	aClone(aTxMoedas)
Private oBMoeda
aDel(aLinMoed,1)
aSize(aLinMoed,Len(aLinMoed)-1)
/*
Set Filter to

Eval(bFiltraBrw)
*/
Posicione("SX3",2,"EL_MOEDA","X3_TITULO")
Aadd(aCabMoed,X3Titulo())
Aadd(aCabMoed,STR0026)

If nQtMoedas > 1
	Define MSDIALOG oDlg From 50,250 TO 212,480 TITLE STR0026 PIXEL //"Tasas"

		oBMoeda:=TwBrowse():New(04,05,01,01,,aCabMoed,aTamMoed,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

		oBMoeda:SetArray(aLinMoed)
		oBMoeda:bLine 	:= { ||{aLinMoed[oBMoeda:nAT][1],;
		Transform(aLinMoed[oBMoeda:nAT][2],PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oBMoeda:nAT)),TamSx3("M2_MOEDA"+AllTrim(Str(oBMoeda:nAT)))[1]))}}

		oBMoeda:bLDblClick   := {||EdMoeda(),oBMoeda:ColPos := 1,oBMoeda:SetFocus()}
		oBMoeda:lHScroll     := .F.
		oBMoeda:lVScroll     := .T.
		oBMoeda:nHeight      := 112
		oBMoeda:nWidth	      := 215
		obMoeda:AcolSizes[1]	:= 50

	DEFINE  SButton FROM 064,50 TYPE 1 Action (lConfirmo := .T. , oDlg:End() ) ENABLE OF oDlg  PIXEL
	DEFINE  SButton FROM 064,80 TYPE 2 Action (,oDlg:End() ) ENABLE OF oDlg  PIXEL
	Activate MSDialog oDlg
Else
	Help("",1,"NoMoneda")
EndIf

If lConfirmo
	AAdd(aLinMoed,{})
	aIns(aLinMoed,1)
	aLinMoed[1]	:=	aClone(aTmp1)
	aTxMoedas	:=	aClone(aLinMoed)
Endif

Return
Static Function EdMoeda()

oBMoeda:ColPos := 1
lEditCell(@aLinMoed,oBMoeda,PesqPict("SM2","M2_MOEDA"+AllTrim(Str(oBMoeda:nAT)),TamSX3("M2_MOEDA"+AllTrim(Str(oBMoeda:nAT)))[1]),2)
aLinMoed[oBMoeda:nAT][2] := obMoeda:Aarray[oBMoeda:nAT][2]

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA074TemDCºAutor  ³Marcelo Akama       º Data ³  02.09.09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se tem diferença de cambio gerada                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA074                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa074TemDC(lExecLote)
Local aAreaSFR	:= SFR->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local lRet		:= .F.
Local cChave
Local nLen
Local bValid := {||SFR->FR_TIPODI == "S" .Or. ( SFR->FR_TIPODI == "B".And.SE1->E1_SALDO == 0 )}
Default lExecLote := .F.

cChave := SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
nLen   := Len(cChave)
cChave := PADR(cChave, len(SFR->FR_CHAVOR) )
SE1->(dbSetOrder(2))
SFR->(dbSetOrder(1))
SFR->(dbSeek(xFilial("SFR")+"1"+cChave+DTOS(dDataBase), .T.))
Do While !lRet .And. SFR->FR_FILIAL==xFilial("SFR") .And. SFR->FR_CARTEI=="1" .And. SFR->FR_CHAVOR==cChave .And. SFR->FR_DATADI>=dDataBase
//	If SE1->(dbSeek(xFilial("SE1")+left(SFR->FR_CHAVDE,nLen))) .And. SE1->E1_MOEDA == mv_par10
	If Eval(bValid) .And. SE1->(dbSeek(xFilial("SE1")+left(SFR->FR_CHAVDE,nLen))) .And. SE1->E1_MOEDA == mv_par10
		If lExecLote
			aAdd(aExecLog,cChave)
		Else
			Help('',1,'FA074012')
		EndIf
		Return .T.
	EndIf
	SFR->(dbSkip())
EndDo

RestArea(aAreaSFR)
RestArea(aAreaSE1)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA074EstDCºAutor  ³Marcelo Akama       º Data ³  03.09.09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Estorna lancamentos de diferenca de cambio                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA074                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA074EstDC()
Local lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local nHdlPrv
Local cArquivo
Local nTotDoc
Local lLanctOk
Local nLinha
Local lDigita	:= .T.
Local lAglutina	:= .F.
Local lRet		:= .T.
Private cLote
Private aFlagCTB := {}

If cPaisLoc $ "ANG|COL|MEX|BOL" .And. SFR->FR_LA == "S"

	//+--------------------------------------------------------------+
	//¦ Verifica o Número do Lote 									 ¦
	//+--------------------------------------------------------------+

	dbSelectArea("SX5")
	dbSeek(xFilial()+"09FIN")
	If Found()
		If At(UPPER("EXEC"),SX5->X5_DESCRI) > 0
			cLote := &(SX5->X5_DESCRI)
		Else
			cLote := SX5->X5_DESCRI
		Endif
	Else
		cLote := "FIN"
	Endif

	nHdlPrv := HeadProva( cLote, "COFFA01", Substr( cUsuario, 7, 6 ), @cArquivo )

	If nHdlPrv <= 0
		Help(" ",1,"A100NOPROV")
		Return .F.
	EndIf

	nTotDoc := DetProva( nHdlPrv,;
	                     IIf(SFR->FR_CARTEI=="1","57B","57D"),;
	                     "COFFA01",;
	                     cLote,;
	                     @nLinha,;
	                     /*lExecuta*/,;
	                     /*cCriterio*/,;
	                     /*lRateio*/,;
	                     /*cChaveBusca*/,;
	                     /*aCT5*/,;
	                     /*lPosiciona*/,;
	                     @aFlagCTB,;
	                     /*aTabRecOri*/,;
	                     /*aDadosProva*/ )

	//+-----------------------------------------------------+
	//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
	//+-----------------------------------------------------+
	RodaProva(  nHdlPrv, nTotDoc)

	//+-----------------------------------------------------+
	//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
	//+-----------------------------------------------------+
	lRet := cA100Incl(	cArquivo,;
						nHdlPrv,;
						3,;
						cLote,;
						lDigita,;
						lAglutina,;
						/*cOnLine*/,;
						/*dData*/,;
						/*dReproc*/,;
						@aFlagCTB,;
						/*aDadosProva*/,;
						/*aDiario*/ )
	aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento

EndIf
Return lRet


Static Function AjustaSX1(cPerg)
Local aArea 		:= GetArea()
Local aHelp			:= {}

Local aHelpEspP := {}
Local aHelpPorP := {}
Local aHelpEngP := {}

Local aHelpEspS := {}
Local aHelpPorS := {}
Local aHelpEngS := {}

SX1->(DbSetOrder(1))
If cPerg == "FIN74A"
	Aadd(aHelp,{{"Informe a moeda para o titulo gerado"},;	//Portugues
					{"Enter the currency for the generated bills"},;	//Ingles
					{"Informe la moneda para los titulos generados"}})	//Espanhol


	Aadd(aHelp,{{"Informe o produto pradão utilizado","para geração do documento fiscal","da diferença de cambio"},;	//Portugues
				{"Inform the standard product which","will be used to generate an invoice","in a difference of exchange."},;	//Ingles
				{"Informe el producto estándar que","se utiliza para generar el documento","fiscal de la diferencia de cambio."}})	//Espanhol

	Aadd(aHelp,{{"Informe se deve ser gerado documento","fiscal."},;	//Portugues
				{"Informe se deve ser gerado documento","fiscal."},;	//Ingles
				{"Informe se deve ser gerado documento","fiscal."}})	//Espanhol


	PutSx1(cPerg, "10","Qual Moeda ?" ,"¿Que moneda ?","Which Currency ?","mv_cha",;
	   "N",1,0,0,"C","","","","","mv_par10","Moeda 1","Moneda 1","Currency 1","",;
	   "Moeda 2","Moneda 2","Currency 2","Moeda 3","Moneda 3","Currency 3",;
	   "Moeda 4","Moneda 4","Currency 4","Moeda 5","Moneda 5","Currency 5",;
	   aHelp[1][1],aHelp[1][2],aHelp[1][3])

	// Produto para geração de doc fiscal

	If cPaisLoc $ "ARG|URU|BOL"
		PutSx1(cPerg, "11","Produto ? ","¿Producto ?","Product ","mv_chb",;
		   "C",TAMSX3("B1_COD")[1],0,0,"G","","SB1","","","mv_par11","   ","  ","   ","",;
		   "","",""," "," "," ", " "," "," "," "," "," ",;
		   aHelp[2][1],aHelp[2][2],aHelp[2][3])

		If SX1->(dbseek(padr( "FIN74A" , Len( X1_GRUPO ) , ' ' )+"12"))
			If SX1->X1_TIPO <> "N"
				Reclock("SX1",.F.)
				REPLACE X1_TIPO WITH "N"
				SX1->(MsUnlock())
			Endif
		Else
			PutSx1(cPerg, "12","Doc. Fiscal?","¿Doc. Fiscal?","              ","mv_chc",;
		   "N",1,0,0,"C","","   ","","","mv_par12","Sim","Si     ","   ","",;
		   "Nao","No","No","",""," ", " "," "," "," "," "," ",;
		   aHelp[3][1],aHelp[3][2],aHelp[3][3])
   Endif

EndIf

 	If cPaisLoc <> "ARG" .And. cPaisLoc <> "URU" .And. cPaisLoc <> "BOL"
		If SX1->( DbSeek( Padr( cPerg,Len(SX1->X1_GRUPO))+ "11"))
   			If (SX1->X1_var01 =="mv_par11       ") == .T.
				RecLock("SX1",.F.)
				SX1->(dbDelete())
  				MsUnLock()
    		Endif
		Endif
		If SX1->( DbSeek( Padr( cPerg,Len(SX1->X1_GRUPO))+ "12"))
   			If (SX1->X1_var01 =="mv_par12       ") == .T.
				RecLock("SX1",.F.)
				SX1->(dbDelete())
  				MsUnLock()
    		Endif
		Endif
	EndIf
EndIf

//Criar Helps do Programa
aHelpEspP:=	{"Documento ya ajustado hasta la fecha","de hoy."}
aHelpPorP:=	{"Documento ja ajustado ate a data de ","hoje."}
aHelpEngP:=	{"Document already adjusted 'til today"}
PutHelp("PFA074001",aHelpPorP,aHelpEngP,aHelpEspP,.F.)

aHelpEspP:=	{"El prefijo/documento ya existe."}
aHelpPorP:=	{"O prefixo/documento ja existe."}
aHelpEngP:=	{"The prefix/document already exeists."}
PutHelp("PFA074002",aHelpPorP,aHelpEngP,aHelpEspP,.F.)

aHelpEspP:=	{"El prefijo seleccionado no esta regis-","trado en la tabla de numeracion."}
aHelpPorP:=	{"O prefixo selecionado nao esta regis-","trado na tabela de numeracao."}
aHelpEngP:=	{"The selected prefix is not","registered in the enumeration table."}
PutHelp("PFA074003",aHelpPorP,aHelpEngP,aHelpEspP,.F.)

aHelpEspP:=	{"No fue posible tener accesso exlusivo","a la tabla de numeracion."}
aHelpPorP:=	{"Nao foi possivel ter acesso exclusivo","a tabela de numeracao."}
aHelpEngP:=	{"It wasn't possible to have exclusive","access to the enumeration table"}
aHelpEspS:=	{"Intente nuevamente en unos instantes."}
aHelpPorS:=	{"Tente novamente em uns instantes."}
aHelpEngS:=	{"Try again in a few seconds"}
PutHelp("PFA074004",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074004",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"Operacion no valida para este tipo de","documento."}
aHelpPorP	:=	{"Operacao nao valida para este tipo de","documento."}
aHelpEngP	:=	{"Invalid operation for this","document type"}
aHelpEspS	:=	{"Seleccione un documento de moneda ","diferente de 1."}
aHelpPorS	:=	{"Selecione um documento de moeda ","diferente de 1."}
aHelpEngS	:=	{"Select a document in a currency","different from 1"}
PutHelp("PFA074005",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074005",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"No fueron encontrados los ajustes co-","rrespondientes a este documento."}
aHelpPorP	:=	{"Nao foram encontrados os ajustes co-","rrespondentes a este documento."}
aHelpEngP	:=	{"No ajustments for this document","were found"}
aHelpEspS	:=	{"Si se trata de un documento de diferen-","cia de cambio, verifique la consistencia","de los datos grabados."}
aHelpPorS	:=	{"Se se trata de um documento de diferen-","cia de cambio, verifique a consistencia","dos dados gravados."}
aHelpEngS	:=	{"If this document is an exchange","difference, check the data consistency."}
PutHelp("PFA074006",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074006",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"Este documento no puede ser cancelado","porque alguno de los documentos de este ","ajuste fue reajustado nuevamente."}
aHelpPorP	:=	{"Este documento nao pode ser cancelado","porque algum dos documentos de este ","ajuste foi reajustado novamente."}
aHelpEngP	:=	{"This document can't be cancelled","because some documents of this","adjustment had been adjusted again"}
aHelpEspS	:=	{"Cancele los ajustes posteriores e ","intente nuevamente"}
aHelpPorS	:=	{"Cancele os ajustes posteriores e tente","novamente"}
aHelpEngS	:=	{"Cancel all the adjustments after","this one and try again"}
PutHelp("PFA074007",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074007",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"Operacion no valida para este tipo de ","documento."}
aHelpPorP	:=	{"Operacao nao valida para este tipo de ","documento."}
aHelpEngP	:=	{"Invalid operation for this","document type"}
aHelpEspS	:=	{"Seleccione un documento de diferencia","de cambio."}
aHelpPorS	:=	{"Selecione um documento de diferenca","de cambio."}
aHelpEngS	:=	{"Select a exchange difference","document"}
PutHelp("PFA074008",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074008",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP:=	{"Fecha de emision posterior a la  ","fecha de hoy."}
aHelpPorP:=	{"Data de emissao posterior a data","de hoje."}
aHelpEngP:=	{"Typing date after today"}
PutHelp("PFA074009",aHelpPorP,aHelpEngP,aHelpEspP,.F.)

//Este HELP eh utilizado na FINXAPI
aHelpEspP	:=	{"Existe/n documento/s de diferencia de ","cambio para este titulo."}
aHelpPorP	:=	{"Existe/m documento/s de diferenca de ","cambio para este titulo."}
aHelpEngP	:=	{"There are exchange difference","documents for this bill"}
aHelpEspS	:=	{"Cancele el ajuste e intente nuevamente."}
aHelpPorS	:=	{"Cancele o ajuste e tente novamente."}
aHelpEngS	:=	{"Cancel the adjustment and try again."}
PutHelp("PFA074010",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074010",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"Operacion no valida para este tipo de ","documento."}
aHelpPorP	:=	{"Operacao nao valida para este tipo de ","documento."}
aHelpEngP	:=	{"Invalid operation for this","document type."}
aHelpEspS	:=	{"Seleccione un documento en moneda ex-","trangera."}
aHelpPorS	:=	{"Selecione um documento em moeda ex-","trangeira."}
aHelpEngS	:=	{"Select a document in a foreign","currency."}
PutHelp("PFA074011",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074011",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

//Validacao das moedas cadastradas
aHelpEspP := {"No se localizo la moneda seleccionada","para generacion del titulo."}
aHelpPorP := {"A moeda selecionada para geracao","do titulo nao foi localizada."}
aHelpEngP := {"Currency selected for bill generation","was not located."}
aHelpEspS := {"Seleccione una moneda valida para el","calculo o configure la moneda deseada","por el configurador."}
aHelpPorS := {"Selecione uma moeda valida para o","calculo ou configure a moeda desejada","pelo configurador."}
aHelpEngS := {"Select a valid currency for calculation","or configure the desired currency","in the configurator."}
PutHelp("PNMOEDADIF",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SNMOEDADIF",aHelpPorS,aHelpEngS,aHelpEspS,.F.)

aHelpEspP	:=	{"Existe/n documento/s de diferencia de ","cambio para este titulo en esa moneda", "a partir de esta fecha."}
aHelpPorP	:=	{"Existe/m documento/s de diferenca de ","cambio para este titulo nesta moeda", "a partir desta data."}
aHelpEngP	:=	{"There are exchange difference","documents for this bill in this currency", "since this date."}
aHelpEspS	:=	{"Cancele los ajustes a partir de esta", "fecha y intente nuevamente."}
aHelpPorS	:=	{"Cancele os ajustes a partir desta data", "e tente novamente."}
aHelpEngS	:=	{"Cancel the adjustments since this date", "and try again."}
PutHelp("PFA074012",aHelpPorP,aHelpEngP,aHelpEspP,.F.)
PutHelp("SFA074012",aHelpPorS,aHelpEngS,aHelpEspS,.F.)


// Helps utilizados na geraçaõ de documento fiscal
aPHelpPor := {"Não foi localizado um produto padrão",;
              "para emissão do documento fiscal."}

aPHelpEng :=  {"A standard product was not found to","issue the fiscal document."}

aPHelpSpa :=  {"No se localizo un producto estandar","para emision del documento fiscal."}


   	aHelpEspS := {"Seleccione un producto o modifique la","configuración para que no se genere","documento fiscal."}
aHelpPorS := {"Selecione um produto ou altere a configu-","ração para que não seja gerado documen-","to fiscal."}
aHelpEngS := {"Select a product or change configuration","so that fiscal document is not generated."}

PutHelp("SFA074013",aHelpPorS,aHelpEngS,aHelpEspS,.F.)
PutHelp("PFA074013",aPHelpPor,aPHelpEng,aPHelpSpa,.F.)


aPHelpPor := {"Não existe uma TES configurada para o","cliente.","A diferença de cambio possui documento fiscal",;
              "emitido, e não será possivel o cancelamento."}

aPHelpEng := {"There is no TIO configured for the custumer.","The exchange difference has the fiscal","document issued and you cannot cancel it."}

aPHelpSpa := {"No existe una TES configurada para el","cliente. La diferencia de cambio tiene","documento fiscal emitido, y no será"," posible su anulacion."}

   	aHelpEspS := {"Informe una TES en el archivo de clientes."}
aHelpPorS :=  {"Informe uma TES no cadastro de","clientes."}
aHelpEngS :=  {"Enter a TIO in custumer register."}

PutHelp("SFA074014",aHelpPorS,aHelpEngS,aHelpEspS,.F.)
PutHelp("PFA074014",aPHelpPor,aPHelpEng,aPHelpSpa,.F.)

aPHelpPor := {"Não existe uma TES configurada para","o cliente."}
  	aPHelpEng := {"There is no TIO configured for the custumer."}
  	aPHelpSpa := {"No existe una TES configurada para el cliente."}

   	aHelpEspS := {"Informe la TES en el archivo de","clientes o configure para que no se","genere documento fiscal."}
aHelpPorS := {"Informe a TES no cadastro de clientes","ou configure para que não seja gerado","documento fiscal."}
aHelpEngS := {"Enter TIO in customer register or","configure it so that fiscal document","is not generated."}

PutHelp("SFA074015",aHelpPorS,aHelpEngS,aHelpEspS,.F.)
PutHelp("PFA074015",aPHelpPor,aPHelpEng,aPHelpSpa,.F.)


RestArea(aArea)
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F084GeraNFºAutor  ³Ana Paula Nascimentoº Data ³  18.03.10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera documento fiscal para diferença de cambios geradas     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA084 e FINA085A                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F074GeraNF(nTotDif,dDataTit)
Local  lTeste:=.T.
Local aCab 			:= {} 	//Dados do cabeçalho
Local aItem 		:= {} 	//Dados do item
Local aLinea 		:= {} 	//Matriz que guarda la matriz aItem (requerido por la rutina)
Local nSigno  :=      Iif(SE1->E1_TIPO $MVRECANT+"/"+MV_CRNEG,-1,1)
Local cTipo:=  Iif(SE1->E1_TIPO == "NCC",04,02)
Local nNumNF := 0
Local lGera := .T.
Local cSerie:= "   "
Local nGerDocFis := MV_PAR12
Local cTES := ""
Local nCondPad	:= SuperGetMV( "MV_CONDPAD")
Private lMsErroAuto := .F.
DEFAULT dDataTit := dDatabase


// ******************Dados do Item*********************
DbSelectArea("SB1")
SB1->( dbSetOrder(1) )
If DbSeek(xFilial("SB1")+MV_PAR11)
	cCodProd:=SB1->B1_COD
	cUndMed:=SB1->B1_UM
	cDep:=SB1->B1_LOCPAD
Else
	Help('',1,'FA074013')
	lGera := .F.
  	DisarmTransaction()
EndIF

If lGera
	// *********** Dados da TES *****************
	DbSelectArea("SF4")
	dbSetOrder(1)
	If SE1->E1_TIPO $ "NCC" .And. !Empty(SA1->A1_TESD)
			DbSeek(xFilial('SF4')+SA1->A1_TESD)
			cTES:= SA1->A1_TESD
			cCf:= SF4->F4_CF

	Elseif SE1->E1_TIPO $ "NDC" .And. !Empty(SA1->A1_TESC)
			DbSeek(xFilial('SF4')+SA1->A1_TESC)
			cCf:= SF4->F4_CF
			cTES:= SA1->A1_TESC
			cGerNF:=  SF4->F4_DOCDIF
	Else
			Help('',1,'FA074015')
			lGera:= .F.      // Se nao tiver TES configurada no fornecedor não deverá ser gerado doc fiscal
			DisarmTransaction()
	EndIf


	If SF4->F4_DOCDIF <>"1" .And. SF4->F4_DUPLIC == "N"
		lGera:= .F.
	ElseIf SF4->F4_DOCDIF =="1" .And. SF4->F4_DUPLIC == "N"
		lGera:=.T.
	ElseIf SF4->F4_DOCDIF <>"1" .And. SF4->F4_DUPLIC == "S"
		lGera:=.F.
	ElseIf SF4->F4_DOCDIF =="1" .And. SF4->F4_DUPLIC == "S"
		lGera:=.T.
	EndIf
EndIF
// Documento Fiscal
If SE1->E1_TIPO $ "NDC" .And. lGera
   	aAdd(aCab, {"F2_CLIENTE"		, SE1->E1_CLIENTE	,Nil}) //Código Cliente
	aAdd(aCab, {"F2_LOJA"			, SE1->E1_LOJA		,Nil}) //Tienda Cliente
	aAdd(aCab, {"F2_SERIE"			, SE1->E1_PREFIXO	,Nil}) //Serie del documento
	aAdd(aCab, {"F2_DOC"			, SE1->E1_NUM		,Nil}) //Número de documento
	aAdd(aCab, {"F2_TIPO"			, "C"				,Nil}) //Tipo da nota (C=Credito / D=Debito)
	aAdd(aCab, {"F2_NATUREZ"		, ""				,Nil}) //Naturaleza (Financiero)
	aAdd(aCab, {"F2_ESPECIE"		, SE1->E1_TIPO		,Nil}) //Tipo de Documento para la tabla SF2 (RTS = Remito de Transferencia Salida)
	aAdd(aCab, {"F2_EMISSAO"		, dDatabase			,Nil}) //Fecha de Emisión
	aAdd(aCab, {"F2_DTDIGIT"		, dDatabase			,Nil}) //Fecha de Digitación
	aAdd(aCab, {"F2_MOEDA"			, SE1->E1_MOEDA		,Nil}) //Moneda
	aAdd(aCab, {"F2_TXMOEDA"		, 1					,Nil}) //Tasa de moneda
	aAdd(aCab, {"F2_TIPODOC"		, "02"				,Nil}) //Tipo de documento (utilizado en la función LOCXNF)
	aAdd(aCab, {"F2_FORMUL"			, "S" 				,Nil}) //Indica si se utiliza un Formulario Propio para el documento
	aAdd(aCab, {"F2_COND"			, nCondPad			,Nil}) //Condición de pago
	If cPaisloc == "ARG" .And. SF2->(FieldPos("F2_TPVENT"))>0 .And. SF2->(FieldPos("F2_FECDSE"))>0 .And. SF2->(FieldPos("F2_FECHSE"))>0
	 	aAdd(aCab, {"F2_TPVENT"			, "S"		    	 ,Nil}) //Tipo de venda
	 	aAdd(aCab, {"F2_FECDSE"			, dDataTit			 ,Nil}) //Tipo de venda
		aAdd(aCab, {"F2_FECHSE"			, dDatabase			 ,Nil}) //Tipo de venda


	EndIf

	If cPaisloc == "ARG" .And. SF2->(FieldPos("F2_PROVENT"))>0
		aAdd(aCab, {"F2_PROVENT"			,cProvent			 ,Nil})//
	EndIf
	// Item 1
	aAdd(aItem, {"D2_COD"			, cCodProd				,Nil}) //Código de producto
	aAdd(aItem, {"D2_UM"			, cUndMed				,Nil}) //Unidad de medida
	aAdd(aItem, {"D2_QUANT"			, 1						,Nil}) //Cantidad
	aAdd(aItem, {"D2_PRCVEN"		, nTotDif*nSigno,Nil}) //Precio de Venta
	aAdd(aItem, {"D2_TOTAL"			, nTotDif*nSigno,Nil}) //Total
	aAdd(aItem, {"D2_TES"			, cTES					,Nil}) //TES
	aAdd(aItem, {"D2_CF"			, cCf					,Nil})//Código Fiscal (completar según TES)
	aAdd(aItem, {"D2_LOCAL"			, cDep					,Nil}) //Depósito
	aAdd(aLinea, aItem)
	aItem:={}
	msExecAuto({|w,x,y,z| LocXNF(w,x,y,z)}, cTipo, aCab, aLinea, 3)
	If lMsErroAuto
		lRet := .F.
		MostraErro()
  		DisarmTransaction()
	EndIf
ElseIf SE1->E1_TIPO $ "NCC"  .And. lGera

	// Documento Fiscal
	aAdd(aCab, {"F1_FORNECE"		, SE1->E1_CLIENTE,Nil}) //Código Cliente
	aAdd(aCab, {"F1_LOJA"			, SE1->E1_LOJA   ,Nil}) //Tienda Cliente
	aAdd(aCab, {"F1_SERIE"			, SE1->E1_PREFIXO,Nil}) //Serie del documento
	aAdd(aCab, {"F1_DOC"			, SE1->E1_NUM    ,Nil}) //Número de documento
	aAdd(aCab, {"F1_TIPO"			, "D"		     ,Nil}) //Tipo da nota (C=Credito / D=Debito)
	aAdd(aCab, {"F1_NATUREZ"		, ""		     ,Nil}) //Naturaleza (Financiero)
	aAdd(aCab, {"F1_ESPECIE"		, SE1->E1_TIPO   ,Nil}) //Tipo de Documento
	aAdd(aCab, {"F1_EMISSAO"		, dDatabase		 ,Nil}) //Fecha de Emisión
	aAdd(aCab, {"F1_DTDIGIT"		, dDatabase		 ,Nil}) //Fecha de Digitación
	aAdd(aCab, {"F1_MOEDA"			, 1				 ,Nil}) //MonÙeda
	aAdd(aCab, {"F1_TXMOEDA"		, 1				 ,Nil}) //Tasa de moneda
	aAdd(aCab, {"F1_TIPODOC"		, "04"			 ,Nil}) //Tipo de documento (utilizado en la función LOCXNF)
	aAdd(aCab, {"F1_FORMUL"			, "S", 			 ,Nil}) //Indica si se utiliza un Formulario Propio para el documento
	aAdd(aCab, {"F1_COND"			, ""			 ,Nil}) //Condición de pago
	aAdd(aCab, {"F1_COND"			, ""			 ,Nil}) //Condición de pago
 	If cPaisloc == "ARG" .And. SF1->(FieldPos("F1_TPVENT"))>0 .And. SF1->(FieldPos("F1_FECDSE"))>0 .And. SF1->(FieldPos("F1_FECHSE"))>0
	 	aAdd(aCab, {"F1_TPVENT"			, "S"			,Nil}) //Tipo de Venda
	 	aAdd(aCab, {"F1_FECDSE"			, dDataTit		,Nil}) //Tipo de venda
		aAdd(aCab, {"F1_FECHSE"			, dDatabase	    ,Nil}) //Tipo de venda

	EndIf
	// Item 1

	If cPaisloc == "ARG" .And. SF1->(FieldPos("F1_PROVENT"))>0
		aAdd(aCab, {"F1_PROVENT"			,cProvent			 ,Nil})//
	EndIf
	aAdd(aItem, {"D1_COD"			, cCodProd				,Nil}) //Código de producto
	aAdd(aItem, {"D1_UM"			, cUndMed				,Nil}) //Unidad de medida
	aAdd(aItem, {"D1_QUANT"			, 1						,Nil}) //Cantidad
	aAdd(aItem, {"D1_VUNIT"			, Abs(nTotDif)	,Nil}) //Precio de Venta
	aAdd(aItem, {"D1_TOTAL"			, Abs(nTotDif)	,Nil}) //Total
	aAdd(aItem, {"D1_TES"			, cTES					,Nil}) //TES
	aAdd(aItem, {"D1_CF"			, cCf					,Nil}) //Código Fiscal (completar según TES)
	aAdd(aItem, {"D1_LOCAL"			, cDep					,Nil}) //Depósito
	aAdd(aLinea, aItem)
	aItem:={}
	msExecAuto({|w,x,y,z| LocXNF(w,x,y,z)}, cTipo, aCab, aLinea, 3)
	If lMsErroAuto
		lRet := .F.
		MostraErro()
 		DisarmTransaction()
	EndIf

EndIf



Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F084CancelNFºAutor  ³Ana Paula Nascimentoº Data ³  18.03.10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera documento fiscal no cancelamento da					  º±±
±±º			 ³diferença de cambios geradas     							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA084 e FINA085A                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F074CancelNF(cAlias)

Local aCab 			:= {} 	//Dados do cabeçalho
Local aItem 		:= {} 	//Dados do item
Local aLinea 		:= {} 	//Matriz que guarda la matriz aItem (requerido por la rutina)
Local nSigno  :=      Iif(SE1->E1_TIPO $MVRECANT+"/"+MV_CRNEG,-1,1)
Local cTipo:=  Iif(SE1->E1_TIPO == "NDC",04,02) // Grava a reversão
Local aArea:=GetArea()
Local lGera := .T.
Local cSerie:= SE1->E1_PREFIXO
Local lRet := .T.
Local cNum:= ""
Private lMsErroAuto:= .F.


DbSelectArea("SF4")
dbSetOrder(1)
If SE1->E1_TIPO $ "NDC" .And. !Empty(SA1->A1_TESD)
		DbSeek(xFilial('SF4')+SA1->A1_TESD)
		cTES:= SA1->A1_TESD
		cCf:= SF4->F4_CF

Elseif SE1->E1_TIPO $ "NCC" .And. !Empty(SA1->A1_TESC)
		DbSeek(xFilial('SF4')+SA1->A1_TESC)
		cCf:= SF4->F4_CF
		cTES:= SA1->A1_TESC
Else
	Help('',1,'FA074014')
	lGera := .F.  // Se nao tiver TES configurada no fornecedor não deverá ser gerado doc fiscal
  	DisarmTransaction()
EndIf

If lGera
	If SF4->F4_DOCDIF <>"1" .And. SF4->F4_DUPLIC == "N"
		lGera:= .F.
	ElseIf SF4->F4_DOCDIF =="1" .And. SF4->F4_DUPLIC == "N"
		lGera:=.T.
	ElseIf SF4->F4_DOCDIF <>"1" .And. SF4->F4_DUPLIC == "S"
		lGera:=.F.
	ElseIf SF4->F4_DOCDIF =="1" .And. SF4->F4_DUPLIC == "S"
		lGera:=.F.
	EndIf


	If cAlias == "SF1"
		DbSelectArea("SD1")
		dbSetOrder(1)
		DbSeek(xFilial("SD1")+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE+SE1->E1_LOJA)
		cCodProd:= SD1->D1_COD
		cUndMed:=SD1->D1_UM
		cDep :=SD1->D1_LOCAL
	Else
		DbSelectArea("SD2")
		dbSetOrder(3)
		DbSeek(xFilial("SD2")+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE+SE1->E1_LOJA)
		cCodProd:= SD2->D2_COD
		cUndMed:=SD2->D2_UM
		cDep :=SD2->D2_LOCAL
	EndIf

	cTipoDoc:=Iif(SE1->E1_TIPO$"NCC","NDC","NCC" )

	F74ValidNum(cSerie,@cNum,cTipoDoc,.T.)

EndIf
 // Caso esteja cancelando debito será gerado um credito e vice versa. Nota de Reversão.
If Alltrim(SE1->E1_TIPO) $ "NCC" .And. lGera
   	aAdd(aCab, {"F2_CLIENTE"		, SE1->E1_CLIENTE	,Nil}) //Código Cliente
	aAdd(aCab, {"F2_LOJA"			, SE1->E1_LOJA		,Nil}) //Tienda Cliente
	aAdd(aCab, {"F2_SERIE"			, cSerie	,Nil}) //Serie del documento
	aAdd(aCab, {"F2_DOC"			, cNum	  		,Nil}) //Número de documento
	aAdd(aCab, {"F2_TIPO"			, "C"				,Nil}) //Tipo da nota (C=Credito / D=Debito)
	aAdd(aCab, {"F2_NATUREZ"		, ""				,Nil}) //Naturaleza (Financiero)
	aAdd(aCab, {"F2_ESPECIE"		, "NDC"	  			,Nil}) //Tipo de Documento para la tabla SF2 (RTS = Remito de Transferencia Salida)
	aAdd(aCab, {"F2_EMISSAO"		, dDatabase			,Nil}) //Fecha de Emisión
	aAdd(aCab, {"F2_DTDIGIT"		, dDatabase			,Nil}) //Fecha de Digitación
	aAdd(aCab, {"F2_MOEDA"			, 1					,Nil}) //Moneda
	aAdd(aCab, {"F2_TXMOEDA"		, 1					,Nil}) //Tasa de moneda
	aAdd(aCab, {"F2_TIPODOC"		, "02"				,Nil}) //Tipo de documento (utilizado en la función LOCXNF)
	aAdd(aCab, {"F2_FORMUL"			, "S" 				,Nil}) //Indica si se utiliza un Formulario Propio para el documento
	aAdd(aCab, {"F2_COND"			, ""				,Nil}) //Condición de pago
	If cPaisloc == "ARG" .And. SF2->(FieldPos("F2_TPVENT"))>0 .And. SF2->(FieldPos("F2_FECDSE"))>0 .And. SF2->(FieldPos("F2_FECHSE"))>0
	 	aAdd(aCab, {"F2_TPVENT"			, "S"			 ,Nil}) //Tipo de venda
	 	aAdd(aCab, {"F2_FECDSE"			, SE1->E1_EMISSAO			 ,Nil}) //Tipo de venda
		aAdd(aCab, {"F2_FECHSE"			, dDatabase			 ,Nil}) //Tipo de venda

	EndIf

	If cPaisloc == "ARG" .And. SF2->(FieldPos("F2_PROVENT"))>0
		aAdd(aCab, {"F2_PROVENT"			,SF1->F1_PROVENT			 ,Nil})//
	EndIf
	// Item 1
	aAdd(aItem, {"D2_COD"			, cCodProd				,Nil}) //Código de producto
	aAdd(aItem, {"D2_UM"			, cUndMed				,Nil}) //Unidad de medida
	aAdd(aItem, {"D2_QUANT"			, 1						,Nil}) //Cantidad
	aAdd(aItem, {"D2_PRCVEN"		, SE1->E1_VALOR			,Nil}) //Precio de Venta
	aAdd(aItem, {"D2_TOTAL"			, SE1->E1_VALOR			,Nil}) //Total
	aAdd(aItem, {"D2_TES"			, cTES					,Nil}) //TES
	aAdd(aItem, {"D2_CF"			, cCf					,Nil})//Código Fiscal (completar según TES)
	aAdd(aItem, {"D2_LOCAL"			, cDep					,Nil}) //Depósito
	aAdd(aLinea, aItem)
	aItem:={}
	msExecAuto({|w,x,y,z| LocXNF(w,x,y,z)}, cTipo, aCab, aLinea, 3)
	If lMsErroAuto
		lRet := .F.
		MostraErro()
  		DisarmTransaction()
   //	Else
	//	Alert("OK")
	EndIf
ElseIf Alltrim(SE1->E1_TIPO) $ "NDC" .And. lGera

	// Documento Fiscal
	aAdd(aCab, {"F1_FORNECE"		, SE1->E1_CLIENTE,Nil}) //Código Cliente
	aAdd(aCab, {"F1_LOJA"			, SE1->E1_LOJA   ,Nil}) //Tienda Cliente
	aAdd(aCab, {"F1_SERIE"			, cSerie         ,Nil}) //Serie del documento
	aAdd(aCab, {"F1_DOC"			, cNum   		 ,Nil}) //Número de documento
	aAdd(aCab, {"F1_TIPO"			, "D"		     ,Nil}) //Tipo da nota (C=Credito / D=Debito)
	aAdd(aCab, {"F1_NATUREZ"		, ""		     ,Nil}) //Naturaleza (Financiero)
	aAdd(aCab, {"F1_ESPECIE"		, "NCC"   		 ,Nil}) //Tipo de Documento
	aAdd(aCab, {"F1_EMISSAO"		, dDatabase		 ,Nil}) //Fecha de Emisión
	aAdd(aCab, {"F1_DTDIGIT"		, dDatabase		 ,Nil}) //Fecha de Digitación
	aAdd(aCab, {"F1_MOEDA"			, 1				 ,Nil}) //Moneda
	aAdd(aCab, {"F1_TXMOEDA"		, 1				 ,Nil}) //Tasa de moneda
	aAdd(aCab, {"F1_TIPODOC"		, "04"			 ,Nil}) //Tipo de documento (utilizado en la función LOCXNF)
	aAdd(aCab, {"F1_FORMUL"			, "S", 			 ,Nil}) //Indica si se utiliza un Formulario Propio para el documento
	aAdd(aCab, {"F1_COND"			, ""			 ,Nil}) //Condición de pago
	If cPaisloc == "ARG" .And. SF1->(FieldPos("F1_TPVENT"))>0 .And. SF1->(FieldPos("F1_FECDSE"))>0 .And. SF1->(FieldPos("F1_FECHSE"))>0
	 	aAdd(aCab, {"F1_TPVENT"			, "S"			 ,Nil}) //Tipo de venda
	 	aAdd(aCab, {"F1_FECDSE"			, SE1->E1_EMISSAO			 ,Nil}) //Tipo de venda
		aAdd(aCab, {"F1_FECHSE"			, dDatabase			 ,Nil}) //Tipo de venda

	EndIf

	If cPaisloc == "ARG" .And. SF1->(FieldPos("F1_PROVENT"))>0
		aAdd(aCab, {"F1_PROVENT"			,SF2->F2_PROVENT			 ,Nil})//
	EndIf

	aAdd(aItem, {"D1_COD"			, cCodProd				,Nil}) //Código de producto
	aAdd(aItem, {"D1_UM"			, cUndMed				,Nil}) //Unidad de medida
	aAdd(aItem, {"D1_QUANT"			, 1						,Nil}) //Cantidad
	aAdd(aItem, {"D1_VUNIT"			, SE1->E1_VALOR			,Nil}) //Precio de Venta
	aAdd(aItem, {"D1_TOTAL"			, SE1->E1_VALOR			,Nil}) //Total
	aAdd(aItem, {"D1_TES"			, cTES					,Nil}) //TES
	aAdd(aItem, {"D1_CF"			, cCf					,Nil}) //Código Fiscal (completar según TES)
	aAdd(aItem, {"D1_LOCAL"			, cDep					,Nil}) //Depósito
	aAdd(aLinea, aItem)
	aItem:={}
	msExecAuto({|w,x,y,z| LocXNF(w,x,y,z)}, cTipo, aCab, aLinea, 3)
	If lMsErroAuto
		lRet := .F.
		MostraErro()
 		DisarmTransaction()
	EndIf

EndIf




RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F74ValidNumºAutor  ³Ana Paula Nascimentoº Data ³  01.06.11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida numeração											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA074 												      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F74ValidNum(cPrefixo,cNum,cTipoDoc,lCancel)
Local lRet := .T.
Local aAreaSE1 := SE1->(GetArea())


If lCancel
	DbSelectArea('SX5')
	DbSetOrder(1)
	If SX5->(DbSeek(xFilial("SX5")+"01"+cPrefixo))
		cNum:=	Substr( X5Descri(), 1, TamSX3('E1_NUM')[1] )
	EndIf
EndIf

// Verifica se ja existe algum documento com a mesma numeração no contas a receber
DbSelectArea("SE1")
DbSetOrder( 1 )
While SE1->(!Eof()) .And. lRet
	If  DbSeek( xFilial("SE1")+cPrefixo+cNum+Space(TamSX3('E1_PARCELA')[1])+cTipoDoc)
		SX5->(DbSeek(xFilial()+'01'+cPrefixo))
		RecLock("SX5",.F.)
		Replace X5_DESCRI  With Soma1(cNum)
		Replace X5_DESCENG With Soma1(cNum)
		Replace X5_DESCSPA With Soma1(cNum)
		SX5->(MsUnlock())
		cNum := Substr(X5Descri(),1,TamSX3('E1_NUM')[1])
	Else
		lRet := .F.
	EndIf
	SE1->(DbSkip())
EndDo

// Valida o numero no sx5 utilizando a mesma validação que é feita no momento de emitir o documento
// pelo modulo de faturamento
While !VldSX5Num(cNum,cPrefixo,.F.)
		SX5->(DbSeek(xFilial()+'01'+cPrefixo))
		RecLock("SX5",.F.)
		Replace X5_DESCRI  With Soma1(cNum)
		Replace X5_DESCENG With Soma1(cNum)
		Replace X5_DESCSPA With Soma1(cNum)
		SX5->(MsUnlock())
		cNum := Substr(X5Descri(),1,TamSX3('E1_NUM')[1])
EndDo

RestArea(aAreaSE1)

Return cNum

/***************************************************************
FUNCAO 	| FA074EXLOG
AUTOR		| Pedro Pereira Lima
USO		| Gravação de log da geração de diferenca de
			| cambio por lote quando, substituindo o help FA074012
***************************************************************/
Function FA074EXLOG(aChaveLot)
Local cTexto	:= ""
Local cFile		:= ""
Local nX			:= 0
Local nPos		:= 0

If Len(aChavelot) > 0
	cTexto += STR0053 + CRLF + STR0054 + CRLF + STR0055 + CRLF + STR0056 + CRLF
	cTexto += "--------------------------------------------------------" + CRLF

	For nX := 1 To Len(aChaveLot)
		nPos := 1
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_CLIENTE")[1])
		cTexto += Space(4)
		nPos += TamSX3("E1_CLIENTE")[1]
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_LOJA")[1])
		cTexto += Space(5)
		nPos += TamSX3("E1_LOJA")[1]
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_PREFIXO")[1])
		cTexto += Space(7)
		nPos += TamSX3("E1_PREFIXO")[1]
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_NUM")[1])
		cTexto += Space(3)
		nPos += TamSX3("E1_NUM")[1]
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_PARCELA")[1])
		cTexto += Space(9)
		nPos += TamSX3("E1_PARCELA")[1]
		cTexto += SubStr(aChaveLot[nX],nPos,TamSX3("E1_TIPO")[1])
		cTexto += CRLF
	Next nX

	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
	DEFINE MSDIALOG oDlg TITLE "FA074012" From 3,0 to 340,417 PIXEL

	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	oMemo:bRClicked	:= {||AllwaysTrue()}
	oMemo:oFont			:= oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(STR0057,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return
