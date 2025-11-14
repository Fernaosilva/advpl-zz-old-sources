#INCLUDE "TMKA280A.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTk280TLC01บAutor  ณArmando M. Tessaroliบ Data ณ  16/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPainel de Pendencias Agendadas                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoExplorer - Objeto que contem todos os paineis do pre aten- บฑฑ
ฑฑบ          ณ            dimento.                                        บฑฑ
ฑฑบ          ณnPanel    - numero do painel que esta sendo montado.        บฑฑ
ฑฑบ          ณaPanels   - Todos objetos de todos paineis.                 บฑฑ
ฑฑบ          ณaMemory   - Vaiaveis de memoria utilizada pelas MSMGET.     บฑฑ
ฑฑบ          ณcOperador - Codigo do operador que esta trabalhando.        บฑฑ
ฑฑบ          ณaRegCobr  - Array que contem as regras de cobranca.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Tk280TLC01(oExplorer,nPanel,aPanels,aMemory,cOperador,aRegCobr)

// Definicao de variaveis de manipulacao
Local nRow		:= Int((oExplorer:aPanel[nPanel]:nHeight * .97) / 2)
Local nCol		:= Int((oExplorer:aPanel[nPanel]:nWidth * .985) / 2)
Local aAgenda	:= {}
Local aFollow	:= {}

// Definicao de variaveis para objetos
Local oFonte
Local oSay1
Local oSay2
Local oSay3
Local oLbx
Local oBmp1
Local oBmp2
Local oBmp3
Local oBmp4
Local oFlw01
Local oFlw02
Local oFlw03
Local oFlw04
                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa informacoes do painel de Follow-Up               ณ 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aFollow,{Padr(STR0009,10)+": "	,oFlw01})  //"Contato "
Aadd(aFollow,{Padr(STR0018,10)+": "	,oFlw02})  //"Endere็o "
Aadd(aFollow,{Padr(STR0019,10)+": "	,oFlw03})  //"Cidade"
Aadd(aFollow,{Padr(STR0020,10)+": "	,oFlw04})  //"Telefone "

DEFINE FONT oFonte NAME "Arial" SIZE 0,14 BOLD

// Cria o grupo e um tํtulo para apresentar os ATENDIMENTOS AGENDADOS.
@ (nRow*.010), (nCol*.010) TO (nRow*.77), nCol OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.015), (nCol*.020) SAY oSay1 PROMPT STR0005 FONT oFonte COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// " Pend๊ncias Agendadas para Hoje"
oSay1:lTransparent := .F.
oSay1:nHeight := 14
oSay1:nWidth  := (Len(STR0005) * 6.2) //" Pend๊ncias Agendadas para Hoje"

// Cria o objeto que contara os atendimentos agendados.
@ (nRow*.05),(nCol*.02) LISTBOX oLbx FIELDS;
HEADER	"",;
		STR0006,; //"Cliente"
		STR0007,; //"Loja"
		STR0008,; //"Razใo Social"
		STR0009,; //"Contato"
		STR0010,; //"Nome"
		STR0011,; //"Cobran็a"
		STR0012,; //"Retorno"
		STR0013; //"Hora"
SIZE (nCol*.97), (nRow*.70) NOSCROLL OF oExplorer:GetPanel(nPanel) PIXEL
Aadd(aPanels, {oLbx, "AOBJ01", .F.} )

oLbx:aColSizes := {8,25,15,130,25,130,30,30,20}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta o metodo do botao de atualizacao dos dados do objeto oLbxณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Tk280SU4(@aAgenda,cOperador,aRegCobr)
oLbx:SetArray(aAgenda)
oLbx:bLine:={||{	aAgenda[oLbx:nAt,1],;
					aAgenda[oLbx:nAt,2],;
					aAgenda[oLbx:nAt,3],;
					aAgenda[oLbx:nAt,4],;
					aAgenda[oLbx:nAt,5],;
					aAgenda[oLbx:nAt,6],;
					aAgenda[oLbx:nAt,7],;
					aAgenda[oLbx:nAt,8],;
					aAgenda[oLbx:nAt,9],;
					aAgenda[oLbx:nAt,10],;
					aAgenda[oLbx:nAt,11],;
					aAgenda[oLbx:nAt,12];
					}}
oLbx:nAt := 1

// Cria um grupo Barra de Status e um rotulo para este grupo
@ (nRow*.780), (nCol*.010) TO nRow, nCol OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.780), (nCol*.020) SAY oSay2 PROMPT STR0014 FONT oFonte COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// " Barra de Status"
oSay2:lTransparent := .F.
oSay2:nHeight := 14
oSay2:nWidth  := (Len(STR0014) * 6.2) //" Barra de Status"

// Monta um sub grupo dentro de Barra de Status e um titulo para este grupo.
@ (nRow*.820), (nCol*.300) TO (nRow*.98), (nCol*.98) OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.820), (nCol*.340) SAY oSay3 PROMPT STR0015 FONT oFonte COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// " Follow-up de Cobran็a" 
oSay3:lTransparent := .F.
oSay3:nHeight := 14
oSay3:nWidth  := (Len(STR0015) * 6.2) //" Follow-up de Cobran็a" 

// Mostra os dados do contato
DEFINE FONT oFonte  NAME "Arial" SIZE 0,14 BOLD
@ (nRow*.850), (nCol*.320) SAY aFollow[01,02] PROMPT aFollow[01,01] OF oExplorer:GetPanel(nPanel) FONT oFonte PIXEL COLOR CLR_BLUE SIZE 250,10
@ (nRow*.880), (nCol*.320) SAY aFollow[02,02] PROMPT aFollow[02,01] OF oExplorer:GetPanel(nPanel) FONT oFonte PIXEL COLOR CLR_BLUE SIZE 250,10 
@ (nRow*.910), (nCol*.320) SAY aFollow[03,02] PROMPT aFollow[03,01] OF oExplorer:GetPanel(nPanel) FONT oFonte PIXEL COLOR CLR_BLUE SIZE 250,10 
@ (nRow*.940), (nCol*.320) SAY aFollow[04,02] PROMPT aFollow[04,01] OF oExplorer:GetPanel(nPanel) FONT oFonte PIXEL COLOR CLR_BLUE SIZE 250,10 

