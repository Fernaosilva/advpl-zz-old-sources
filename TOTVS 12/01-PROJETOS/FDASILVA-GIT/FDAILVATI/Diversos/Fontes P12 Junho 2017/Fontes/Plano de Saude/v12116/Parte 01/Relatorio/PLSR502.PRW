
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR502    บAutor  ณPaulo Carnelossi   บ Data ณ  27/08/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime relatorio de Preexistencia de doencas /  Vendedor   บฑฑ
ฑฑบ          ณdeterminado periodo por operadora                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSR502()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Preexitencia"
Local cDesc2 := "de Doencas por Vendedor  em determinado periodo."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "M"

PRIVATE cTitulo:= "Relatorio Preexistencia de Doencas por Vendedor"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR257"
Private nomeprog:= "PLSR502" 
Private nLastKey:=0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos cabecalhos                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cabec1:= "Grupo/Empresa                                                              +---------------------Quantidades-----------------------+"
cabec2:= "                                                                             Titulares    Dependentes      Agregados          Total"
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := "PLR502"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR502Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Fun…o    ณPLSR502Impณ Autor ณ Paulo Carnelossi      ณ Data ณ 27/08/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descri…o ณImpressao relacao de Usuarios / Vendedores por Cliente      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Sintaxe   ณPLSR502Imp(lEnd,wnRel,cString)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PLSR502Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSql
Local cArqTrab := CriaTrab(nil,.F.)
Local cCodOpe  := mv_par01
Local lEquipe, lVendedor, cCodEquipe, cCodVen, cCodEmp
Local aPreExist 
Local cTitular := GetMV("MV_PLCDTIT")
Local cDepend  := GetNewPar("MV_PLCDDEP", "D")

Local nTitular := nDepend := nAgregado := 0
Local nEqTitular := nEqDepend := nEqAgregado := 0
Local nVenTitular := nVenDepend := nVenAgregado := 0
Local	nTotTitular := nTotDepend := nTotAgregado := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relatorio Preexistencia de Doencas por Vendedor no Periodo de "
cTitulo += DTOC(mv_par06) +" a "+DTOC(mv_par07)
cTitulo +=  "   ***  Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cSql := "SELECT BA1.BA1_CODEMP, BA1.BA1_TIPUSU, BA3.BA3_EQUIPE, BA3.BA3_CODVEN,  "
cSql += "COUNT(BA1_CODEMP) AS TOTUSU FROM "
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
//--Vendedores
cSql += "	BA3.BA3_CODVEN >='"+MV_PAR02+"' AND BA3.BA3_CODVEN <='"+MV_PAR03+"'"

cSql += "	AND "
//--Equipe de Vendas
cSql += "	BA3.BA3_EQUIPE >='"+MV_PAR04+"' AND BA3.BA3_EQUIPE <='"+MV_PAR05+"'"

cSql += "	AND "
cSql += "	BA1.BA1_DATINC >= '"+DTOS(MV_PAR06)+"' AND "
cSql += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >'"+DTOS(MV_PAR07)+"') AND"
cSql += "	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >'"+DTOS(MV_PAR07)+"')"
//--verifica se existe DOENCAS PREEXISTENTE
cSql += "	AND "

cSql += "	EXISTS ( "
cSql += " SELECT BF3.BF3_CODINT FROM "
cSql += RetSQLName("BF3")+" BF3 "
//--relacionar usuario com familia
cSql += "WHERE "
cSql += "BF3.BF3_FILIAL = '"+xFilial("BF3")+"' AND "
cSql += "BF3.BF3_CODINT  = BA3.BA3_CODINT AND "
cSql += "BF3.BF3_CODEMP = BA3.BA3_CODEMP AND "
cSql += "BF3.BF3_MATRIC = BA3.BA3_MATRIC AND "
//--considerar somente registros validos
cSql += "BF3.D_E_L_E_T_ <> '*' "
cSql += "	) "

cSql += " GROUP BY BA3_EQUIPE, BA3_CODVEN, BA1.BA1_CODEMP, BA1.BA1_TIPUSU"
cSql += " ORDER BY BA3_EQUIPE, BA3_CODVEN, BA1.BA1_CODEMP, BA1.BA1_TIPUSU"

PLSQuery(cSql,cArqTrab)

dbSelectArea(cArqTrab)
SetRegua(RecCount())
(cArqTrab)->(dbGotop())

