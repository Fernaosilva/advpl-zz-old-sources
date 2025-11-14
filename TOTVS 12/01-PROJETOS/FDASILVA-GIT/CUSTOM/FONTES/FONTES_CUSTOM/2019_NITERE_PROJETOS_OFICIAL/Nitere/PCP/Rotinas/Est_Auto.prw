#INCLUDE "rwmake.ch"
#include 'Protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO10    º Autor ³ AP6 IDE            º Data ³  21/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Est_Auto()
// Defina aqui os Botoes da sua EnchoiceBar
// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
Local aButtons		:= {}

local lCond			:= .t.
local lExec			:= .f.
local cHora			:= substr(time(),1,5)
local cNumSeq		:= ''

Static oDlg
Static oButton1
Static oButton2
Static oFont1 		:= TFont():New("MS Sans Serif",,056,,.F.,,,,,.F.,.F.)
Static oFont2 		:= TFont():New("MS Sans Serif",,020,,.T.,,,,,.F.,.F.)
Static oFont3 		:= TFont():New("MS Sans Serif",,032,,.F.,,,,,.F.,.F.)
Static oGet1
Static nGet1 		:= 0
Static oGroup1   

private _Mata250	:= {}
private oSay1
private cNumero		:= ''
private oSay2
private cMSG		:= ''
private oGridCole
private lmsErroAuto	:= .f.

Private dDataFec:=If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))

aColsEx	:= {}

//Aadd(aButtons,{"PRINT02", {|| u_Impr_Cole(cNumero)}, "Imprimir"})

DEFINE MSDIALOG oDlg TITLE "Estorno de Produção" FROM 180,404 TO 667,873 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 039,011 MSGET oGet1 VAR nGet1 SIZE 152, 014 picture '9999999999' Valid(Coleta()) COLOR CLR_BLACK FONT oFont2 PIXEL OF oDlg
	@ 039,165 Say oSay1 PROMPT cNumero SIZE 074, 028 FONT oFont1 COLOR CLR_RED PIXEL OF oDlg
	@ 227,001 Say oSay2 PROMPT cMSG SIZE 240, 019 FONT oFont3 COLOR CLR_RED PIXEL OF oDlg
	// Chamadas das GetDados do Sistema
    Grid_Est()
    
    oGet1:SetFocus()

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||lExec := .t., oDlg:End()},{||lExec := .f. , oDlg:End()},,aButtons)

if lExec .and. len(aColsEx) >= 1

	FOR T:= 1 to len(aColsEx)
		//
		//  posiciona a ordem de producao para excluir
		//
		dbselectarea('SD3')
		//aAreaSD3	:= getarea()
		DBORDERNICKNAME('IDX_NUMSER') // filial + Num. serie
		if !dbseek(xfilial('SD3')+str(aColsEx[t,2],8))
			msgalert('Numero de serie : '+str(aColsEx[t,2],8)+' não localizado !')
			return
		endif
		//
		//
		cNumSeq		:= sd3->d3_numseq
		//
		//
		//Pegar dados da OP e Confeccionar o vetor a ser utilizado na funcao Estorna_OP()
		//...Dados para Estorna da Producao da OP...
		//{"D3_TM"       ,"301"						       ,NIL},;
		_aMata250	:={}
		_aMata250	:={	{"D3_NUMSEQ" 	,cNumSeq 	,NIL},; 
		                {"INDEX" 		,4			,NIL}}
		//
		//
		//
		lmsErroAuto	:= .f.
		//
		//
		//
		nModulo     := 4  //Estoque
		//
		//
		//
		msExecAuto({|x,y|Mata250(x,y)},_aMata250,5) // estornar
		//
		If lmsErroAuto
			//
			//  carrega o log quando existe erro
			//
			cArqLog := "log"+STR(aColsEx[t,2],8)+dtos(ddatabase)+STRTRAN(TIME(),':','')+".LOG"
			mostraerro("\LOGS\",cArqLog)
	        //
		endif
	next

endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO27    ºAutor  ³Microsiga           º Data ³  06/22/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Grid_Est()
//------------------------------------------------ 
Local nX
Local aHeaderEx := {}
Local aFieldFill := {}
Local aFields := {'ITEM','SERIE'}
Local aAlterFields := {}

	// Define field properties
  	/*
  	Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
                       SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
    */
  	Aadd(aHeaderEx, {'Item','ITEM','9999',4,0,'','€€€€€€€€€€€€€€','N','','','',''})
	Aadd(aFieldFill, space(4))
  	Aadd(aHeaderEx, {'Num. Serie','SERIE','9999999999',10,0,'','€€€€€€€€€€€€€€','C','','','',''})
	Aadd(aFieldFill, 0)
	
	Aadd(aFieldFill, .F.)
	//Aadd(aColsEx, aFieldFill)
	
	//oGridCole := MsNewGetDados():New( 071, 019, 255, 220, 0, "AllwaysTrue", "AllwaysTrue", "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)
	oGridCole := MsNewGetDados():New( 064, 009, 217, 228, 0, , , "+Field1+Field2", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)
	oGridCole:oBrowse:lHScroll	:= .f.

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ BAction  ³ Autor ³                    ³ Data ³  03/11/10   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static function Coleta()
Local lRet		:= .t.
local lContinua	:= .t.
local lEst		:= .f.

if nGet1 # 0
	    
	sd3->(DBORDERNICKNAME('IDX_NUMSER')) // filial + Num. serie
    sd3->(dbseek(xfilial('SD3')+str(nGet1,8)))
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificar data do ultimo fechamento em SX6.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDataFec >= SD3->D3_EMISSAO
		//Help ( " ", 1, "FECHTO" )
		lContinua := .F.
	else
		if sd3->d3_estorno == 'S'
			lEst	:= .t.
		endif
	EndIf

	if lContinua
		if !lEst
			if aScan(aColsEx,{|x|x[2]==nGet1}) == 0
		
				aAdd(aColsEx, {strzero(Len(aColsEx)+1,4),;
								nGet1,;
								.F.})
				cMsg	:= ''
				cNumero	:= strzero(Len(aColsEx),4)
			else
				cMsg	:= 'Numero de serie ja registrado!'
			Endif
		else
			cMsg	:= 'Numero de serie ja estornado!'
		endif
	else
		cMsg	:= 'Data de fechamento anterior a data base.'
	endif

endif
	
oGridCole:aCols := {}
Grid_Est()
oGridCole:Refresh()

nGet1	:= 0

oGet1:SetFocus()
			
return lRet