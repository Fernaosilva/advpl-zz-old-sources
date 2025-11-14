#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA980.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA980   ºAutor  ³Ronaldo 			     º Data ³  22/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro das Metas dos Vendedores.							     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXA980()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro:= OemToAnsi(STR0001) 	//"Cadastro das Metas dos Vendedores"

Private aRotina := { { OemToAnsi(STR0002),"AxPesqui"   	, 0, 1},;					//"Pesquisar"
                      { OemToAnsi(STR0003),"AxVisual"  	, 0, 2},;             	//"Visualizar"
                      { OemToAnsi(STR0004),"AxInclui" 	, 0, 3},;             	//"Incluir"
                      { OemToAnsi(STR0005),"AxAltera" 	, 0, 4},;					//"Alterar"
                      { OemToAnsi(STR0006),"AxDeleta"  	, 0, 5},;             	//"Excluir"
							 { OemToAnsi(STR0013),"K980REPL"	, 0, 3}}           //"Copia Metas"


DbselectArea("PE6")
DbSetorder(1)

mBrowse(6,1,22,75,"PE6")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K980Min   ºAutor  ³Ronaldo 			     º Data ³  29/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula Meta Minima										           º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function K980Repl()

Local aArea     := GetArea()
Local _nOpc     := 2

Private _CMESANO := Space(7)
Private cAtual  := Space(7)

@ 0,0 TO 100,240 DIALOG oDlg2 TITLE STR0014		//"Replica das Metas dos Vendedores"
@ 010,010 Say OemToAnsi(STR0015)	//"Mes/Ano que sera copiado : "
@ 010,085 Get _CMESANO Picture "99/9999" Valid KCHECAMES()
@ 020,010 Say OemToAnsi(STR0016)	//"Mes/Ano que sera gerado : "
@ 020,085 Get cAtual Picture "99/9999" Valid KCHECAMES() .And. ValAtual()
@ 035,055 BMPBUTTON TYPE 1 ACTION (Close(oDlg2),_nOpc := 1)
@ 035,085 BMPBUTTON TYPE 2 ACTION (Close(oDlg2),_nOpc := 2)

ACTIVATE DIALOG oDlg2 CENTERED

If _nOpc == 1
	If MsgYesNo(STR0017+_CMESANO)		//"Confirma copia das metas do periodo : "
		Processa({|lEnd| K980Proc(@lEnd)},STR0008,STR0018,.F. )  //"Processando..."   ###  "Copiando registros..."
	EndIf
EndIf

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K980Proc  ºAutor  ³Ronaldo 			     º Data ³  29/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento da replica dos dados.								  º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function K980Proc()

Local _cRecno     := 0
Local _cPE6Codigo := ""
Local _cPE6Hrs1 := ""
Local _cPE6Hrs2 := ""
Local _cPE6Hrs3 := ""
Local _cPE6Hrs4 := ""

ProcRegua(PE6->(RecCount()))

//Verifica se ja existem dados para o periodo
DbSelectArea("PE6")
DbSetOrder(1)
If DbSeek(xFilial("PE6")+cAtual)
	MsgBox(STR0019+CHR(13)+STR0020,STR0000)	//"Ja existem dados para este periodo." ###  "A copia nao podera ser efetuada!"
	Return(.F.)
EndIf

//Efetua a copia dos dados
DbSelectArea("PE6")
DbSetOrder(1)
If DbSeek(xFilial("PE6")+_CMESANO)
	
	While !PE6->(Eof()) .And. PE6->PE6_MESANO == _CMESANO

		   IncProc()
		   			
         _cRecno := Recno()

         _cPE6Codigo  := PE6->PE6_CODIGO
         _cPE6Hrs1  	 := PE6->PE6_HORAS1
         _cPE6Hrs2	 := PE6->PE6_HORAS2
         _cPE6Hrs3    := PE6->PE6_HORAS3
         _cPE6Hrs4    := PE6->PE6_HORAS4
                                    
         RecLock("PE6",.T.)
         PE6->PE6_FILIAL := xFilial("PE6")
			PE6->PE6_MESANO := cAtual
			PE6->PE6_CODIGO := _cPE6Codigo
			PE6->PE6_HORAS1 := _cPE6Hrs1
			PE6->PE6_HORAS2 := _cPE6Hrs2
			PE6->PE6_HORAS3 := _cPE6Hrs3
			PE6->PE6_HORAS4 := _cPE6Hrs4									
         MsUnlock()
         
         DbGoto(_cRecno)
         
			PE6->(DbSkip())

	End
Else
	MsgBox(STR0021,STR0000)		//"Nao existem dados neste periodo para serem copiados!"
EndIf
	
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValAtual  ºAutor  ³Ronaldo 			     º Data ³  06/02/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se a data atual e maior que a data que sera copiada. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function ValAtual()

Local lRet := .F.

If Right(cAtual,4) >= Right(_CMESANO,4)
	If Left(cAtual,2) >= Left(_CMESANO,2)
		lRet := .T.
	EndIf
EndIf	

If !lRet
	MsgBox(STR0022,STR0000)			//"Data atual deve ser maior que a data que sera copiada!"
EndIf

Return(lRet)