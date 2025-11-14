#INCLUDE "Rwmake.ch"
#INCLUDE "SIGA.CH"
#INCLUDE "KEXA020L.CH"
#INCLUDE "FONT.CH"    

#INCLUDE "COLORS.CH"
#INCLUDE "VKEY.CH"

#DEFINE _PICTURE	16
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA020L º Autor ³ Ronaldo            º Data ³  09/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Precificacao por Lote.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³ 																			  º±±
±±º24/06/02  ³Ronaldo - Inclusao do campo de desconto no item da precifi- º±±
±±º          ³cacao. 																	  º±±
±±º25/06/02  ³Ronaldo - Inclusao da precificacao para envelopes reutili-  º±±
±±º          ³zados e faturados que tambem serao usados como cortesia.    º±±
±±ºAlteracao ³ Fongaro - 28/02/03 - Foi criado o parametro MV_KOBROLO p/  º±±
±±º          ³ verificar se eh obrigatorio preencher o codigo do "rolo"   º±±
±±º          ³ utilizado.                                                 º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA020L(cTipo,cNumenv,cEnvCli,cEnvLoj)

Local lRet      := .F. 
Local lFilPA1   := GetMV("MV_FILPA1",,.T.)  // se filtra os envelopes no browse 			   	          
   
Private  cRespon   := Space(40)
Private  cVend		 := Space(6)
Private  cNomVend  := ""
Private  cCodcli   := Space(6)	
Private  cLoja     := Space(2)	
Private  cNome     := OemtoAnsi(STR0001) + Space(40 - Len(STR0001))
Private  cTel      := space(15)
Private  cTitulo   := Space(40)
Private  cEnvelope := Space(10)               
Private  nGMatriz  := 0          // Valor do Sinal sem o valor acumulado pela Matriz       
If cPaisLoc == "BRA"
	Private  cDscConv1 := CriaVar("PA1_DESC1")
	Private  cDscConv2 := CriaVar("PA1_DESC2")
EndIf
Private  cStaAnt   := Space(1)
Private  dDtainc   := CriaVar("PA1_DTAINC")
Private  cNumlote  := Space(6) 		
Private  dDtapre   := CriaVar("PA1_DTAPRE")
Private  aHeader   := {}
Private  aCols     := {}
Private  cTipoi    := cTipo
Private  cFunName  := Alltrim(FunName())
Private  cCodOpe   := Space(6)
Private  cCodMaq   := Space(6)
Private  lVerLote  := .T.
Private  lTela     := .T.
Private  lOk       := .F.
Private  lEncPrec  := .F.
Private  lF12      := .F.
Private  nTotal    := CRIAVAR("PA2_VRUNIT")
Private  nLin      := 0
Private  oGet
Private  bFilPA1 := {|| Nil}
Private  cCond,aIdxPA1 := {}
Private  cPromFat     := GetNewPar("MV_PROMFAT","N")    //Aplica promocao para clientes com faturamento em batch
Private  aRet		    := {}
Private  oDlgLoja   
Private  oDataInc,oVend,oNomVend,oCliente,oLoja,oNome,oTelefone,oEnvelope,oDataPre,oValSinal
Private  oNumLote
Private  nNinicial    := 0
If cPaisLoc != "BRA"		//Chile e Mexico
	lFiscal := .F.
EndIf
PRIVATE  cIMFISC      := GETMV("MV_IMFISC")  
Private nPosNum,nPosCli,nPosLoja,nPosEnvelo,nPosQuant,nPosProd,nPosVUni,nPosTipo,nPosMarca,nPosTotal,nPosBrinde,nPosDesc		//,nPosValida
Private aConvenio := {}
Private _aEnvelope := {}
Private cAutentic    := GetMv("MV_AUTENTI")          //  N  - Nao Autentica 
Private cValida
Private aValida := {}
Private cMaqCod := ""
  
Private cDescCli := ""
Private cDescProd:= ""
Private oDescCli
Private oDescProd
Private nMoedaCor := 1
Private nPosRolo
Private lObsEnv   := .F.  // Utiliza observacao de servico

Public  aNovoValor   := {}

AADD(aValida,STR0044)		//"Sim"
AADD(aValida,STR0045)		//"Nao"

Set Key VK_F12 to TeclaF12()

If cTipoi == "P"
	cTitulo := OemtoAnsi(STR0002+STR0018)		// ### " em Lote"
	LRET:=IniTela()
ElseIf cTipoi == "U"
	cTitulo := OemToAnsi(STR0046+STR0018) 	//"Reutilizacao de envelopes"
	LRET:=IniTela()		
ElseIf cTipoi == "T"
	cTitulo := OemToAnsi(STR0047+STR0018) 	//"Repeticao de servico"
	LRET:=IniTela()			
Else
	MsgAlert(OemtoAnsi(STR0003))
	Return
EndIF

iF lRet
	@ 66,71    To 575,716 Dialog oDlgLoja Title OemToAnsi(cTitulo)	//Precificacao de Envelopes em Lote
	@ 5,4      To 46,319  Title OemToAnsi(STR0019)	//"Dados do Lote"
	@ 50,4    To 217,319 Title OemToAnsi(STR0020)			//"Envelopes"
	@ 239,4    To 254,319
	@ 15,9     Say OemToAnsi(STR0021)  Size 38,8	//"Num. do Lote"
	@ 15,120   Say OemToAnsi(STR0009)  Size 36,8	//Responsavel
	@ 32,9     Say OemToAnsi(STR0010)  Size 41,8		//"Captador :"
	
	@ 32,245   Say OemToAnsi(STR0048) SIze 36,8		//"Consiste : "

	@ 223,170  Say OemToAnsi(STR0022)  Size 45,8	//"Qtd. Envelopes:"
	@ 243,9    SAY OemToAnsi(STR0004) size 100,8  //F12 - Tecla de atalho para confirmacao

   @ 220,10 SAY OemToAnsi(STR0062) Size 36,8		//"Cliente : "
   @ 230,10 SAY OemToAnsi(STR0063) Size 36,8		//"Produto : "

   @ 220,35 SAY cDescCli  Picture "@!" COLOR CLR_HRED Size 125,10 Object oDescCli
   @ 230,35 SAY cDescProd Picture "@!" COLOR CLR_HRED Size 125,10 Object oDescProd
   
	//acertar o total de envelopes
	@ 223,210  SAY nTotal       PICTURE "@E 999,999" COLOR CLR_HRED SIZE 50,15      Object oTotal  //TOTAL DE ENVELOPES
	
	@ 13,51    Get cNumLote     Picture "@!" Size 35,10  When lVerLote    Object oNumLote Valid NaoVazio() .And. VerLote()
	@ 13,164   Get cRespon      Picture "@!"          Size 148,10 When .f.
	@ 30,51    Get cVend       Picture "@!"   F3 "SA3"              Size 35,10  Valid ValidVend()   Object oVend
	@ 30,90    Get cNomVend     Picture "@!"          Size 140,10 When .f.Object oNomVend
	
	@ 30,270   ComboBox cValida Items aValida Size 35,10
	
	If cTipoi == "P" .Or. cTipoi == "U" .Or. cTipoi == "T"
		@ 059,6 TO 215,317       MULTILINE MODIFY DELETE VALID ValMult() Object oGet
	Else
		@ 059,6 TO 215,317       MULTILINE Object oGet
	EndIF
	oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.),oGet:nMax:=Len(aCols)+1}
	@ 221,253  BmpButton Type 1 Action Registra()	//(IiF(VALTELA(),Registra(),))
	@ 221,291  BmpButton Type 2 Action PergEnvel()
	
	Activate    Dialog oDlgLoja  CENTERED Valid .F.
Else
	cStaAnt	:= Space(1)
Endif

RetIndex("PB8")
RetIndex("SE1")
RetIndex("SE5")
RetIndex("SEF")

Set Key VK_F12 to

If  cFunName $("KEXA161") .and. lFilPA1
	cCond := "PA1->PA1_FLGSTA == 'R' .OR. PA1->PA1_FLGSTA == 'P' .And. "
	cCond += ".T."
	bFilPA1 := {|| FilBrowse("PA1",aIdxPA1,@cCond) }
	Eval(bFilPA1)
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ IniTela  º Autor ³ Ronaldo				  º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ INICIALIZACAO DA TELA.                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IniTela()

Local cBusca := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criar os campos de cabecalho do  MULTILINE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader  := {}
aCols    := {}

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("PB8_NUMMAQ")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Maq()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
AADD(aHeader,{TRIM(STR0049),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Maq()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})		//"Maq."
DbSeek("PA1_CODCLI")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Cli()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
AADD(aHeader,{TRIM(STR0050),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Cli()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})	//"Cliente"
DbSeek("PA1_LOJA")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Loj()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})	
AADD(aHeader,{TRIM(STR0051),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Loj()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})		//"Lj"
DbSeek("PA1_ENVELO")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"K020Env()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})

DbSeek("PA2_QUANT")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
AADD(aHeader,{TRIM(STR0052),X3_CAMPO,"@E 99,999.99",X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})	//"Quant."
DbSeek("PA2_PRODUT")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,"ProdRep()",X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_VRUNIT")
//AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
AADD(aHeader,{TRIM(STR0053),X3_CAMPO,"@E 99,999.99",X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})		//"Preco"

DbSeek("PA2_TIPO")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
DbSeek("PA2_MARCA")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
//Desconto
AADD(aHeader,{TRIM(STR0064),"DESC","@E 99.99",5,2,"DESC020L()","","N",})			//"Desconto"
//TOTAL
AADD(aHeader,{OemtoAnsi(STR0005),"TOTAL","@!",15,0,"","","C",})

DbSeek("PA2_BRINDE")
AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
If Len(TamSX3("PA2_ROLO")) # 0
	DbSeek("PA2_ROLO")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
EndIf

nPosNum	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB8_NUMMAQ"})
nPosCli	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_CODCLI"})
nPosLoja	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_LOJA"})
nPosEnvelo 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_ENVELO"})
nPosQuant 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_QUANT"})
nPosProd	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_PRODUT"})
nPosVUni	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_VRUNIT"})
nPosTipo	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_TIPO"})
nPosMarca	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_MARCA"})
nPosTotal	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "TOTAL"})
nPosBrinde	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_BRINDE"})
nPosDesc 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "DESC"})    
If Len(TamSX3("PA2_ROLO")) # 0
	nPosRolo := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_ROLO"})    
EndIf

nTotal:=0

aCols := {}
AADD(aCols,Array(Len(aHeader)+1))
nLin         := Len(aCols)
aCols[nLin,Len(aHeader)+1] := .F.
aCols[nLin,nPosNum]  	:= Space(6)
aCols[nLin,nPosCli]  	:= Space(6)
aCols[nLin,nPosLoja]  	:= Space(2)
aCols[nLin,nPosEnvelo] := Space(10)
aCols[nLin,nPosQuant]  := 0
aCols[nLin,nPosProd]  	:= Space(15)
aCols[nLin,nPosVUni]  	:= 0
aCols[nLin,nPosTipo]  	:= Space(3)
aCols[nLin,nPosMarca]  := Space(3)
aCols[nLin,nPosDesc]   := 0
If Len(TamSX3("PA2_ROLO")) # 0
	aCols[nLin,nPosRolo] := Space(10)
