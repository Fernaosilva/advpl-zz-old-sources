// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 3     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

//#include "VEIXA035.CH"
#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXA035 ³ Autor ³ Luis Delorme                      ³ Data ³ 06/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pagamento de Veiculos Usados em Garantia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIXA035()

//variaveis controle de janela																	
Local aObjects := {} , aPosObj := {} , aInfo := {} //aPosObjApon := {} , "
Local aSizeAut := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)		
Local nCntFor  := 0 
Local cCor     := ""
Local nTam     := 0
Local cOpcFab  := ""
Private aAcesso  := {}
Private oTik      := LoadBitmap( GetResources(), "LBTIK" )
Private oNo       := LoadBitmap( GetResources(), "LBNO" )
Private oVerde    := LoadBitmap( GetResources() , "BR_VERDE" ) 	
Private oAmarelo  := LoadBitmap( GetResources() , "BR_AMARELO" )  
Private oVermelho := LoadBitmap( GetResources() , "BR_VERMELHO" ) 
Private oPreto    := LoadBitmap( GetResources() , "BR_PRETO" )   	
Private nLimite := 0
Private nUtilizado := 0
Private nAUtilizar := 0
Private nSelecionados := 0
Private aNewBot := { ;
{"PEDIDO",    {|| Pergunte(cPerg,.T. ),VA035MONTA(),VA035TOTAL()   }, "Parâmetros" },;
{"ROTEIRO",    {|| VA035REL(1)  }, "Rel.Empenh." },;
{"OMSDIVIDE",  {|| VA035REL(2)  }, "Rel.Subst." } }

