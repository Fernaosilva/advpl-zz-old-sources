
#INCLUDE "PLSR550.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR550    บAutor  ณPaulo Carnelossi   บ Data ณ  15/09/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relatorio de calculo para migracao de contrato de   บฑฑ
ฑฑบ          ณum produto para outro                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSR550()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local wnrel
Local cDesc1 := STR0001 //"Este programa tem como objetivo imprimir o calculo para migracao de "
Local cDesc2 := STR0002 //"um produto para outro."
Local cDesc3 := ""
Local cString := "BA3"
Local Tamanho := "M"

PRIVATE cTitulo := STR0003 //"Relatorio Calculo para Migracao de Produto"
PRIVATE cabec1  := ""
PRIVATE cabec2  := ""
PRIVATE aOrder  := ""
Private aReturn := { STR0004, 1,STR0005, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "PLR550"
Private nomeprog:= "PLSR550" 
Private nLastKey:=0
Private cCodInt := ""
M->BJM_CODINT :=  "  "
M->BD5_CODINT := "  "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos cabecalhos                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := "PLR550"

Pergunte(cPerg,.F.)

M->BJM_CODINT :=  M->BD5_CODINT := mv_par01  // para filtrar produto correto XB

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrder,,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR550Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Fun…o    ณPLSR550Impณ Autor ณ Paulo Carnelossi      ณ Data ณ 09/09/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descri…o ณImpressao rel.calculo migracao de produto                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Sintaxe   ณPLSR550Imp(lEnd,wnRel,cString)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PLSR550Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "M"
Local nTipo

LOCAL cSql
Local cArqTrab := CriaTrab(nil,.F.)

Local aFaixaEtaria := {}

Local aValoresFaixa := {}
Local aVlrTabAtual, aVlrTabNova

Local cJurFis := "", cCodIndice := "", cMesReaj := "", nIndReaj := 0

Local cMatric
Local cCodVen

Local nIdade, cSexo, cTpUsr, cTipReg 
Local cFxSequen := ""
Local cTitSequen := ""
Local nIdadeMin := 0, nIdadeMax := 0, nPos := 0, nCtd

Local nPrcTab := 0, nPrcCor := 0, nPrcNew := 0
Local nTotUsu := 0, nTotTab := 0, nTotCor := 0, nTotNew := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo +=  STR0006+mv_par01+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+mv_par01,"BA0_NOMINT"),45) //"   ***  Operadora : "

nTipo:=GetMv("MV_COMP")
/*
PLR550  ฆ01      ฆOperadora
PLR550  ฆ02      ฆMes/Ano
PLR550  ฆ03      ฆNovo Produto
PLR550  ฆ04      ฆVersao Novo Produto
PLR550  ฆ05      ฆProduto Atual
PLR550  ฆ06      ฆVersao Produto Atual
PLR550  ฆ07      ฆCodigo Forma Pagto ?
PLR550  ฆ08      ฆEmpresa
PLR550  ฆ09      ฆContrato
PLR550  ฆ10      ฆSub-Contrato
PLR550  ฆ11      ฆConsidera Cobranca
*/

dbSelectArea("BG9")
dbSetOrder(1)
If dbSeek(xFilial("BG9")+mv_par01+mv_par08)
	cJurFis := BG9->BG9_TIPO
	If cJurFis == "1" //Pessoa Fisica
		cCodIndice 	:= BG9->BG9_INDREA
		cMesReaj 	:= BG9->BG9_MESREA
	EndIf
Else
	MsgStop(STR0007) //"Grupo Empresa nao cadastrado!!"
	Return
EndIf

dbSelectArea("BL9")
dbGotop()

While !Eof()
  aAdd(aFaixaEtaria, { BL9_IDADEF, BL9_SEQUEN, Padr(BL9_DESCRI,15) } )
  dbSkip()
End

dbSelectArea("BA3")

cSql := "SELECT BA3.BA3_CODPLA, BA3.BA3_EQUIPE, BA3.BA3_CODVEN, BA3.BA3_CODEMP, "
cSql += "BA1.BA1_TIPUSU, BA3.BA3_MATRIC, BA1.BA1_SEXO, BA1.BA1_TIPUSU, BA3.BA3_CODVEN, "
cSql += "BA1.BA1_DATNAS, BA3.BA3_CONEMP, BA3.BA3_VERCON, BA3.BA3_SUBCON, "
cSql += "BA3.BA3_VERSUB, BA1.BA1_TIPREG FROM "
cSql += RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3 "

