
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR422    ºAutor  ³Paulo Carnelossi   º Data ³  27/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relatorio de Qt.Usuarios x Eq/Vendedor/Cliente x    º±±
±±º          ³Produto em determinado periodo por operadora                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR422()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de Usuarios / "
Local cDesc2 := "Vendedor por Produto em determinado periodo."
Local cDesc3 := ""
Local cString := "BA1"
Local Tamanho := "M"

PRIVATE cTitulo:= "Relatorio Comparativo de Metas/Vendas"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aOrder  := {"Por Produto","Por Equipe de Vendas", "Por Vendedor"} // Ordens disponiveis...        
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR422"
Private nomeprog:= "PLSR422" 
Private nLastKey:=0
Private cCodInt := ""
PRIVATE M->BWR_CODINT := ""   // nao tirar esta declaracao pois usa na consulta padrao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1() //nova pergunta...
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR422"

Pergunte(cPerg,.F.)


wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrder,,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If aReturn[8] == 1      // Por Produto
   If mv_par01 = 1      // Qtde
		cabec1:= "Produto                                                                    +--------------------------Q u a n t i d a d e s------------------------+ +-------+"
		cabec2:= "                                                                             Titulares    Dependentes      Agregados          Total            Meta   Ating.%"
	Else   // Valor
		cabec1:= "Produto                                                                    +--------------------------Q u a n t i d a d e s--------+ +--------V a l o r e s-------+ +-------+"
		cabec2:= "                                                                             Titulares    Dependentes      Agregados          Total          Vendas           Meta   Ating.%"
	EndIf
ElseIf aReturn[8] == 2  // Por Equipe de Vendas
   If mv_par01 = 1   // Qtde
		cabec1:= "Produto                                            Equipe de Vendas                              +--------------------------Q u a n t i d a d e s-------------------------+ +-------+"
		cabec2:= "                                                                                                   Titulares    Dependentes      Agregados          Total             Meta    Ating.%"
	Else  // Valor
		cabec1:= "Produto                                            Equipe de Vendas                              +--------------------------Q u a n t i d a d e s--------+ +--------V a l o r e s--------+ +-------+"
		cabec2:= "                                                                                                   Titulares    Dependentes      Agregados          Total           Vendas           Meta   Ating.%"
	EndIf
ElseIf aReturn[8] == 3  // Por Vendedor
   If mv_par01 = 1   // Qtde
		cabec1:= "Produto                                        Vendedor                             +----------------------------Q u a n t i d a d e s--------------------------+ +-------+"
		cabec2:= "                                                                                       Titulares    Dependentes      Agregados          Total               Meta   Ating.%"
	Else    // Valor
		cabec1:= "Produto                                        Vendedor                             +----------------------------Q u a n t i d a d e s-------+ +---------V a l o r e s---------+ +-------+"
		cabec2:= "                                                                                       Titulares    Dependentes      Agregados          Total             Vendas           Meta   Ating.%"
	EndIf
EndIf

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR422Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR422Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 09/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao rel.comparativo entre meta e vendas reais         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR422Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR422Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSql
Local cArqTrab := CriaTrab(nil,.F.)
Local cCodOpe  := mv_par02
Local lPlano, lEquipe, lVendedor, cCodPla, cCodEquipe, cCodVen

Local cTitular := GetMV("MV_PLCDTIT")
Local cDepend  := GetNewPar("MV_PLCDDEP", "D")

Local nTitular := nDepend := nAgregado := 0
Local	nPlanoTitular := nPlanoDepend := nPlanoAgregado := 0
Local nEqTitular := nEqDepend := nEqAgregado := 0
Local nVenTitular := nVenDepend := nVenAgregado := 0
Local	nTotTitular := nTotDepend := nTotAgregado := 0

Local nMetaProduto, nMetaEquipe, nMetaVendedor
Local aMatric, nValorSE1, nValorFam

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodInt  := cCodOpe
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo :=	"Relatorio Comparativo entre Metas e Vendas Realizadas no Mes : "
cTitulo +=  mv_par03
cTitulo +=  "   ***  Operadora : "+cCodOpe+" - "+ Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)

nTipo:=GetMv("MV_COMP")

cSql := "SELECT BA3.BA3_CODPLA, BA3.BA3_EQUIPE, BA3.BA3_CODVEN, BA3.BA3_CODEMP, "
cSql += "BA1.BA1_TIPUSU, BA3.BA3_MATRIC FROM "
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
cSql += "	BA1.BA1_CODINT = '"+MV_PAR02+"' AND "

