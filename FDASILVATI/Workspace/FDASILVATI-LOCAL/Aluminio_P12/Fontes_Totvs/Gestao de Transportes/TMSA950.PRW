#include 'TmsA950.ch'
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA950  ³ Autor ³Wellington A Santos    | Data ³06.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Filiais de negociacao por cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMS                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA950()

Local aAreaSM0 := SM0->( GetArea() )
Local aHlpPor1 := {"Favor executar antes o programa ","compatibilizador de versão U_UPDTMS11"}
Local aHlpIng1 := {"Please, first execute the program ","compatibilizer of version U_UPDTMS11"}
Local aHlpEsp1 := {"Por favor ejecutar antes el programa"," compatibilizador de version U_UPDTMS11"}

//Ajuste de Novos Helps
PutHelp("PTMSA95001",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PDW3_TIPTRA",{"Distingue o tipo de transporte usado para os","conhecimentos do cliente que serão transferidos","para a filial de negociação."},;
{"Distingue el tipo de transporte usado para los","conocimientos del cliente que seran transferidos","para la sucursal de negociacion. "},;
{"Distinguish the type of transport used for the","customer's waybills that will be transferred to","the negotiation branch. "},.F.)
PutHelp("PDW3_VEND",{"Identifica o vendedor da filial de negociação.","Utiliza-se este campo para redirecionar os","conhecimentos emitidos para o cliente","identificado no campo Cliente e Loja para este","vendedor."},;
{"Identifica el vendedor de la sucursal de","negociacion. Este campo se utiliza para","redireccionar los conocimiento emitidos para el","cliente identificado en el campo Cliente y Tienda","para este vendedor."};
,{""},.F.)
PutHelp("PDW3_VEND2",{"Identifica o vendedor da filial de negociação.","Utiliza-se este campo para redirecionar os","conhecimentos emitidos para o cliente","identificado no campo Cliente e Loja para este","vendedor."},;
{"Identifica el vendedor de la sucursal de","negociacion. Este campo se utiliza para","redireccionar los conocimiento emitidos para el","cliente identificado en el campo Cliente y Tienda","para este vendedor."};
,{""},.F.)
PutHelp("PDW3_VEND3",{"Identifica o vendedor da filial de negociação.","Utiliza-se este campo para redirecionar os","conhecimentos emitidos para o cliente","identificado no campo Cliente e Loja para este","vendedor."},;
{"Identifica el vendedor de la sucursal de","negociacion. Este campo se utiliza para","redireccionar los conocimiento emitidos para el","cliente identificado en el campo Cliente y Tienda","para este vendedor."};
,{""},.F.)
PutHelp("PDW3_VEND4",{"Identifica o vendedor da filial de negociação.","Utiliza-se este campo para redirecionar os","conhecimentos emitidos para o cliente","identificado no campo Cliente e Loja para este","vendedor."},;
{"Identifica el vendedor de la sucursal de","negociacion. Este campo se utiliza para","redireccionar los conocimiento emitidos para el","cliente identificado en el campo Cliente y Tienda","para este vendedor."};
,{""},.F.)
PutHelp("PDW3_VEND5",{"Identifica o vendedor da filial de negociação.","Utiliza-se este campo para redirecionar os","conhecimentos emitidos para o cliente","identificado no campo Cliente e Loja para este","vendedor."},;
{"Identifica el vendedor de la sucursal de","negociacion. Este campo se utiliza para","redireccionar los conocimiento emitidos para el","cliente identificado en el campo Cliente y Tienda","para este vendedor."};
,{""},.F.)
PutHelp("PDW3_CODCLI",{"Código do Cliente que será apontada a filial de","negociação. Este campo é complementado pelo","campo loja do cliente."},;
{"Codigo del Cliente que sera apontada a la","sucursal de negociación. Este campo es","complementado por el campo tienda de cliente."},;
{"Customer code that will be annoted in the","negotiation branch. This field is complemented by","the field customer store."},.F.)
PutHelp("PDW3_LOJCLI",{"Código que identifica a loja do Cliente para ser","apontado a filial de negociação."},;
{"Código que identifica la tienda del Cliente para","ser apuntado a la sucursal de negociacion."},;
{"Code identifying the Customer's store to be","annotated the negotiation branch."},.F.)
PutHelp("PDW3_DESTRA",{"Descrição do tipo de transporte. Este campo é","preenchido automaticamente após selecionarmos","um tipo de transporte."};
,{"Descripcion del tipo de transporte. Este campo","se completa automaticamente despues de","seleccionar un tipo de transporte."},;
{"Description of transport type. This field is filled","automaticallty after a transport type is selected"},.F.)
PutHelp("PDW3_FILNEG",{"Identifica qual a filial de negocição que será","apontada os conhecimentos emitidos para o","cliente no campo código e loja. "},;
{"Identifica cual es la sucursal de negociacion que","sera apuntada en los conocimientos emitidos","para el cliente en el campo codigo y tienda."},;
{""},.F.)
PutHelp("PDW3_NOMCLI",{"Nome do cliente, este campo é preenchido","automaticamente após selecionamos um cliente. "},;
{"Nombre del cliente. Este campo se completa","automaticamente despues de seleccionar un","cliente.  "},;
{"Customer name, this field is filled automatically","after a customer is selected.       "},.F.)
PutHelp("PDW3_NOMVEN",{"Nome do vendedor, este campo é preenchido","automaticamente após selecionamos um","vendedor.   "},;
{"Nombre del vendedor. Este campo se completa","automaticamente despues de seleccionar un","vendedor.         "},;
{"Name of salesperson, this field is filled","automatically after a salesperson is selected.      "},.F.)
PutHelp("PDW3_NOMVE2",{"Nome do vendedor, este campo é preenchido","automaticamente após selecionamos um","vendedor.   "},;
{"Nombre del vendedor. Este campo se completa","automaticamente despues de seleccionar un","vendedor.         "},;
{"Name of salesperson, this field is filled","automatically after a salesperson is selected.      "},.F.)
PutHelp("PDW3_NOMVE3",{"Nome do vendedor, este campo é preenchido","automaticamente após selecionamos um","vendedor.   "},;
{"Nombre del vendedor. Este campo se completa","automaticamente despues de seleccionar un","vendedor.         "},;
{"Name of salesperson, this field is filled","automatically after a salesperson is selected.      "},.F.)
PutHelp("PDW3_NOMVE4",{"Nome do vendedor, este campo é preenchido","automaticamente após selecionamos um","vendedor.   "},;
{"Nombre del vendedor. Este campo se completa","automaticamente despues de seleccionar un","vendedor.         "},;
{"Name of salesperson, this field is filled","automatically after a salesperson is selected.      "},.F.)
PutHelp("PDW3_NOMVE5",{"Nome do vendedor, este campo é preenchido","automaticamente após selecionamos um","vendedor.   "},;
{"Nombre del vendedor. Este campo se completa","automaticamente despues de seleccionar un","vendedor.         "},;
{"Name of salesperson, this field is filled","automatically after a salesperson is selected.      "},.F.)