//--relacionar usuario com familia
cSql += "WHERE "
cSql += "BA1.BA1_FILIAL = BA3.BA3_FILIAL AND "
cSql += "BA1.BA1_CODINT  = BA3.BA3_CODINT AND "
cSql += "BA1.BA1_CODEMP = BA3.BA3_CODEMP AND "
cSql += "BA1.BA1_MATRIC = BA3.BA3_MATRIC AND "

//--considerar somente registros validos
cSql += "BA1.D_E_L_E_T_ <> '*' AND BA3.D_E_L_E_T_ <> '*'  AND "

//--condicao principal 
cSql += "	BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND "
cSql += "	BA3.BA3_FILIAL = '"+xFilial("BA3")+"' AND "
cSql += "	BA1.BA1_CODINT = '"+MV_PAR01+"' AND "

//--Empresa
cSql += "	BA1.BA1_CODEMP = '"+MV_PAR08+"' AND "

//--PRODUTOS
cSql += "	BA3.BA3_CODPLA ='"+MV_PAR05+"' AND BA3_VERSAO = '"+MV_PAR06+"' "

If cJurFis == "2"   // Se Pessoa Juridica
	cSql += "	AND "
	//--Contrato e Sub Contrato
	cSql += "	BA3.BA3_CONEMP ='"+MV_PAR09+"' AND BA3.BA3_SUBCON ='"+MV_PAR10+"'"
EndIf

cSql += " ORDER BY BA3_MATRIC"

PLSQuery(cSql,cArqTrab)

dbSelectArea(cArqTrab)
SetRegua(RecCount())
(cArqTrab)->(dbGotop())
aValoresFaixa := {}

If (cArqTrab)->(! EOF())
						//	PLSCOBPrd(cCodOpe, cCodPla, cVersao, cForPag)
   aVlrTabAtual := 	PLSCOBPrd(mv_par01, mv_par05, mv_par06, mv_par07)
   aVlrTabNova  := 	PLSCOBPrd(mv_par01, mv_par03, mv_par04, mv_par07)
   cCodVen      := 	(cArqTrab)->BA3_CODVEN
	If cJurFis == "2" //Pessoa Juridica
	   //Posicionar no Sub-contrato
	   dbSelectArea("BQC")
	   dbSetOrder(1)
	   //FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
	   If dbSeek(xFilial("BQC")+mv_par01+mv_par08+(cArqTrab)->(BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB))
			cCodIndice 	:= BQC->BQC_INDREA
			cMesReaj 	:= BQC->BQC_MESREA
		EndIf	
   EndIf
   
	nIndReaj := 0
	dbSelectArea("AAE")
	If dbSeek(xFilial("AAE")+cCodIndice+DTOS(LastDay(CtoD("01/"+mv_par02))))
		nIndReaj := AAE->AAE_INDICE
	EndIf

EndIf


While	(cArqTrab)->(! EOF())

	IncRegua()
   cMatric := (cArqTrab)->(BA3_MATRIC)
   
   
	While (cArqTrab)->( ! Eof() .And. BA3_MATRIC == cMatric)
      
       nIdade := Calc_Idade(LastDay(CtoD("01/"+mv_par02)), (cArqTrab)->(BA1_DATNAS))
       cSexo  := (cArqTrab)->BA1_SEXO
       cTpUsr := (cArqTrab)->BA1_TIPUSU
       cTipReg := (cArqTrab)->BA1_TIPREG
       
       cFxSequen := ""
       cTitSequen := ""
       nIdadeMin := 0
       For nCtd := 1 TO LEN(aFaixaEtaria)
            nIdadeMax := aFaixaEtaria[nCtd][1]
       		If nIdade >= nIdadeMin .And. nIdade <= nIdadeMax
       		   cFxSequen := aFaixaEtaria[nCtd][2]
       		   cTitSequen := aFaixaEtaria[nCtd][3]
       		EndIf
       		nIdadeMin := nIdadeMax + 1
       Next

       nPos := ASCAN(aValoresFaixa, {|aVal| aVal[1] == cFxSequen})
       
       If nPos == 0
          aAdd(aValoresFaixa, { cFxSequen, cTitSequen, 0, 0, 0, 0})
          nPos := Len(aValoresFaixa)
       EndIf   
       
	   nPrcTab := PrecoTabela(cTpUsr, cSexo, nIdade, aVlrTabAtual)
       nPrcCor := 	Valor_BM1(mv_par02, mv_par11, (cArqTrab)->BA3_CONEMP,;
       				(cArqTrab)->BA3_VERCON, (cArqTrab)->BA3_SUBCON,;
       				(cArqTrab)->BA3_VERSUB, cMatric, cTipReg)
       nPrcNew := PrecoTabela(cTpUsr, cSexo, nIdade, aVlrTabNova)
       
       aValoresFaixa[nPos][3] += 1  // numero de usuarios
       aValoresFaixa[nPos][4] += nPrcTab
       aValoresFaixa[nPos][5] += nPrcCor
       aValoresFaixa[nPos][6] += nPrcNew
                  
		(cArqTrab)->(dbSkip())
		
	End