EndIf
N:= Len(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da Tela		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumlote      := Space(6)
cRespon       := Subs(cUsuario,7,13)
If Empty(cVend)
	cVend        := GetMv("MV_VENDPAD") + Space(6-Len(GetMv("MV_VENDPAD")))
	dbSelectArea("SA3")
	dbSetOrder(1)
	dbSeek(xFilial("SA3")+cVEND)
	cNomVend      := SA3->A3_NOME
EndIf
  
Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TeclaF12 º Autor ³ Ronaldo				  º Data ³  10/05/02	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Esta funcao finaliza a Venda.                              º±±
±±º          ³ Nada mais e que uma tecla de atalho para o registra        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TeclaF12

Local   ni   := 0

lF12         := .T.
cRetVar      := ReadVar()

If Subs(cretVar,1,3) == "M->" .OR. Alltrim(UPPER(cretVar)) == "M->TOTAL"
	Return()
EndIF

Registra()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValTela  º Autor ³ Ronaldo				  º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValTela()

Local aArea := GetArea()
Local ni    := 0
Local nX    := 0
Local lEnctAcols:=.F.
Local _nX   := 0
Local cEnvelope,cCodCli,cLoja
Local aAreaSA1   := SA1->(GetArea())
Local lUsaRolo   := GetNewPar("MV_KUSAROL",.F.)
Local lObrRolo   := GetNewPar("MV_KOBROLO",.F.)

If len(aCols)=0                  // Caso acols Esteja Vazio
	MsgAlert (OemtoAnsi(STR0006))
	Return(.f.)
Endif

if Empty(cNumLote)
	MsgBox(OemToAnsi(STR0023),OemtoAnsi(STR0000))		//"Falta o numero do Lote!"
	Return(.F.)
Endif

if Empty(cVend)
	MsgBox(OemToAnsi(STR0024),OemtoAnsi(STR0000))		//"Falta o codigo do captador!"
	Return(.F.)
Endif

// Verifica se todos os campos obrigatorios foram preenchidos
// 1-Qtde / 2-Produto 
lTela:=.T.                       
lEnctAcols:=.F.
                
FOR nI := 1 TO LEN(aCols)
    
    IF (EMPTY(aCols[nI][nPosQuant]) .OR. EMPTY(aCols[nI][nPosProd])) .AND. !aCols[nI][LEN(aHeader)+1] 
       lTela := .F.
       EXIT
    // Verifico se existe pelo menos um acols que nao esteja deletado
    ELSEIF !aCols[nI][LEN(aHeader)+1]
       lEnctAcols := .T.
    ENDIF   
   
    // Verifica se eh obrigatorio o preenchimento do campo de rolo para os itens 
    IF lUsaRolo .AND. lObrRolo
       // Procura o Produto no SB1 para verificar o tipo de servico
		 IF SB1->(DBSEEK( xFilial("SB1") + aCols[nI][ASCAN(aHeader,{|x| "PA2_PRODUT" $ x[2]})] ))
		    IF SB1->B1_PROD $ "SC" .AND. Len(TamSX3("PA2_ROLO")) # 0
		       IF EMPTY(aCols[nI][ASCAN(aHeader,{|x| "PA2_ROLO" $ x[2]})])
		          lTela := .F.
		          MsgAlert(STR0066) // "E obrigatorio o preenchimento do numero do rolo"
		          EXIT
             ENDIF
          ENDIF
       ENDIF
    ENDIF
NEXT nI
	
If !lTela  .or. !lEnctAcols
	MsgAlert (OemtoAnsi(STR0025))		//"O Lote nao esta preenchido corretamente!"
	Return(.f.)
Endif

For _nX := 1 to Len(aCols)
	
	If aCols[_nX,Len(aHeader)+1] == .F.
		
		cEnvelope := aCols[_nX,nPosEnvelo]
		cCodCli	 := aCols[_nX,nPosCli]
		cLoja		 := aCols[_nX,nPosLoja]
		
		//Valida envelope
		lRet := ValEnvelo(cEnvelope,cCodCli,cLoja,.T.,_nX)
		If !lRet
			Return(lRet)
		EndIf
		
		//Valida a maquina
		lRet := ValMaq(aCols[_nX,nPosNum])
		If !lRet
			Return
		EndIf

		//Verifica se falta informar quantidades e se o codigo do produto nao esta vazio		
		If aCols[_nX,nPosQuant] <= 0 
			MsgBox(OemToAnsi(STR0039+STR(_nX)),OemToAnsi(STR0000))		//"Quantidade invalida no item : "
			Return(.F.)					
		ElseIf Empty(aCols[_nX,nPosProd])
			MsgBox(OemToAnsi(STR0040+STR(_nX)),OemToAnsi(STR0000))		//"Faltam informacoes sobre o produto no item :"
			Return(.F.)		
		EndIf

		//Nao permite itens sem preco na reutilizacao	
		If cTipoi $ "U|T" .And. aCols[_nX,nPosVUni] == 0
			MsgBox(OemToAnsi(STR0054+STR(_nX)),OemToAnsi(STR0000))		//"Sem preco no item : "
			Return(.F.)
		EndIf

		//Valida se todos os cliente informados estao corretos      
      DbSelectArea("SA1")
      DbSetOrder(1)
      If !DbSeek(xFilial("SA1")+cCodCli+cLoja)
			RestArea(aAreaSA1)
			MsgBox(OemToAnsi(STR0055+STR(_nX)),OemToAnsi(STR0000))	//"Cliente nao existe no item : "
			Return(.F.)
		EndIf
		RestArea(aAreaSA1)				
		
	Endif
	
Next _nX

// ER3
DbSelectArea("SA3")
DbSetOrder(1)
If !dbSeek(xFilial("SA3")+cVend)
   //  #DEFINE STR0007 "Vendedor nao Cadastrado..."
	MsgAlert (OemtoAnsi(STR0007))
	RestArea(aArea)
	Return(.F.)
Endif	                

RestArea(aArea)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValEnvelo º Autor ³ Ronaldo				  º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValEnvelo(cEnvelope,cCodCli,cLoja,lFinal,nItem)

Local lret     := .T.  
Local _nX,_nVal

If nItem == Nil
	nItem := 0
EndIf

//Se o numero do envelope nao for preenchido
If Val(cEnvelope) == 0
	MsgBox(OemtoAnsi(STR0026)+CHR(13)+;		//"E obrigatoria a digitacao do numero do envelope."
			 OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),"")),OemToAnsi(STR0000))		//"No item :"
	Return(.F.)
EndIf

If Val(cEnvelope) <= 0
	MsgAlert(OemToAnsi(STR0008))		//"Numero do Envelope nao pode ser negativo!"
	Return(.F.)
EndIf

If Empty(cCodCli) .Or. Empty(cLoja)
	MsgAlert(OemToAnsi(STR0042))	//"Codigo do cliente invalido!"
	Return(.F.)
EndIf

//So verifico o digito se o envelope nao existir no sistema
If !VerExist(cEnvelope,cCodCli,cLoja)		

	//Verifica se pode precificar um envelope que nao existe pelo parametro MV_OBRCAPT
	If GetNewPar("MV_OBRCAPT",.F.)
		MsgAlert(OemToAnsi(STR0067)+CHR(13)+OemToAnsi(STR0068)	,OemToAnsi(STR0000))
		//"Nao e permitido incluir envelope diretamente pela precificacao." ### "Utilize a captacao." ### "Atencao!"
		Return(.F.)		
	EndIf

	//Nao grava o envelope se o parametro MV_KDUPENV nao permitir incluir envelope que ja existam no sistema
	If !KDupEnv(cEnvelope)
		MsgInfo(OemToAnsi(STR0069),OemToAnsi(STR0000))	
		//"O envelope "+cEnvelope+" ja existe. Nao e possivel incluir envelopes com mesmo numero." ### "Atencao!"
		Return(.F.)
	EndIf
		
	//BelColor
	If !VerDig(cEnvelope,cCodCli,cLoja)
	   MsgBox(OemToAnsi(STR0011)+CHR(13)+;
				 OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),"")),OemToAnsi(STR0000))
	   //"Digito Verificador Invalido!" ## "No item :" ### "Atencao!"
		Return(.F.)
	EndIf

	//BelColor
	If !EnvGer(cEnvelope,cCodCli,cLoja)
	   MsgBox(OemToAnsi(STR0028)+CHR(13)+OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),""))+;		//"Nao foi gerado envelope para o Cliente." ### "No item :"
	   		CHR(13)+OemtoAnsi(STR0029),OemToAnsi(STR0000))		//"Este Envelope nao podera ser incluido!"
	   Return(.F.)
	EndIf   
EndIf

If cTipoi == "P"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		If PA1->PA1_FLGSTA <> "R"
			If PA1->PA1_FLGSTA == "C"  // Este Envelope ja esta Cancelado.
				//Modificacao para a versao 7.10 - Quando um envelope estiver cancelado e nao tiver sido incluido pela
				//captacao sera possivel reaproveita-lo diretamente na precificacao
				DbSelectArea("PA5")
				dbSetOrder(1)
				dbSeek(xFilial("PA5")+cEnvelope+cCodCli+cLoja)
				While !PA5->(Eof()) .And. (PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA) == (xFilial("PA5")+cEnvelope+cCodCli+cLoja)
					//Se o envelope ja foi captado nao e possivel incluir pela precificacao
					If PA5->PA5_STATUS == "R"
						MsgBox(OemToAnsi(STR0030)+PA1->PA1_FLGSTA+CHR(13)+;		//"O envelope esta com condicao : "
						OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),""))+CHR(13)+;		//"No item :"
						OemToAnsi(STR0031),OemToAnsi(STR0000))		//"Nesta condicao nao pode ser precificado!"
						Return(.F.)
					EndIf
					PA5->(DbSkip())
				End
				//Busca o envelope para poder reaproveita-lo
				dbSelectArea("PA1")
				dbSetOrder(1)
				If dbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
					dbSelectArea("PA2")
					dbSetOrder(1)
					If dbSeek(xFilial("PA2")+Alltrim(PA1->PA1_ENVELO)+cCodCli+cLoja)
						While PA2->PA2_ENVELO == PA1->PA1_ENVELO .and. PA2->PA2_CLIENT == PA1->PA1_CODCLI  .and. PA2->PA2_LOJA == PA1->PA1_LOJA ;
							.AND. PA2->PA2_FILIAL == PA1->PA1_FILIAL .And. !PA2->(Eof())
							RecLock("PA2",.F.)
							dbDelete()
							MsUnlock()
							dbSkip()
						End
					EndIF
					dbSelectArea("PA1")
					RecLock("PA1",.f.)
					dbDelete()
					MsUnlock()
					lEncPrec := .F.
					cStaAnt	:= Space(1)
				EndIf
			Else
				MsgBox(OemToAnsi(STR0030)+PA1->PA1_FLGSTA+CHR(13)+;		//"O envelope esta com condicao : "
				OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),""))+CHR(13)+;		//"No item :"
				OemToAnsi(STR0031),OemToAnsi(STR0000))		//"Nesta condicao nao pode ser precificado!"
				Return(.F.)
			EndIf
		EndIf
		If cIMFISC $ ("D|E")
			If PA1->PA1_SINAL > 0
				MsgBox(OemToAnsi(STR0032)+CHR(13)+;		//"Envelope com sinal nao pode ser incluido no Lote"
				OemToAnsi(STR0033),OemToAnsi(STR0000))		//"Quando o parametro MV_IMFISC for igual a 'D' ou 'E'."
				Return(.F.)
			EndIf
		EndIf
	EndIf