//--PRODUTOS
cSql += "	BA3.BA3_CODPLA >='"+MV_PAR04+"' AND BA3.BA3_CODPLA <='"+MV_PAR05+"'"

If aReturn[8] == 2   // Por Equipe de Vendas
	cSql += "	AND "
	//--Equipe de Vendas
	cSql += "	BA3.BA3_EQUIPE >='"+MV_PAR06+"' AND BA3.BA3_EQUIPE <='"+MV_PAR07+"'"
ElseIf aReturn[8] == 3 // Por Vendedor
	cSql += "	AND "
	//--Vendedores
	cSql += "	BA3.BA3_CODVEN >='"+MV_PAR08+"' AND BA3.BA3_CODVEN <='"+MV_PAR09+"'"
EndIf

cSql += "	AND "
cSql += "	BA1.BA1_DATINC >= '"+DTOS(CTOD("01/"+MV_PAR03))+"' AND "
cSql += "	(BA1.BA1_DATBLO = '   ' OR BA1.BA1_DATBLO >'"+DTOS(LastDay(CTOD("01/"+MV_PAR03)))+"') AND"
cSql += "	(BA1.BA1_DATTRA = '   ' OR BA1.BA1_DATTRA >'"+DTOS(LastDay(CTOD("01/"+MV_PAR03)))+"')"

If aReturn[8] == 1  // Por Produto
	cSql += " ORDER BY BA3_CODPLA"
ElseIf aReturn[8] == 2  // Por Equipe de Vendas
	cSql += " ORDER BY BA3_CODPLA, BA3_EQUIPE"
Else
	cSql += " ORDER BY BA3_CODPLA, BA3_CODVEN"
EndIf

PLSQuery(cSql,cArqTrab)

dbSelectArea(cArqTrab)
SetRegua(RecCount())
(cArqTrab)->(dbGotop())

