
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR501    ºAutor  ³Paulo Carnelossi   º Data ³  27/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relatorio de Usuarios/VendedorxCliente Inadimplentesº±±
±±º          ³determinado periodo por operadora                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR501()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Usuarios / "
Local cDesc2 := "Vendedor por Clientes Inadimplentes em determinado periodo."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "M"

PRIVATE cTitulo:= "Relatorio Clientes Inadimplentes por Vendedor"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR501"
Private nomeprog:= "PLSR501" 
Private nLastKey:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SX1    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:= "Grupo/Empresa                                                              +---------------------Quantidades-----------------------+"
cabec2:= "                                                                             Titulares    Dependentes      Agregados          Total"
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR501"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR501Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR501Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 27/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Usuarios / Vendedores por Cliente      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR501Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR501Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSql
Local cArqTrab := CriaTrab(nil,.F.)
Local cCodOpe  := mv_par01
Local lEquipe, lVendedor, cCodEmp, cCodEquipe, cCodVen

Local cTitular := GetMV("MV_PLCDTIT")
Local cDepend  := GetNewPar("MV_PLCDDEP", "D")

Local nTitular := nDepend := nAgregado := 0
Local nEqTitular := nEqDepend := nEqAgregado := 0
Local nVenTitular := nVenDepend := nVenAgregado := 0
Local	nTotTitular := nTotDepend := nTotAgregado := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relatorio Clientes Inadimplentes por Vendedor no Periodo de "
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
//--verifica se existe titulos inadimplentes
cSql += "	AND "

cSql += "	EXISTS ( "
cSql += " SELECT SE1.E1_CODINT FROM "
cSql += RetSQLName("SE1")+" SE1 "
//--relacionar usuario com familia
cSql += "WHERE "
cSql += "SE1.E1_FILIAL = '"+xFilial("SE1")+"' AND "
cSql += "SE1.E1_CODINT  = BA3.BA3_CODINT AND "
cSql += "SE1.E1_CODEMP = BA3.BA3_CODEMP AND "
cSql += "SE1.E1_MATRIC = BA3.BA3_MATRIC AND "
//--considerar somente registros validos
cSql += "SE1.D_E_L_E_T_ <> '*' AND "
//--condicao principal 
cSql += "	SE1.E1_SALDO > 0 AND SE1.E1_VENCREA > '"+DTOS(MV_PAR08)+"' "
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

		While (cArqTrab)->( ! Eof() .And. BA3_EQUIPE == cCodEquipe .And. ;
														BA3_CODVEN == cCodVen )


			cCodEmp := (cArqTrab)->(BA1_CODEMP)
   
			nTitular := nDepend := nAgregado := 0
      
			While (cArqTrab)->( ! Eof() .And. BA3_EQUIPE == cCodEquipe .And. ;
													BA3_CODVEN == cCodVen .And. ;
													BA1_CODEMP == cCodEmp)

		      If (cArqTrab)->BA1_TIPUSU = cTitular
			      nTitular 	+= (cArqTrab)->TOTUSU
			      nEqTitular 	+= (cArqTrab)->TOTUSU
					nVenTitular += (cArqTrab)->TOTUSU
			      nTotTitular += (cArqTrab)->TOTUSU
		
			   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
		      	nDepend 		+= (cArqTrab)->TOTUSU
		      	nEqDepend 	+= (cArqTrab)->TOTUSU
		      	nVenDepend 	+= (cArqTrab)->TOTUSU
		      	nTotDepend 	+= (cArqTrab)->TOTUSU
		      	
		      Else	// demais vou considerar agregado
		      	nAgregado 	+= (cArqTrab)->TOTUSU
		      	nEqAgregado += (cArqTrab)->TOTUSU
		      	nVenAgregado+= (cArqTrab)->TOTUSU
		      	nTotAgregado+= (cArqTrab)->TOTUSU
		      	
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
		
		   If nTitular+nDepend+nAgregado > 0 .And. mv_par09 < 2 // mv_par09 = 1 analitico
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³ Julio C.Guerato    º Data ³ 09/03/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta a Pergunta no SX1									  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 		                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()

SX1->(DbSetOrder(1))       

//Ajusta Pergunta: Equipe De
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->(!EOF()) .And. SX1->X1_F3<>"BXLPLS"
        RecLock("SX1",.F.)
	        SX1->X1_F3:="BXLPLS"
        SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta Pergunta: Equipe Ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05"))
    If SX1->(!EOF()) .And. SX1->X1_F3<>"BXLPLS"
        RecLock("SX1",.F.)
	        SX1->X1_F3:="BXLPLS"
        SX1->(MsUnlock())
	EndIf
EndIf

Return

