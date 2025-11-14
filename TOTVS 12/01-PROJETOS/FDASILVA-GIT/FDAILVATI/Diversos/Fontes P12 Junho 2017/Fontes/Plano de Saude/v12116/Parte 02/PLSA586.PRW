#include "PLSMGER.CH"
#include "PLSA586.CH"
#include "PROTHEUS.CH"
#include "COLORS.CH"
#IFDEF TOP
       #include "TOPCONN.CH"
#ENDIF       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA586 ³ Autor ³ Daher		          ³ Data ³ 20.01.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Pacotes                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA586
LOCAL aAliasItem:= {}
LOCAL aChavCab  := {}
LOCAL aCondItem := {}
LOCAL aKeyItem  := {}
LOCAL aBox 		:= {}
LOCAL nI		:= 1                  
LOCAL aOrdens   := {}
LOCAL aBotao    := {}
LOCAL aMatCom	:= {}
LOCAL aTeste := {}
Local oPMile	:= Nil
PRIVATE aCols   := {}
PRIVATE aHeader := {}


AjustaHLP()
PL586CarCr()

aBox := RetSx3Box(X3CBox(Posicione('SX3' , 2 ,"BR8_TPPROC",'X3_CBOX')	),,,1)

For nI := 1 to Len(aBox)

	If !Empty(aBox[nI][1]) .and. aBox[nI][2] <> '6'

		aBotao := {}
		If aBox[nI][2] == '0' .And. FindFunction("PLSNEGCOM") 
			AaDd(aBotao,{ "NCO",{|| PLSNEGCOM('',M->BLE_CPADOC,M->BLE_CODOPC,'1',dDataBase,,,.F.,,,,,"BLE") },"Composição do procedimento","Negar Comp" } )
	    EndIf
	    
		aadd(aAliasItem,{"BLE",aBox[nI][3],,,,aClone(aBotao)})

		aadd(aKeyItem,"BLD->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO)+'"+aBox[nI][2]+"'")
		aadd(aCondItem,"BLE->(BLE_CODINT+BLE_CODPAD+BLE_CODPRO+BLE_TIPO)")
		aadd(aChavCab,{{"BLE_CODINT","M->BLD_CODINT"},{"BLE_CODPAD","M->BLD_CODPAD"},{"BLE_CODPRO","M->BLD_CODPRO"},{"BLE_TIPO","'"+aBox[nI][2]+"'"}})
		aadd(aOrdens,1)
		
	EndIf
	
Next

if FindFunction("PLSMILE")
	oPMile := PLSMILE():new('TESTE586',aTeste)
endIf

//Roberto - Adicionando aba de Procedimentos Relacionados   

