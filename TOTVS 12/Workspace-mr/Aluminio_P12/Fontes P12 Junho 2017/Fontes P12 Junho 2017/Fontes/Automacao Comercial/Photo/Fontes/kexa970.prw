#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA970.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA970   ºAutor  ³Ronaldo 			     º Data ³  22/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de Metas por Loja.										     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXA970()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro:= OemToAnsi(STR0001) 	//"Cadastro de Metas por Loja"

Private aRotina := { { OemToAnsi(STR0002),"AxPesqui"   	, 0, 1},;					//"Pesquisar"
                      { OemToAnsi(STR0003),"AxVisual"  	, 0, 2},;             	//"Visualizar"
                      { OemToAnsi(STR0004),"AxInclui" 	, 0, 3},;             	//"Incluir"
                      { OemToAnsi(STR0005),"AxAltera" 	, 0, 4},;					//"Alterar"
                      { OemToAnsi(STR0006),"AxDeleta"  	, 0, 5} }             	//"Excluir"


DbselectArea("PE5")
DbSetorder(1)

mBrowse(6,1,22,75,"PE5")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K970Min   ºAutor  ³Ronaldo 			     º Data ³  29/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula Meta Minima										           º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function K970Min()

Local aArea     := GetArea()
Local aAreaSF2  := SF2->(GetArea())

If MsgYesNo(STR0007)		//"Calcula a Meta Minima ?"
   
	Processa({|lEnd| K970Calc(@lEnd)},STR0008,STR0009,.F. )  //"Processando..."   ###  "Calculando Meta Minima"
	
Endif

RestArea(aAreaSF2)
RestArea(aArea)

Return(M->PE5_MESANO)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K970Calc  ºAutor  ³Ronaldo 			     º Data ³  29/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento do calculo da Meta minima.						  º±±
±±º          ³																				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function K970Calc()

Local cAno 		:= Alltrim(Str(Val(Right(M->PE5_MESANO,4)) - 1))
Local cMes 		:= Alltrim(Left(M->PE5_MESANO,2))
Local nVal1		:= M->PE5_MIN1
Local nVal2		:= M->PE5_MIN2
Local nVal3		:= M->PE5_MIN3
Local nVal4		:= M->PE5_MIN4
Local _nValor	:= 0
Local aPeriodo := KPerMeta()	//funcao para montar tabela com os dias das 4 semanas
Local nPos		:= 0

ProcRegua(SF2->(RecCount()))

DbSelectArea("SF2")
//DbSetOrder(7)
DbOrderNickName("KEXSF22")
If DbSeek(xFilial("SF2")+cAno+cMes)
	
	While !SF2->(Eof()) .And. Month(SF2->F2_EMISSAO) == Val(cMes) ;
		.And. Year(SF2->F2_EMISSAO) == Val(cAno)
		
		IncProc()
		
		nPos := Ascan(aPeriodo,{ |x| StrZero(Day(SF2->F2_EMISSAO),2) $ x[2] })
		If nPos > 0
			aPeriodo[nPos,3] := aPeriodo[nPos,3] + SF2->F2_VALBRUT
			_nValor := _nValor + SF2->F2_VALBRUT
		EndIf
		
		SF2->(DbSkip())
		
	End
	//#define STR0013 "Meta da 1a. Semana : "
	//#define STR0014 "Meta da 2a. Semana : "
	//#define STR0015 "Meta da 3a. Semana : "
	//#define STR0016 "Meta da 4a. Semana : "
	//#define STR0010 "Meta total em "
	//#define STR0011 " foi de : "
	
	MsgBox(STR0013+Transform(aPeriodo[1,3],"@E 999,999,999.99")+CHR(13)+;
	STR0014+Transform(aPeriodo[2,3],"@E 999,999,999.99")+CHR(13)+;
	STR0015+Transform(aPeriodo[3,3],"@E 999,999,999.99")+CHR(13)+;
	STR0016+Transform(aPeriodo[4,3],"@E 999,999,999.99")+CHR(13)+;
	STR0010+cMes+"/"+cAno+STR0011+Transform(_nValor,"@E 999,999,999.99"),STR0000)
	
	nVal1 := aPeriodo[1,3]
	nVal2 := aPeriodo[2,3]
	nVal3 := aPeriodo[3,3]
	nVal4 := aPeriodo[4,3]
Else
	MsgBox(STR0012,STR0000)		//"Nao existe venda nesta periodo"+CHR(13)+"para calcular a Meta Minima!"
EndIf

M->PE5_MIN1 := nVal1
M->PE5_MIN2 := nVal2
M->PE5_MIN3 := nVal3
M->PE5_MIN4 := nVal4	

Return(.T.)