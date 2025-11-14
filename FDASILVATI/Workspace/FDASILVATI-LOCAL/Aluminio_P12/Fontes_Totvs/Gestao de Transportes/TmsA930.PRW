#INCLUDE "TMSA930.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA930  ³ Autor ³ Richard Anderson      ³ Data ³01.07.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Libera faturamento de AWB´s bloqueadas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA930                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA930()

Local aCores      := {}
Local cPerg       := 'TMA930'
Private cInd      := ''
Private cCadastro := STR0001 //'Libera faturamento de AWB´s'
Private aRotina   := MenuDef()
							  
Aadd(aCores,{"DTV_STAFIN == '1'","BR_VERDE"		})		//-- Faturamento liberado
Aadd(aCores,{"DTV_STAFIN == '2'","BR_VERMELHO"	})		//-- Faturamento bloqueado

AjustaSX1(cPerg)

DbSelectArea('DTV')
DbSetOrder(1)
If !TMSA930Fil(cPerg) //Chama os filtros e o pergunte
	Return Nil
EndIf

mBrowse( 6,1,22,75,'DTV',,,,,,aCores)

// Limpar filtros
DTV->(DbClearFilter())

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSA930Fil³ Autor ³ Richard Anderson      ³ Data ³ 01/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Chama o pergunte e faz o filtro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA930                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA930Fil(cPerg)

Local cFiltro

If !Empty(cInd)
	// Limpar filtros
	DTV->(DbClearFilter())
EndIf
		
DbSelectArea('DTV')
DbSetOrder(1)
If !Pergunte(cPerg,.T.)
	Return .F.
EndIf

cFiltro := "       DTV_CODCIA >= '" + MV_PAR01 + "'"				
cFiltro += " .And. DTV_LOJCIA >= '" + MV_PAR02 + "'"		
cFiltro += " .And. DTV_CODCIA <= '" + MV_PAR03 + "'"				
cFiltro += " .And. DTV_LOJCIA <= '" + MV_PAR04 + "'"		
cFiltro += " .And. Dtos(DTV_DATEMI) >= '" + Dtos(MV_PAR05) + "'"				
cFiltro += " .And. Dtos(DTV_DATEMI) <= '" + Dtos(MV_PAR06) + "'"		
cFiltro += " .And. DTV_FILORI >= '" + MV_PAR07 + "'"
cFiltro += " .And. DTV_FILORI <= '" + MV_PAR08 + "'"
cFiltro += " .And. DTV_STAFIN == '2'"

MsgRun(STR0005,,{|| DTV->( DbSetFilter( { || &cFiltro },  cFiltro ) ) })  //  //"Aguarde, selecionando registros..."
cInd := 1

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSA930Lib³ Autor ³ Richard Anderson      ³ Data ³ 01/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Libera faturamento da AWB                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA930                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA930Lib()

If DTV->DTV_STAFIN != '2' //-- Faturamento bloqueado
	MsgAlert(STR0006+DTV->DTV_NUMAWB+STR0007,STR0008) //'Faturamento da AWB '###' não está bloqueado!'###'ATENÇÃO'
Else	
	If MsgNoYes(STR0009+DTV->DTV_NUMAWB+"?",{"Sim","Não"}) //'Confirma liberação da AWB '
		RecLock('DTV',.F.)
		DTV->DTV_STAFIN := '1' //-- Faturamento em aberto
		DTV->DTV_DTLFAT := dDataBase
		DTV->DTV_USLFAT := Substr(cUsuario,7,15)
		MsUnLock()
	EndIf
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Richard Anderson    ³ Data ³ 28/04/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³AWB040                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)
Local aHelpPor1 := {'Informe o Codigo da Cia Aerea inicial.'}
Local aHelpEng1 := {}
Local aHelpSpa1 := {}   
Local aHelpPor2 := {'Informe a Loja da Cia Aerea inicial.'}
Local aHelpEng2 := {}
Local aHelpSpa2 := {}
Local aHelpPor3 := {'Informe o Codigo da Cia Aerea final.'}
Local aHelpEng3 := {}
Local aHelpSpa3 := {}   
Local aHelpPor4 := {'Informe a Loja da Cia Aerea final.'}
Local aHelpEng4 := {}
Local aHelpSpa4 := {}
Local aHelpPor5 := {'Data de emissao inicial.'}
Local aHelpEng5 := {}
Local aHelpSpa5 := {}
Local aHelpPor6 := {'Data de emissao final.'}
Local aHelpEng6 := {}
Local aHelpSpa6 := {}
Local aHelpPor7 := {'Informe a filial de origem inicial.'}
Local aHelpEng7 := {}
Local aHelpSpa7 := {}
Local aHelpPor8 := {'Informe a filial de origem final.'}
Local aHelpEng8 := {}
Local aHelpSpa8 := {}