Private cPerg := "VXA035"
CriaSX1()
Pergunte(cPerg,.f.)
//
// verifica os veículos em garantia que foram vendidos
//
VA035MONTA(1)
// Configura os tamanhos dos objetos													  		
aObjects := {}
AAdd( aObjects, { 1, 10, .T. , .T. } ) // Listbox 
AAdd( aObjects, { 1, 60, .T. , .f. } ) // Legenda
//
aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
//
aPosObj := MsObjSize (aInfo, aObjects,.F.)    
//
VA035TOTAL(1)
//
DEFINE MSDIALOG oUsaGar TITLE OemToAnsi("Pagamento de Veiculos Usados em Garantia") From aSizeAut[7],000 TO aSizeAut[6]-5,aSizeAut[5] of oMainWnd STYLE DS_MODALFRAME PIXEL

	@ aPosObj[1,1]+003,aPosObj[1,2] LISTBOX oLbAce FIELDS HEADER "","","Marca","Modelo","Chassi","Valor","Data Subs" ;
	COLSIZES 10,10,30,180,60,50,40 SIZE aPosObj[1,4]-1,aPosObj[1,3]-7 OF oUsaGar PIXEL ;
	ON DBLCLICK ( VA035DBLCK(oLbAce:nAt), oLbAce:Refresh() ) PIXEL

	oLbAce:SetArray(aAcesso)
	oLbAce:bLine := { || { 		IIF(aAcesso[oLbAce:nAt,07],oTik,oNo),;
								IIf(aAcesso[oLbAce:nAt,01]=="1",oVerde,IIf(aAcesso[oLbAce:nAt,01]=="2",oAmarelo,IIf(aAcesso[oLbAce:nAt,01]=="3",oVermelho,oPreto))) ,;
								aAcesso[oLbAce:nAt,02] ,;
								aAcesso[oLbAce:nAt,06] ,;								
								aAcesso[oLbAce:nAt,03] ,;
								FG_AlinVlrs(Transform(aAcesso[oLbAce:nAt,04],"99,999,999.99")),;
								dtoc(stod(aAcesso[oLbAce:nAt,05])) }}
	n13 := aPosObj[1,4] / 3
	@ aPosObj[2,1]+019,20 BITMAP oxBran RESOURCE "BR_VERDE" OF oUsaGar NOBORDER SIZE 10,10 when .f. PIXEL
	@ aPosObj[2,1]+019,30 SAY "Da Concessionaria" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE // Opcionais do Modelo
	@ aPosObj[2,1]+029,20 BITMAP oxAzul RESOURCE "BR_AMARELO" OF oUsaGar NOBORDER SIZE 10,10 when .f. PIXEL
	@ aPosObj[2,1]+029,30 SAY "Enviados a Montadora" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE // Opcionais do Veiculo
	@ aPosObj[2,1]+039,20 BITMAP oxBran RESOURCE "BR_VERMELHO" OF oUsaGar NOBORDER SIZE 10,10 when .f. PIXEL
	@ aPosObj[2,1]+039,30 SAY "Enviados a Montadora (vendidos)" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE // Opcionais do Modelo
	@ aPosObj[2,1]+049,20 BITMAP oxAzul RESOURCE "BR_PRETO" OF oUsaGar NOBORDER SIZE 10,10 when .f. PIXEL
	@ aPosObj[2,1]+049,30 SAY "Enviados a Montadora (substituidos)" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE // Opcionais do Veiculo
    //
	@ aPosObj[2,1]+019,n13 SAY "Limite" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE
	@ aPosObj[2,1]+019,n13+50 MSGET oLimite  VAR nLimite PICTURE "@E 999,999,999.99" SIZE 100,08 OF oUsaGar PIXEL WHEN .f.
	@ aPosObj[2,1]+029,n13 SAY "Utilizado" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE
	@ aPosObj[2,1]+029,n13+50 MSGET oUtiliza VAR nUtilizado PICTURE "@E 999,999,999.99" SIZE 100,08 OF oUsaGar PIXEL WHEN .f.
	@ aPosObj[2,1]+039,n13 SAY "A utilizar" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE
	@ aPosObj[2,1]+039,n13+50 MSGET oAUtiliz VAR nAUtilizar PICTURE "@E 999,999,999.99" SIZE 100,08 OF oUsaGar PIXEL WHEN .f.
	@ aPosObj[2,1]+049,n13 SAY "Selecionados" SIZE 150,8 OF oUsaGar PIXEL COLOR CLR_BLUE
	@ aPosObj[2,1]+049,n13+50 MSGET oSelecio VAR nSelecionados PICTURE "@E 999,999,999.99" SIZE 100,08 OF oUsaGar PIXEL WHEN .f.
    //
    @ aPosObj[2,1]+019,2*n13 BUTTON oEmpenha  PROMPT OemToAnsi("Empenhar") OF oUsaGar SIZE 100,10 PIXEL  ACTION (VA035BTNCK(1))
	@ aPosObj[2,1]+029,2*n13 BUTTON oCanEmpenho  PROMPT OemToAnsi("Cancelar Empenho") OF oUsaGar SIZE 100,10 PIXEL  ACTION (VA035BTNCK(2))	
	@ aPosObj[2,1]+039,2*n13 BUTTON oSubstituir  PROMPT OemToAnsi("Substituir") OF oUsaGar SIZE 100,10 PIXEL  ACTION (VA035BTNCK(3))	
	

ACTIVATE MSDIALOG oUsaGar CENTER ON INIT  EnchoiceBar(oUsaGar,{ || nOpca := 1, oUsaGar:End()}  ,  {|| nOpca := 2, oUsaGar:End() } ,,aNewBot) 

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXA035 ³ Autor ³ Luis Delorme                      ³ Data ³ 06/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pagamento de Veiculos Usados em Garantia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VA035DBLCK(nLin)
aAcesso[nLin,7] :=  !aAcesso[nLin,7]
VA035TOTAL()
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXA035 ³ Autor ³ Luis Delorme                      ³ Data ³ 06/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pagamento de Veiculos Usados em Garantia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VA035BTNCK(nOpcao)
Local ni
//
DBSelectArea("VV1")
DBSetOrder(2)
//
if nOpcao == 1 // Empenha
	//verifica se todos são tipo 1
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7] .and. aAcesso[ni,1] != '1'
			MsgStop("Para a opção de empenho apenas veículos 'Da concessionária' devem estar selecionados.","Atencao")
			return
		endif
	next
	//
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7]
			DBSeek(xFilial("VV1")+aAcesso[ni,3])
			reclock("VV1",.f.)
			VV1->VV1_DONOVU := "2"
			msunlock()
			aAcesso[ni,1] := "2"			
		endif
	next
	//