ElseIf cTipoi == "U"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		If PA1->PA1_FLGSTA # "F" .And. PA1->PA1_FLGSTA # "U"
			MsgBox(OemToAnsi(STR0030)+PA1->PA1_FLGSTA+CHR(13)+;		//"O envelope esta com condicao : "
			OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),""))+CHR(13)+;		//"No item :"
			OemToAnsi(STR0056),OemToAnsi(STR0000))		//"Nesta condicao nao pode ser precificado pela reutilizacao."
			Return(.F.)
		EndIf
	Else
		MsgBox(OemToAnsi(STR0057)+CHR(13)+;		//"Este envelope nao existe!"
		OemToAnsi(STR0058),OemToAnsi(STR0000))		//"Nao pode ser incluido na precificacao da reutilizacao."
		Return(.F.)
	EndIf
	
	If !lFinal
		For _nVal := 1 to Len(aCols)
			If cEnvelope+cCodCli+cLoja == aCols[_nVal,nPosEnvelo]+aCols[_nVal,nPosCli]+aCols[_nVal,nPosLoja] .And. ;
				aCols[_nVal,Len(aHeader)+1] == .F.
				MsgBox(STR0065,OemToANsi(STR0000))		//"Este envelope ja foi incluido na precificacao da reutilizacao. Verifique!"
				Return(.F.)
			EndIf
		Next _nVal
	EndIf
ElseIf cTipoi == "T"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
		If PA1->PA1_FLGSTA # "F" .And. PA1->PA1_FLGSTA # "E"
			MsgBox(OemToAnsi(STR0030)+PA1->PA1_FLGSTA+CHR(13)+;		//"O envelope esta com condicao : "
			OemToAnsi(Iif(nItem>0,STR0027+STR(nItem),""))+CHR(13)+;		//"No item :"
			OemToAnsi(STR0059),OemToAnsi(STR0000))		//"Nesta condicao o servico nao pode ser repetido."
			Return(.F.)
		EndIf
	Else
		MsgBox(OemToAnsi(STR0057)+CHR(13)+;		//"Este envelope nao existe!"
		OemToAnsi(STR0060),OemToAnsi(STR0000))		//"Nao pode ser incluido na repeticao."
		Return(.F.)
	EndIf
	
EndIf

If !lFinal

   If aCols[N,Len(aHeader)+1] == .F.
		//Verifica se o Envelope ja foi captado e aplica a promocao se houver	
		VerEnvelo(cEnvelope,cCodCli,cLoja)		
   
		//Verifica dados do convenio
		Tela_Convenio(cEnvelope,cCodCli,cLoja)
	EndIf
	
EndIf

If lRet
   ObjectMethod(oTotal,"SetText(nTotal)")
Endif

Return(lret)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidVend º Autor ³ Ronaldo				  º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o Nome do Vendedor                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidVend()

dbSelectArea("SA3")
dbSetOrder(1)
If !dbSeek(xFilial("SA3")+cVend)
	Return(.f.)
Else
	cNomVend := SA3->A3_NOME
EndIf

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValMulti  º Autor ³ Ronaldo				  º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza o nome do Cliente na tela de entrada de envelopes º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValMult()

Local ni      :=0
Local _aEnv   := {}
Local _nLin   := N

If !aCols[N,Len(aHeader)+1] .And. !KDVerItens()
	Return(.F.)
EndIf

If Empty(aCols[N,nPosProd]) .and. aCols[N,Len(aHeader)+1] == .F.
   // #DEFINE STR0043 "O campo de Codigo do Produto e obrigatorio."
	MsgAlert(OemtoAnsi(STR0012))
	Return(.F.)
EndIF

// Posiciona SB1/SBO
// ER1
DBSelectArea("SB1")
DbSetorder(1)
Dbseek(xFilial("SB1")+aCols[N,nPosProd])
			
DBSelectArea("SB0")
DbSetorder(1)
Dbseek(xFilial("SB0")+aCols[N,nPosProd])


For nI := 1 to Len(aCols)

	If aCols[nI,Len(aHeader)+1] == .f.
		// Conta numero de Envelopes	
		If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja] } ) # 0
			AADD(_aEnv,{aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja]})
			nTotal := nTotal + 1
		EndIf

		// Recalcula o Total por Produto
		aCols[nI,nPosTotal] 	:= ALLTRIM(STR(aCols[nI,nPosQuant] * aCols[nI,nPosVUni],11,2))		

	EndIF

Next nI

/*	Foi colocado no inicializador padrao dos campos PB8_NUMMAQ, PA1_CODCLI e PA1_LOJA
   porque a seta para baixo nao estava funcionando corretamente.
If N == Len(aCols)
	AADD(aCols,Array(Len(aHeader)+1))
	nLin         := Len(aCols)
	aCols[nLin,Len(aHeader)+1] := .F.
	//aCols[nLin,nPosValida] := "S"
	aCols[nLin,nPosNum]  	:= cMaqCod
	aCols[nLin,nPosCli]  	:= cCodCli
	aCols[nLin,nPosLoja]  	:= cLoja
	aCols[nLin,nPosEnvelo] := Space(10)	
	aCols[nLin,nPosQuant]  := 0
	aCols[nLin,nPosProd]  	:= Space(15)
	aCols[nLin,nPosVUni]  	:= 0
	aCols[nLin,nPosTipo]  	:= Space(3)
	aCols[nLin,nPosMarca]  := Space(3)
	N:= Len(aCols)
//	oGet:Refresh()
	oGet:ForceRefresh()	
EndIf
*/
oGet:nMax:=Len(aCols)+1
ObjectMethod(oTotal,"SetText(nTotal)")

/*		DESCOBRIR PARA QUAL LINHA SERA MOVIDO O ACOLS

x := LastKey()

//Busca descricao do produto e nome do cliente
If LastKey() == 24	//desceu uma linha
	_nLin := N + 1
ElseIf LastKey() ==	5	//subiu uma linha
	_nLin := IIF(N>1,N - 1,N)
EndIf

DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SB1")+aCols[_nLin,nPosProd])
	cDescProd := SB1->B1_DESC
	ObjectMethod(oDescProd,"SetText(cDescProd)")
Else
	cDescProd := ""
	ObjectMethod(oDescProd,"SetText(cDescProd)")		
EndIf

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+aCols[_nLin,nPosCli]+aCols[_nLin,nPosLoja])
	cDescCli := SA1->A1_NREDUZ
	ObjectMethod(oDescCli,"SetText(cDescCli)")
Else
	cDescCli := ""
	ObjectMethod(oDescCli,"SetText(cDescCli)")
EndIf
*/

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValMaq() º Autor ³ Ronaldo			     º Data ³  10/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se a maquina esta aberta.							     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValMaq(cNumMaq)

Local Ni        := 0
Local aAreaMaq  := GetArea() // Guarda as variaveis de ambiente
Local lExisAber := .F.
Local dDiaAnt   := dDataBase - 1
Local nRIni     := 0
Local nIIni   	 := 0
Local cFech     := ""
lOk             := .T.

If Empty(cNumMaq)
   MsgAlert(OemToAnsi(STR0043))	//"Faltam informacoes sobre o numero da maquina."
	Return(.F.)
EndIF

DbselectArea("PB7")
DbSetOrder(1)
If !DbSeek(xFilial("PB7")+cNumMaq)
	lOk := .F.
   //   #DEFINE STR1070 "Maquina nao Cadastrada"
	MsgAlert(OemtoAnsi(STR0013))
Else
	DbSelectArea("PB8")
	DbSetOrder(2)
	If !DbSeek(xFilial("PB8")+cNumMaq+Dtos(dDataBase))
		lOk := .F.
		MsgAlert(OemToAnsi(STR0014),OemToAnsi(STR0000))
   Else
      If !EMPTY(PB8->PB8_REFECH)
         // #DEFINE STR1071 "Esta maquina ja esta fechada nesta data"
         // #DEFINE STR1072 "Utilize outra Maquina.."
       	MsgAlert(OemtoAnsi(STR0015)+chr(13)+OemtoAnsi(STR0016))
   		lOk := .F.
      Endif
	EndIF
EndIF

RestArea(aAreaMaq)  // Retorna o ambiente

Return(lOk)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PergEnvel º Autor ³ Ronaldo				  º Data ³  09/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se deseja realmente sair da precificacao.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PergEnvel()

If MsgYesNo(STR0034)		//"Deseja sair da precificacao em Lote ?"
	Close(oDlgLoja)
EndIF

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Elim_Brind ³ Autor ³ Almeida               ³ Data ³ 18/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Elimina Brindes na Reprecificacao e no Cancelamento          ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	                      				                ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Elim_Brind()

DbSelectArea("PA2")
DbSetOrder(1)
DbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
Do while !eof() .and. PA2->PA2_ENVELO == PA1->PA1_ENVELO  .and.;
	PA2->PA2_CLIENT == PA1->PA1_CODCLI  .and.;
	PA2->PA2_LOJA   == PA1->PA1_LOJA .And. PA2->PA2_FILIAL == PA1->PA1_FILIAL
	
	If !Empty(PA2_BRINDE) 	//PA2_BRINDE == "B"
		RecLock("PA2",.f.)
		dbDelete()
		MsUnlock()
	Endif
	
	PA2->(Dbskip())
	
Enddo

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tela_Convenioº    ³ Mauricio Canalle   º Data ³  22/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe tela para digitacao dos dados do cliente conveniado  º±±
±±º          ³ A1_CONVENI == "S", e grava PA1_DESC1 e PA1_DESC2           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tela_Convenio(cEnvelope,cCodCli,cLoja)

Local lRet, VarGet1, VarGet2 
Local nExiste

// Exibe tela apenas se BRASIl, PRECIFICACAO e CLIENTE CONVENIO         
If cPaisLoc == "BRA" .and. cTipoi == "P" .and. SA1->A1_CONVENI == "S"

	VarGet1 := cDscConv1
	VarGet2 := cDscConv2

	@ 101,224 To 240,520 Dialog oDlg1 Title OemToAnsi(STR0017)
	@ 001,002 To 045,145 
	
	@ 010,007 Get VarGet1 Picture "@!" Size 130,10
	@ 025,007 Get VarGet2 Picture "@!" Size 130,10

	@ 051,045 BmpButton Type 1 Action (lRet:=.T.,Close(oDlg1))
	@ 051,095 BmpButton Type 2 Action (lRet:=.F.,Close(oDlg1))

	Activate Dialog oDlg1 CENTERED

	If lRet
		
		nExiste := Ascan(aConvenio, { |x| x[1] = cEnvelope+cCodCli+cLoja } )
		
		If nExiste == 0
			AADD(aConvenio,{cEnvelope+cCodCli+cLoja,varGet1,VarGet2})
      Else
         aConvenio[nExiste][2] := varGet1
         aConvenio[nExiste][3] := varGet2
		EndIf	

		cDscConv1 := VarGet1
		cDscConv2 := VarGet2
			
    Endif
Endif

If cPaisLoc == "BRA" .and. cTipoi == "P" .and. SA1->A1_CONVENI <> "S"
   cDscConv1 := Space(Len(PA1->PA1_DESC1))
   cDscConv2 := Space(Len(PA1->PA1_DESC2))
