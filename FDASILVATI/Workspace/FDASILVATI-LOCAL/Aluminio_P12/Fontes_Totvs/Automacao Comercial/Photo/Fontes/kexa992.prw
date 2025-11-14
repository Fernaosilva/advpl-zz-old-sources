#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA991.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA992   ºAutor  ³Ronaldo 			     º Data ³  22/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Copia da tabela de premios dos Vendedores.					     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXA992()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea     := GetArea()
Local _nOpc     := 2

Private _cMesAno := Space(7)
Private cAtual  := Space(7)

@ 0,0 TO 100,240 DIALOG oDlg2 TITLE STR0014		//	"Copia dos premios dos Vendedores"
@ 010,010 Say OemToAnsi(STR0015)	//"Mes/Ano que sera copiado : "
@ 010,085 Get _cMesAno Picture "99/9999" Valid KCHECAMES()
@ 020,010 Say OemToAnsi(STR0016)	//"Mes/Ano que sera gerado : "
@ 020,085 Get cAtual Picture "99/9999" Valid KCHECAMES() .And. ValAtual()
@ 035,055 BMPBUTTON TYPE 1 ACTION (Close(oDlg2),_nOpc := 1)
@ 035,085 BMPBUTTON TYPE 2 ACTION (Close(oDlg2),_nOpc := 2)

ACTIVATE DIALOG oDlg2 CENTERED

If _nOpc == 1
	If MsgYesNo(STR0017+_cMesAno)		//	"Confirma copia dos premios do periodo : "
		Processa({|lEnd| K992Proc(@lEnd)},STR0023,STR0018,.F. )  //"Processando..."   ###  "Copiando registros..."
	EndIf
EndIf

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K992Proc  ºAutor  ³Ronaldo 			     º Data ³  29/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento da replica dos dados.								  º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function K992Proc()

Local _cRecno     := 0
Local _cPE7Item	:= ""
Local _cPE7Percde := 0
Local _cPE7Percat := 0
Local _cPE7Premio := 0
Local _cPE7Valor  := 0
Local _cPE7Pontos := 0

ProcRegua(PE7->(RecCount()))

//Verifica se ja existem dados para o periodo
DbSelectArea("PE7")
DbSetOrder(1)
If DbSeek(xFilial("PE7")+cAtual)
	MsgBox(STR0019+CHR(13)+STR0020,STR0000)	//"Ja existem dados para este periodo." ###  "A copia nao podera ser efetuada!"
	Return(.F.)
EndIf

//Efetua a copia dos dados
DbSelectArea("PE7")
DbSetOrder(1)
If DbSeek(xFilial("PE7")+_cMesAno)
	
	While !PE7->(Eof()) .And. PE7->PE7_MESANO == _cMesAno
		
		IncProc()
		
		_cRecno := Recno()
		
		_cPE7Item	:= PE7->PE7_ITEM
		_cPE7Percde := PE7->PE7_PERCDE
		_cPE7Percat := PE7->PE7_PERCAT
		_cPE7Premio := PE7->PE7_PREMIO
		_cPE7Valor  := PE7->PE7_VALOR
		_cPE7Pontos := PE7->PE7_PONTOS
		
		RecLock("PE7",.T.)
		PE7->PE7_FILIAL 	:= xFilial("PE7")
		PE7->PE7_MESANO	:= cAtual
		PE7->PE7_ITEM		:= _cPE7Item
		PE7->PE7_PERCDE	:= _cPE7Percde
		PE7->PE7_PERCAT	:= _cPE7Percat
		PE7->PE7_PREMIO	:= _cPE7Premio
		PE7->PE7_VALOR		:= _cPE7Valor
		PE7->PE7_PONTOS	:= _cPE7Pontos
		
		MsUnlock()
		
		DbGoto(_cRecno)
		
		PE7->(DbSkip())
		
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

If Right(cAtual,4) >= Right(_cMesAno,4)
	If Left(cAtual,2) >= Left(_cMesAno,2)
		lRet := .T.
	EndIf
EndIf	

If !lRet
	MsgBox(STR0022,STR0000)			//"Data atual deve ser maior que a data que sera copiada!"
EndIf

Return(lRet)