While	(cArqTrab)->(! EOF())

	IncRegua()
	nPlanoTitular := nPlanoDepend := nPlanoAgregado := 0
	lPlano        := .T.
	cCodPla       :=(cArqTrab)->(BA3_CODPLA)
	aMatric    := {}

	While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla)
      
      If aReturn[8] = 2  // Por Equipe de Vendas
			nEqTitular := nEqDepend := nEqAgregado := 0
			lEquipe    := .T.
			cCodEquipe :=(cArqTrab)->(BA3_EQUIPE)
			aMatric    := {}
	
			While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla .And.;
															 BA3_EQUIPE == cCodEquipe)
	                
				nTitular := nDepend := nAgregado := 0

		      If (cArqTrab)->BA1_TIPUSU = cTitular
			      nTitular++
			      nPlanoTitular++
			      nEqTitular++
					nVenTitular++
			      nTotTitular++
		
			   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
		      	nDepend++
		      	nPlanoDepend++
		      	nEqDepend++
		      	nVenDepend++
		      	nTotDepend++
		      	
		      Else	// demais vou considerar agregado
		      	nAgregado++
		      	nPlanoAgregado++
		      	nEqAgregado++
		      	nVenAgregado++
		      	nTotAgregado++
		      	
		      EndIf
		      
		      //adiciona ao array amatric para posteriormente calcular valor
		      If mv_par01 == 2 .And. Ascan(aMatric, {|aVal| aVal[1] == (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC) } ) == 0  // Valor
		         nValorFam := SE1_ValorFam((cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC))
			      aAdd(aMatric, { (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC), nValorFam } )
			   EndIf   
		      
			   (cArqTrab)->(dbSkip())
				
			End
			
			IF li > 58
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			End
			
			If lPlano
				@ li, 000 Psay Padr(cCodPla + " - " + Posicione("BI3",1,xFilial("BI3")+cCodOpe+cCodPla,"BI3_DESCRI") , 50)
				lPlano := .F.
			EndIf
			
			If lEquipe
				@ li, 051 Psay Padr(cCodEquipe + " - " + Posicione("BWN",1,xFilial("BWN")+cCodEquipe,"BWN_NOME"), 30)
				lEquipe := .F.
			EndIf
			
		   If nTitular+nDepend+nAgregado > 0
		      @ li, 093 PSAY Str( nTitular,15)
		      @ li, 108 PSAY Str( nDepend,15)
		      @ li, 123 PSAY Str( nAgregado,15)
		      @ li, 138 PSAY Str( nTitular+nDepend+nAgregado, 15)
		      
		      nMetaEquipe := 0
		      dbSelectArea("BCY")
		      If dbSeek(xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla+cCodEquipe)
		      	While BCY->(BCY_FILIAL + BCY_TPMETA + BCY_CODINT + BCY_CODPRO + BCY_EQUIPE == ;
						      	xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla+cCodEquipe)
						   If BCY->BCY_TPMETA == Str(aReturn[8], 1) .And. ;
						      BCY->BCY_ANOREF == Right(mv_par03,4) .And. ;
						      BCY->BCY_CODVEN == "999999" .And. ;
								BCY->BCY_MESREF == Left(mv_par03,2)
							   nMetaEquipe += If(mv_par01 == 1, BCY->BCY_QUANT, BCY->BCY_VALOR)
							EndIf   
						   BCY->(dbSkip())
					End	   
						      	
			      If mv_par01 == 1   // Qtde
				      @ Li, 155 PSAY Str(nMetaEquipe, 15)
				      If nMetaEquipe > 0
					      @ Li, 174 PSAY Str((nTitular+nDepend+nAgregado)/nMetaEquipe, 5, 2)
					   EndIf   
			      Else
			         // Valor
			         nValorSE1	:= 0
			         AEVAL(aMatric, {|aVal| nValorSE1 += aVal[2] } )
			         
			         @ Li, 155 PSAY Str(nValorSE1, 15)
			         @ Li, 170 PSAY Str(nMetaEquipe, 15)
			         If nMetaEquipe > 0
					      @ Li, 189 PSAY Str((nValorSE1)/nMetaEquipe, 5, 2)
					   EndIf   
			  		EndIf
			   EndIf
			  	li++
		
		   EndIf

	   ElseIf aReturn[8] = 3  // Por Vendedor
	   
			nVenTitular := nVenDepend := nVenAgregado := 0
      	lVendedor   := .T.
   		cCodVen :=(cArqTrab)->(BA3_CODVEN)
   		aMatric    := {}


			While (cArqTrab)->( ! Eof() .And. BA3_CODPLA == cCodPla .And.;
																BA3_CODVEN == cCodVen )
	
				nTitular := nDepend := nAgregado := 0

		      If (cArqTrab)->BA1_TIPUSU = cTitular
			      nTitular++
			      nPlanoTitular++
			      nEqTitular++
					nVenTitular++
			      nTotTitular++
		
			   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
		      	nDepend++
		      	nPlanoDepend++
		      	nEqDepend++
		      	nVenDepend++
		      	nTotDepend++
		      	
		      Else	// demais vou considerar agregado
		      	nAgregado++
		      	nPlanoAgregado++
		      	nEqAgregado++
		      	nVenAgregado++
		      	nTotAgregado++
		      	
		      EndIf
		      
		      //adiciona ao array amatric para posteriormente calcular valor
		      If mv_par01 == 2 .And. Ascan(aMatric, {|aVal| aVal[1] == (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC) } ) == 0 // Valor
		         nValorFam := SE1_ValorFam((cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC))
			      aAdd(aMatric, { (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC), nValorFam } )
			   EndIf   
		      
		      
			   (cArqTrab)->(dbSkip())
				
			End
			
			IF li > 58
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			End
			
			If lPlano
				@ li, 000 Psay Padr(cCodPla + " - " + Posicione("BI3",1,xFilial("BI3")+cCodOpe+cCodPla,"BI3_DESCRI") , 50)
				lPlano := .F.
			EndIf
			
			If lVendedor	
				@ li, 051 Psay Padr(cCodVen + " - " + Posicione("SA3",1,xFilial("SA3")+cCodVen,"A3_NOME") , 30)
				lVendedor := .F.
		   EndIf
		
		   If nTitular+nDepend+nAgregado > 0
		      @ li, 081 PSAY Str( nTitular,15)
		      @ li, 096 PSAY Str( nDepend,15)
		      @ li, 111 PSAY Str( nAgregado,15)
		      @ li, 126 PSAY Str( nTitular+nDepend+nAgregado, 15)
		      
		      nMetaVendedor := 0
		      dbSelectArea("BCY")
		      If dbSeek(xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla)
		      	While BCY->(BCY_FILIAL + BCY_TPMETA + BCY_CODINT + BCY_CODPRO == ;
						      	xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla)
						   If BCY->BCY_TPMETA == Str(aReturn[8], 1) .And. ;
						      BCY->BCY_ANOREF == Right(mv_par03,4) .And. ;
								BCY->BCY_MESREF == Left(mv_par03,2) .And. ;
								BCY->BCY_CODVEN == cCodVen
							   nMetaVendedor += If(mv_par01 == 1, BCY->BCY_QUANT, BCY->BCY_VALOR)
							EndIf   
						   BCY->(dbSkip())
					End	   
					
					If mv_par01 == 1	//Qtde
				      @ Li, 145 PSAY Str(nMetaVendedor, 15)
				      If nMetaVendedor > 0
					      @ Li, 164 PSAY Str((nTitular+nDepend+nAgregado)/nMetaVendedor, 5, 2)
					   EndIf   
			      Else
			         // Valor
			         nValorSE1	:= 0
			         AEVAL(aMatric, {|aVal| nValorSE1 += aVal[2] } )
			         
				      @ Li, 145 PSAY Str(nValorSE1, 15)
				      @ Li, 160 PSAY Str(nMetaVendedor, 15)
				      If nMetaVendedor > 0
					      @ Li, 179 PSAY Str((nValorSE1)/nMetaVendedor, 5, 2)
					   EndIf   
			      EndIf   
			   EndIf
			  	li++
		
			   
	   	End
	
			li++
	   	
	   Else
	   
	   		nTitular := nDepend := nAgregado := 0

		      If (cArqTrab)->BA1_TIPUSU = cTitular
			      nTitular++
			      nPlanoTitular++
			      nEqTitular++
					nVenTitular++
			      nTotTitular++
		
			   ElseIf (cArqTrab)->BA1_TIPUSU = cDepend
		      	nDepend++
		      	nPlanoDepend++
		      	nEqDepend++
		      	nVenDepend++
		      	nTotDepend++
		      	
		      Else	// demais vou considerar agregado
		      	nAgregado++
		      	nPlanoAgregado++
		      	nEqAgregado++
		      	nVenAgregado++
		      	nTotAgregado++
		      	
		      EndIf
		      
		      //adiciona ao array amatric para posteriormente calcular valor
		      If mv_par01 == 2 .And. Ascan(aMatric, {|aVal| aVal[1] == (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC) } ) == 0 // Valor
		         nValorFam := SE1_ValorFam((cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC))
			      aAdd(aMatric, { (cArqTrab)->(cCodOpe+BA3_CODEMP+BA3_MATRIC), nValorFam } )
			   EndIf   
		      
			   (cArqTrab)->(dbSkip())
			   
		EndIf
	   
	End   

	If aReturn[8] = 1   // Por Produto
	
		If li > 58
			cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIf
		
		If lPlano
			@ li, 000 Psay Padr( cCodPla + " - " + Posicione("BI3",1,xFilial("BI3")+cCodOpe+cCodPla,"BI3_DESCRI"), 70)
			lPlano := .F.
		EndIf

	   If nTitular+nDepend+nAgregado > 0
	      @ li, 071 PSAY Str( nTitular,15)
	      @ li, 086 PSAY Str( nDepend,15)
	      @ li, 101 PSAY Str( nAgregado,15)
	      @ li, 116 PSAY Str( nTitular+nDepend+nAgregado, 15)
	   EndIf
	   
      nMetaProduto := 0
      dbSelectArea("BCY")
      If dbSeek(xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla)
      	While BCY->(BCY_FILIAL + BCY_TPMETA + BCY_CODINT + BCY_CODPRO == ;
				      	xFilial("BCY")+Str(aReturn[8],1)+cCodOpe+cCodPla)
				   If BCY->BCY_TPMETA == Str(aReturn[8], 1) .And. ;
				      BCY->BCY_ANOREF == Right(mv_par03,4) .And. ;
						BCY->BCY_MESREF == Left(mv_par03,2) .And. ;
						BCY->BCY_EQUIPE == "999" .And. ;
						BCY->BCY_CODVEN == "999999"
					   nMetaProduto += If(mv_par01==1, BCY->BCY_QUANT, BCY->BCY_VALOR)
					EndIf   
				   BCY->(dbSkip())
			End	   
			
			If mv_par01 = 1	// Qtde
		      @ Li, 132 PSAY Str(nMetaProduto, 15)
		      If nMetaProduto > 0
			      @ Li, 152 PSAY Str((nTitular+nDepend+nAgregado)/nMetaProduto, 5, 2)
			   EndIf
			      
	  		Else      // Valor
	  		
	  		   nValorSE1	:= 0
			   AEVAL(aMatric, {|aVal| nValorSE1 += aVal[2] } )
	  		   
		      @ Li, 132 PSAY Str(nValorSE1, 15)
		      @ Li, 147 PSAY Str(nMetaProduto, 15)
		      If nMetaProduto > 0
		      	@ Li, 166 PSAY Str((nValorSE1)/nMetaProduto, 5, 2)
		      EndIf	
		      
	  		EndIf
	   EndIf
	  	li++
	   
   EndIf
   li++
   