elseif nOpcao == 2 // Empenha
	//verifica se todos são tipo 2
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7] .and. aAcesso[ni,1] != '2'
			MsgStop("Para a opção de cancelamento de empenho apenas veículos 'Da montadora' devem estar selecionados.","Atencao")
			return
		endif
	next
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7]
			DBSeek(xFilial("VV1")+aAcesso[ni,3])
			reclock("VV1",.f.)
			VV1->VV1_DONOVU := "1"
			msunlock()
			aAcesso[ni,1] := "1"			
		endif
	next
else
	//verifica se todos são tipo 3
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7] .and. aAcesso[ni,1] != '3'
			MsgStop("Para a opção de substituição de empenho apenas veículos 'Da montadora (vendidos)' devem estar selecionados.","Atencao")
			return
		endif
	next
	if !MsgYesNo("A operação de substituição não poderá ser desfeita por essa rotina futuramente. Deseja substituir os veículos selecionados?","Atenção") 
		return
	endif
	for ni := 1 to len(aAcesso)
		if aAcesso[ni,7]
			DBSeek(xFilial("VV1")+aAcesso[ni,3])
			reclock("VV1",.f.)
			VV1->VV1_DONOVU := "4"
			VV1->VV1_DTSUBS := ddatabase
			msunlock()
			aAcesso[ni,1] := "4"			
			aAcesso[ni,5] := dtos(ddatabase)
		endif
	next
endif
//
oLbAce:bLine := { || { 		IIF(aAcesso[oLbAce:nAt,07],oTik,oNo),;
							IIf(aAcesso[oLbAce:nAt,01]=="1",oVerde,IIf(aAcesso[oLbAce:nAt,01]=="2",oAmarelo,IIf(aAcesso[oLbAce:nAt,01]=="3",oVermelho,oPreto))) ,;
							aAcesso[oLbAce:nAt,02] ,;
							aAcesso[oLbAce:nAt,06] ,;								
							aAcesso[oLbAce:nAt,03] ,;
							FG_AlinVlrs(Transform(aAcesso[oLbAce:nAt,04],"99,999,999.99")),;
							dtoc(stod(aAcesso[oLbAce:nAt,05])) }} 
oLbAce:Refresh() 
//
VA035TOTAL()
//
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXA035 ³ Autor ³ Luis Delorme                      ³ Data ³ 06/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pagamento de Veiculos Usados em Garantia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VA035TOTAL(nTipo)
Local ni
Default nTipo := 0
//
nLimite := 0
nUtilizado := 0
nAUtilizar := 0
nSelecionados := 0
//
for ni := 1 to len(aAcesso)
	if aAcesso[ni,7]
		nSelecionados += aAcesso[ni,04]
	endif
next
//
cQryAl001 := GetNextAlias()
cQuery := "SELECT SUM(VV1_SUGVDA) SOMA  FROM "+RetSqlName("VV1")
cQuery += " WHERE VV1_FILIAL ='"+xFilial("VV1")+"' AND"	
cQuery += " VV1_DONOVU ='2' AND"					
cQuery += " D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. ) 
//
nUtilizado := (cQryAl001)->(SOMA)

(cQryAl001)->(dbCloseArea())
//
DBSelectArea("VE4")
DBSetOrder(1)
DBSeek(xFilial("VE4")+MV_PAR01)
nLimite := VE4->VE4_LIMGAR
nAUtilizar := nLimite - nUtilizado
//
if nTipo == 0
	oLimite:Refresh()
	oUtiliza:Refresh()
	oAUtiliz:Refresh()
	oSelecio:Refresh()