While	(cArqTrab)->(! EOF())

	IncRegua()
	nEqTitular := nEqDepend := nEqAgregado := 0
	lEquipe    := .T.
	cCodEquipe :=(cArqTrab)->(BA3_EQUIPE)

	While (cArqTrab)->( ! Eof() .And. BA3_EQUIPE == cCodEquipe)


		nVenTitular := nVenDepend := nVenAgregado := 0
      lVendedor   := .T.
   	cCodVen :=(cArqTrab)->(BA3_CODVEN)
   	aPreExist := {{},{},{}}


		While (cArqTrab)->( ! Eof() .And. BA3_EQUIPE == cCodEquipe .And. ;
														BA3_CODVEN == cCodVen )


			cCodEmp := (cArqTrab)->(BA1_CODEMP)
   
			nTitular := nDepend := nAgregado := 0
      
			While (cArqTrab)->( ! Eof() .And. BA3_EQUIPE == cCodEquipe .And. ;
													BA3_CODVEN == cCodVen .And. ;
													BA1_CODEMP == cCodEmp)

		      If (cArqTrab)->BA1_TIPUSU = cTitular
			      aAdd(aPreExist[1], R502PreExist(cCodOpe, cCodEquipe, cCodVen, cCodEmp, cTitular ))
			      nTitular 		+= (cArqTrab)->TOTUSU
			      nEqTitular 		+= (cArqTrab)->TOTUSU
					nVenTitular 	+= (cArqTrab)->TOTUSU
			      nTotTitular 	+= (cArqTrab)->TOTUSU
		
			   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
			      aAdd(aPreExist[2], R502PreExist(cCodOpe, cCodEquipe, cCodVen, cCodEmp, cDepend ))
		      	nDepend 			+= (cArqTrab)->TOTUSU
		      	nEqDepend 		+= (cArqTrab)->TOTUSU
		      	nVenDepend 		+= (cArqTrab)->TOTUSU
		      	nTotDepend 		+= (cArqTrab)->TOTUSU
		      	
		      Else	// demais vou considerar agregado
		      	aAdd(aPreExist[3], R502PreExist(cCodOpe, cCodEquipe, cCodVen, cCodEmp, cTitular+cDepend ))
		      	nAgregado 		+= (cArqTrab)->TOTUSU
		      	nEqAgregado 	+= (cArqTrab)->TOTUSU
		      	nVenAgregado 	+= (cArqTrab)->TOTUSU
		      	nTotAgregado 	+= (cArqTrab)->TOTUSU
		      	
		      EndIf
			   (cArqTrab)->(dbSkip())
				
			End
		
			IF li > 58
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			End
			
			If lEquipe
				@ li, 000 Psay "*** Equipe de Vendas: " + cCodEquipe + " - " + Posicione("BWN",1,xFilial("BWN")+cCodEquipe,"BWN_NOME")
				li += 2
				lEquipe := .F.
			EndIf
				
			If lVendedor	
				@ li, 030 Psay "*** Vendedor: " + cCodVen + " - " + Posicione("SA3",1,xFilial("SA3")+cCodVen,"A3_NOME")
				li += 2
				lVendedor := .F.
		   EndIf
		
		   If nTitular+nDepend+nAgregado > 0 .And. mv_par08 < 2 // mv_par08 = 1 analitico
		      @ li, 000 PSAY Padr( cCodEmp +" - "+ Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_DESCRI"),70)
		      @ li, 071 PSAY Str(nTitular,15)
		      @ li, 086 PSAY Str(nDepend,15)
		      @ li, 101 PSAY Str(nAgregado,15)
		      @ li, 116 PSAY Str(nTitular+nDepend+nAgregado, 15)
		    	li+=2
		   EndIf
		   
   	End

		//imprime TOTAL do vendedor
		li++
		
		@li,030 PSAY "** Total Vendedor " + Alltrim(cCodVen) +" **"
		
		@li,071 PSAY Str(nVenTitular, 15)
		@li,086 PSAY Str(nVenDepend, 15)
		@li,101 PSAY Str(nVenAgregado, 15)
		@li,116 PSAY Str(nVenTitular+nVenDepend+nVenAgregado, 15)
		li++
		//imprimir relacao de doencas preexistentes
		ListPreExist(aPreExist)
		
		@ li, 000 PSay Repl("-", 132)
		li++
   	
   End

	//imprime TOTAL da Equipe
	li++
	
	@li,000 PSAY "** Total da Equipe **"
	@li,071 PSAY Str(nEqTitular, 15)
	@li,086 PSAY Str(nEqDepend, 15)
	@li,101 PSAY Str(nEqAgregado, 15)
	@li,116 PSAY Str(nEqTitular+nEqDepend+nEqAgregado, 15)
	li++
	@ li, 000 PSay Repl("-", 132)
	li++
   
End

//imprime TOTAL do relatorio
li++

@li,000 PSAY "** Total Geral **"

@li,071 PSAY Str(nTotTitular, 15)
@li,086 PSAY Str(nTotDepend, 15)
@li,101 PSAY Str(nTotAgregado, 15)
@li,116 PSAY Str(nTotTitular+nTotDepend+nTotAgregado, 15)
li++
@ li, 000 PSay Repl("-", 132)
li++

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera a Integridade dos dados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea(cArqTrab)
dbCloseArea()

dbSelectArea("BA1")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR502PreExist  บAutor  ณPaulo Carnelossi    บ Data ณ  27/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que retorna array de doencas pre-existente e qtde por tp บฑฑ
ฑฑบ          ณde usuario                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R502PreExist(cCodOpe, cCodEquipe, cCodVen, cCodEmp, cTpUsuario )
Local cSql, cTrbArq := CriaTrab(NIL, .F.)
Local aPreExist := {}

cSql := " SELECT BF3.BF3_CODDOE, COUNT(BA1.BA1_CODEMP) AS TOTPRE FROM "
cSql += RetSQLName("BF3")+" BF3, "+RetSQLName("BA1")+" BA1, "+RetSQLName("BA3")+" BA3 "
cSql += " WHERE BF3.BF3_CODINT ='"+cCodOpe+"' AND BF3.BF3_CODEMP = '"+cCodEmp+"' "
cSql += " AND BF3.BF3_CODINT = BA1.BA1_CODINT AND BF3.BF3_CODEMP = BA1.BA1_CODEMP "
cSql += " AND BF3.BF3_MATRIC = BA1.BA1_MATRIC AND BF3.BF3_TIPREG = BA1.BA1_TIPREG "

cSql += " AND BF3.BF3_CODINT = BA3.BA3_CODINT AND BF3.BF3_CODEMP = BA3.BA3_CODEMP "
cSql += " AND BF3.BF3_MATRIC = BA3.BA3_MATRIC "

cSql += " AND BA1.D_E_L_E_T_ <> '*' AND BA3.D_E_L_E_T_ <> '*' AND BF3.D_E_L_E_T_ <> '*' "

cSql += " AND 	BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND 	BA3.BA3_FILIAL = '"+xFilial("BA3")+"' AND 	BF3.BF3_FILIAL = '"+xFilial("BF3")+"' " 
cSql += " AND 	BA3.BA3_CODVEN ='"+cCodVen+"' "
cSql += " AND 	BA3.BA3_EQUIPE ='"+cCodEquipe+"' "
cSql += " AND 	BA1.BA1_DATINC >= '"+DTOS(mv_par06)+"' "
cSql += " AND 	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >'"+DTOS(mv_par07)+"' )" 
cSql += " AND	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >'"+DTOS(mv_par07)+"' )"	
If Len(cTpUsuario) = 1
	cSql += " AND	BA1.BA1_TIPUSU = '"+cTpUsuario+"' "
ElseIf Len(cTpUsuario) = 2
	cSql += " AND	BA1.BA1_TIPUSU NOT IN ('"+Left(cTpUsuario,1)+"', '"+Right(cTpUsuario,1)+"')"
EndIf

cSql += "GROUP BY BF3_CODDOE"

PLSQuery(cSql,cTrbArq)


dbSelectArea(cTrbArq)
While (cTrbArq)->(! EOF())

   aAdd(aPreExist, {(cTrbArq)->BF3_CODDOE, (cTrbArq)->TOTPRE })
	(cTrbArq)->(dbSkip())

End

dbSelectArea(cTrbArq)
dbCloseArea()

Return(aPreExist)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณListPreExistบAutor ณPaulo Carnelossi   บ Data ณ  08/27/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista as Doencas Pre-Existentes por Vendedor                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ListPreExist(aPreExist)
Local nCtd, nX, nY, nPos, aAuxPre := ACLONE(aPreExist)


aPreExist := {}

For nCtd := 1 TO Len(aAuxPre)
    
    For nX := 1 TO Len(aAuxPre[nCtd])
    
    		For nY := 1 TO Len(aAuxPre[nCtd][nX])
    
        		nPos := ASCAN(aPreExist, {|aVal| aVal[1] == aAuxPre[nCtd][nX][nY][1] })         // Returns 2
        
       		 If nPos = 0
		           //--------------->      codigo da doenca TIT DEP  AGREG
      		     //                ---------------------- --- ---  -----      
		           aAdd(aPreExist, { aAuxPre[nCtd][nX][nY][1],   0,  0,     0 } )
      		     nPos := Len(aPreExist)
        		EndIf
        
        		aPreExist[nPos][nCtd+1] += aAuxPre[nCtd][nX][nY][2]
        		
        Next nY
        
    Next nX

Next nCtd

@ li++,000 PSay "Doencas PreExistente / Vendedor"
@ li++,000 PSay "--------------------------------"

For nCtd := 1 To Len(aPreExist)
	@ li, 000 PSay Padr(aPreExist[nCtd][1] + " - " + Posicione("BA9", 1, xFilial("BA9")+aPreExist[nCtd][1], "BA9_DOENCA") , 70)
	@ li, 071 PSay Str(aPreExist[nCtd][2], 15)
	@ li, 086 PSay Str(aPreExist[nCtd][3], 15)
	@ li, 101 PSay Str(aPreExist[nCtd][4], 15)
	@ li, 116 PSay Str(aPreExist[nCtd][2]+aPreExist[nCtd][3]+aPreExist[nCtd][4], 15)
	li++
Next

li++

Return

