#INCLUDE "TMSC050.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSC050  ³ Autor ³Wellington A Santos    ³ Data ³02.06.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta de documentos                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSC050( )                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSC050( )

Local aCores      := {}

Private lRet      := .T.
Private cFilMbrow := ''
Private cCadastro := STR0001 //'Consulta de Documentos'
Private aRotina	:= MenuDef()


Aadd(aCores,{"DT6_STATUS == '1'","BR_VERDE"		})		//-- Em aberto
Aadd(aCores,{"DT6_STATUS == '2'","BR_VERMELHO"	})		//-- Carregado
Aadd(aCores,{"DT6_STATUS == '3'","BR_AMARELO"	})		//-- Em transito
Aadd(aCores,{"DT6_STATUS == '4'","BR_LARANJA"	})		//-- Chegada parcial
Aadd(aCores,{"DT6_STATUS == '5'","BR_AZUL"		})		//-- Chegada final
Aadd(aCores,{"DT6_STATUS == '6'","BR_CINZA"		})		//-- Indicado p/ entrega
Aadd(aCores,{"DT6_STATUS == '7'","BR_MARRON"		})		//-- Entregue

DbSelectArea('DT6')
DbSetOrder(1)
Tmsc050SX1() //cria perguntas se ainda nao existirem
If !TMSC050Per() //Chama os filtros e o pergunte
	lRet := .F.
EndIf

If lRet
	mBrowse( 6,1,22,75,'DT6',,,,,,aCores,,,,,,,,cFilMBrow)
EndIf	
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMSC050Per³ Autor ³Wellington A Santos    ³ Data ³ 02/06/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Chama o pergunte e faz o filtro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSC050Per                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSC050Per()

DbSelectArea('DT6')
DbSetOrder(1)

If !Pergunte("TMC050",.T.)
	lRet := .F.
EndIf

cFilMbrow := "     DT6_CLIREM >= '" + MV_PAR01 + "'"				
cFilMbrow += " And DT6_LOJREM >= '" + MV_PAR02 + "'"		
cFilMbrow += " And DT6_CLIREM <= '" + MV_PAR03 + "'"				
cFilMbrow += " And DT6_LOJREM <= '" + MV_PAR04 + "'"		
cFilMbrow += " And DT6_CLIDES >= '" + MV_PAR05 + "'"				
cFilMbrow += " And DT6_LOJDES >= '" + MV_PAR06 + "'"		
cFilMbrow += " And DT6_CLIDES <= '" + MV_PAR07 + "'"				
cFilMbrow += " And DT6_LOJDES <= '" + MV_PAR08 + "'"		
cFilMbrow += " And DT6_DATEMI >= '" + Dtos(MV_PAR09) + "'"				
cFilMbrow += " And DT6_DATEMI <= '" + Dtos(MV_PAR10) + "'"		

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³tmsc050SX1³ Autor ³Wellington A Dos Santos³ Data ³03/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSC050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tmsc050SX1()

Local	aHelpPor := {}
Local	aHelpSpa := {}
Local	aHelpEng := {}
Local cTamCod  := TamSX3("A1_COD")[1]
Local cTamLoj  := TamSX3("A1_LOJA")[1]
Local cPerg 	 := 'TMC050'

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe o código do cliente Remetente")
Aadd( aHelpEng,"Enter the code of the sender customer")
Aadd( aHelpSpa,"Informe o código do cliente Remetente")

PutSx1( "TMC050", "01","Cliente Remetente De ?","Cliente Remetente De ?","From sender client? ","mv_ch1","C",cTamCod,0,0,"G","","SA1","001","",;
	"mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe a loja do cliente Remetente")
Aadd( aHelpEng,"Enter the unit of the sender client")
Aadd( aHelpSpa,"Informe a loja do cliente Remetente")