End

aValoresFaixa := ASORT(aValoresFaixa,,, { |x, y| x[1] < y[1] })
nTotTab := 0
nTotCor := 0
nTotNew := 0
nTotusu := 0 

For nCtd := 1 TO Len(aValoresFaixa)
	
	IF li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		dbSelectArea("BG9")
		dbSetOrder(1)
		dbSeek(xFilial("BG9")+mv_par01+mv_par08)

	   @ li, 000 PSAY Repl("-", 132)
	   li++
	   @ li, 000 PSAY STR0008+BG9->BG9_CODIGO+"-"+BG9->BG9_DESCRI //"Empresa     : "
	   li++
	   @ li, 000 PSAY STR0009+mv_par05+"/"+mv_par06+"-"+Posicione("BI3",1,xFilial("BI3")+mv_par01+mv_par05,"BI3_DESCRI") //"Plano Atual : "
		li++
	   @ li, 000 PSAY STR0010+mv_par03+"/"+mv_par04+"-"+Alltrim(Posicione("BI3",1,xFilial("BI3")+mv_par01+mv_par03,"BI3_DESCRI"))+"<<<<" //"Plano Novo  : >>>>"
	   li++
	   dbSelectArea("SA1")
	   dbSeek(xFilial("SA1")+BG9->BG9_CODCLI+BG9->BG9_LOJA)
	   @ li, 000 PSAY STR0011+SA1->A1_END //"Endereco    : "
	   li++
	   @ li, 000 PSAY STR0012+SA1->A1_BAIRRO	    //"Bairro      : "
	   li++
	   @ li, 000 PSAY STR0013+SA1->A1_MUN	    //"Cidade      : "
	   li++
	   @ li, 000 PSAY STR0014+SA1->A1_TEL	    //"Telefone    : "
	   li++
	   @ li, 000 PSAY STR0015+cCodVen+"-"+Posicione("SA3",1,xFilial("SA3")+cCodVen,"A3_NOME")	    //"Vendedor    : "
	   li++
	   @ li, 000 PSAY Repl("-", 132)
	   li++
	   @ li, 000 PSAY STR0016	+Str(nIndReaj, 5, 2)+ "% ("+Alltrim(Posicione("AAD", 1, xFilial("AAD")+cCodIndice, "AAD_DESCRI"))+")" //"Indice de Reajuste Anual : "
	   li++
	   @ li, 000 PSAY STR0017+cMesReaj //"Mes de Aniversario/Reajuste : "
	   li++
	   //@ li, 000 PSAY "Indice de Reajuste Proporcional : "+"????????????????????????????"	   
	   li++
   	@ li, 000 PSAY "|--------------------------------------------------------------------------------------------------------------------------------|"
	   li++
		@ li, 000 PSAY STR0018                    //"|   F a i x a    |Numero  de|                             C o n t r a t o   A t u a l                        |       N o v o     |"
	   li++
		@ li, 000 PSAY STR0019 //"|  E t a r i a   | Usuarios |               P r o d u t o             |             C o n t r a t o          |   C o n t r a t o |"
	   li++
		@ li, 000 PSAY STR0020 //"|                |          |     Preco Unitario |        Preco Total |   Valor PerCapto |   Valor Corrigido |                   |"
	   li++
   	@ li, 000 PSAY "|----------------+----------+--------------------+--------------------+------------------+-------------------+-------------------|"
	   li++
	End
	
   @ li, 000 PSAY "|"
   @ li, 002 PSAY Padc(aValoresFaixa[nCtd][2],13)
   @ li, 017 PSAY "|"
   @ li, 018 PSAY PadL(Transform(aValoresFaixa[nCtd][3],"999999999"),09)
   @ li, 028 PSAY "|"
   @ li, 029 PSAY PadL(Transform(aValoresFaixa[nCtd][4]/aValoresFaixa[nCtd][3],"@E 999,999,999.99"),19)
   @ li, 049 PSAY "|"
   @ li, 050 PSAY PadL(Transform(aValoresFaixa[nCtd][4],"@E 999,999,999.99"),19)
   @ li, 070 PSAY "|"
   @ li, 071 PSAY PadL(Transform(aValoresFaixa[nCtd][5]/aValoresFaixa[nCtd][3],"@E 999,999,999.99"),17)
   @ li, 089 PSAY "|"
   @ li, 090 PSAY PadL(Transform(aValoresFaixa[nCtd][5],"@E 999,999,999.99"),17)
   @ li, 109 PSAY "|"
   @ li, 110 PSAY PadL(Transform(aValoresFaixa[nCtd][6],"@E 999,999,999,999.99"),18)
   @ li, 129 PSAY "|"
   li++
   @ li, 000 PSAY "|----------------+----------+--------------------+--------------------+------------------+-------------------+-------------------|"
	li++
	
	nTotUsu += aValoresFaixa[nCtd][3]
	nTotTab += aValoresFaixa[nCtd][4]
	nTotCor += aValoresFaixa[nCtd][5]
	nTotNew += aValoresFaixa[nCtd][6]
	