Aadd(aPanels, {aFollow[01,02], "AOBJ02", .F.} )
// Trata a acao na mudanca da linha das pendencias agendadas.  
oLbx:bChange := {||Tk280Follow(aFollow,Eval(oLbx:bLine)[5],Eval(oLbx:bLine)[11],oExplorer:GetPanel(nPanel)),; 
					aPanels[Ascan(aPanels, {|x| x[2]=="BOBJ01"} )][3] := .F.,;
					aPanels[Ascan(aPanels, {|x| x[2]=="COBJ01"} )][3] := .F.,;
					aPanels[Ascan(aPanels, {|x| x[2]=="DOBJ01"} )][3] := .F.;
					}

// Monta o conteudo da LEGENDA
@ (nRow*.820), (nCol*.030) BITMAP oBmp1 RESOURCE "BR_CINZA" NO BORDER SIZE (nCol*.02), (nRow*.025) ADJUST OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.820), (nCol*.065) SAY STR0001 COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// "Novo Pr้-Atendimento"

@ (nRow*.860), (nCol*.030) BITMAP oBmp2 RESOURCE "BR_AZUL" NO BORDER SIZE (nCol*.02), (nRow*.025) ADJUST OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.860), (nCol*.065) SAY "Pend๊ncia Reagendada" COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// "Pend๊ncia Reagendada" STR0002

@ (nRow*.900), (nCol*.030) BITMAP oBmp3 RESOURCE "BR_VERDE" NO BORDER SIZE (nCol*.02), (nRow*.025) ADJUST OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.900), (nCol*.065) SAY STR0003 COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// "Disponํvel para Contato"

@ (nRow*.940), (nCol*.030) BITMAP oBmp4 RESOURCE "BR_VERMELHO" NO BORDER SIZE (nCol*.02), (nRow*.025) ADJUST OF oExplorer:GetPanel(nPanel) PIXEL
@ (nRow*.940), (nCol*.065) SAY STR0004 COLORS CLR_BLACK, CLR_WHITE OF oExplorer:GetPanel(nPanel) PIXEL		// "Contato jแ realizado" 

Return(.T.)        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัอออออออออออออออออออหออออัอออออออออออปฑฑ
ฑฑบPrograma  ณTk280Follow    บAutor  ณAndrea Farias      บDataณ03/08/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯอออออออออออออออออออสออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza painel de Follow-Up  com os dados do contato.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1: Array com os dados do contato.                       บฑฑ
ฑฑบ          ณExpC1: Codigo do contato.                                   บฑฑ 
ฑฑบ          ณExpC1: Codigo da lista pendente.                            บฑฑ 
ฑฑบ          ณExpO1: Objeto do painel de Follow-up.                       บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CALL CENTER - TELECOBRANCA.                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Tk280Follow(aFollow,cContato,cLista,oPFollow)

Local aArea	:=GetArea()    	//Salva a area atual
Local nI	:= 0 			//Contador para FOR
Local cTel	:= ""			//Telefone do contato que foi indicado para retornar a ligacao
Local cDDD	:= ""			//DDD do Contato

If !Empty(cLista) .AND. !Empty(cContato)
	DbSelectArea("SU4")
	DbSetOrder(1)
	MsSeek(xFilial("SU4")+cLista)

	DbSelectArea("SU5")
	DbSetOrder(1)
	
	If MsSeek(xFilial("SU5")+cContato) 
		cDDD:= 	SU5->U5_DDD 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida o tipo de telefone para contato.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Do Case
			Case SU4->U4_TIPOTEL == "1" // Residencial
				cTel:= SU5->U5_FONE
			Case SU4->U4_TIPOTEL == "2" // Celular
				cTel:= SU5->U5_CELULAR
			Case SU4->U4_TIPOTEL == "3" // Fax
				cTel:= SU5->U5_FAX
			Case SU4->U4_TIPOTEL == "4" // Comercial 1
				cTel:= SU5->U5_FCOM1
			Case SU4->U4_TIPOTEL == "5" // Comercial 2
				cTel:= SU5->U5_FCOM2
		EndCase
		
		aFollow[01,1]:=Padr(STR0009,10)+": "+ SU5->U5_CONTAT //"Contato "
		aFollow[02,1]:=Padr(STR0018,10)+": "+ SU5->U5_END 	//"Endere็o "
		aFollow[03,1]:=Padr(STR0019,10)+": "+ Alltrim(SU5->U5_MUN) + "  -  " + SU5->U5_EST 	//"Cidade - Estado "
		aFollow[04,1]:=Padr(STR0020,10)+": "+ cDDD + cTel		 	//"Telefone "
	
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณInicializa informacoes do painel de Follow-upณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aFollow[01,1]:=Padr(STR0009,10)+": "	//"Contato"
		aFollow[02,1]:=Padr(STR0018,10)+": "	//"Endere็o"
		aFollow[03,1]:=Padr(STR0019,10)+": "	//"Cidade - Estado"
		aFollow[04,1]:=Padr(STR0020,10)+": "	//"Telefone"
		
	EndIf	
		
	For nI := 1 To Len(aFollow)
		aFollow[nI][2]:Refresh() 
	Next x
	
	oPFollow:Refresh()

Endif

RestArea(aArea)

Return Nil 