endif
	
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXA035 ³ Autor ³ Luis Delorme                      ³ Data ³ 06/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pagamento de Veiculos Usados em Garantia                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VA035MONTA(nTipo)
Default nTipo := 0
aAcesso  := {}
cQryAl001 := GetNextAlias()
cQuery := "SELECT R_E_C_N_O_ RECVV1 FROM " + RetSqlName("VV1")
cQuery += " WHERE VV1_FILIAL ='" + xFilial("VV1") + "' AND"					
cQuery += " VV1_DONOVU = '2' AND"
cQuery += " VV1_SITVEI ='1' AND VV1_ESTVEI ='1' AND"
cQuery += " D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. ) 
//
DBSelectArea("VV1")
while !(cQryAl001)->(eof())
	DBGoTo((cQryAl001)->(RECVV1))
	reclock("VV1",.f.)
	VV1->VV1_DONOVU := "3"
	msunlock()
	(cQryAl001)->(DBSkip())
enddo
(cQryAl001)->(dbCloseArea())
//
cQryAl001 := GetNextAlias()
//
cQuery := "SELECT * FROM " + RetSqlName("VV1")+" VV1, "+ RetSqlName("VV2")+" VV2"
cQuery += " WHERE VV1_FILIAL ='" + xFilial("VV1") + "' AND"					
cQuery += " VV1_MODVEI = VV2_MODVEI AND VV1_CODMAR = VV2_CODMAR AND"
cQuery += " (  (VV1_SITVEI ='0' AND VV1_ESTVEI ='1') OR"
cQuery += "    VV1_DONOVU='3' OR"
cQuery += "    ( VV1_DONOVU='4' AND VV1_DTSUBS >= '" + dtos(MV_PAR03) +"' AND VV1_DTSUBS <= '" + dtos(MV_PAR04) +"') )  AND"
if MV_PAR02 == 1
	cQuery += " VV1_DONOVU='1' AND"
elseif MV_PAR02 == 2
	cQuery += " VV1_DONOVU='2' AND"
elseif MV_PAR02 == 3
	cQuery += " VV1_DONOVU='3' AND"
elseif MV_PAR02 == 4
	cQuery += " VV1_DONOVU='4' AND"
endif
cQuery += " VV1.D_E_L_E_T_=' ' AND VV2.D_E_L_E_T_=' ' "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. ) 
while !(cQryAl001)->(eof())
	aAdd(aAcesso,{(cQryAl001)->(VV1_DONOVU),(cQryAl001)->(VV1_CODMAR),(cQryAl001)->(VV1_CHASSI),(cQryAl001)->(VV1_SUGVDA),(cQryAl001)->(VV1_DTSUBS),Alltrim((cQryAl001)->(VV2_MODVEI))+"-"+(cQryAl001)->(VV2_DESMOD),.f.})
	(cQryAl001)->(DBSkip())
enddo
(cQryAl001)->(dbCloseArea())
//
If Len(aAcesso) <= 0
	aAdd(aAcesso, {	"" , "" , "" , 0,"","",.f. } )
EndIf
aSort(aAcesso,,,{|x,y| x[2]+x[3] < y[2]+y[3] })

if nTipo == 0
	oLbAce:SetArray(aAcesso)
	oLbAce:bLine := { || { 		IIF(aAcesso[oLbAce:nAt,07],oTik,oNo),;
								IIf(aAcesso[oLbAce:nAt,01]=="1",oVerde,IIf(aAcesso[oLbAce:nAt,01]=="2",oAmarelo,IIf(aAcesso[oLbAce:nAt,01]=="3",oVermelho,oPreto))) ,;
								aAcesso[oLbAce:nAt,02] ,;
								aAcesso[oLbAce:nAt,06] ,;								
								aAcesso[oLbAce:nAt,03] ,;
								FG_AlinVlrs(Transform(aAcesso[oLbAce:nAt,04],"99,999,999.99")),;
								dtoc(stod(aAcesso[oLbAce:nAt,05])) }} 
	oLbAce:nAt := 1
	oLbAce:Refresh() 
