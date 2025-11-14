/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR367    ºAutor  ³Paulo Carnelossi   º Data ³  07/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relacao de Apontamentos por forma de pagamento de   º±±
±±º          ³determinada RDAxLocalxEspecxForma de Pagto                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR367()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := "Este programa tem como objetivo imprimir a relacao de "
Local cDesc2 := "apontamentos por forma de pagamento das RDAs."
Local cDesc3 := ""
Local cString := "BCE"
Local Tamanho := "G"

PRIVATE cTitulo:= "Relacao de Apontamentos por Forma de Pagamento no Período:"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLR367"
Private nomeprog:= "PLSR367" 
Private nLastKey:=0

M->BE4_OPERDA := PLSINTPAD()   // PARA XB FUNCIONAR (BQW) - 08/11/2005 - Sandro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:= "                +----Forma Pagto----+  +---------Contratada-----------+  +---------Calculada------------+  +----------Apontada------------+"
cabec2:= " Mes Ano   Seq  Modalidade Tipo              Qtde    Unid         Valor        Qtde    Unid         Valor        Qtde    Unid         Valor   Justificativa"
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR367"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR367Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR367Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de Apontamentos por forma de pagamento    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR367Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR367Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSQL
Local cArqTrab := CriaTrab(nil,.F.)
Local cCodOpe, cCodRDA, lTitulo

Local aModPag := {}, aTipPag := {}
QNCCBOX("BCE_MODPAG",aModPag)
QNCCBOX("BCE_TIPPAG",aTipPag)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

cTitulo += mv_par01 +" a "+mv_par02

nTipo:=GetMv("MV_COMP")

cSQL := "SELECT * FROM "+RetSQLName("BCE")
cSQL += " WHERE BCE_FILIAL  = '"+xFilial("BCE")
cSQL += "'  AND BCE_ANOPAG+BCE_MESPAG >= '"+RIGHT(mv_par01,4)+SUBS(mv_par01,1,2)	+ "' AND BCE_ANOPAG+BCE_MESPAG <= '"+RIGHT(mv_par02,4)+SUBS(mv_par02,1,2)
cSQL += "'  AND BCE_CODIGO >= '"+mv_par03      			+ "' AND BCE_CODIGO <= '"+mv_par04
cSQL += "'  AND BCE_CODINT >= '"+mv_par05      			+ "' AND BCE_CODINT <= '"+mv_par06
cSQL += "'  AND BCE_CODLOC >= '"+mv_par07      			+ "' AND BCE_CODLOC <= '"+mv_par08
cSQL += "'  AND BCE_CODESP >= '"+mv_par09      			+ "' AND BCE_CODESP <= '"+mv_par10   
cSQL += "'  AND D_E_L_E_T_ = '' "
cSQL += " ORDER BY BCE_ANOPAG, BCE_MESPAG, BCE_CODINT, BCE_CODIGO, BCE_CODLOC, BCE_CODESP"

PLSQuery(cSQL,cArqTrab)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cArqTrab)->(DbGoTop())

