#INCLUDE "PLSR400.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR400    ºAutor  ³Paulo Carnelossi   º Data ³  13/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime listagem de tabela Padrao                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR400()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel
Local cDesc1 := STR0001 //"Este programa tem como objetivo imprimir a listagem de Tabela Padrao"
Local cDesc2 := ""
Local cDesc3 := ""
Local cString := "BR8"
Local Tamanho := "G"
Local aOrd := {STR0002, STR0003} //"Tp.Proced.+Codigo+Descr.Procedimento"###"Tp.Proced.+Descricao Procedimento"

PRIVATE cTitulo:= STR0004 //"Listagem de Tabela Padrao"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "PLR400"
Private nomeprog:= "PLSR400" 
Private nLastKey:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta SX1 e SXB   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
AjustaSXB()
           	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:= STR0007+"            "+STR0008+" "+STR0009+"       "+STR0010 //"Tipo"###"Tp.Pad."###"Cod. Tab."###"Ativo Descricao"
cabec2:= STR0011+"   "+STR0012+"   "+STR0013+"  " //"Procedimento."###"Saude"###"Padrao"
//        123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "PLR400"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSR400Imp(@lEnd,wnRel,cString)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR400Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 13/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao listagem de Tabela Padrao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR400Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSR400Imp(lEnd,wnRel,cString)
Local cbcont,cbtxt
Local tamanho:= "G"
Local nTipo

LOCAL cSQL
Local cArqTrab  := CriaTrab(nil,.F.)
Local cTpProc  := ""
Local lTitulo := .T.
Local nCtd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

nTipo:=GetMv("MV_COMP")

dbSelectArea("BR8")

cTpProc += If( MV_PAR05 == 1 , "'1'" , "" )
cTpProc += If( MV_PAR06 == 1 , "'2'" , "" )
cTpProc += If( MV_PAR07 == 1 , "'3'" , "" )
cTpProc += If( MV_PAR08 == 1 , "'4'" , "" )
cTpProc += If( MV_PAR09 == 1 , "'5'" , "" )
cTpProc := StrTran(cTpProc, "''","','")
	
If Len(cTpProc) = 0
	MsgStop(STR0014+" - "+STR0015+"/"+STR0016+"/"+STR0017+", "+STR0018) //"Selecione uma das opcoes disponiveis para o relatorio"###"Material"###"Medicamento"###"Taxas"###"Etc..."
	Return
EndIf


cSQL := "SELECT BR8.BR8_CODPAD, BR8.BR8_CODPSA, BR8.BR8_DESCRI,  "
cSQL += "BR8.BR8_BENUTL, BR8.BR8_TPPROC FROM "
cSQL += RetSQLName("BR8")+" BR8 "

cSQL += "WHERE "
cSQL += "BR8.BR8_FILIAL = '"+xFilial("BR8")+"' AND "
cSQL += "BR8.BR8_CODPAD >= '"+MV_PAR01+"' AND "
cSQL += "BR8.BR8_CODPAD <= '"+MV_PAR02+"' AND "
cSQL += "BR8.BR8_CODPSA >= '"+MV_PAR03+"' AND "
cSQL += "BR8.BR8_CODPSA <= '"+MV_PAR04+"' AND "
If Len(cTpProc) > 0
	cSQL += "BR8.BR8_TPPROC IN ("+cTpProc+") AND "
EndIf
//--considerar somente registros validos
cSQL += "BR8.D_E_L_E_T_ <> '*' "

If aReturn[8] == 1
	cSQL += " ORDER BY BR8.BR8_TPPROC, BR8.BR8_CODPAD, BR8.BR8_DESCRI"
Else
	cSQL += " ORDER BY BR8.BR8_TPPROC, BR8.BR8_DESCRI"
EndIf	

PLSQuery(cSQL,cArqTrab)

(cArqTrab)->(DbGoTop())

dbSelectArea(cArqTrab)
SetRegua(RecCount())
cTpProc := ""

While (cArqTrab)->(! Eof())

	IncRegua()

   If li > 58
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		lTitulo := .T.
	EndIf
	
	If cTpProc <> (cArqTrab)->BR8_TPPROC .OR. lTitulo
		@ li, 000 PSay (cArqTrab)->(Padr( X3COMBO("BR8_TPPROC", BR8_TPPROC),14 ))
	   cTpProc := (cArqTrab)->BR8_TPPROC
	   lTitulo := .F.
   EndIf

	@ li, 016 PSay (cArqTrab)->BR8_CODPAD
	@ li, 024 PSay (cArqTrab)->BR8_CODPSA
	@ li, 040 PSay (cArqTrab)->(Padr( X3COMBO("BR8_BENUTL", BR8_BENUTL), 3 ))

	nCtd := 165
	If Len(Alltrim((cArqTrab)->BR8_DESCRI)) > 165
		For nCtd := 165 TO 100 STEP -1
			If Subs((cArqTrab)->BR8_DESCRI, nCtd, 1) = Space(1)
			   Exit
			EndIf
		Next	   
	EndIf
		
	@ li, 046 PSay (cArqTrab)->(Padr( BR8_DESCRI, nCtd ))
	
	If Len(alltrim(BR8_DESCRI)) > nCtd
		@ li+1, 046 PSay (cArqTrab)->(Subs(BR8_DESCRI, nCtd+1))
		li++
	EndIf
	
   li++
   
   (cArqTrab)->(DbSkip())
   
   If cTpProc <> (cArqTrab)->BR8_TPPROC
      @ li, 000 PSay Repl("-",220)
      li++
   EndIf   

End

If li+3 > 58
	cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
EndIf


IF li != 80
	roda(cbcont,cbtxt,tamanho)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cArqTrab)
dbCloseArea()

dbSelectArea("BR8")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³AjustaSX1 ³ Autor ³ Julio C.Guerato       ³ Data ³ 10/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o |Ajusta SX1 com as consultas padrões                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()

SX1->(DbSetOrder(1))

//Ajusta Pergunta 1
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"01"))
    If SX1->X1_F3<>"B41PLS"
	    RecLock("SX1",.F.)
    	SX1->X1_F3:="B41PLS"
	    SX1->(MsUnlock())
	EndIf
EndIf

//Ajusta Pergunta 2
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"02"))
    If SX1->X1_F3<>"B41PLS"
	    RecLock("SX1",.F.)
        SX1->X1_F3:="B41PLS"
        SX1->(MsUnlock())
    EndIf
EndIf

//Ajusta Pergunta 3
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03"))
    If SX1->X1_F3<>"BA8PLS"
        RecLock("SX1",.F.)
        SX1->X1_F3:="BA8PLS"
       	SX1->X1_TAMANHO:=16
        SX1->(MsUnlock())
    EndIf    
EndIf

//Ajusta Pergunta 4
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04"))
    If SX1->X1_F3<>"BA8PLS"
        RecLock("SX1",.F.)
        SX1->X1_F3:="BA8PLS"
       	SX1->X1_TAMANHO:=16
        SX1->(MsUnlock())
    EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³Julio C.Guerato     º Data ³  10/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Consulta SXB										  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local cContem:=""
cContem:="iif(!FunName()$'PLSR504|PLSR400',BA8->BA8_NIVEL=='3',PLSFilTp6('BA8'))"
SXB->(DbSetOrder(1))
If SXB->(DbSeek("BA8PLS"+"6"+"01")) 
    If Trim(SXB->XB_CONTEM)<>cContem
	    RecLock("SXB",.F.)
	    SXB->XB_CONTEM:= cContem
	    SXB->(MsUnlock())
	EndIf
EndIf

Return