PutSx1( "TMC050", "02","Loja Remetente De ?","Loja Remetente De ?","From sender unit?","mv_ch2","C",cTamLoj,0,0,"G","","","002","",;
	"mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
                     
Aadd( aHelpPor,"Informe o código do cliente Remetente")
Aadd( aHelpEng,"Enter the code of the sender customer")
Aadd( aHelpSpa,"Informe o código do cliente Remetente")

PutSx1( "TMC050", "03","Cliente Remetente Até ?","Cliente Remetente Até ?","To sender client? ","mv_ch3","C",cTamCod,0,0,"G","","SA1","001","",;
	"mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe a loja do cliente Remetente")
Aadd( aHelpEng,"Enter the unit of the sender client")
Aadd( aHelpSpa,"Informe a loja do cliente Remetente")

PutSx1( "TMC050", "04","Loja Remetente Até ?","Loja Remetente Até ?","To sender unit? ","mv_ch4","C",cTamLoj,0,0,"G","","","002","",;
	"mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe o código do cliente ")
Aadd( aHelpPor,"Destinatario")
Aadd( aHelpEng,"Enter teh addressee client ")
Aadd( aHelpEng,"code ")
Aadd( aHelpSpa,"Informe o código do cliente ")
Aadd( aHelpSpa,"Destinatario")

PutSx1( "TMC050", "05","Cliente Destinatário De ?","Cliente Destinatário De ?","From addressee client? ","mv_ch5","C",cTamCod,0,0,"G","","SA1","001","",;
	"mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}


Aadd( aHelpPor,"Informe a loja do cliente Destinatário")
Aadd( aHelpEng,"Enter the addressee client unit ")
Aadd( aHelpSpa,"Informe a loja do cliente Destinatário")

PutSx1( "TMC050", "06","Loja Destinatário De ?","Loja Destinatário De ?","From addressee unit?","mv_ch6","C",cTamLoj,0,0,"G","","","002","",;
	"mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

                
Aadd( aHelpPor,"Informe o código do cliente ")
Aadd( aHelpPor,"Destinatario")
Aadd( aHelpEng,"Enter teh addressee client ")
Aadd( aHelpEng,"code ")
Aadd( aHelpSpa,"Informe o código do cliente ")
Aadd( aHelpSpa,"Destinatario")

PutSx1( "TMC050", "07","Cliente Destinatário Até ?","Cliente Destinatário Até ?","To addressee client?","mv_ch7","C",cTamCod,0,0,"G","","SA1","001","",;
	"mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe a loja do cliente Destinatário")
Aadd( aHelpEng,"Enter the addressee client unit ")
Aadd( aHelpSpa,"Informe a loja do cliente Destinatário")

PutSx1( "TMC050", "08","Loja Destinatario Até ?","Loja Destinatario Até ?","To addressee unit?","mv_ch8","C",cTamLoj,0,0,"G","","","002","",;
	"mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
                                                            
Aadd( aHelpPor,"Informe a Data de emissão inicial")
Aadd( aHelpEng,"Enter the initial issue date ")
Aadd( aHelpSpa,"Informe a Data de emissão inicial")

PutSx1("TMC050","09","Data Emissão De ?","Data Emissão De ?","From issue date?","mv_ch9","D",8,0,0,"G","","",;
"","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd( aHelpPor,"Informe a Data de emissão final")
Aadd( aHelpEng,"Enter the final issue date ")
Aadd( aHelpSpa,"Informe a Data de emissão final")

PutSx1("TMC050","10","Data Emissão Até ?","Data Emissão Até ?","To issue date?","mv_cha","D",8,0,0,"G","","",;
"","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

//Consulta padrao Cliente
SX1->( DbSetOrder(1) )
If	SX1->(MsSeek(PadR(cPerg,Len(X1_GRUPO))+'01', .F.) .And. X1_F3 <> 'SA1')
	Reclock('SX1', .F.)
	SX1->X1_F3 := 'SA1'
	MsUnlock()
EndIf

If	SX1->(MsSeek(PadR(cPerg,Len(X1_GRUPO))+'03', .F.) .And. X1_F3 <> 'SA1')
	Reclock('SX1', .F.)
	SX1->X1_F3 := 'SA1'
	MsUnlock()
EndIf

If	SX1->(MsSeek(PadR(cPerg,Len(X1_GRUPO))+'05', .F.) .And. X1_F3 <> 'SA1')
	Reclock('SX1', .F.)
	SX1->X1_F3 := 'SA1'
	MsUnlock()
EndIf

If	SX1->(MsSeek(PadR(cPerg,Len(X1_GRUPO))+'07', .F.) .And. X1_F3 <> 'SA1')
	Reclock('SX1', .F.)
	SX1->X1_F3 := 'SA1'
	MsUnlock()
EndIf


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
     
Private aRotina := {	{ STR0002,"TmsXPesqui", 0, 1,0,.F. },;	//'Pesquisar'
							{ STR0003,'TMSA500Mnt', 0, 2,0,NIL },; 	//'Visualizar' 
							{ STR0055,'TMSa500Leg()', 0, 7,0,.F. } } 	//"Legenda"

If ExistBlock("TMC050MNU")
	ExecBlock("TMC050MNU",.F.,.F.)
EndIf

Return(aRotina)