If !(FindFunction("ALIASINDIC") .And. AliasIndic("DW3"))
	Help(" ",1,"TMSA95001") //"Favor executar antes o programa compatibilizador de versao U_UPDTMS11"
	Return
EndIf
AjustaSX3()

AxCadastro('DW3',STR0001,,"TMSA950TudOk()") //"Filial de Negociacao por cliente"

RestArea(aAreaSM0)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA950Tud³ Autor ³Wellington A Santos    ³ Data ³ 07.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da Tela                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA950TudOk()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA950                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function TMSA950TudOk()

Local lRet    := .T.

Return( lRet )

/*ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX3    ³ Autor ³Katia           	³ Data ³31.05.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua ajuste no Dicionario de Dados.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA950                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/    
STATIC Function AjustaSX3()              

Local aArea 	:= GetArea()

SX3->(dbSetOrder(2))

If SX3->(MsSeek("DW3_CODCLI")) .And. AllTrim(SX3->X3_VALID) <> 'ExistCpo("SA1",M->DW3_CODCLI)'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCpo("SA1",M->DW3_CODCLI)'
	MsUnlock()
EndIf

If SX3->(MsSeek("DW3_LOJCLI")) .And. AllTrim(SX3->X3_VALID) <> 'ExistCpo("SA1",M->(DW3_CODCLI+DW3_LOJCLI))'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCpo("SA1",M->(DW3_CODCLI+DW3_LOJCLI))'
	MsUnlock()
EndIf

RestArea(aArea)

Return .T.