Endif

Return .T. 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Registra º Autor ³ CLEBER DE L. SOUZA º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO DE GRAVACAO DO ENVELOPE.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Registra

Local _nY,_nV
Local _aEnv := {}
Local _aCap := {}
Local aBackCols := {},aBackHead := {}
Local _nE
Local _lPrimVez := .T.
Local nConvenio
Local nCap
Local cEnvAnt := "",cCliAnt := "",cLojAnt := ""
Local aAutentica := {}
Local aSetKey := {}
Local _cEnvReu,_cCliReu,_cLojaReu,_nQtdReu,_nValReu,_cProdReu,_cRoloReu
Local _lTodos := .F.,_nGrv,cItem
Local _nRep, _nItRep,_aRepetidos := {}
Local _aMontaAut := {}
Local _nA
	
If !Valtela()
	Return(.F.)
Endif

If !KDVerItens()
	Return(.F.)
Endif

aSetKey := GetTecla() //grava e limpa as teclas

If !KEXA020M()		
	oGet:ForceRefresh()
	oGet:Refresh()
	GetTecla(aSetKey)
	Return(.F.)	
Else
	oGet:ForceRefresh()
	oGet:Refresh()	
Endif

//Mensagem de espera
MsgRun(OemToAnsi(STR0035),OemToAnsi(STR0000),{|| inkey(1)})   	//"Aguarde gravando lote...." ### "Atencao!"

If cTipoi =="P"
	
	//Guarda aCols e aHeader
	aBackCols := AClone(aCols)
	aBackHead := aClone(aHeader)
	
	//Monta aHeader para ser utilizada na gravacao
	aHeader  := {}
	DbSelectArea("SX3")
	DbSetOrder(2)
	DbSeek("PA2_QUANT")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	DbSeek("PA2_PRODUT")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	DbSeek("PA2_TIPO")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	DbSeek("PA2_MARCA")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	DbSeek("PA2_VRUNIT")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	AADD(aHeader,{OemtoAnsi(STR0005),OemtoAnsi(STR0005),"@!",15,0,,,"C",})
	DbSeek("PA2_BRINDE")
	AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})
	If Len(TamSX3("PA2_ROLO")) # 0	
		DbSeek("PA2_ROLO")
		AADD(aHeader,{TRIM(X3TITULO()),X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT})		
	EndIf
		
	aCols := {}
	
	//Monta dados para gravacao
	For _nE := 1 to Len(aBackCols)
		
		//Se nao estiver deletado monto matriz para gravar o envelope
		If aBackCols[_nE,Len(aBackHead)+1] == .F.
			
			//Verifico se e um novo envelope para gravar o envelope anterior
			If cEnvAnt+cCliAnt+cLojAnt # aBackCols[_nE,nPosEnvelo]+aBackCols[_nE,nPosCli]+aBackCols[_nE,nPosLoja] .And. ;
				Len(aCols) > 0
				
				//Chama rotina de gravacao do Envelope
				GRAPA1PA2(.F.)
				
				//Zera o controle que o Envelope ja havia sido captado antes
				lEncPrec := .F.
				
				//Zera aCols
				aCols := {}
				
				_lPrimVez := .T.
				
			EndIf
			
			//Cabecalho do Envelope
			cEnvelope 	:= aBackCols[_nE,nPosEnvelo]
			cCodCli   	:= aBackCols[_nE,nPosCli]
			cLoja			:= aBackCols[_nE,nPosLoja]
			cCodOpe		:= cRespon
			cCodMaq		:= aBackCols[_nE,nPosNum]
			
			//Se for a primeira vez guarda as variaveis
			If _lPrimVez
				
				_lPrimVez := .F.
				
				If cPaisLoc == "BRA"
					nConvenio   := Ascan(aConvenio, { |x| x[1] = cEnvelope+cCodCli+cLoja } )
					If nConvenio > 0
						cDscConv1	:= aConvenio[nConvenio][2]
						cDscConv2	:= aConvenio[nConvenio][3]
					Else
						cDscConv1 := Space(Len(PA1->PA1_DESC1))
						cDscConv2 := Space(Len(PA1->PA1_DESC2))
					EndIf
				EndIf
				
				DbSelectArea("SA1")
				DbSetOrder(1)
				DbSeek(xFilial("SA1")+cCodCli+cLoja)
				
				DbSelectArea("PA1")
				DbSetOrder(1)
				If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. PA1->PA1_FLGSTA == "R"
					
					lEncPrec := .T.	//Indica que o Envelope ja foi captado antes
					
					//Cabecalho do Envelope
					dDtaInc 		:= PA1->PA1_DTAINC
					dDtaPre		:= PA1->PA1_DTAPRE
					cNome			:= PA1->PA1_NOMCLI
					cTel			:= PA1->PA1_TELCLI
					nGMatriz		:= PA1->PA1_SINAL
					
					//Monta matriz com o status de captacao do envelope para ser usado na rotina
					//de baixa de estoque e contadores minilab
					If Ascan(_aCap, { |x| x[1] = cEnvelope+cCodCli+cLoja } ) == 0
						AADD(_aCap,{cEnvelope+cCodCli+cLoja,PA1->PA1_FLGSTA})
					EndIf
					
				Else
					
					lEncPrec := .F.	//Indica que o Emvelope nao foi captado antes
					
					//Cabecalho do Envelope
					dDtaInc 		:= dDataBase
					dDtaPre		:= dDataBase
					cNome			:= SA1->A1_NOME
					cTel			:= IIF(Empty(SA1->A1_TEL),"0",SA1->A1_TEL)
					nGMatriz		:= 0
					
				EndIf
			EndIf
			
			//Itens do Envelope
			If Len(TamSX3("PA2_ROLO")) # 0				
				AADD(aCols,{aBackCols[_nE,nPosQuant],aBackCols[_nE,nPosProd],aBackCols[_nE,nPosTipo],aBackCols[_nE,nPosMarca],aBackCols[_nE,nPosVUni],,aBackCols[_nE,nPosBrinde],aBackCols[_nE,nPosRolo],aBackCols[_nE,Len(aBackHead)+1]})			
			Else
				AADD(aCols,{aBackCols[_nE,nPosQuant],aBackCols[_nE,nPosProd],aBackCols[_nE,nPosTipo],aBackCols[_nE,nPosMarca],aBackCols[_nE,nPosVUni],,aBackCols[_nE,nPosBrinde],aBackCols[_nE,Len(aBackHead)+1]})
			EndIf		
			//Guardo envelope+cliente+loja nas variaveis de controle de mudanca de envelope
			cEnvAnt := aBackCols[_nE,nPosEnvelo]
			cCliAnt := aBackCols[_nE,nPosCli]
			cLojAnt := aBackCols[_nE,nPosLoja]
			
		EndIf
		
	Next _nE
	
	//Verifica se o ultimo envelope nao foi gravado no For acima
	If Len(aCols) > 0
		//Chama rotina de gravacao do Envelope
		GRAPA1PA2(.F.)
		
		//Zera o controle que o Envelope ja havia sido captado antes
		lEncPrec := .F.
	EndIf
	
	//Retorna aCols e aHeader
	aCols   := {}
	aHeader := {}
	aCols   := AClone(aBackCols)
	aHeader := AClone(aBackHead)
	
ElseIf cTipoi =="U"
	
	For _nGrv := 1 to Len(aCols)
		
		If aCols[_nGrv,Len(aHeader)+1] == .F.
			
			_cEnvReu := aCols[_nGrv,nPosEnvelo]
			_cCliReu := aCols[_nGrv,nPosCli]
			_cLojaReu:= aCols[_nGrv,nPosLoja]
			_cProdReu:= aCols[_nGrv,nPosProd]
			_nQtdReu := aCols[_nGrv,nPosQuant]
			_nValReu	:= aCols[_nGrv,nPosVUni]
			If Len(TamSX3("PA2_ROLO")) # 0
				_cRoloReu:= aCols[_nGrv,nPosRolo]
			EndIf
						
			_lTodos := .F.
			
			//Grava PA1
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+_cEnvReu+_cCliReu+_cLojaReu)
				If PA1->PA1_FLGSTA == "F"
					_lTodos := .T.
				EndIf
				RecLock("PA1",.F.)
				PA1->PA1_FLGSTA := "D"    //Produzido
				PA1->PA1_DTPROD := dDataBase
				MsUnlock()
			EndIf
			
			//Grava PA2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Encontrando o ultimo item usado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PA2")
			DbSetOrder(1)
			DbSeek(xFilial("PA2")+_cEnvReu+_cCliReu+_cLojaReu)
			While !PA2->(Eof()) .and. PA2_FILIAL == xFilial("PA2") .and. PA2->PA2_ENVELO == _cEnvReu .And. ;
				PA2->PA2_CLIENT == _cCliReu .And. PA2->PA2_LOJA == _cLojaReu
				
				cItem := StrZero(Val(PA2->PA2_ITEM),2)
				DbSelectArea("PA2")
				DbSkip()
			End
			
			//Gravando PA2
			DbSelectArea("PA2")
			If _lTodos		//Se nao tiver sido reutilizado antes, gravo novo item
				cItem := SomaIt(cItem)      // Funcao interna do Siga
				RecLock("PA2",.T.)
				PA2->PA2_FILIAL := xFilial("PA2")
				PA2->PA2_ENVELO := _cEnvReu
				PA2->PA2_CLIENT := _cCliReu
				PA2->PA2_LOJA   := _cLojaReu
				PA2->PA2_ITEM   := cItem
			Else	//Se ja tiver sido reutilizado apenas atualizo o ultimo item
				DbSetOrder(1)
				DbSeek(xFilial("PA2")+_cEnvReu+_cCliReu+_cLojaReu+cItem)
				RecLock("PA2",.F.)
			EndIf
			PA2->PA2_PRODUT := _cProdReu
			PA2->PA2_QTDANT := PA2->PA2_QUANT
			PA2->PA2_QUANT  := _nQtdReu
			PA2->PA2_VRUNIT := _nValReu
			PA2->PA2_NOTA   := "REUTIL"			//Informa que o item foi reutilizado
			If Len(TamSX3("PA2_ROLO")) # 0
				PA2->PA2_ROLO := _cRoloReu
			EndIf						
			MsUnlock()
			
			//Grava Historico
			If _lTodos		//Se nao tiver sido reutilizado gravo agora como "U"
				/*
				DbSelectArea("PA5")
				DbSetOrder(1)
				RecLock("PA5",.T.)
				PA5->PA5_FILIAL := xFilial("PA5")
				PA5->PA5_DATA   := dDataBase
				PA5->PA5_ENVELO := _cEnvReu
				PA5->PA5_CLIENT := _cCliReu
				PA5->PA5_LOJA   := _cLojaReu
				PA5->PA5_STATUS := "U"
				PA5->PA5_RESPON := Substr(cUsuario,7,13)
				MsUnlock()
				*/
				GravaPA5(dDataBase,_cEnvReu,"U",Substr(cUsuario,7,13),_cCliReu,_cLojaReu,xFilial("PA5"),Time())
				
			EndIf
			
			//Gravo como "D" produzido pela reutilizacao
			/*
			DbSelectArea("PA5")
			DbSetOrder(1)
			RecLock("PA5",.T.)
			PA5->PA5_FILIAL := xFilial("PA5")
			PA5->PA5_DATA   := dDataBase
			PA5->PA5_ENVELO := _cEnvReu
			PA5->PA5_CLIENT := _cCliReu
			PA5->PA5_LOJA   := _cLojaReu
			PA5->PA5_STATUS := "D"
			PA5->PA5_RESPON := Substr(cUsuario,7,13)
			MsUnlock()
			*/
			GravaPA5(dDataBase,_cEnvReu,"D",Substr(cUsuario,7,13),_cCliReu,_cLojaReu,xFilial("PA5"),Time())
			
		EndIf
		
	Next _nGrv
	