dbSelectArea(cArqTrab)
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta todas as localidades existentes...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While (cArqTrab)->( ! Eof())
	
	IncRegua()
	
   cCodOpe := (cArqTrab)->BCE_CODINT
   
   While (cArqTrab)->( ! Eof() .And. BCE_CODINT == cCodOpe )

      cCodRDA := (cArqTrab)->(BCE_CODIGO+BCE_CODLOC+BCE_CODESP+BCE_CODPAG)
      lTitulo := .T.
      
		While (cArqTrab)->( ! Eof() .And. BCE_CODINT == cCodOpe .And. ;
													BCE_CODIGO+BCE_CODLOC+BCE_CODESP+BCE_CODPAG == cCodRDA )

			IF li > 58
				cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				lTitulo := .T.
			End

		   If lTitulo
				@li,001 PSAY "Operadora    : "+cCodOpe + " - " + Padr(Posicione("BA0",1,xFilial("BA0")+cCodOpe,"BA0_NOMINT"),45)
				@li,070 PSAY "Cred/Coop.   : "+Left(cCodRDA,6)+ " - " + Padr(Posicione("BAU",1,xFilial("BAU")+Left(cCodRDA,6),"BAU_NOME"),50)
				li++
				@li,001 PSAY "Local        : "+(cArqTrab)->BCE_CODLOC + " - " + Padr(Posicione("BB8",1,xFilial("BB8")+(cArqTrab)->(BCE_CODIGO+BCE_CODINT+BCE_CODLOC),"BB8_DESLOC"),30)
				@li,070 PSAY "Especialidade: "+(cArqTrab)->BCE_CODESP + " - " + Padr(Posicione("BAQ",1,xFilial("BAQ")+(cArqTrab)->(BCE_CODINT+BCE_CODESP),"BAQ_DESCRI"),30)
				li++
				@li,001 PSAY "Forma Pagto. : "+(cArqTrab)->BCE_CODPAG + " - " + Padr(Posicione("SX5",1,xFilial("SX5")+"BJ"+(cArqTrab)->BCE_CODPAG,"X5_DESCRI"),30)
				li+=2
				lTitulo := .F.
	      EndIf

	      @li,001 PSAY (cArqTrab)->BCE_MESPAG
	      @li,005 PSAY (cArqTrab)->BCE_ANOPAG
	      @li,011 PSAY (cArqTrab)->BCE_SEQPAG
	      
	      @li,016 PSAY Padr(aModPag[Val((cArqTrab)->BCE_MODPAG)],10)
	      @li,027 PSAY Padr(aTipPag[Val((cArqTrab)->BCE_TIPPAG)],10)
	      
	      //CONTRATADA
	      @li,043 PSAY Transform((cArqTrab)->BCE_QTDCON, "999999")
	      @li,053 PSAY (cArqTrab)->BCE_UNICON
	      @li,060 PSAY Transform((cArqTrab)->BCE_VLRPAG, "@E 99,999.9999")

	      //CALCULADA
	      @li,077 PSAY Transform((cArqTrab)->BCE_QTDAPT, "999999")
	      @li,087 PSAY (cArqTrab)->BCE_UNICON
	      @li,094 PSAY Transform((cArqTrab)->(BCE_VLRPAG*BCE_QTDAPT/BCE_QTDCON), "@E 99,999.9999")
	      
	      //APONTADA
	      @li,111 PSAY Transform((cArqTrab)->BCE_QTDAPT, "999999")
	      @li,121 PSAY (cArqTrab)->BCE_UNICON
	      @li,128 PSAY Transform((cArqTrab)->BCE_VLRAPT, "@E 99,999.9999")

	      @li,142 PSAY (cArqTrab)->BCE_JUSAPT
	      li++
			(cArqTrab)->(dbSkip())
	
		End
		
		If ! lTitulo 
		   @li,001 PSAY Replicate("-",220)
			li++
		EndIf
		
	End
	
End

IF li != 80
	roda(cbcont,cbtxt,tamanho)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrab)
dbCloseArea()
dbSelectArea("BCE")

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR367AnoMes ºAutor ³Paulo Carbelossi  º Data ³ 07/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao Pergunte Mes/Ano Inicial e Final                  º±±
±±º          ³PLR367                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR367AnoMes(cMesAno)
Local lRet := .F.

If cMesAno == "99/9999"
	lRet := .T.
ElseIf cMesAno == Space(7)
	lRet := .T.	
ElseIf Subs(cMesAno, 3, 1) == "/" .And. Len(Trim(cMesAno)) == 7 .And. ;
		Val(Subs(cMesAno,1,2)) >= 01 .And. Val(Subs(cMesAno,1,2)) <= 12 .And. ;
		Val(Subs(cMesAno, 4)) <= 9999 .And. Len(Trim(Subs(cMesAno, 4))) == 4
	lRet := .T.
EndIf


Return(lret)