Next

@ li, 000 PSAY STR0021 //"| TOTAL GERAL    |"
@ li, 018 PSAY PadL(Transform(nTotUsu,"999999999"),09)
@ li, 028 PSAY "|"
@ li, 029 PSAY PadL(Transform(nTotTab/nToTUsu,"@E 999,999,999.99"),19)
@ li, 049 PSAY "|"
@ li, 050 PSAY PadL(Transform(nTotTab,"@E 999,999,999.99"),19)
@ li, 070 PSAY "|"
@ li, 071 PSAY PadL(Transform(nTotCor/nTotUsu,"@E 999,999,999.99"),17)
@ li, 089 PSAY "|"
@ li, 090 PSAY PadL(Transform(nTotCor,"@E 999,999,999.99"),17)
@ li, 109 PSAY "|"
@ li, 110 PSAY PadL(Transform(nTotNew,"@E 999,999,999,999.99"),18)
@ li, 129 PSAY "|"
li++
@ li, 000 PSAY "|--------------------------------------------------------------------------------------------------------------------------------|"
li++

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera a Integridade dos dados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea(cArqTrab)
dbCloseArea()

dbSelectArea("BA3")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrecoTabela บAutor ณPaulo Carnelossi   บ Data ณ  16/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna Preco de tabela para tipo de usuario e sexo conformeบฑฑ
ฑฑบ          ณvalores declarados no array aVlrTab da seguinte forma:      บฑฑ
ฑฑบ          ณ-primeiro procura o valor armazenado para tipo de usuario e บฑฑ
ฑฑบ          ณ sexo e se encontrado retorna o valor                       บฑฑ
ฑฑบ          ณ (  sexo: 1-MASCULINO  2-FEMININO 3-AMBOS)                  บฑฑ
ฑฑบ          ณ-segundo, caso nao encontrado por tipo de usuario+sexo      บฑฑ
ฑฑบ          ณ pesquisa por tipo de usuario + "3" (AMBOS)                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PrecoTabela(cTpUsr, cSexo, nIdade, aVlrTab)
Local nPos := 0, nValorTabela := 0
// aVlrTab tem os seguintes elementos
//                       1          2          3            4          5
//              Tp Usuario   Sexo     Idade Inic  Idade Final  Valor 
//	Aadd(aRet, { BB3_TIPUSR, BB3_SEXO, BB3_IDAINI, BB3_IDAFIN, BB3_VALFAI })

nPos := ASCAN(aVlrTab, {|aVal| aVal[1] == cTpUsr .And. aVal[2] == cSexo .And. ;
																nIdade >= aVal[3] .And. ;
																nIdade <= aVal[4] } )