ElseIf cTipoi == "T"
	
	For _nRep := 1 to Len(aCols)
		
		If aCols[_nRep,Len(aHeader)+1] == .F.
			
			_cEnvReu := aCols[_nRep,nPosEnvelo]
			_cCliReu := aCols[_nRep,nPosCli]
			_cLojaReu:= aCols[_nRep,nPosLoja]
			_cProdReu:= aCols[_nRep,nPosProd]
			_nQtdReu := aCols[_nRep,nPosQuant]
			_nValReu	:= aCols[_nRep,nPosVUni]
			If Len(TamSX3("PA2_ROLO")) # 0
				_cRoloReu:= aCols[_nRep,nPosRolo]
			EndIf			
						
			//Grava PA2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Encontrando o ultimo item usado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PA2")
			DbSetOrder(1)
			DbSeek(xFilial("PA2")+_cEnvReu+_cCliReu+_cLojaReu)
			While !PA2->(Eof()) .and. PA2_FILIAL == xFilial("PA2") .and. PA2->PA2_ENVELO == _cEnvReu .And. ;
				PA2->PA2_CLIENT == _cCliReu .And. PA2->PA2_LOJA == _cLojaReu
				
				cItem := StrZero(Val(PA2->PA2_ITEM),2)
				DbSelectArea("PA2")
				DbSkip()
			End
			
			//Gravando PA2
			DbSelectArea("PA2")
			cItem := SomaIt(cItem)      // Funcao interna do Siga
			RecLock("PA2",.T.)
			PA2->PA2_FILIAL := xFilial("PA2")
			PA2->PA2_ENVELO := _cEnvReu
			PA2->PA2_CLIENT := _cCliReu
			PA2->PA2_LOJA   := _cLojaReu
			PA2->PA2_ITEM   := cItem
			PA2->PA2_PRODUT := _cProdReu
			PA2->PA2_QTDANT := PA2->PA2_QUANT
			PA2->PA2_QUANT  := _nQtdReu
			PA2->PA2_VRUNIT := _nValReu
			PA2->PA2_NOTA   := "GRAVAR"			//Controla p/ gravar contadores e baixar estoque
			If Len(TamSX3("PA2_ROLO")) # 0
				PA2->PA2_ROLO := _cRoloReu
			EndIf						
			MsUnlock()
			
			//Grava Historico
			GravaPA5(dDataBase,_cEnvReu,"Q",Substr(cUsuario,7,13),_cCliReu,_cLojaReu,xFilial("PA5"),Time())
			
		EndIf
		
	Next _nRep
	
EndIf

//Posicionar nos registros do PA1 para acerto no estoque e integracao com o fatamento
For _nY := 1 To Len(aCols)
	
	If aCols[_nY,Len(aHeader)+1] == .F. //Se nao estiver deletado
		
		If Ascan(_aEnv, { |x| x[1] = aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja] } ) == 0
			
			AADD(_aEnv,{aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja]})
         
			cStaAnt := Space(1)
		
			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja])
            
            nCap := Ascan(_aCap, { |x| x[1] = aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja] } )
				If nCap > 0
					cStaAnt := _aCap[nCap,2]
				Endif
							
				DbSelectArea("PA2")
				DbSetorder(1)
				DbSeek(xFilial("PA2")+aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja])				
				
				DbSelectArea("PA1")
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua Baixa ou Estorno no Estoque e nos Contadores MiniLab - Kelly ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTipoi=="P" .and.cFunName =="KEXA161" .and. cStaAnt <> "N"
					KEXA450(cStaAnt,PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,cTipoi)
				Endif
				
				If ExistBlock("KEXA310") .And. cTipoi == "P"
					// Chamada para integracao entre LOJA e faturamento - M Farineli
					KEXA310(PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,cTipoi)
				EndIf

				//Baixa de estoque e contadores da Reutilizacao
				If cTipoi == "U"
					OkBaixa(aCols[_nY,nPosEnvelo],aCols[_nY,nPosCli],aCols[_nY,nPosLoja])				
					CONT400(aCols[_nY,nPosNum],"D",aCols[_nY,nPosEnvelo],aCols[_nY,nPosCli],aCols[_nY,nPosLoja],"D")		//Atualiza os contadores					
				EndIf

				//Baixa de estoque e contadores da Repeticao				
				If cTipoi == "T"
				   BaixaRep(aCols[_nY,nPosEnvelo],aCols[_nY,nPosCli],aCols[_nY,nPosLoja])	//Baixa estoque
               ContRep(aCols[_nY,nPosNum],aCols[_nY,nPosEnvelo],aCols[_nY,nPosCli],aCols[_nY,nPosLoja],"Q")		//Atualiza os contadores					
					If Ascan(_aRepetidos, { |x| x[1] = aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja] } ) == 0
						AADD(_aRepetidos,{aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja],aCols[_nY,nPosCli]+aCols[_nY,nPosLoja]})
					EndIf	
				EndIf

				//Imprime autenticacao ou cupom. A impressao da etiqueta e feita abaixo por outra rotina (KEXR020).			
				If cAutentic $ "AC" .And. cTipoi $ "P|T"
					If Ascan(_aMontaAut, { |x| x[1] = aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja] } ) == 0
						AADD(_aMontaAut,{aCols[_nY,nPosEnvelo]+aCols[_nY,nPosCli]+aCols[_nY,nPosLoja]})
						//Funcao para limpar o acols e executar chamada para KEXA020E onde sera impressa a autenticacao
						//e o cupom da autenticacao, a etiqueta e' impressa logo abaixo no KEXR020
						LimpaAcols(PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
					EndIf
				EndIf
	
			EndIf
			
		EndIf
		
	EndIf
	
Next _nY

// Efetua a Autenticacao 
// O aCols somente pode ser limpo apos a autenticacao
// Nao imprime etiquetas de envelopes reutilizados
If cAutentic = "E" .And. cTipoi $ "P|T"

	For _nA := 1 To Len(aCols)
		If aCols[_nA,Len(aHeader)+1] == .F.		
			If Ascan(aAutentica, { |x| x[1] = aCols[_nA,nPosEnvelo]+aCols[_nA,nPosCli]+aCols[_nA,nPosLoja] } ) == 0
				AADD(aAutentica,{aCols[_nA,nPosEnvelo]+aCols[_nA,nPosCli]+aCols[_nA,nPosLoja],aCols[_nA,nPosEnvelo],aCols[_nA,nPosCli],aCols[_nA,nPosLoja]})
			EndIf
		EndIf
	Next _nA
	
   KEXR020(aAutentica)

EndIf

If cTipoi == "T"

	//Imprime relatorio para a repeticao
	KEXR021(_aRepetidos)
	
	//Atualiza que o item ja foi repetido	
	For _nItRep := 1 to Len(aCols)
		
		If aCols[_nItRep,Len(aHeader)+1] == .F. //Se nao estiver deletado
	
			DbSelectArea("PA2")
			DbSetorder(1)
			DbSeek(xFilial("PA2")+aCols[_nItRep,nPosEnvelo]+aCols[_nItRep,nPosCli]+aCols[_nItRep,nPosLoja])
			While !PA2->(Eof()) .And. PA2->PA2_FILIAL == xFilial("PA2") .And. PA2->PA2_ENVELO == aCols[_nItRep,nPosEnvelo] .And. ;
				PA2->PA2_CLIENT == aCols[_nItRep,nPosCli] .And. PA2->PA2_LOJA == aCols[_nItRep,nPosLoja]
				If Alltrim(PA2->PA2_NOTA) == "GRAVAR"
					RecLock("PA2",.F.)
					PA2->PA2_NOTA   := "REPEAT"			//Informa que o item foi repetido
					MsUnLock()
				End
				DbSelectArea("PA2")
				DbSkip()
			End
			
		EndIf
		
	Next _nItRep
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa campos e acerta o FOCU do Cursor         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols := {}
AADD(aCols,Array(Len(aHeader)+1))
nLin         := Len(aCols)
aCols[nLin,Len(aHeader)+1] := .F.
//aCols[nLin,nPosValida] := "S"
aCols[nLin,nPosNum]  	:= Space(6)
aCols[nLin,nPosCli]  	:= Space(6)
aCols[nLin,nPosLoja]  	:= Space(2)
aCols[nLin,nPosEnvelo] := Space(10)
aCols[nLin,nPosQuant]  := 0
aCols[nLin,nPosProd]  	:= Space(15)
aCols[nLin,nPosVUni]  	:= 0
aCols[nLin,nPosTipo]  	:= Space(3)
aCols[nLin,nPosMarca]  := Space(3)
aCols[nLin,nPosDesc]   := 0
If Len(TamSX3("PA2_ROLO")) # 0
	aCols[nLin,nPosRolo] := Space(10)
EndIf
N            := Len(aCols)
oGet:ForceRefresh()
oGet:Refresh()

cNumLote      := Space(6)
cVend        := GetMv("MV_VENDPAD") + Space(6-Len(GetMv("MV_VENDPAD")))
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial("SA3")+cVEND)
cNomVend      := SA3->A3_NOME

aConvenio := {}
cDscConv1 := Space(Len(PA1->PA1_DESC1))
cDscConv2 := Space(Len(PA1->PA1_DESC2))

_aEnvelope:= {}

cDescCli := ""
cDescProd:= ""

SetFocus(oNumlote:hWnd)

nTotal        := 0
ObjectMethod(oTotal,"SetText(nTotal)")

oNumLote:Refresh()
oVend:Refresh()
oNomVend:Refresh()

ObjectMethod(oDescProd,"SetText(cDescProd)")
ObjectMethod(oDescCli,"SetText(cDescCli)")	

GetTecla(aSetKey)	//Retorna as teclas

lF12     := .F.

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ VerLote  º Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica numero do Lote.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerLote()

Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local aAreaPA1 := PA1->(GetArea())

DbSelectArea("PA1")
DbSetOrder(9)
If DbSeek(xFilial("PA1")+cNumLote)
	MsgBox(OemToAnsi(STR0041),OemToAnsi(STR0000))		//"Numero do Lote ja existe!"
	lRet := .F.
EndIf

RestArea(aAreaPA1)
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ K020Maq  º Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua chamada para verificar o codigo da maquina.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K020Maq(cMaq)

Local lRet     := .T.
Local cNumMaq  := M->PB8_NUMMAQ		//aCols[N,nPosNum]

If ReadVar() == "M->PB8_NUMMAQ"
	cNumMaq := M->PB8_NUMMAQ
Else
	cNumMaq := cMaq
EndIf

lRet := ValMaq(cNumMaq)

cMaqCod := cNumMaq

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ K020Cli  º Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o codigo do cliente.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K020Cli()