End


@ li, 000 PSay Repl("-", 220)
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SE1_ValorFam ºAutor ³Paulo Carnelossi   º Data ³  10/09/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna valor (E1_VALOR) da carteira de Contas a Receber    º±±
±±º          ³para a matricula                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SE1_ValorFam(cMatric)
Local nValor := 0
Local cSql := "", cTrbArq := CriaTrab(NIL, .F.)

If Len(cMatric) > 0
	cSql := "SELECT SUM(E1_VALOR) AS TOTVLR FROM "
	cSql += RetSqlName("SE1") + " SE1 WHERE "
	cSql += " E1_FILIAL  = '"+xFilial("SE1")+"' AND "
	cSql += " E1_ANOBASE = '"+Right(mv_par03,4)+"' AND "
	cSql += " E1_MESBASE = '"+Left(mv_par03,2)+"' AND "
	cSql += " E1_CODINT+E1_CODEMP+E1_MATRIC = '"+ cMatric +"' "
	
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

//---------------------------------------------------------------------------------//
Function A422_Rel()    // funcao para setar varmem para sxb - 09/11/2005 - Sandro
M->BWR_CODINT := mv_par02
Return(! Empty(mv_par02))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Microsiga		     ³ Data ³ 03.02.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

If  ! SX1->(msSeek(cPerg+"09"))
    While .T.
       If  SX1->(msSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(dbDelete())
           SX1->(msUnLock())
       Else
           Exit
       Endif
    Enddo
Endif

aadd(aRegs,{cPerg,"01","Metas p/Qt.ou Valor?"	,"","","mv_ch1","N", 1,0,0,"C",""											,"mv_par01","Quantidade","Quantidade"	,"Quantidade"	,"","","Valor"    		,"Valor"	,"Valor"	,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Operadora          ?"	,"","","mv_ch2","C", 4,0,0,"G",""								            ,"mv_par02",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","B89",""})
aadd(aRegs,{cPerg,"03","Mes/Ano"   			  	,"","","mv_ch3","C", 7,0,0,"G","PLSR367AnoMes(mv_par03) .And. A422_Rel()"	,"mv_par03",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"04","Produto de"     		,"","","mv_ch4","C", 4,0,0,"G",""											,"mv_par04",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","BVJ",""})
aadd(aRegs,{cPerg,"05","Produto ate"        	,"","","mv_ch5","C", 4,0,0,"G",""											,"mv_par05",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","BVJ",""})
aadd(aRegs,{cPerg,"06","Eq.Vendas de"       	,"","","mv_ch6","C", 3,0,0,"G",""											,"mv_par06",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","BWN",""})
aadd(aRegs,{cPerg,"07","Eq. Vendas Ate"  		,"","","mv_ch7","C", 3,0,0,"G",""											,"mv_par07",""       	,""				,""				,"","",""       		,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","BWN",""})
aadd(aRegs,{cPerg,"08","Vendedor de"  			,"","","mv_ch8","C", 6,0,0,"G",""											,"mv_par08",""			,""				,""				,"","",""				,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","SA3",""})
aadd(aRegs,{cPerg,"09","Vendedor Ate" 			,"","","mv_ch9","C", 6,0,0,"G",""											,"mv_par09",""    		,""				,""				,"","",""    			,""			,""			,"","",""         ,"","","","",""       ,"","","","","","","","","SA3",""})

PlsVldPerg( aRegs )
    
Return