If nPos == 0      								// Se nao encontrado procura  "3" Ambos sexos
	nPos := ASCAN(aVlrTab, {|aVal| aVal[1] == cTpUsr .And. aVal[2] == "3" .And. ;
																	nIdade >= aVal[3] .And. ;
																	nIdade <= aVal[4] } )
   If nPos == 0   //se nao encontrado procura ambos os sexos com tipo usuario em branco
   	nPos := ASCAN(aVlrTab, {|aVal| aVal[1] == " " .And. aVal[2] == "3" .And. ;
																	nIdade >= aVal[3] .And. ;
																	nIdade <= aVal[4] } )
   	nValorTabela := aVlrTab[nPos][5]
   Else
   	nValorTabela := aVlrTab[nPos][5]
   Endif
Else
   nValorTabela := aVlrTab[nPos][5]
EndIf

Return(nValorTabela)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValor_BM1   บAutor ณPaulo Carnelossi   บ Data ณ  16/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna valor da composicao de cobranca para o mes conforme บฑฑ
ฑฑบ          ณparametro mv_par11 (1-Mes Informado 2-Mes Anterior)         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Valor_BM1(cMesAno, nMesCorrente, cConEmp, cVerCon, cSubCon, cVerSub, cMatric, cTipReg)
Local cAlias := ALIAS()
Local nValorBM1 := 0

If nMesCorrente == 2  // MesAnterior
	cMesAno := RetrocedeMesAno(cMesAno, 1)
EndIf

dbSelectArea("BM1")
DbSetOrder(3)
If dbSeek(	xFilial("BM1")+mv_par01+mv_par08+cConEmp + cVerCon + cSubCon + cVerSub +;
			cMatric+cTipReg+"101"+Right(cMesAno,4)+Left(cMesAno,2))
	
   nValorBM1 += BM1_VALOR
EndIf   
DbSetOrder(1)

//Query para pegar todos os reajustes Menor ou igual a cMesAno
nValorBM1 += BM1_VlrReaj(cMesAno, mv_par01+mv_par08+cMatric, cTipReg)

dbSelectArea(cAlias)

Return(nValorBM1)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณBM1_VlrReaj  บAutor ณPaulo Carnelossi   บ Data ณ  16/09/03  บฑฑ
ฑฑฬออออออออออุอออออออออออออสออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna valor (BM1_VALOR) da composicao da cobranca         บฑฑ
ฑฑบ          ณpara a matricula                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BM1_VlrReaj(cMesAno, cMatric, cTipReg)
Local nValor := 0		//, nCtd
Local cSql := "", cTrbArq := CriaTrab(NIL, .F.)

If Len(cMatric) > 0
	cSql := "SELECT SUM(BM1_VALOR) AS TOTVLR FROM "
	cSql += RetSqlName("BM1") + " BM1 WHERE "
	cSql += " BM1_FILIAL  = '"+xFilial("BM1")+"' AND "
	cSql += " BM1_CODINT+BM1_CODEMP+BM1_MATRIC = '"+ cMatric +"' AND "
	cSql += " BM1_TIPREG = '"+ cTipReg +"' AND "
	cSql += " BM1_ANO <= '"+Right(cMesAno,4)+"' AND "
	cSql += " BM1_MES <= '"+Left(cMesAno,2)+"' AND "
	cSql += " BM1_CODTIP IN ('105','106')"+" AND "
	cSql += " BM1.D_E_L_E_T_ <> '*'"

   PlsQuery(cSql, cTrbArq)
   
	dbSelectArea(cTrbArq)
	(cTrbArq)->(dbGotop())

	While	(cTrbArq)->(! EOF())
	   nValor += (cTrbArq)->TOTVLR
		(cTrbArq)->(dbSkip())
	End	
	
EndIf   

dbSelectArea(cTrbArq)
dbCloseArea()
   
Return(nValor)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetrocedeMesAnoบAutorณPaulo Carnelossi บ Data ณ  16/09/03   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetrocede MesAno de uma string MM/AAAA a qtde de meses inforบฑฑ
ฑฑบ          ณmada                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function RetrocedeMesAno(cMesAno, nQtdMes)
Local nMes, nAno, nCtd

For nCtd := 1 TO nQtdMes

	If Left(cMesAno,2)=="01"
		nMes := 12
		nAno := Val(Right(cMesAno,4)) - 1
   Else
   	nMes := Val(Left(cMesAno,2)) - 1
   	nAno := Val(Right(cMesAno,4))
   EndIf
   cMesAno := StrZero(nMes,2)+"/"+StrZero(nAno, 4)

Next


Return(cMesAno)
