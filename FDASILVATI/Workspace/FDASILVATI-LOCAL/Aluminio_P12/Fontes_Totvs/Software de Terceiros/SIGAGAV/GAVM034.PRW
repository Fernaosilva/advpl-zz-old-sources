#include "gavm034.ch"
#include "Protheus.ch"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ GAVM034  ºAutor  ³ Ronald Piscioneri  º Data ³  02/01/2007 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Recalculo do saldo do caixinha                             º±±
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ SIGAGAV - Gestao Advocaticia                               º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GAVM034()
Local nOption	:= 0		// Nr. da Opcao escolhida ao clicar num botao
Local oGvm034				// Dialogo permitindo cancelar a execucao da rotina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastra as Perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSX1( "GVM034    " ,"01","Do Caixinha ?"		, "" , "" , "mv_ch1" , "C" , TamSx3("FTD_CODIGO")[1]	, 0 , 0 , "G" , "" , "FTD"	, "" , "" , "MV_PAR01"	, ""	, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )
PutSX1( "GVM034    " ,"02","Ate o Caixinha ?"	, "" , "" , "mv_ch2" , "C" , TamSx3("FTD_CODIGO")[1]	, 0 , 0 , "G" , "" , "FTD"	, "" , "" , "MV_PAR02"	, ""	, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )
Pergunte("GVM034    ", .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta dialogo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Define msDialog oGvm034 Title STR0001 From 000,000 To 190,300 Pixel Style DS_MODALFRAME Status //"Recalcula Saldo do(s) Caixinha(s)"
@ 005,005 To  065,147	Pixel Of oGvm034
@ 013,010 Say STR0002 	Pixel Of oGvm034 // "Esta rotina recalculará o saldo do(s) caixinha(s)"
@ 026,010 Say STR0003	Pixel Of oGvm034 // "habilitados para seu usuário no sistema. Certi-"
@ 039,010 Say STR0004	Pixel Of oGvm034 // "fique-se que o sistema esteja na data atual, pois"
@ 052,010 Say STR0005	Pixel Of oGvm034 // "o recálculo será executado até a data do sistema."
@ 075,005 Button ( STR0006 )	Action ( oGvm034:End() , nOption := 1)	Size 40,15	Pixel Of oGvm034 // "Recalcular"
@ 075,055 Button ( STR0011 )	Action ( Pergunte("GVM034    ",.T.) )			Size 40,15	Pixel Of oGvm034 // "Parâmetros"
@ 075,107 Button ( STR0007 )	Action ( oGvm034:End() , nOption := 2 )	Size 40,15	Pixel Of oGvm034 // "Cancelar"
Activate msDialog oGvm034 Centered

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Recalcular"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOption == 1
	MsAguarde({|| Gvm034Proc()} , STR0012 , STR0013 ,.T.) //"Aguarde...","Recalculando"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³"Cancelar"³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If nOption == 2
	Aviso( STR0008, STR0014 , { STR0010 } ) // "Atenção" , "Recálculo Cancelado!" , "OK"
EndIf

Return Nil



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³GVM034PROCºAutor  ³Ronald Piscioneri   º Data ³ 03/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescicao  ³Processamento do recalculo dos caixinhas                    º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³GAVM034 - Recalculo de Caixinhas                            º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvm034Proc()

Local nSaldo	:= 0						// Acumulador para o saldo a ser retornado e gravado na tabela FTD
Local nX		:= 0						// Contador para For-Next
Local aCx		:= {}						// Guarda os caixas habilitados para o usuario logado no Protheus
Local aAreaFTD	:= FTD->(GetArea())	// Guarda a area de trabalho atual da tabela FTD
Local cFilFTD	:= xFilial("FTD")		// Guarda a filial da tabela FTD

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os caixas habilitados para o usuario corrente, usando a rotina generica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCx := GavCodCx( mv_par01 , mv_par02 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array com os caixas habilitados nao esta vazio,³
//³para prosseguir com o processamento                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCx) > 0

	For nX := 1 to Len(aCx)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa rotina generica para calculo do saldo do caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSaldo := GavSldCx(aCx[nX])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o saldo do caixinha com o valor calculado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("FTD")
		dbSetOrder(1) //FTD_FILIAL+FTD_CODIGO
		If (dbSeek(cFilFTD+aCx[nx]))
			FTD->(Reclock("FTD",.F.))
			FTD->FTD_SALDO := nSaldo
			FTD->(msUnLock())
		EndIf
	Next nX

Else

	Aviso(STR0008, STR0009 , { STR0010 } ) // "Atenção" , "Os caixas informados nos parâmetros não existem, não estão habilitados para você, ou não há caixinhas vinculados ao seu usuário. O recálculo não será executado." , "OK"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a area de trabalho das tabelas usadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaFTD)

Return Nil