aBotao := {}		
aadd(aAliasItem,{"BLE",STR0001,,,,aClone(aBotao)}) //Procedimentos Relacionados
aadd(aKeyItem,"BLD->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO)+'9'")
aadd(aCondItem,"BLE->(BLE_CODINT+BLE_CODPAD+BLE_CODPRO+BLE_TIPO)")
aadd(aChavCab,{{"BLE_CODINT","M->BLD_CODINT"},{"BLE_CODPAD","M->BLD_CODPAD"},{"BLE_CODPRO","M->BLD_CODPRO"},{"BLE_TIPO","'9'"}})
aadd(aOrdens,1)
//Fim da aba de Procedimentos Relacionados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta mestre detail
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
PlsCabItem("BLD"  ,"Pacotes",aAliasItem,aOrdens,aKeyItem,aCondItem,aChavCab,          ,         ,        ,          ,        ,    ,         ,       ,aBotao  ,     ,      ,         ,       ,aTeste   )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return
/*                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Pl586Valid ³ Autor ³ Daher				³ Data ³ 02.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de campos do pacote							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Pl586Valid(lHelp) 
LOCAL aArea     := GetArea()
LOCAL lRet 		:= .T.  
LOCAL nI        := 0
LOCAL nJ        := 0
LOCAL cReadVar	:= alltrim(ReadVar())
LOCAL cChave	:= ""  

Default lHelp   := .T. 

If cReadVar == "M->BLE_PRINCI"
	cChave := M->(BLE_CPADOC+BLE_CODOPC)
	For nJ := 1 to Len(aObjGd)
		For nI := 1 to Len(aObjGd[nJ]:aCols)
			If aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLE_ATIVO")]  == '1' .and. ;
			   aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLE_PRINCI")] == '1' .and. ;
			   aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLE_CPADOC")]+aObjGd[nJ]:aCols[nI][aObjGd[nJ]:FieldPos("BLE_CODOPC")] <> cChave .and. ;
			   M->BLE_PRINCI == '1'
			   lRet := .F.
			   Exit
			Endif
		Next 
	Next
	If !lRet .And. lHelp
		Help("",1,"PLSA586001")
	Endif
Endif

If lRet .And. (cReadVar == "M->BLD_CODPRO" .Or. cReadVar == "M->BLD_CODPAD")
	
	BLD->(dbSetOrder(1))//BLD_FILIAL, BLD_CODINT, BLD_CODPAD, BLD_CODPRO
	If BLD->(dbSeek(xFilial("BLD")+M->(BLD_CODINT+BLD_CODPAD+BLD_CODPRO)))
		lRet:=.F.
	Endif
	If !lRet .And. lHelp
		Help( ,, 'HELP',,"Procedimento principal ja existe em um pacote!", 1, 0)
	Endif
Endif                        

RestArea(aArea)

Return lRet 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL586CarCr ³ Autor ³ Daher		        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PL586CarCr()

PutHelp("PPLSA586001",{"Não foi possível incluir o registro.","",""},{},{},.f.)
PutHelp("SPLSA586001",{"Já existe um procedimento","principal cadastrado neste pacote.",""},{},{},.f.)

PutHelp("PPLSA586002",{"Não foi possível alterar a vigência.","",""},{},{},.f.)
PutHelp("SPLSA586002",{"Periodos de vigências de/até","incompativeis.",""},{},{},.f.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHLP ºAutor  ³Microsiga           º Data ³  06/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao criada para ajustar help de campos.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHLP()
Local aArea 	:= GetArea()
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp		:= ''

//HELP - BLE_CPADOC
aHelp := { "Indica o tipo de tabela a que se refere",;
           " o código da tabela padrão a ser",;
           " informado, para a composição do pacote."}

cHelp := "BLE_CPADOC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

RestArea(aArea)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PLS586BLE
Função para gravação dos dados da importação de pacote (Detalhe - Tabela BLE)
@author Oscar Zanin
@since 30/04/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS586BLE(aCorreto)

Local nJ	:= 0
Local lOk	:= .T.

BEGIN TRANSACTION

BLE->(DbSelectArea("BLE"))
BLE->(DbSetOrder(1)) //BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO+BLE_TIPO+BLE_CPADOC+BLE_CODOPC

For nJ := 1 To Len(aCorreto)
	
	lOk := .T. //Inicializa a cada ciclo
	
	//Verifica se o procedimento já foi informado para o pacote. Os Space(TamSX3(...)) são para completar os espaços em branco, sem eles a busca não encontra nada.
	If BLE->(MsSeek(aCorreto[nJ][10]+aCorreto[nJ][11]+aCorreto[nJ][13]+aCorreto[nJ][12]+Space(TamSX3("BLE_CODPRO")[1]-Len(aCorreto[nJ][12]))+aCorreto[nJ][1]+aCorreto[nJ][9]+aCorreto[nJ][2]+Space(TamSX3("BLE_CODOPC")[1]-Len(aCorreto[nJ][2]))))
		lOk := .F.
	EndIf
	
	//Grava somente procedimentos novos
	If lOk	
		BLE->(RecLock("BLE", .T.))
			BLE->BLE_TIPO   := aCorreto[nJ][1] 
			BLE->BLE_CODOPC := aCorreto[nJ][2]+Space(TamSX3("BLE_CODOPC")[1]-Len(aCorreto[nJ][2])) //Completa os espaços em branco do campo
			BLE->BLE_ATIVO  := aCorreto[nJ][3]
			BLE->BLE_VALCH  := aCorreto[nJ][4]
			BLE->BLE_VALFIX := aCorreto[nJ][5]
			BLE->BLE_PRINCI := aCorreto[nJ][6]
			BLE->BLE_VIGDE  := aCorreto[nJ][7]
			BLE->BLE_VIGATE := aCorreto[nJ][8]
			BLE->BLE_CPADOC := aCorreto[nJ][9] 
			BLE->BLE_FILIAL := aCorreto[nJ][10] 
			BLE->BLE_CODINT := aCorreto[nJ][11]
			BLE->BLE_CODPRO := aCorreto[nJ][12]+Space(TamSX3("BLE_CODPRO")[1]-Len(aCorreto[nJ][12])) //Completa os espaços em branco do campo
			BLE->BLE_CODPAD := aCorreto[nJ][13]
		BLE->(MsUnlock())
	EndIf
	
Next

BLE->(DbCloseArea())

END TRANSACTION

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PLS586BLD
Função para gravação dos dados da importação de pacote (Cabeçalho - Tabela BLD)
@author Oscar Zanin
@since 30/04/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS586BLD(aCorreto)

Local nJ := 0

BEGIN TRANSACTION

BLD->(DbSelectArea("BLD"))
BLD->(DbSetOrder(1))

For nJ := 1 To Len(aCorreto)
	//Grava somente os novos pacotes
	If !(BLD->(MsSeek(aCorreto[nJ][1]+aCorreto[nJ][3]+aCorreto[nJ][5]+aCorreto[nJ][4])))
		BLD->(RecLock("BLD", .T.))
			BLD->BLD_FILIAL := aCorreto[nJ][1]
			BLD->BLD_DESPRO := aCorreto[nJ][2]
			BLD->BLD_CODINT := aCorreto[nJ][3]
			BLD->BLD_CODPRO := aCorreto[nJ][4]+Space(TamSX3("BLE_CODPRO")[1]-Len(aCorreto[nJ][4])) //Completa os espaços em branco do campo
			BLD->BLD_CODPAD := aCorreto[nJ][5]
		BLD->(MsUnlock())
	EndIf
Next

BLD->(DbCloseArea())

END TRANSACTION
Return