Local lRet := .T.
Local cCodCli := M->PA1_CODCLI

If Empty(cCodCli)
	lRet := .F.
	MsgBox(OemToAnsi(STR0036),OemToAnsi(STR0000))		//"E obrigatoria a digitacao do codigo do Cliente."
Else
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1") + cCodCli)
		lRet := .F.
		MsgBox(OemToAnsi(STR0037),OemToAnsi(STR0000))		//"Cliente nao existe!"
	Else
		cDescCli := SA1->A1_NREDUZ
		ObjectMethod(oDescCli,"SetText(cDescCli)")		
	EndIf
EndIf

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ K020Loj  º Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica a loja do cliente.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K020Loj()

Local lRet := .T.
Local cLoja := M->PA1_LOJA

If Empty(cLoja)
	lRet := .F.
	MsgBox(OemToAnsi(STR0038),OemToAnsi(STR0000))		//"E obrigatoria a digitacao da loja do Cliente."
Else
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1") + aCols[N,nPosCli] + cLoja)
		lRet := .F.
		MsgBox(OemToAnsi(STR0037),OemToAnsi(STR0000))		//"Cliente nao existe!"
	Else
		cDescCli := SA1->A1_NREDUZ
		ObjectMethod(oDescCli,"SetText(cDescCli)")
	EndIf
EndIf

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ K020Env  º Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua chamada para rotina de verificacao do Envelope.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function K020Env()

Local lRet := .T.
Local cEnvelope := STRZero(Val(M->PA1_ENVELO),10)                      
Local cCodCli   := aCols[N,nPosCli]
Local cLoja		 := aCols[N,nPosLoja]

M->PA1_ENVELO := cEnvelope

//Valida envelope
lRet := ValEnvelo(cEnvelope,cCodCli,cLoja,.F.)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ VerEnveloº Autor ³ Ronaldo				  º Data ³  14/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Adiciona o Envelope no aCols se o mesmo ja estiver captado.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerEnvelo(cEnvelope,cCodCli,cLoja)

Local aArea := GetArea()
Local aAreaPA1 := PA1->(GetArea())
Local aAreaPA2 := PA2->(GetArea())
Local _nIt,cMaq,nI,_aEnv := {}
Local lPrimVez := .T.,cVal

If cTipoi == "P"

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. PA1->PA1_FLGSTA == "R"
		
		If Ascan(_aEnvelope, { |x| x[1] = cEnvelope+cCodCli+cLoja } ) == 0
			
			AADD(_aEnvelope,{cEnvelope+cCodCli+cLoja})
			
			
			DbSelectArea("PA2")
			DbSetOrder(1)
			If DbSeek(xFilial("PA2")+cEnvelope+cCodCli+cLoja)
				While !PA2->(Eof()) .And. PA2->PA2_FILIAL == PA1->PA1_FILIAL .And. PA2->PA2_ENVELO == PA1->PA1_ENVELO .And. ;
					PA2->PA2_CLIENT == PA1->PA1_CODCLI .And. PA2->PA2_LOJA == PA1->PA1_LOJA
					
					cMaq := aCols[N,nPosNum]
					//				cVal := aCols[N,nPosValida]

					DbSelectArea("SB1")
					DbSetOrder(1)
					If DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
						cDescProd := SB1->B1_DESC
					EndIf

					DbSelectArea("PA2")
										
					If !lPrimVez
						AADD(aCols,Array(Len(aHeader)+1))
					EndIf
					nLin := Len(aCols)
					aCols[nLin,Len(aHeader)+1] := .F.
					
					aCols[nLin,nPosProd] 	:= PA2->PA2_PRODUT
					aCols[nLin,nPosQuant] 	:= PA2->PA2_QUANT
					aCols[nLin,nPosTipo] 	:= PA2->PA2_TIPO
					aCols[nLin,nPosMarca] 	:= PA2->PA2_MARCA
					aCols[nLin,nPosDesc] 	:= 0
					aCols[nLin,nPosVUni] 	:= PA2->PA2_VRUNIT
					aCols[nLin,nPosTotal] 	:= ALLTRIM(STR(aCols[nLin,nPosQuant] * aCols[nLin,nPosVUni],11,2))
					aCols[nLin,nPosBrinde] := ""
					aCols[nLin,nPosNum]		:= cMaq
					aCols[nLin,nPosCli] 		:= cCodCli
					aCols[nLin,nPosLoja] 	:= cLoja
					aCols[nLin,nPosEnvelo] := cEnvelope
					If Len(TamSX3("PA2_ROLO")) # 0
						DbSelectArea("SB1")
						DbSetOrder(1)
						DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
						If SB1->B1_PROD $ "SC"
							aCols[nLin,nPosRolo] := InfRolo()
						EndIf					
					EndIf
										
					If Upper(Alltrim(cPromFat)) == "S" .And. Upper(Alltrim(SA1->A1_FATBAT)) == "S"
						
						oGet:ForceRefresh()
						_nIt := nLin
						nValUni := aCols[_nIt,nPosVUni]
						
						nTotal  := 0
						
						aRet := KEXA640(aCols[_nIt,nPosProd],aCols[_nIt,nPosQuant],PA1->PA1_CODCLI,PA1->PA1_LOJA,nValUni,.T.)
						If aRet[1,1] == "D" .Or. aRet[1,1] == "V"
							aCols[nLin,nPosVUni] := aRet[1,2]
						ElseIf aRet[1,1] == "B"

							DbSelectArea("SB1")
							DbSetOrder(1)
							If DbSeek(xFilial("SB1")+aRet[1,3])
								cDescProd := SB1->B1_DESC
							EndIf

							DbSelectArea("PA2")
											
							N := Len(aCols)
							AADD(aCols,Array(Len(aHeader)+1))
							nLin := Len(aCols)
							aCols[nLin,Len(aHeader)+1] := .F.
							aCols[nLin,nPosProd] 	:= aRet[1,3]    //PA2->PA2_PRODUT
							aCols[nLin,nPosQuant] 	:= aRet[1,4]    //PA2->PA2_QUANT
							aCols[nLin,nPosTipo] 	:= Space(3)     //PA2->PA2_TIPO
							aCols[nLin,nPosMarca] 	:= Space(3)     //PA2->PA2_MARCA
							aCols[nLin,nPosDesc] 	:= 0
							aCols[nLin,nPosVUni] 	:= aRet[1,2]   //PA2->PA2_VRUNIT
							nTotal         		:= aCols[nLin,nPosQuant] * aCols[nLin,nPosVUni]
							aCols[nLin,nPosTotal] 	:= ALLTRIM(STR(nTotal,11,2))
							aCols[nLin,nPosBrinde] := StrZero(_nIt,2)   //Posicao do produto que originou o brinde
							aCols[nLin,nPosNum]		:= cMaq
							aCols[nLin,nPosCli] 		:= cCodCli
							aCols[nLin,nPosLoja] 	:= cLoja
							aCols[nLin,nPosEnvelo] := cEnvelope
							If Len(TamSX3("PA2_ROLO")) # 0							
								aCols[nLin,nPosRolo] := Space(10)
							EndIf							
							nLin := N
						EndIf
						aCols[_nIt,nPosTotal] 		:= ALLTRIM(STR(aCols[_nIt,nPosQuant] * aCols[_nIt,nPosVUni],11,2))
						
						aRet := {}	
					EndIf
					
					DbSelectArea("PA2")
					DbSkip()
					
					lPrimVez := .F.
					
				End
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recalculo do total³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotal := 0
				//Somatoria dos envelopes
				For nI := 1 to Len(aCols)
					If aCols[nI,Len(aHeader)+1] == .f.
						If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja] } ) == 0
							AADD(_aEnv,{aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja]})
							nTotal := nTotal + 1
						EndIf
					EndIf
				Next nI
				ObjectMethod(oTotal,"SetText(nTotal)")
				
				ObjectMethod(oDescProd,"SetText(cDescProd)")				
				
				N := Len(aCols)
				oGet:ForceRefresh()
				oGet:Refresh()
			EndIf
			
		EndIf
		
	EndIf
	
ElseIf cTipoi == "U"

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. PA1->PA1_FLGSTA == "U"
	
		If Ascan(_aEnvelope, { |x| x[1] = cEnvelope+cCodCli+cLoja } ) == 0
			
			AADD(_aEnvelope,{cEnvelope+cCodCli+cLoja})
			
			DbSelectArea("PA2")
			DbSetOrder(1)
			If DbSeek(xFilial("PA2")+cEnvelope+cCodCli+cLoja)
				
				//Busco ultimo item do envelope
				While !PA2->(Eof()) .And. PA2->PA2_FILIAL == PA1->PA1_FILIAL .And. PA2->PA2_ENVELO == PA1->PA1_ENVELO .And. ;
					PA2->PA2_CLIENT == PA1->PA1_CODCLI .And. PA2->PA2_LOJA == PA1->PA1_LOJA
					
					DbSelectArea("PA2")
					DbSkip()
					
				End

				//Volto posicionamento para ultimo item do envelope				
				DbSelectArea("PA2")
				DbSkip(-1)
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
					cDescProd := SB1->B1_DESC
				EndIf

				DbSelectArea("PA2")
				
				//Incluo item no acols				
				aCols[N,nPosEnvelo] := cEnvelope
				aCols[N,nPosProd] 	:= PA2->PA2_PRODUT
				aCols[N,nPosQuant] 	:= PA2->PA2_QUANT
				aCols[N,nPosTipo] 	:= PA2->PA2_TIPO
				aCols[N,nPosMarca] 	:= PA2->PA2_MARCA
				aCols[N,nPosDesc] 	:= 0
				aCols[N,nPosVUni] 	:= PA2->PA2_VRUNIT
				aCols[N,nPosTotal] 	:= ALLTRIM(STR(aCols[nLin,nPosQuant] * aCols[nLin,nPosVUni],11,2))
				aCols[N,nPosBrinde] := ""
				If Len(TamSX3("PA2_ROLO")) # 0
					DbSelectArea("SB1")
					DbSetOrder(1)
					DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
					If SB1->B1_PROD $ "SC"
						aCols[N,nPosRolo]  := InfRolo()
					EndIf				
				EndIf				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recalculo do total³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotal := 0
				//Somatoria dos envelopes
				For nI := 1 to Len(aCols)
					If aCols[nI,Len(aHeader)+1] == .f.
						If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja] } ) == 0
							AADD(_aEnv,{aCols[nI,nPosEnvelo]+aCols[nI,nPosCli]+aCols[nI,nPosLoja]})
							nTotal := nTotal + 1
						EndIf
					EndIf
				Next nI
				ObjectMethod(oTotal,"SetText(nTotal)")

				ObjectMethod(oDescProd,"SetText(cDescProd)")				
								
				N := Len(aCols)

				oGet:Refresh()
				
			EndIf
			
		EndIf
		
	EndIf
	
EndIf


RestArea(aAreaPA2)
RestArea(aAreaPA1)
RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³VerExist  ºAutor  ³Ronaldo				  º Data ³  06/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar se o envelope ja existe para o clienteº±±
±±º          ³impedindo assim a verificacao do digito verificador.		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerExist(cEnvelope,cCodCli,cLoja)

Local lRet := .F.

If cTipoi == "P"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. PA1->PA1_FLGSTA $ "R/C"
		lRet := .T.
	EndIf