endif

	
return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | CriaSx1    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Montagem da Pergunte                                         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function CriaSx1()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}
/*
Característica do vetor p/ utilização da função SX1
---------------------------------------------------
[n,1] --> texto da pergunta
[n,2] --> tipo do dado
[n,3] --> tamanho
[n,4] --> decimal
[n,5] --> objeto G=get ou C=choice
[n,6] --> validacao
[n,7] --> F3
[n,8] --> definicao 1
[n,9] --> definicao 2
[n,10] -> definicao 3
[n,11] -> definicao 4
[n,12] -> definicao 5
*/
AADD(aP,{"Marca              ?","C",TamSX3("VE1_CODMAR")[1],0,"G","","VE1","","","","",""})
AADD(aP,{"Status             ?","N", 1,                     0,"C","","",   "Concessionária","Env.a Montadora","Env.Mont.(vend)","Substituidos","Todos"})
AADD(aP,{"Data Subst.Inicial ?","D", 8,                     0,"G","","",   "",          "",            "","",""})
AADD(aP,{"Data Subst.Final   ?","D", 8,                     0,"G","","",   "",          "",            "","",""})

//
aHelp :=  { "","","",""  }
//
For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	//
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i
//
Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡„o    | CriaSx1    | Autor |  Luis Delorme         | Data | 17/04/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡„o | Montagem da Pergunte                                         |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/

Function VA035REL(nTipo)

Local cDesc1	 := ""
Local cDesc2	 := ""                
Local cDesc3	 := ""
Local cAlias	 := "SF2"                        
Private nLin 	 := 1
Private aReturn := { "Zebrado", 1,"Administração", 2, 2, 1, "",1 } //"Zebrado # Administracao
Private cTamanho:= "P"          // P/M/G
Private Limite  := 80           // 80/132/220
Private aOrdem  := {}          // Ordem do Relatorio
Private nCaracter:=15
Private cTitulo := IIF(nTipo==1,"Veículos empenhados na Montadora","Veículos substituídos no Período " + dtoc(MV_PAR03)+" ate "+dtoc(MV_PAR04))
Private cNomProg:= "VEIXA035"
Private cNomeRel:= "VEIXA035"
Private cabec1  := "" 
Private cabec2  := "" 
Private nLastKey:= 0                       

cNomeRel := SetPrint(cAlias,cNomeRel,NIL,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho)
If nLastKey == 27
	Return
EndIf     


SetDefault(aReturn,cAlias)
RptStatus( { |lEnd| FS_RELATO(@lEnd,cNomeRel,cAlias,nTipo) } , cTitulo )
If aReturn[5] == 1
   OurSpool( cNomeRel )
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpOR490  ºAutor  ³Andre Luis Almeida  º Data ³  02/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡ao ³ Impressao Relatorio de Pos-Venda - SCANIA                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_RELATO(lEnd,wNRel,cAlias,nTipo)
Local nCntFor
Private nLin := 1
Private cString:= "VV1"
Private cTamanho:= "M"           // P/M/G
Private Li     := 132
Private m_Pag	:= 1
Private lAbortPrint := .f.
Private aRet 	:= {}

Set Printer to &cNomeRel
Set Printer On
Set Device  to Printer

SetRegua(13)

IncRegua()


nLin := cabec(cTitulo,cabec1,cabec2,cNomProg,ctamanho,nCaracter) + 1      
@ nLin++ , 00 psay 	"Marca/Modelo                              Chassi                     Valor Veiculo      Dt.Subst"

nLin+=2

for nCntFor := 1 to Len(aAcesso)
	if nLin > 55
		nLin := cabec(cTitulo,cabec1,cabec2,cNomProg,ctamanho,nCaracter) + 1
		nLin +=2
		@ nLin++ , 00 psay 	"Marca/Modelo                              Chassi                     Valor Veiculo      Dt.Subst"
	endif
	if (nTipo == 1 .and. aAcesso[nCntFor,1] == "2") .or. (nTipo == 2 .and. aAcesso[nCntFor,1] == "4")
		@ nLin++ , 00 psay aAcesso[nCntFor,02]+" "+aAcesso[nCntFor,06]+" "+aAcesso[nCntFor,03]+" "+Transform(aAcesso[nCntFor,04], "@E 999,999,999.99")+"      "+dtoc(stod(aAcesso[nCntFor,05]))
	endif
next

IncRegua()


Ms_Flush()
Set Printer to
Set Device  to Screen              
Return