Local nTamCia := Len(DTV->DTV_CODCIA)
Local nTamLoj := Len(DTV->DTV_LOJCIA)

PutSx1( cPerg, "01","Cia Aerea de?       ","Cia Aérea de?        ","Cia Aérea de?       ","mv_ch1","C",nTamCia	,0,0,"G","","FOR","","","mv_par01","","","","","","","",,,,,,,,,,aHelpPor1,aHelpEng1,aHelpSpa1)
PutSx1( cPerg, "02","Loja Cia de?        ","Loja Cia de?         ","Loja Cia de?        ","mv_ch2","C",nTamLoj	,0,0,"G","",""   ,"","","mv_par02","","","","","","","",,,,,,,,,,aHelpPor2,aHelpEng2,aHelpSpa2)
PutSx1( cPerg, "03","Cia Aerea Até?      ","Cia Aérea Até?       ","Cia Aérea Até?      ","mv_ch3","C",nTamCia	,0,0,"G","","FOR","","","mv_par03","","","","","","","",,,,,,,,,,aHelpPor3,aHelpEng3,aHelpSpa3)
PutSx1( cPerg, "04","Loja Cia Até?       ","Loja Cia Até?        ","Loja Cia Até?       ","mv_ch4","C",nTamLoj	,0,0,"G","",""   ,"","","mv_par04","","","","","","","",,,,,,,,,,aHelpPor4,aHelpEng4,aHelpSpa4)
PutSx1( cPerg, "05","Data Emissão de?    ","Data Emissão de?     ","Data Emissão de?    ","mv_ch5","D",8			,0,0,"G","",""   ,"","","mv_par05","","","","","","","",,,,,,,,,,aHelpPor5,aHelpEng5,aHelpSpa5)
PutSx1( cPerg, "06","Data Emissão Até?   ","Data Emissão Até?    ","Data Emissão Até?   ","mv_ch6","D",8			,0,0,"G","",""   ,"","","mv_par06","","","","","","","",,,,,,,,,,aHelpPor6,aHelpEng6,aHelpSpa6)
PutSx1( cPerg, "07","Fil.Origem de?      ","Fil.Origem de?       ","Fil.Origem de?      ","mv_ch7","C",2			,0,0,"G","","DLB","","","mv_par07","","","","","","","",,,,,,,,,,aHelpPor7,aHelpEng7,aHelpSpa7)
PutSx1( cPerg, "08","Fil.Origem Até?     ","Fil.Origem Até?      ","Fil.Origem Até?     ","mv_ch8","C",2			,0,0,"G","","DLB","","","mv_par08","","","","","","","",,,,,,,,,,aHelpPor8,aHelpEng8,aHelpSpa8)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Jose Luiz Pinheiro Jr ³ Data ³27/05/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Private aRotina   := { 	{ STR0002 ,"TmsXPesqui", 0, 1,0,.F. },;	 //'Pesquisar'
								{ STR0003 ,'TMSA320Mnt', 0, 2,0,NIL },; //'Visualizar'
								{ STR0004 ,'TMSA930Lib', 0, 4,0,NIL } } //'Liberar'

If ExistBlock("TM930MNU")
	ExecBlock("TM930MNU",.F.,.F.)
EndIf       

Return(aRotina)