ElseIf cTipoi == "U"
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. (PA1->PA1_FLGSTA == "F" .Or. PA1->PA1_FLGSTA == "U") 
		lRet := .T.
	EndIf
ElseIf cTipoi == "T"	
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .And. (PA1->PA1_FLGSTA == "F" .Or. PA1->PA1_FLGSTA == "E") 
		lRet := .T.
	EndIf
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Desc020L  ºAutor  ³Ronaldo				  º Data ³  24/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida e calcula o desconto sobre o item na precificacao.	  º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Desc020L()

Local aArea := GetArea()
Local nVal  := 0

If !Positivo()
	Return(.F.)
EndIf

If M->DESC > 0

	//Se for dado um desconto recalculo o preco unitario e o total
	aCols[N,nPosVUni]   := aCols[N,nPosVUni] - ( aCols[N,nPosVUni] * M->DESC / 100 )
	aCols[N,nPosTotal]  := Alltrim(Str(aCols[N,nPosQuant] * aCols[N,nPosVUni],11,2))			
	
ElseIf M->DESC == 0 .And. aCols[N,nPosDesc] > 0
	
	//Se for zerado o desconto volto o preco de tabela sem promocao
	DBSelectArea("SB1")
	DbSetorder(1)
	Dbseek(xFilial("SB1")+aCols[N,nPosProd])
		
	DBSelectArea("SB0")
	DbSetorder(1)
	Dbseek(xFilial("SB0")+aCols[N,nPosProd])

	nVal := VERTAB(2)          // 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
													// 1 - Retorna o numero da Tabela que esta sendo utilizada
													// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD"
	aCols[N,nPosVUni]   := nVal
	aCols[N,nPosTotal]  := Alltrim(Str(aCols[N,nPosQuant] * aCols[N,nPosVUni],11,2))				
	
EndIf	

RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cont400   ºAutor  ³Ronaldo				  º Data ³  04/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para atualizar o contador da maquina. (Esta rotina   º±±
±±º          ³e diferente das KEXA450 e KEXA455, porque nao atualiza      º±±
±±º          ³o estoque do produto e so atualiza o contador do ultimo     º±±
±±º          ³produto do Envelope).													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CONT400(cMaq,Ant,cEnvelope,cCodCli,cLojCli,cTipo)

Local cStaAnt  :=	Ant  
Local	cEnv	   :=	cEnvelope
Local	cCliente :=	cCodCli
Local	cLoja 	:=	cLojCli
Local cStaDep  :=	cTipo
Local aArea    :=	GetArea()
Local nQtdC	   :=	0
Local nQtdR    :=	0
Local	I
Local aAreaPA2 := PA2->(GetArea())

Private cNumMaq:= cMaq
Private dData  := dDataBase

DbSelectArea("PA2")
DbSetOrder(1)
If DbSeek(xFilial("PA2")+cEnv+cCliente+cLoja)
	While !Eof() .and. xFilial("PA2") == PA2_FILIAL .and. PA2->PA2_ENVELO == cEnv .And. ;
			PA2->PA2_CLIENT == cCliente .And. PA2->PA2_LOJA == cLoja
			
		//Busco ultimo item				
		DbSelectArea("PA2")
		DbSkip()
			
	End

	//Posiciono no ultimo item			
	DbSelectArea("PA2")
	DbSkip(-1)
	
EndIf

DbSelectArea("PB5")
dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o Parametro MV_FATKITS == "N", indica que a estrutura do Kit nao e' explodida no envelope,³
//³ou seja, somente sera gravado no PA2 (Itens do Envelope) o codigo do Kit e nao os seus compo-³
//³nentes. E, sendo assim, e' necessario verificar se um desses  componentes  possui  estrutura,³
//³para efetuar as devidas baixas no Estoque. - Kelly Christine.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek(xFilial("PB5")+PA2->PA2_PRODUT) 	// Se localizer, e' Kit.
	
	While !Eof() .and. PB5->PB5_CODKIT == PA2->PA2_PRODUT  .and.;
		xFilial("PB5") == PB5->PB5_FILIAL   // Guarda a quantidade do produto no envelope
		
		If	(cStaAnt == "D" .and. cStaDep == "D")
			// Precificando pela reutilizacao
			
			If	PB5->PB5_FIXVAR == "F" // Fixo
				dbSelectArea("SB1")
				dbSetOrder(1)	// FILIAL+COD
				If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
					If	SB1->B1_PROD == "C" // Copia
						nQtdC := nQtdC + PB5->PB5_QUANT
					ElseIf	SB1->B1_PROD == "R" // Revelacao
						nQtdR := nQtdR + PB5->PB5_QUANT
					Endif
				Endif
			ElseIf PB5->PB5_FIXVAR == "V" // Variavel
				dbSelectArea("SB1")
				dbSetOrder(1)	// FILIAL+COD
				If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
					If	SB1->B1_PROD == "C" // Copia
						If cStaDep <> "C" // Se nao for cancelado
							nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QUANT)
						Else
							nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
						Endif
					ElseIf	SB1->B1_PROD == "R" // Revelacao
						If cStaDep <> "C" // Se nao for cancelado
							nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QUANT)
						Else
							nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
						Endif
					Endif
				Endif
			Endif
		Endif
		dbSelectArea("PB5")
		dbSkip()
	End
Else	// Nao e' Kit
	If	(cStaAnt == "D" .and. cStaDep == "D")
		// Precificando pela reutilizacao
		
		dbSelectArea("SB1")
		dbSetOrder(1)	// FILIAL + COD
		If	dbseek(xFilial("SB1")+PA2->PA2_PRODUT)
			If	SB1->B1_PROD == "C" // Copia
				If cStaDep <> "C" // Se nao for cancelado
					nQtdC := nQtdC + PA2->PA2_QUANT
				Else
					nQtdC := nQtdC + PA2->PA2_QTDANT
				Endif
			ElseIf	SB1->B1_PROD == "R" // Revelacao
				If cStaDep <> "C" // Se nao for cancelado
					nQtdR := nQtdR + PA2->PA2_QUANT
				Else
					nQtdR := nQtdR + PA2->PA2_QTDANT
				Endif
			Endif
		Endif
	Endif
Endif

DbSelectArea("PB8")
DbSetOrder(1)
If DbSeek(xFilial("PB8")+DTOS(dData)+cNumMaq)
	RecLock("PB8",.F.)
	If	nQtdR	<>	0  // Quando for Reprecificacao de Kit, a qtde de revelacao nao e' alterada.
		If cStaDep <> "C" // Se nao for cancelado
			PB8->PB8_REVELA := PB8->PB8_REVELA + nQtdR
		Else
			PB8->PB8_REVELA := PB8->PB8_REVELA + (nQtdR * (-1))
		Endif
	Endif
	If cStaDep <> "C" // Se nao for cancelado
		PB8->PB8_IMPRES := PB8->PB8_IMPRES + nQtdC
	Else
		PB8->PB8_IMPRES := PB8->PB8_IMPRES + (nQtdC * (-1))
	Endif
	dbCommit()
	MsUnlock()
EndIf

RestArea(aAreaPA2)
RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OkBaixa() ºAutor  ³Marcos Farineli     º Data ³  04/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa baixa de envelope / estoques                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OkBaixa(cEnv,cCli,cLoja)

Local i,cProdPA2 := ""
Local nQtKit   := 0
Local aArea    := GetArea()
Local aAreaPA1 := PA1->(GetArea())
Local aAreaPA2 := PA2->(GetArea())
Local nQuant   := 0
Private nEstru := 0
Private aStru

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Baixa de Estoque³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+cEnv+cCli+cLoja)

	If PA1->PA1_FLGSTA == "D"  // Producao
	
		DbSelectArea("PA2")
		DbSetOrder(1)
		If DbSeek(xFilial("PA2")+cEnv+cCli+cLoja)
			While !Eof() .and. xFilial("PA2") == PA2_FILIAL .and. PA2->PA2_ENVELO == PA1->PA1_ENVELO .And. ;
					PA2->PA2_CLIENT == cCli .And. PA2->PA2_LOJA == cLoja

			//Busco ultimo item				
			DbSelectArea("PA2")
			DbSkip()
			
			End

			//Posiciono no ultimo item			
			DbSelectArea("PA2")
			DbSkip(-1)
			cProdPA2 := PA2->PA2_PRODUT		// Produto de reutilizacao
			nQuant   := PA2->PA2_QUANT
							
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Baixa estoque do produto										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("PB5")
		dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
		If DbSeek(xFilial("PB5")+cProdPA2) 	// Se localizer, e' Kit.
		  	While !Eof() .and. 	xFilial("PB5") == PB5->PB5_FILIAL  .and. PB5->PB5_CODKIT == cProdPA2
		  	
				If	PB5->PB5_FIXVAR == "F" // Fixo		  	
					nQtKit := PB5->PB5_QUANT
		  	   ElseIf PB5->PB5_FIXVAR == "V" // Fixo		  	
		  	   	nQtKit := nQuant * PB5->PB5_QUANT
		  	   EndIf

				Bestru(PB5->PB5_CODPRO,((-1)*(nQtKit)))  // Baixa estoque do componente do Kit
					  	   
			  	DbSelectArea("PB5")
			  	DbSkip()
			  	
		  	End
		Else    //nao e Kit
			Bestru(cProdPA2,((-1)*(nQuant)))  // Baixa estoque 
		EndIf
		
	EndIf
	
EndIf // Achou envelope

RestArea(aAreaPA2)
RestArea(aAreaPA1)
RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ProdRep   ºAutor  ³Ronaldo				  º Data ³  05/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para validar se o servico esta repetido no envelope. º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProdRep()

Local lRet := .T.
Local nItem := 0

M->PA2_PRODUT := M->PA2_PRODUT + SPACE(15-LEN(M->PA2_PRODUT))

For nItem := 1 to Len(aCols)
	If !Empty(M->PA2_PRODUT) .And. aCols[nItem,Len(aHeader)+1] == .f.
		If aCols[N,nPosEnvelo]+aCols[N,nPosCli]+aCols[N,nPosLoja]+M->PA2_PRODUT == ;
			aCols[nItem,nPosEnvelo]+aCols[nItem,nPosCli]+aCols[nItem,nPosLoja]+aCols[nItem,nPosProd] ;
			.And. N <> nItem
			MsgAlert(STR0061+STR(nItem))		//"Este produto ja foi incluido neste envelope no item : "
			lRet := .F.
			Exit
		EndIf
	EndIf
Next nItem

DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SB1")+M->PA2_PRODUT)
	cDescProd := SB1->B1_DESC
	ObjectMethod(oDescProd,"SetText(cDescProd)")
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ContRep   ºAutor  ³Ronaldo				  º Data ³  04/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para atualizar o contador da maquina. (Esta rotina   º±±
±±º          ³e diferente das KEXA450 e CONT400, porque nao atualiza      º±±
±±º          ³o estoque do produto e so atualiza o contador dos itens que º±±
±±º          ³foram gravados agora na repeticao).								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ContRep(cMaq,cEnvelope,cCodCli,cLojCli,cTipo)

Local	cEnv	   :=	cEnvelope
Local	cCliente :=	cCodCli
Local	cLoja 	:=	cLojCli
Local cStaDep  :=	cTipo
Local aArea    :=	GetArea()
Local nQtdC	   :=	0
Local nQtdR    :=	0
Local	I
Local aAreaPA2 := PA2->(GetArea())

