#INCLUDE "KEXA121.CH"
#include "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXA121  ³ Autor ³ Ronaldo               ³ Data ³ 23.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpeza de Arquivos do KRMS         					 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 	KEXA121(void)		  						                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA121()

Local aCores    := {{ 'PD1_OKARQ=="S" .AND. EMPTY(PD1_OKREST)' , 'ENABLE' },;	
					 		{ 'PD1_OKREST=="S"'								 , 'DISABLE'},;
					      { 'PD1_OKARQ=="N" .AND. EMPTY(PD1_OKREST)' , 'BR_AMARELO'},;
					      { 'PD1_OKREST=="N"' 								 , 'BR_AZUL'}}

Private cCadastro   := OemToAnsi(STR001)		//"Arquivamento de Dados"

// Pesquisar / Visualizar / Limpa / Restaura/'Excluir'/'Legenda'
PRIVATE aRotina := { { OemToAnsi(STR002), "AxPesqui"   , 0 , 1},;		//"Pesquisar"
                      { OemToAnsi(STR003), "AxVisual"   , 0 , 2},;		//"Visualizar"
                      { OemToAnsi(STR004), "KEXA121A" , 0 , 3},;		//"Limpa"
                      { OemToAnsi(STR005), "KEXA121B" , 0 , 3},;		//"Restaura"
                      { OemToAnsi(STR006), "KX121EXC" , 0 , 3},;		//"Excluir"
                      { OemToAnsi(STR007), "KX121LEG" , 0 , 8} }		//"Legenda"
                      
mBrowse(6,1,22,75,"PD1",,,,,,aCores)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121LEG   | Autor ³ Eduardo J. Zanardo  ³ Data ³23/05/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos orcamentos.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KX121LEG()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KX121LEG()

Local aLegenda := { {"BR_VERDE"   ,OemToAnsi(STR008)},;		//"Copia da Limpeza"
                     {"BR_VERMELHO",OemToAnsi(STR009)},;		//"Copia Restaurada"
                     {"BR_AMARELO" ,OemToAnsi(STR010)},;		//"Limpeza abortada"
                     {"BR_AZUL"    ,OemToAnsi(STR011)}}			//"Restauracao abortada"

BrwLegenda(OemToAnsi(STR001),OemToAnsi(STR012),aLegenda)		//"Arquivamento de Dados" ### "Legenda"

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121EXC   | Autor ³ Marcos Alves        ³ Data ³22/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apaga os arquivos da copia de limpeza e deleta o registro  ³±±
±±³          ³ do SLL                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KX121EXC()

Local cDia, cMes,cArq
Local cArqDir
Local dData:=PD1->PD1_DTARQ
Local cDir :=AllTrim(PD1->PD1_DIRARQ)

If xFilial("PD1") # PD1->PD1_FILIAL .Or. (PD1->(Eof()) .and. PD1->(Bof()))
	Help(" ",1,"ARQVAZIO")
	Return(.T.)
EndIf

If PD1->PD1_OKREST # "S"
  If !MsgYesNo(OemToAnsi(STR013))
  		//"Esta copia não foi restaurada, caso confirme não será mais possivél sua recuperação, deseja continuar?"
     Return Nil
  EndIf   
Else
  If !MsgYesNo(OemToAnsi(STR014)) 
  		//"Confirma a eliminação do registro de arquivamento de dados ?"
     Return Nil
  EndIf   
EndIf

//Os dados nao serao apagados porque os usuarios que nao tiverem feito backup destes dados em outro
//diretorio ou diquete nao terao como recupera-los se necessario.
/*
For nI:=1 to len(aDbf)
	cArq:=SubStr(aDbf[nI],2,2) + SubStr(cNumEmp,1,2) + StrZero(Day(dData),2) + StrZero(Month(dData),2)
	cArqDir := AllTrim(cDir)+"\"+cArq+".BKP"
	if File(cArqDir)
		Ferase(cArqDir)
	EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o diretorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//DirRemove(cDir) // Enviado ao Desenvolvimento solicitacao para implementar esta funcao
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o registro da copia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('PD1')
RecLock('PD1',.F.)
dbDelete()
MsUnlock()

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PD1   ³ Autor ³ Ronaldo             ³ Data ³23.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava arquivo de log do processo de archiving/limpeza      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KX121PD1					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOper - tipo da operacao : A - arquivimento , R - restore  ³±±
±±³			 ³ lOK   - .T. - operacao com sucesso, .F. - sem sucesso      ³±±
±±³			 ³ dArq  - Data do arquivamento										  ³±±
±±³			 ³ dExec - Data de execucao											  ³±±
±±³			 ³ cDir  - Diretorio do arquivamento								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KX121PD1(cOper,lOK,dArq,dExec,cDir)

LOCAL aAreaSv

aAreaSv := GetArea()

If cOper == "A"
	DbSelectArea("PD1")
	DbSetOrder(1)
	If DbSeek(xFilial("PD1")+DTOS(dArq)+DTOS(dExec))
		RecLock("PD1",.F.)
	Else
		RecLock("PD1",.T.)	
	EndIf
   PD1->PD1_FILIAL := xFilial("PD1")
   PD1->PD1_DTARQ  := dArq
   PD1->PD1_DTEXE  := dExec
   PD1->PD1_USUARQ := SUBSTR(cUsuario, 7, 15)
   PD1->PD1_DIRARQ := cDir
   PD1->PD1_OKARQ  := IIF(lOK,"S","N")   
   PD1->PD1_USURES := SPACE(15)
   PD1->PD1_DTREST := CTOD("  /  /  ")
   PD1->PD1_REST   := " "
   PD1->PD1_OKREST := " "
   MsUnlock()
ElseIf cOper == "R"
	DbSelectArea("PD1")
	DbSetOrder(1)
	If DbSeek(xFilial("PD1")+DTOS(dArq)+DTOS(dExec))
		RecLock("PD1",.F.)		
	   PD1->PD1_USURES := SUBSTR(cUsuario, 7, 15)
	   PD1->PD1_DTREST := dDataBase
	   PD1->PD1_REST   := "S"
	   PD1->PD1_OKREST := IIF(lOK,"S","N")
		MsUnlock()	
	EndIf
EndIf

RestArea(aAreaSv)

Return(.T.)