Private cNumMaq:= cMaq
Private dData  := dDataBase

DbSelectArea("PA2")
DbSetOrder(1)
If DbSeek(xFilial("PA2")+cEnv+cCliente+cLoja)

	While !PA2->(Eof()) .and. xFilial("PA2") == PA2_FILIAL .and. PA2->PA2_ENVELO == cEnv .And. ;
		PA2->PA2_CLIENT == cCliente .And. PA2->PA2_LOJA == cLoja
		
		If Alltrim(PA2->PA2_NOTA) == "GRAVAR"
			
			DbSelectArea("PB5")
			dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o Parametro MV_FATKITS == "N", indica que a estrutura do Kit nao e' explodida no envelope,³
			//³ou seja, somente sera gravado no PA2 (Itens do Envelope) o codigo do Kit e nao os seus compo-³
			//³nentes. E, sendo assim, e' necessario verificar se um desses  componentes  possui  estrutura,³
			//³para efetuar as devidas baixas no Estoque. - Kelly Christine.                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If DbSeek(xFilial("PB5")+PA2->PA2_PRODUT) 	// Se localizer, e' Kit.
				
				While !Eof() .and. PB5->PB5_CODKIT == PA2->PA2_PRODUT  .and.;
					xFilial("PB5") == PB5->PB5_FILIAL   // Guarda a quantidade do produto no envelope
					
					If	cTipoi == "T"
						// Precificando pela reutilizacao
						
						If	PB5->PB5_FIXVAR == "F" // Fixo
							dbSelectArea("SB1")
							dbSetOrder(1)	// FILIAL+COD
							If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
								If	SB1->B1_PROD == "C" // Copia
									nQtdC := nQtdC + PB5->PB5_QUANT
								ElseIf	SB1->B1_PROD == "R" // Revelacao
									nQtdR := nQtdR + PB5->PB5_QUANT
								Endif
							Endif
						ElseIf PB5->PB5_FIXVAR == "V" // Variavel
							dbSelectArea("SB1")
							dbSetOrder(1)	// FILIAL+COD
							If	dbseek(xFilial("SB1")+PB5->PB5_CODPRO)
								If	SB1->B1_PROD == "C" // Copia
									If cStaDep <> "C" // Se nao for cancelado
										nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QUANT)
									Else
										nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
									Endif
								ElseIf	SB1->B1_PROD == "R" // Revelacao
									If cStaDep <> "C" // Se nao for cancelado
										nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QUANT)
									Else
										nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
									Endif
								Endif
							Endif
						Endif
					Endif
					dbSelectArea("PB5")
					dbSkip()
				End
			Else	// Nao e' Kit
				If	cTipoi == "T"
					// Precificando pela reutilizacao
					
					dbSelectArea("SB1")
					dbSetOrder(1)	// FILIAL + COD
					If	dbseek(xFilial("SB1")+PA2->PA2_PRODUT)
						If	SB1->B1_PROD == "C" // Copia
							If cStaDep <> "C" // Se nao for cancelado
								nQtdC := nQtdC + PA2->PA2_QUANT
							Else
								nQtdC := nQtdC + PA2->PA2_QTDANT
							Endif
						ElseIf	SB1->B1_PROD == "R" // Revelacao
							If cStaDep <> "C" // Se nao for cancelado
								nQtdR := nQtdR + PA2->PA2_QUANT
							Else
								nQtdR := nQtdR + PA2->PA2_QTDANT
							Endif
						Endif
					Endif
				Endif
			Endif
			
			DbSelectArea("PB8")
			DbSetOrder(1)
			If DbSeek(xFilial("PB8")+DTOS(dData)+cNumMaq)
				RecLock("PB8",.F.)
				If	nQtdR	<>	0  // Quando for Reprecificacao de Kit, a qtde de revelacao nao e' alterada.
					If cStaDep <> "C" // Se nao for cancelado
						PB8->PB8_REVELA := PB8->PB8_REVELA + nQtdR
					Else
						PB8->PB8_REVELA := PB8->PB8_REVELA + (nQtdR * (-1))
					Endif
				Endif
				If cStaDep <> "C" // Se nao for cancelado
					PB8->PB8_IMPRES := PB8->PB8_IMPRES + nQtdC
				Else
					PB8->PB8_IMPRES := PB8->PB8_IMPRES + (nQtdC * (-1))
				Endif
				dbCommit()
				MsUnlock()
			EndIf
			
		EndIf
		
		//Avanca registro do PA2
		DbSelectArea("PA2")
		DbSkip()
		
	End
	
EndIf

RestArea(aAreaPA2)
RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BaixaRep  ºAutor  ³Marcos Farineli     º Data ³  04/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa baixa de envelope / estoques                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BaixaRep(cEnv,cCli,cLoja)

Local i,cProdPA2 := ""
Local nQtKit   := 0
Local aArea    := GetArea()
Local aAreaPA1 := PA1->(GetArea())
Local aAreaPA2 := PA2->(GetArea())
Local nQuant   := 0
Private nEstru := 0
Private aStru

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Baixa de Estoque³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+cEnv+cCli+cLoja)
	
	DbSelectArea("PA2")
	DbSetOrder(1)
	If DbSeek(xFilial("PA2")+cEnv+cCli+cLoja)
		While !PA2->(Eof()) .and. xFilial("PA2") == PA2_FILIAL .and. PA2->PA2_ENVELO == PA1->PA1_ENVELO .And. ;
			PA2->PA2_CLIENT == cCli .And. PA2->PA2_LOJA == cLoja
			
			If Alltrim(PA2->PA2_NOTA) == "GRAVAR"
				
				cProdPA2 := PA2->PA2_PRODUT		// Produto de reutilizacao
				nQuant   := PA2->PA2_QUANT
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Baixa estoque do produto										  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("PB5")
				dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
				If DbSeek(xFilial("PB5")+cProdPA2) 	// Se localizer, e' Kit.
					While !Eof() .and. 	xFilial("PB5") == PB5->PB5_FILIAL  .and. PB5->PB5_CODKIT == cProdPA2
						
						If	PB5->PB5_FIXVAR == "F" // Fixo
							nQtKit := PB5->PB5_QUANT
						ElseIf PB5->PB5_FIXVAR == "V" // Fixo
							nQtKit := nQuant * PB5->PB5_QUANT
						EndIf
						
						Bestru(PB5->PB5_CODPRO,((-1)*(nQtKit)))  // Baixa estoque do componente do Kit
						
						DbSelectArea("PB5")
						DbSkip()
						
					End
				Else    //nao e Kit
					Bestru(cProdPA2,((-1)*(nQuant)))  // Baixa estoque
				EndIf
				
			EndIf
			
			//Avanco item do PA2
			DbSelectArea("PA2")
			DbSkip()
			
		End
		
	EndIf
	
EndIf // Achou envelope

RestArea(aAreaPA2)
RestArea(aAreaPA1)
RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LimpaAcolsºAutor  ³Ronaldo Ricardo     º Data ³  12/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa o acols e monta para executar autenticacao e impressaoº±±
±±º          ³do cupom da autenticacao no KEXA020E.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LimpaAcols(_cEnvCliLoj)

Local _aColsBack := aClone(aCols)
Local _aHeadBack := aClone(aHeader)
Local _nK, nExcl := 0

Local cEnvelBack := cEnvelope
Local cCodCliBack:= cCodCli
Local cLojaBack  := cLoja
Local cNomeBack  := cNome

Local _aAreaPA1  := PA1->(GetArea())

//Limpa o acols e so deixa o envelope passado como parametro desta funcao
For _nK := Len(aCols) To 1 STEP -1
	If aCols[_nK,nPosEnvelo]+aCols[_nK,nPosCli]+aCols[_nK,nPosLoja] <> _cEnvCliLoj
		ADel(aCols,_nK)		// Deleta o Envelope Cancelado do Array
		nExcl := nExcl + 1		
	Endif
Next _nK

//Remonta o tamanho da Matriz
If nExcl > 0
	Asize(aCols,(Len(aCols)-nExcl)) 	
Endif

//Chama rotina para impressao da autenticacao
If Len(aCols) > 0
	cEnvelope := aCols[1,nPosEnvelo]
	cCodCli   := aCols[1,nPosCli]
	cLoja		 := aCols[1,nPosLoja]
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja)
	cNome     := PA1->PA1_NOMCLI
	
	KEXA020E()		//Rotina de impressao do cupom e da autenticacao
EndIf	

aHeader   := aClone(_aHeadBack)
aCols     := aClone(_aColsBack)

cEnvelope := cEnvelBack
cCodCli   := cCodCliBack
cLoja     := cLojaBack
cNome     := cNomeBack

RestArea(_aAreaPA1)

Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KDVerItens ³ Autor ³ Marco Aurelio        	 ³ Data ³ 26.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se a quantidade de itens informada, na Captacao, na      ³±±
±±³          ³ Precificacao ou em vendas, nao ultrapassa o limite estabelecido ³±±
±±³          ³ para o documento fiscal quando existe sinal.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KDVerItens()    											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KDVerItens()

Local nMaxItens := GetMv("MV_SER"+GetMv("MV_LOJANF"),.f.,GetMV("MV_NUMITEN"))		// Maximo de itens na nota fiscal
Local nInd      := 0																// Contador de laco For/Next
Local nTotItens := 0																// Totalizador de itens do envelope
Local lRet      := .t. 																// Conteudo de retorno
Local cEnvelope := "" 																// Numero do envelope
Local cCli      := "" 																// Codigo do cliente
Local cLoja     := "" 																// Codigo da loja
Local aContEnv  := {}																// Array com quantidade de itens por envelope

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para controlar o numero de itens que serao gerados para impressao ³
//³de uma NF quando se tratar de uma venda com sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_KBLOQV",,.F.) .and. !Empty(GetMv("MV_LOJANF")) .and. cIMFISC$"AF" 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array acumulando itens por envelope³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	For nInd:=1 To Len(aCols)

		If !aCols[nInd,Len(aHeader)+1] .and. !Empty(aCols[nInd,nPosEnvelo])

	        If aScan(aContEnv,{|x| x[1] == aCols[nInd,nPosEnvelo]+aCols[nInd,nPosCli]+aCols[nInd,nPosLoja]}) > 0
				aContEnv[Len(aContEnv),2] += 1
        	Else
				Aadd(aContEnv, {aCols[nInd,nPosEnvelo]+aCols[nInd,nPosCli]+aCols[nInd,nPosLoja],1})
	        EndIf
	        
    	EndIf
    	
	Next

	For nInd:=1 To Len(aContEnv)
	
		DbSelectArea("PA1")
		DbSetOrder(1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A validacao da quantidade dos itens somente e feita para envelope com sinal ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If DbSeek(xFilial("PA1")+aContEnv[nInd,1]) .And. PA1->PA1_FLGSTA == "R" .and. !Empty(PA1->PA1_SINAL)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a quantidade de itens do envelope + 1 a ser considerado para o sinal ³
			//³ultrapassa o limite da nota.														³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 	(aContEnv[nInd,2]+1) > nMaxItens

				MsgAlert(OemtoAnsi(STR0070))
					
				lRet := .f.
						
				Exit
						
			EndIf
				
		EndIf	

	Next
		
EndIf
 
Return lRet
