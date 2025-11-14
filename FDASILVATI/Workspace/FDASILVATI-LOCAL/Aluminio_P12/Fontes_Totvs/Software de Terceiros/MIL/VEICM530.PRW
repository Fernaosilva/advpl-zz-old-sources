#DEFINE PESQ_TOP  5
#DEFINE PESQ_SKIP 15
#DEFINE nMaxRight ((oDlgCrm:nClientWidth)/2)-4
#INCLUDE "PROTHEUS.CH"
#INCLUDE "VEICM530.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEICM530  บAutor  ณRicardo Farinelli   บ Data ณ  25/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณWizard para geracao de Lista no CRM                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VEICM530()

Local oBtnNova,oBtnModi,oBtnExcl,oBtnOk,oBtnCanc,;
 		  oBtnExec,oBtnOpc, nwnk
Local aPanels := {}
Local oPanel
Private oMemDesc
Private bCampo   := { |nCPO| Field(nCPO) }
Private oLstRegra
Private cMemDesc
Private oEnchoice
Private lRefresh := .T.
Private Inclui := .T.
Private Altera := .F.
Private Exclui := .F.
Private aTELA[0][0],aGETS[0] 
Private aCpoEnchoice := {}
Private lModify := .F., lRegras := .F., lFinal := .F.
Private aRegras := {}, cRegra := "" // armazena a regra informada pelo usuario
Private oMemExp, cMemExp // memo de explicacao das opcoes do usuario
Private oRadio1,nRadio1 // Opcoes da Tela e Opcao selecinada -     foi feito assim porque nao tem como reconstruir o objeto radio depois de criado
Private oRadio11,nRadio11, oRadio21,nRadio21,oRadio31,nRadio31 // foi feito assim porque nao tem como reconstruir o objeto radio depois de criado
Private oPanel1,oPanel2,oPanel3,oPanel4,oPanel5,oMemWiz,cMemWiz
Private aEscolha := {} // array com as perguntas a serem selecionadas e suas respostas
Private aControl := {{}}
Private aPosicao := {}
Private aPesqVar := {{}}
Private nOld := 99
Private nTela := 1 // indica o panel ativo
Private lFim := .F. // Indica o preenchimento completo da regra
Private cEscolha := "" // opcoes selecionadas pelo usuario e seu conteudo
Private nOpcReg := 4, nwnkpos
Private cArqTrab,cAliasTrab,cIndex

If !FG_PESQTAB("VCE") // Verifica se existe a tabela para executar a rotina
	Return 
Endif	

If Substr(GetMv("MV_CRMVEI",,"N"),1,1)=="N" 
	 Help(" ",1,"NOCRMVEI")
	 Return
Endif	 

Fs_aEscolha() // carrega vetor com as opcoes dos gets
FS_CargaIni("4") // efetua a carga dos dados iniciais
RegToMemory("VCE") //  traz dados do arquivo para a memoria

DEFINE MSDIALOG oDlgCrm FROM 000,000 TO 337,600 TITLE OemToAnsi(STR0001) OF oMainWnd PIXEL // "Assistente de regras para CRM"

@ 001,001 MSpanel oPanel VAR "" OF oDlgCrm SIZE nMaxRight+6,166 LOWERED 	

@ 002,002 SAY OemToAnsi(STR0002) SIZE 060,08 OF oPanel PIXEL // "Regras Disponiveis:"
@ 010,002 LISTBOX oLstRegra FIELDS HEADER  OemToAnsi(STR0003),OemToAnsi(STR0004) COLSIZES 30,150 SIZE 260,044 OF oPanel ON DBLCLICK (FS_LoadDesc(aRegras[oLstRegra:nAt,1],.T.)) PIXEL // "Atuacao","Regra"
oLstRegra:SetArray(aRegras)
oLstRegra:bLine := { || {aRegras[oLstRegra:nAt,1],aRegras[oLstRegra:nAt,2]}}
oLstRegra:bChange := { || FS_LOADDESC(aRegras[oLstRegra:nAt,1],.T.)}

DEFINE SBUTTON oBtnNova TYPE 04 FROM 008,265 OF oPanel ENABLE ONSTOP OemToAnsi(STR0005) ACTION FS_NOVAREG(aRegras[oLstRegra:nAt,1],3) WHEN !lModify 							 // "Nova..."	
DEFINE SBUTTON oBtnModi TYPE 11 FROM 025,265 OF oPanel ENABLE ONSTOP OemToAnsi(STR0006) ACTION FS_NOVAREG(aRegras[oLstRegra:nAt,1],4) WHEN !lModify .and. lRegras // "Modificar..."
DEFINE SBUTTON oBtnExcl TYPE 03 FROM 042,265 OF oPanel ENABLE ONSTOP OemToAnsi(STR0007) ACTION FS_NOVAREG(aRegras[oLstRegra:nAt,1],5) WHEN !lModify .and. lRegras // "Excluir..."

@ 063,002 SAY OemToAnsi(STR0008) SIZE 060,08 OF oPanel PIXEL // "Descricao da Regra:"
@ 072,002 GET oMemDesc VAR cMemDesc OF oPanel MEMO SIZE nMaxRight,080 PIXEL READONLY MEMO
oMemDesc:Refresh()
DEFINE SBUTTON oBtnOk 	TYPE 01 FROM 153,002 OF oPanel ENABLE ONSTOP OemToAnsi(STR0009) ACTION FS_OKTELA()  // "Ok"
DEFINE SBUTTON oBtnCanc TYPE 02 FROM 153,040 OF oPanel ENABLE ONSTOP OemToAnsi(STR0010) ACTION FS_CANCTELA() WHEN lModify // "Cancelar"
DEFINE SBUTTON oBtnExec TYPE 19 FROM 153,078 OF oPanel ENABLE ONSTOP OemToAnsi(STR0011) ACTION FS_EXECTELA(.F.) WHEN !lModify .and. lRegras // "Executar Regra"
DEFINE SBUTTON oBtnOpc 	TYPE 05 FROM 153,116 OF oPanel ENABLE ONSTOP OemToAnsi(STR0012) ACTION FS_OPCTELA() WHEN !lModify // "Opcoes"

ACTIVATE MSDIALOG oDlgCrm VALID FS_OKTELA() CENTER 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_NOVAREGบAutor  ณRicardo Farinelli   บ Data ณ  25/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui/Modifica/Exclui Regras de geracao de listas no CRM   บฑฑ
ฑฑบParametrosณcChave= chave de pesquisa no VCE para opcao 3,4,5           บฑฑ
ฑฑบ          ณnTipo = 3 - incluir, 4 - modificar, 5 - excluir             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_NOVAREG(cChave,nTipo)

Local cTitulo := Iif(nTipo==3,OemToAnsi(STR0013),IIf(nTipo==4,OemToAnsi(STR0014),OemToAnsi(STR0015))) // "Nova Regra..."###"Modificar Regra..."###"Excluir Regra..."
Local oBtn1, oBtn2, oBtn3, oBtn4, nReg
Private oDlgNova

Inclui := (nTipo == 3)
Altera := (nTipo == 4)
Exclui := (nTipo == 5)                   

If nTipo == 5
	If MsgYesNo(OemToAnsi(STR0016)) // "Deseja Excluir esta Regra ?"
		Fs_GravaVCE(5)
		lModify := .F.
		lFim := .F.
		cRegra := ""
		FS_CargaIni(Str(nOpcReg,1,0)) // carrega o novo vetor com os dados do arquivo
		oLstRegra:SetArray(aRegras)
		oLstRegra:bLine := { || {aRegras[oLstRegra:nAt,1],aRegras[oLstRegra:nAt,2]}}
		oLstRegra:Refresh()      
	Endif
	Return
Endif	

FS_LOADDADOS(cChave,nTipo) // Carrega os Dados para Modificacao e Exclusao.
nReg := VCE->(Recno())

cMemWiz := OemToAnsi(STR0017+STR0018+STR0019)
cMemExp := OemToAnsi(STR0020) // "Selecione sobre qual assunto deseja efetuar o cadastramento da regra."
nTela := 1

DEFINE MSDIALOG oDlgNova FROM 000,000 TO 337,600 TITLE OemToAnsi(cTitulo) OF oMainWnd PIXEL

@ 001,001 MSpanel oPanel1 VAR "" OF oDlgNova SIZE nMaxRight+2,110 LOWERED 	
@ 006,004 RADIO oRadio1 VAR nRadio1 PROMPT OemToAnsi(STR0021),OemToAnsi(STR0022),OemToAnsi(STR0023) 3D SIZE 150,10 OF oPanel1 PIXEL // "01 - Base de Servicos"###"02 - Base de Veiculos"###"03 - Base de Orcamentos"
oRadio1:nOption := Iif(nRadio1<>0,nRadio1,0)
oRadio1:bChange:= {|| FS_TextoExp(1),FS_HabRadio() }
@ 001,001 MSpanel oPanel2 VAR "" OF oDlgNova SIZE nMaxRight+2,110 LOWERED 	
@ 006,004 RADIO oRadio11 VAR nRadio11 ITEMS 	OemToAnsi(STR0024),; 
																							OemToAnsi(STR0025),;
																							OemToAnsi(STR0026),;
																							OemToAnsi(STR0027),;
																							OemToAnsi(STR0028),;
																							OemToAnsi(STR0029),;
														 									OemToAnsi(STR0030) OF oPanel2 SIZE 150,10 DESIGN 3D PIXEL

@ 006,004 RADIO oRadio21 VAR nRadio21 ITEMS 	OemToAnsi(STR0031),;
															OemToAnsi(STR0032),;
															OemToAnsi(STR0033),;
															OemToAnsi(STR0034),;
															OemToAnsi(STR0035),;
															OemToAnsi(STR0036),;
															OemToAnsi(STR0037),;
															OemToAnsi(STR0038) OF oPanel2 SIZE 150,10 DESIGN 3D PIXEL

@ 006,004 RADIO oRadio31 VAR nRadio31 ITEMS 	OemToAnsi(STR0039),;
															OemToAnsi(STR0040),OemToAnsi(STR0182) OF oPanel2 SIZE 150,10 DESIGN 3D PIXEL
oRadio11:nOption := Iif(nRadio11<>0,nRadio11,0)
oRadio21:nOption := Iif(nRadio21<>0,nRadio21,0)
oRadio31:nOption := Iif(nRadio31<>0,nRadio31,0)
oRadio11:bChange:= {|| FS_TextoExp(10+oRadio11:nOption) }
oRadio21:bChange:= {|| FS_TextoExp(20+oRadio21:nOption) }
oRadio31:bChange:= {|| FS_TextoExp(30+oRadio31:nOption) }
@ 001,001 MSpanel oPanel3 VAR "" OF oDlgNova SIZE nMaxRight+2,110 LOWERED 	
@ 001,001 MSpanel oPanel4 VAR "" OF oDlgNova SIZE nMaxRight+2,110 LOWERED 	
oEnchoice:= MsMGet():New("VCE" ,nReg,nTipo,,,,aCpoEnchoice,{001,001,110,nMaxRight},,3,,,,oPanel4,,.T.,.F.)
@ 001,001 MSpanel oPanel5 VAR "" OF oDlgNova SIZE nMaxRight,110 LOWERED 	
@ (oPanel5:nHeight/4-15),oPanel5:nLeft+1 GET oMemWiz VAR cMemWiz OF oPanel5  MEMO SIZE oPanel5:nWidth/2,30 PIXEL READONLY MEMO CENTER NO BORDER
@ 113,001 GET oMemExp VAR cMemExp OF oDlgNova MEMO SIZE nMaxRight+2,38 PIXEL READONLY MEMO
oMemExp:oFont := 	TFont():New( "Arial", 6,10 )
oMemWiz:oFont := 	TFont():New( "Arial", 8,14 )
FS_HABPANEL()

DEFINE SBUTTON oBtn1	TYPE 22 FROM 153,002 OF oDlgNova ENABLE ONSTOP OemToAnsi(STR0041) ACTION FS_Voltar() WHEN (nTela > 1) // "Voltar"
DEFINE SBUTTON oBtn2 TYPE 21 FROM 153,040 OF oDlgNova ENABLE ONSTOP OemToAnsi(STR0042) ACTION FS_Avancar() WHEN (nTela < 5) // "Avancar"
DEFINE SBUTTON oBtn3 TYPE 02 FROM 153,078 OF oDlgNova ENABLE ONSTOP OemToAnsi(STR0010) ACTION FS_Cancelar() WHEN .T. // "Cancelar"
DEFINE SBUTTON oBtn4	TYPE 01 FROM 153,116 OF oDlgNova ENABLE ONSTOP OemToAnsi(STR0043) ACTION FS_Final() WHEN lFim // "Finalizar"
DEFINE SBUTTON oBtn5	TYPE 15 FROM 153,154 OF oDlgNova ENABLE ONSTOP OemToAnsi(STR0044) ACTION 	FS_EXECTELA(.T.) WHEN lFim // "Preview"

ACTIVATE MSDIALOG oDlgNova VALID FS_CANCELAR() CENTER

Return (lModify := .T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_HABPANEL       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilita o painel corrente correto conforme a opcao da tela บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_HabPanel()
	Local nwnk
	For nwnk := 1 To 5
		&('oPanel'+Str(nwnk,1,0)):lVisible :=  nwnk==nTela
		If &('oPanel'+Str(nwnk,1,0)):lVisible == .T. 
			&('oPanel'+Str(nwnk,1,0)):Refresh()
		Endif	
	Next
	oDlgNova:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_HABRADIO       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilita o Radio correto conforme a opcao da tela           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_HabRadio()
	Local nwnk
	If nTela==2	
		For nwnk := 1 To 3
			&('oRadio'+Str(nwnk,1,0)+"1"):lVisible :=  nwnk==nRadio1
		Next
		&('oRadio'+Str(nTela,1,0)+"1"):SetFocus()
		Eval(&('oRadio'+Str(nTela,1,0)+"1"):bChange)
		oPanel2:Refresh()
	Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CANCELAR       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao do Botao Cancelar para controle de abandono da tela  บฑฑ
ฑฑบ          ณpelo usuario                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Cancelar()

	If !lFinal 
		If MsgYesNo(STR0045) // "Existe uma regra em edicao. Deseja sair mesmo assim ?"
			lModify := .F.
			lFim := .F.
			Fs_CleanVar()
			oDlgNova:End()
		Else 
			Return (.F.)
		Endif
	Else 
		lFinal := .F.
		oDlgNova:End()	
	Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AVANCARบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilitar os botoes pertinentes a proxima tela selecionada  บฑฑ
ฑฑบ          ณpelo usuario                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Avancar()
	If !Fs_LibTela()
		Return
	Endif	
	If ntela+1 <= 5
		ntela++
		Fs_HabPanel()
		Fs_HabRadio()
		Fs_GetCampos()
	Endif
	If nTela==1
		Fs_TextoExp(1)
	Elseif nTela==2
		Fs_TextoExp(Iif(nRadio1==1,10+nRadio11,Iif(nRadio1==2,20+nRadio21,30+nRadio31)))
	Else 
		Fs_textoExp(99)
	Endif
	If nTela==5
		lFim := .T.
	Else
		lFim := .F.
	Endif		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VOLTAR บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz o retrocesso da tela conforme opcao disponivel de nave- บฑฑ
ฑฑบ          ณgacao do usuario                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Voltar()
	If !Fs_LibTela()
		Return
	Endif	
	If nTela-1 >= 1
		nTela--
		Fs_HabPanel()
		Fs_HabRadio() 
		Fs_GetCampos()
	Endif
	If nTela==1
		Fs_TextoExp(1)
	Elseif nTela==2
		Fs_TextoExp(Iif(nRadio1==1,10+nRadio11,Iif(nRadio1==2,20+nRadio21,30+nRadio31)))
	Else 
		Fs_textoExp(99)
	Endif
	lFim := .F.
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FINAL  บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para o Botao de Finalizacao da regra em edicao para  บฑฑ
ฑฑบ          ณretornar a tela principal do Wizard de CRM                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Final()
Local nPos
	If Fs_LibTela()
		lModify := .T.
		lFim := .T.
		nPos := Fs_AchaPos()
		If nRadio1== 1 
			cRegra := "01-"
			cRegra += Iif(nRadio11==1,"01="+aPesqVar[nPos,1]+"|"+Dtoc(aPesqVar[nPos,2])+"|"+Dtoc(aPesqVar[nPos,3]),"")
			cRegra += Iif(nRadio11==2,"02="+aPesqVar[nPos,1]+"|"+aPesqVar[nPos,2]+"|"+Dtoc(aPesqVar[nPos,3])+"|"+Dtoc(aPesqVar[nPos,4]),"")
			cRegra += Iif(nRadio11==3,"03="+aPesqVar[nPos,1]+"|"+Dtoc(aPesqVar[nPos,2])+"|"+Dtoc(aPesqVar[nPos,3]),"")		
			cRegra += Iif(nRadio11==4,"04="+Str(aPesqVar[nPos,1],3,0)+"|"+Dtoc(aPesqVar[nPos,2])+"|"+Dtoc(aPesqVar[nPos,3]),"")
			cRegra += Iif(nRadio11==5,"05="+aPesqVar[nPos,1]+"|"+aPesqVar[nPos,2]+"|"+aPesqVar[nPos,3]+"|"+aPesqVar[nPos,4],"")
			cRegra += Iif(nRadio11==6,"06="+aPesqVar[nPos,1]+"|"+aPesqVar[nPos,2]+"|"+Dtoc(aPesqVar[nPos,3])+"|"+Dtoc(aPesqVar[nPos,4]),"")		
			cRegra += Iif(nRadio11==7,"07="+aPesqVar[nPos,1]+"|"+Dtoc(aPesqVar[nPos,2])+"|"+Dtoc(aPesqVar[nPos,3]),"")		
		Elseif nRadio1==2
			cRegra := "02-"
			If nRadio21<=5
				cRegra += Strzero(nRadio21,2)+"="+aPesqVar[nPos,1]
			Elseif nRadio21==6 .or. nRadio21==7
				cRegra += Iif(nRadio21==6,"06="+Dtoc(aPesqVar[nPos,1])+"|"+Dtoc(aPesqVar[nPos,2]),"")
				cRegra += Iif(nRadio21==7,"07="+Dtoc(aPesqVar[nPos,1])+"|"+Dtoc(aPesqVar[nPos,2]),"")
			Else
				cRegra += Iif(nRadio21==8,"08="+aPesqVar[nPos,1]+"|"+aPesqVar[nPos,2]+"|"+aPesqVar[nPos,3]+"|"+aPesqVar[nPos,4],"")
			Endif	
		Else
			cRegra := "03-"
			cRegra += Iif(nRadio31==1,"01="+Dtoc(aPesqVar[nPos,1])+"|"+Dtoc(aPesqVar[nPos,2]),"")
			cRegra += Iif(nRadio31==2,"02="+Dtoc(aPesqVar[nPos,1])+"|"+Dtoc(aPesqVar[nPos,2]),"")
			cRegra += Iif(nRadio31==3,"03="+Dtoc(aPesqVar[nPos,1])+"|"+Dtoc(aPesqVar[nPos,2]),"")
		Endif
		lFinal := .T.
		oDlgNova:End()
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TEXTOEXP       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que atualiza a descricao das opcoes disponiveis na   บฑฑ
ฑฑบ          ณtela para que o ususario saiba o que sera tratado em cada   บฑฑ
ฑฑบ          ณem cada opcao.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_TextoExp(nTipo)
	If nTipo == 1
		cMemExp:= 	Iif(nRadio1==1,OemToAnsi(STR0046+STR0047+STR0048+STR0049),;
								Iif(nRadio1==2,OemToAnsi(STR0046+STR0050+STR0051),;
								Iif(nRadio1==3,OemToAnsi(STR0046+STR0052),"")))				
	Elseif nTipo == 3
		cMemExp := ""
	Elseif nTipo == 4
		cMemExp := ""
	Elseif nTipo == 11
		cMemExp:= OemToAnsi(STR0053+STR0054+STR0055+STR0056+STR0057+STR0058)
	Elseif nTipo == 12
		cMemexp := OemToAnsi(STR0053+STR0059+STR0060+STR0061+STR0062+STR0063+STR0064)
	Elseif nTipo == 13
		cMemExp:= OemToAnsi(STR0053+STR0065+STR0066+STR0067+STR0068+STR0069)
	Elseif nTipo == 14
		cMemExp:= OemToAnsi(STR0053+STR0070+STR0071+STR0072+STR0073+STR0074)
	Elseif nTipo == 15
		cMemExp:= OemToAnsi(STR0075+STR0076+STR0077+STR0078+STR0079+STR0080+STR0081)
	Elseif nTipo == 16
		cMemexp := OemToAnsi(STR0053+STR0082+STR0083+STR0084+STR0085+STR0086)
	Elseif nTipo == 17
		cMemexp := OemToAnsi(STR0053+STR0087+STR0088+STR0089+STR0090)
	Elseif nTipo == 21
		cMemexp := OemToAnsi(STR0091+STR0092+STR0093)
	Elseif nTipo == 22
		cMemexp := OemToAnsi(STR0091+STR0094+STR0095)
	Elseif nTipo == 23
		cMemexp := OemToAnsi(STR0091+STR0096+STR0097)
	Elseif nTipo == 24
		cMemexp := OemToAnsi(STR0091+STR0098+STR0099)
	Elseif nTipo == 25
		cMemexp := OemTOAnsi(STR0091+STR0100+STR0101)
	Elseif nTipo == 26
		cMemexp := OemToAnsi(STR0102+STR0103+STR0104+STR0105)
	Elseif nTipo == 27
		cMemexp := OemToAnsi(STR0106+STR0107+STR0108+STR0109)
	Elseif nTipo == 28
		cMemExp:= OemToAnsi(STR0110+STR0111+STR0112+STR0113+STR0114+STR0115+STR0116)
	Elseif nTipo == 31		
		cMemexp := OemToAnsi(STR0117+STR0118+STR0119+STR0120)
	Elseif nTipo == 32
		cMemexp := OemToAnsi(STR0117+STR0121+STR0122+STR0123+STR0124)
	Elseif nTipo == 33
		cMemexp := OemToAnsi(STR0117+STR0183+STR0184+STR0124)
	Else
		cMemExp := ""
	Endif
	oMemExp:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GETCAMPOS      ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrepara a chamada da funcao que monta os gets na tela dina- บฑฑ
ฑฑบ          ณmicamente.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_GetCampos()
	Local nPos := Iif(nRadio1==1,nRadio11,Iif(nRadio1==2,nRadio21,nRadio31))

	If nTela < 3
		Return
	Endif	
	nPos+=Iif(nRadio1==1,10,Iif(nRadio1==2,20,30))

	FS_GetObj(nPos) // Carrega os conteudos dos Gets

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CANCTELA       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza as variaveis de memoria ao ser clicado em cancela- บฑฑ
ฑฑบ          ณmento durante a edicao de uma regra.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_CancTela()
	If MsgYesNo(OemToAnsi(STR0125))
		lModify := .F.
		lFim := .F.
		cRegra := ""
		If Inclui
			RollBackSx8()
		Endif	
		oDlgCrm:Refresh()
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CLEANVAR       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณZera as variaveis de todo o contexto                        บฑฑ
ฑฑบParametrosณlRadios= .T./.F. = para zerar os radios ou nao              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_CleanVar(lRadios)
Default lRadios := .F.
	aPesqVar := {{}}
	aControl := {{}}
	aPosicao := {}
	If lRadios
		oRadio1:nOption := 0
		oRadio11:nOption := 0
		oRadio21:nOption := 0
		oRadio31:nOption := 0
	Endif	
	RollbackSx8()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_OKTELA บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a gravacao dos dados                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_OkTela()
	If lModify .and. lFim
		If MsgYesNo(OemToAnsi(STR0126))
			Fs_GravaVCE()
			If Inclui
				ConfirmSx8()
			Endif	
			lModify := .F.
			lFim := .F.
			cRegra := ""
			Fs_CleanVar()
			FS_CargaIni("4") // carrega o novo vetor com todas as regras
			oLstRegra:SetArray(aRegras)
			oLstRegra:bLine := { || {aRegras[oLstRegra:nAt,1],aRegras[oLstRegra:nAt,2]}}
  		oLstRegra:Refresh()      
		Endif
	Elseif lModify .and. !lFim
		Fs_CancTela()          
	Else
		oDlgCrm:End()	
	Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_OPCTELAบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMostra a Tela com as opcoes de filtro das regras para o     บฑฑ
ฑฑบ          ณusuario                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_OpcTela()
  	Local oDlgOpc
	Local oRadio,nRadio := 1,oBtnOk,oBtnCanc
	DEFINE MSDIALOG oDlgOpc FROM 0,0 TO 115,140 PIXEL OF oDlgCrm TITLE OemToAnsi(STR0127)

	@ 001,002 RADIO oRadio VAR nRadio PROMPT OemToAnsi(STR0128),OemToAnsi(STR0129),OemToAnsi(STR0130),OemToAnsi(STR0131) 3D SIZE 67,10 OF oDlgOpc PIXEL	
	oRadio:nOption := nOpcReg
	DEFINE SBUTTON oBtnOk TYPE 1 FROM 43,02 OF oDlgOpc ENABLE ONSTOP OemToAnsi(STR0132) ACTION (FS_FilReg(@nRadio), oDlgOpc:End())
	DEFINE SBUTTON oBtnOk TYPE 2 FROM 43,40 OF oDlgOpc ENABLE ONSTOP OemToAnsi(STR0010) ACTION oDlgOpc:End()

	ACTIVATE MSDIALOG oDlgOpc CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_LIBTELAบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLibera a navegacao de tela no Wizard caso os dados de cada  บฑฑ
ฑฑบ          ณpanel (em edicao) sejam devidamente preenchidos             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_LibTela()

	If nTela==1 .and. nRadio1==0
		Return .F.
	Endif	
	If nTela == 2 
		If nRadio1==1 .and. nRadio11==0 .or. nRadio1==2 .and. nRadio21==0 .or. nRadio1==3 .and. nRadio31==0
			Return .F.
		Endif	
	Endif	
	If nTela == 4 .and. !Obrigatorio(aGets,aTela)
		Return (.F.)
	Endif	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_LOADDADOS      ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a carga dos dados para a memoria                     บฑฑ
ฑฑบParametrosณcChave= chave de pesquisa no VCE para opcao 3,4,5           บฑฑ
ฑฑบ          ณnOpc  = Opcoes 3=inclusao,4=alteracao,5=exclusao            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_LoadDados(cChave,nOpc)

Local cReg,nRad2, cTxt, cVar,nwnk
Local nCntFor := 0
aCpoEnchoice := {}


DbSelectArea("SX3")
DbGotop()
DbSeek("VCE")

While x3_arquivo == "VCE" .and. !eof()
   If X3USO(x3_usado).and.cNivel>=x3_nivel .and. !x3_campo$"VCE_TIP/VCE_REGRA/VCE_ASSUNT/VCE_ATTACH/VCE_CODMEN/VCE_ETIQUE/VEC_FAXARQ/VCE_LABEL/VCE_MALADI/VCE_MESSAG" 
      AADD(aCpoEnchoice,x3_campo)
      &( "M->"+Alltrim(x3_campo) ) := CriaVar(x3_campo)
   Endif
   dbSkip()
EndDo

If nOpc # 3 .and. Len(Alltrim(cChave))<>0
   DbSelectArea("VCE")
	DbSeek(xFilial("VCE")+cChave)
   For nCntFor := 1 TO FCount()
       M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
   Next
	cReg := VCE->VCE_REGRA                             
	nRadio1 := Val(Substr(cReg,1,2))
	nRad2 := Val(Substr(cReg,4,2))
	
	If nRadio1 == 1
		nRadio11 := nRad2
	Elseif nRadio1 == 2
		nRadio21 := nRad2	
	Else
		nRadio31 := nRad2	
	Endif
Elseif nOpc==3
	nRadio1:=0
	nRadio11:=0
	nRadio21:=0
	nRadio31:=0
	cRegra:=""
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_LOADDESC       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a carga da mensagem de conteudo de cada regra para o บฑฑ
ฑฑบ          ณusuario saber onde esta se aplica e seus parametros.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_LOADDESC(cLista,lRefresh)
Local cStr := "", nPosIni,nPos, cReg,cTip, cTip2,ctxt
Default lRefresh := .F.
	If VCE->(Dbseek(xFilial("VCE")+cLista)) .and. Len(Alltrim(cLista))<>0
	   cReg := VCE->VCE_REGRA                             
		cTip := Substr(cReg,1,2)
		cTip2:= Substr(cReg,4,2)
		cStr := 	Iif(cTip=="01",OemToAnsi(STR0133),;
							Iif(cTip=="02",OemToAnsi(STR0134),;
									  	 				OemToAnsi(STR0135)))	
		cStr +=OemToAnsi(STR0136) 
		If cTip=="01"
			cStr +=	Iif(cTip2=="01",OemToAnsi(STR0137),;
						Iif(cTip2=="02",OemToAnsi(STR0138),;
						Iif(cTip2=="03",OemToAnsi(STR0139),;
						Iif(cTip2=="04",OemToAnsi(STR0140),;
						Iif(cTip2=="05",OemToAnsi(STR0141),;
						Iif(cTip2=="06",OemToAnsi(STR0142),;
											  		 OemToAnsi(STR0143)))))))	
		Elseif cTip=="02"
			cStr +=	Iif(cTip2=="01",OemToAnsi(STR0144),;
						Iif(cTip2=="02",OemToAnsi(STR0145),;
						Iif(cTip2=="03",OemToAnsi(STR0146),;
						Iif(cTip2=="04",OemToAnsi(STR0147),;
						Iif(cTip2=="05",OemToAnsi(STR0148),;
						Iif(cTip2=="06",OemToAnsi(STR0149),;
						Iif(cTip2=="07",OemToAnsi(STR0150),;
											  OemToAnsi(STR0151))))))))
	
		Else
			cStr +=	Iif(cTip2=="01",OemToAnsi(STR0152),;
							Iif(cTip2=="02",OemToAnsi(STR0153),;
							OemtoAnsi(STR0185)))
		Endif          
		cStr += " "
		nPosIni := 7	
		Do While .T.
			nPos := At("|",Subs(cReg,nPosIni,100))
			If nPos > 0
				cTxt := Subs(cReg,nPosini,nPos-1)
				If Alltrim(cTxt)<>"|"
					cStr += cTxt+" "
				Endif	
				cTxt := ""			
				nPosIni += nPos
			Else                
				If Len(Alltrim(Subs(cReg,nPosini,100))) >0
					cTxt := Alltrim(Subs(cReg,nPosini,100))
					If Alltrim(cTxt)<>"|"
						cStr += cTxt+" "
					Endif	
					cTxt := ""
					Exit			
				Else
					Exit
				Endif
			Endif		
		Enddo 
		cStr += "."
		cMemDesc := cStr	
	Else
		cMemDesc := cStr	
	Endif   
	If lRefresh .and. Type("oMemDesc")=="O"
		oMemDesc:Refresh()
	Endif	
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRAVAVCE       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a gravacao do arquivo de listas (regras) do oficina  บฑฑ
ฑฑบ          ณpara futura geracao no CRM                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_GravaVCE(nTipo)
Local lNovo
Default nTipo := 3

Dbselectarea("VCE")
lNovo := Dbseek(xFilial("VCE")+M->VCE_LISTA)

Begin Transaction
	Reclock("VCE",!lNovo)

	If nTipo == 3
		FG_GRAVAR("VCE")
		VCE->VCE_TIP 	:= Str(nRadio1,1,0)
		VCE->VCE_REGRA	:= cRegra
	Elseif nTipo == 5
		Dbdelete()
	Endif
	Msunlock()
End Transaction	

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CARGAINI       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a carga do vetor inicial contendo as regras disponi- บฑฑ
ฑฑบ          ณveis.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_CargaIni(cTipo)
aRegras := {}
Dbselectarea("VCE")
Dbseek(xFilial("VCE"))
Do While xFilial("VCE")==VCE->VCE_FILIAL .and. !VCE->(Eof())
	If cTipo==VCE->VCE_TIP .or. cTipo=="4"
		Aadd(aRegras,{VCE->VCE_LISTA,VCE->VCE_DESC})
	Endif	
	Dbskip()
Enddo

If Len(aRegras)==0
	Aadd(aRegras,{"",""})
Endif
If aRegras[1,1]<>""      
	lRegras := .T.
Else 
	lRegras := .F.  
Endif	
FS_LOADDESC(aRegras[1,1],.T.)	

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FILREG บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao do Botao de Filtro para executar as mudancas conformeบฑฑ
ฑฑบ          ณa escolha do usuario                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Filreg(nTipo)
	nOpcReg := nTipo
	FS_CargaIni(Str(nTipo,1,0))	
	oLstRegra:SetArray(aRegras)
	oLstRegra:bLine := { || {aRegras[oLstRegra:nAt,1],aRegras[oLstRegra:nAt,2]}}
	oLstRegra:Refresh()      

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GETOBJ บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a preparacao do tipo de opcao para que o sistema crieบฑฑ
ฑฑบ          ณos gets dinamicamente das opcoes necessarias aos parametros บฑฑ
ฑฑบ          ณda regra.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GetObj(nTipo)
Local nVezes := 0

	If Strzero(nTipo,2) $ "21,22,23,24,25" // estas opcoes dao get em 1 campo
		nVezes := 1
	Elseif Strzero(nTipo,2) $ "26,27,31,32,33" // estas opcoes dao get em 2 campos
		nVezes := 2
	Elseif Strzero(nTipo,2) $ "11,13,14,17" // esta opcao da get em 3 campos
		nVezes := 3
	Elseif Strzero(nTipo,2) $ "12,15,16,28" // estas opcoes dao get em 4 campos
		nVezes := 4
	Endif

	// Cria os Say's e Get's Dinamicamente
	PesqInit(@aEscolha,@oPanel3,@nOld,nTipo,nTipo,nVezes)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AESCOLHA       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o vetor com os gets e opcoes disponiveis para cada opcaoฑฑ
ฑฑบ          ณdos radios 1,2 e 3 (Oficina,Veiculos e Pecas)               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_aEscolha()
	// Oficina
	Aadd(aEscolha,{11,OemToAnsi(STR0154),"C","@!",TamSx3("VOK_TIPSER")[1],"VOK"})
	Aadd(aEscolha,{11,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{11,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{12,OemToAnsi(STR0157),"C","@!",TamSx3("BM_GRUPO")[1],"SBM"})
	Aadd(aEscolha,{12,OemToAnsi(STR0158),"C","@!",TamSx3("B1_CODITE")[1],"VR4"})
	Aadd(aEscolha,{12,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{12,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{13,OemToAnsi(STR0159),"C","@!",TamSx3("E4_CODIGO")[1],"SE4"})
	Aadd(aEscolha,{13,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{13,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{14,OemToAnsi(STR0160),"N","999",3,""})
	Aadd(aEscolha,{14,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{14,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{15,OemToAnsi(STR0161),"C","@!",TamSx3("VE1_CODMAR")[1],"VE1"})
	Aadd(aEscolha,{15,OemToAnsi(STR0162),"C","@!",TamSx3("VVR_DESCRI")[1],"VR1"})
	Aadd(aEscolha,{15,OemToAnsi(STR0163),"C","@!",TamSx3("VV2_MODVEI")[1],"VR0"})
	Aadd(aEscolha,{15,OemToAnsi(STR0164),"C","@!",TamSx3("VVX_SEGMOD")[1],"VVD"})
	Aadd(aEscolha,{16,OemToAnsi(STR0165),"C","@!",TamSx3("VE1_CODMAR")[1],"VE1"})
	Aadd(aEscolha,{16,OemToAnsi(STR0166),"C","@!",TamSx3("VO6_CODSER")[1],"VR3"})
	Aadd(aEscolha,{16,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{16,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{17,OemToAnsi(STR0167),"C","@!",TamSx3("VOI_TIPTEM")[1],"VOI"})
	Aadd(aEscolha,{17,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{17,OemToAnsi(STR0156),"D","@D",8,""})

   // Veiculos
	Aadd(aEscolha,{21,OemToAnsi(STR0168),"C","@!",TamSx3("VC8_TIPSEG")[1],"VC8"})
	Aadd(aEscolha,{22,OemToAnsi(STR0169),"C","@!",TamSx3("VC9_SEGURA")[1],"VC9"})
	Aadd(aEscolha,{23,OemToAnsi(STR0170),"C","@!",TamSx3("VC0_TIPCON")[1],"VC0"})
	Aadd(aEscolha,{24,OemToAnsi(STR0171),"C","@!",TamSx3("VCA_CODABO")[1],"VCA"})
	Aadd(aEscolha,{25,OemToAnsi(STR0172),"C","@!",TamSx3("VC7_PREPAG")[1],"VC7"})
	Aadd(aEscolha,{26,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{26,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{27,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{27,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{28,OemToAnsi(STR0165),"C","@!",TamSx3("VE1_CODMAR")[1],"VE1"})
	Aadd(aEscolha,{28,OemToAnsi(STR0162),"C","@!",TamSx3("VVR_DESCRI")[1],"VR1"})
	Aadd(aEscolha,{28,OemToAnsi(STR0163),"C","@!",TamSx3("VV2_MODVEI")[1],"VR0"})
	Aadd(aEscolha,{28,OemToAnsi(STR0164),"C","@!",TamSx3("VVX_SEGMOD")[1],"VVD"})
	// Pecas 
	Aadd(aEscolha,{31,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{31,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{32,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{32,OemToAnsi(STR0156),"D","@D",8,""})
	Aadd(aEscolha,{33,OemToAnsi(STR0155),"D","@D",8,""})
	Aadd(aEscolha,{33,OemToAnsi(STR0156),"D","@D",8,""})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPESQINIT  บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria os Say's e Get's dinamicamente conforme a opcao sele-  บฑฑ
ฑฑบ          ณcionada pelo usuario                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PesqInit(aLista,oFather,nAnt,nAtu,nTipo,nVezes)
Local oGet, oSay, nWidth, bGet, lCria, nwnk1,nPos,nPosIni
Local i, nTop, cVar, nLen, cPict, ii, nVal, nVal1
Local lRet := .F.
Local nPosAnt, nPosAtu
ii := 0

// acha o elemento anterior e atual no aPosicao para estabelecer relacao com o aControl
nPosAnt := aScan(aPosicao,{|x| x == nAnt})

If (nPosAtu := aScan(aPosicao,{|x| x == nAtu})) == 0
	Aadd(aPosicao,nAtu)
Endif

nAnt := nPosAnt
nAtu := nPosAtu
If nAnt == 0
	nAnt++
Endif
If nAtu == 0
	lCria := .T.
	nAtu := Len(aControl)+1
Else 
	lCria := .F.
Endif
		
If nAtu > 0
	If (nAnt <> 0) 
		If !Empty(aControl[nAnt])
			For i := 1 To Len(aControl[nAnt])
				aControl[nAnt][i]:Hide()
			Next
		EndIf
	EndIf
	lRet := !Empty(aLista)
	
	If ( lRet )
		If lCria .and. !Empty(aControl[Len(aControl)])
			Aadd(aControl,{})
			Aadd(aPesqVar,{})
		Elseif lCria
			nAtu--
		EndIf

		If lCria
			lRet := Ascan(aLista,{|x| Empty(x)}) == 0
			If ( lRet )
				aPesqVar[nAtu] := Array(nVezes)
				For i := 1 To Len(aLista)
					If !aLista[i,1]==nTipo
						Loop
					Endif	
					ii++
					nTop := PESQ_TOP+((ii-1)*PESQ_SKIP)
					cVar := "aPesqVar["+StrZero(nAtu, 2)+"]["+StrZero(ii, 2)+"]"
					cGet  := "{ | u | If( PCount() == 0, "+cVar+","+cVar+" := u)}"
					If ( aLista[i][3] == "D" )
						cPict := "@D"
						aPesqVar[nAtu][ii] := Ctod("")
						nWidth := 40
					Else
						If aLista[i][3] == "C"
							aPesqVar[nAtu][ii] := Space(aLista[i][5])
						ElseIf aLista[i][3] == "N"
							aPesqVar[nAtu][ii] := 0
						EndIf
						cPict := If(Empty(aLista[i][4]),NIL,AllTrim(aLista[i][4]))
						nWidth := CalcFieldSize(aLista[i][3],aLista[i][5],0,," ")
					EndIf
					
					If '"'$aLista[i][2]
						bGet := &("{|| '"+OemToAnsi(aLista [i][2])+"'}")
					Else
						bGet := &('{|| "'+OemToAnsi(aLista [i][2])+'"}')
					EndIf
				
					oSay := TSay():New(nTop, 10, bGet,oFather,,, .F., .F., .F., .T.,,, GetTextWidth(0,Trim(aLista [i][2])), 15, .F., .F., .F., .F., .F. )
					nWidth += 10
					nWidth := Iif(nWidth > 130,130,nWidth)
					If ( Empty(aLista[i][6]) )
						oGet := TGet():New(nTop, 70, MontaBlock(cGet),oFather,nWidth,10,cPict,,,,,.F.,, .T.,, .F.,, .F., .F.,, .F., .F.,,cVar,,,,.T.)
					Else
						oGet := TGet():New(nTop, 70, MontaBlock(cGet),oFather,nWidth,10,cPict,,,,,.F.,, .T.,, .F.,, .F., .F.,, .F., .F.,aLista[i][6],cVar,,,,.T.)
					EndIf
				
					Aadd(aControl[nAtu],oSay)
					Aadd(aControl[nAtu],oGet)

				Next
			EndIf
			If Altera 
				nVal := Val(Substr(VCE->VCE_REGRA,1,2))
				nVal1 := Val(Substr(VCE->VCE_REGRA,4,2))+IIf(nVal==1,10,IIf(nVal==2,20,30))			
				If nTipo == nVal1
					nPosIni := 7	
					nwnk2 := Ascan(aLista,{|x| x[1]==nTipo})
					For nwnk1 := 1 to nVezes
						cPict := aLista[nwnk2,3]
						nPos := At("|",Subs(VCE->VCE_REGRA,nPosIni,100))
						If  Empty(aPesqVar[nAtu,nwnk1])
							If nPos > 0
								If !Empty(Subs(VCE->VCE_REGRA,nPosini,nPos-1)) .and. Alltrim(Subs(VCE->VCE_REGRA,nPosini,nPos-1))<>"|"
									aPesqVar[nAtu,nwnk1] := 	Iif(cPict=="C",Subs(VCE->VCE_REGRA,nPosini,nPos-1),;
																		Iif(cPict=="D",cTod(Subs(VCE->VCE_REGRA,nPosini,nPos-1)),;
																							Val(Subs(VCE->VCE_REGRA,nPosini,nPos-1))))
								Endif
								nPosIni += nPos+1
							Else                
								If Len(Alltrim(Subs(VCE->VCE_REGRA,nPosini,100))) >0
									aPesqVar[nAtu,nwnk1] := 	Iif(cPict=="C",Subs(VCE->VCE_REGRA,nPosini,100),;
																		Iif(cPict=="D",cTod(Subs(VCE->VCE_REGRA,nPosini,100)),;
																							 Val(Subs(VCE->VCE_REGRA,nPosini,100))))
								Endif
							Endif		  
						Endif	
						nWnk2++
					Next
				Endif	
			Endif
		Endif

		For i := 1 To Len(aControl[nAtu])
			aControl[nAtu][i]:Show()
		Next
	EndIf
EndIf
nAnt := nTipo
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ACHAPOSบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAcha a posicao relativa da opcao dentro do vetor com as Posiบฑฑ
ฑฑบ          ณcoes ja editadas pelo usuario                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_AchaPos()
Local nPos2,nPos
	nPos2 := Iif(nRadio1==1,nRadio11,Iif(nRadio1==2,nRadio21,nRadio31))
	nPos2 += Iif(nRadio1==1,10,Iif(nRadio1==2,20,30))
	nPos := aScan(aPosicao,{|x| x == nPos2})
Return nPos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CRIAARQบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o arquivo temporario para o preview de execucao da re- บฑฑ
ฑฑบ          ณgra cadastrada pelo usuario.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_CriaArq()

Local aCampos := {}
	AADD(aCampos,{"A1_OK","C",2,0})
	AADD(aCampos,{"A1_COD","C",TamSx3("A1_COD")[1],TamSx3("A1_COD")[2]})
	AADD(aCampos,{"A1_LOJA","C",TamSx3("A1_LOJA")[1],TamSx3("A1_LOJA")[2]})
	AADD(aCampos,{"A1_NOME","C",TamSx3("A1_NOME")[1],TamSx3("A1_NOME")[2]})
	
	If Select("SA1TRB")<>0
		SA1TRB->(DbcloseArea())
		FERASE(cAliasTrab+GetDbExtension())
		FERASE(cIndex+OrdBagExt())				     
	Endif	
// colocar filial
	cAliasTrab := "SA1TRB"
	cArqTrab := CriaTrab(aCampos,.t.)
	dbUseArea(.T.,,cArqTrab,cAliasTrab,.F.)
	cIndex := CriaTrab(nil,.f.)
	cChave := "A1_COD+A1_LOJA"
	IndRegua("SA1TRB",cIndex,cChave,,,OemToAnsi(STR0173))
	dbSelectArea("SA1TRB")
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	dbSetOrder(1)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_EXECTELA       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a regra estando gravada ou em memoria para visualizaบฑฑ
ฑฑบ          ณcao/gravacao no CRM.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_EXECTELA(lPreview)

Local oBtnOkReg,oBtnCanReg
Local lInverte:=.F.,aCampos := {}, oMark
Default lPreview := .T.
Private cMarca:= GetMark()
Private oDlgReg 

AADD(aCampos,{"A1_OK","","  ",""})
AADD(aCampos,{"A1_COD","",OemToAnsi(STR0174),"@!"})
AADD(aCampos,{"A1_LOJA","",OemToAnsi(STR0175),"@!"})
AADD(aCampos,{"A1_NOME","",OemToAnsi(STR0176),"@!"}) 
FS_CRIAARQ()
SA1TRB->(Dbgotop())

//Grava o resultado da selecao dos clientes conforme a regra desejada

MSGRUN(OemToAnsi(STR0177),"",{||CursorWait(),Fs_LoadCli(lPreview),CursorArrow()})

// Mostra os clientes pre-selecionados

DEFINE MSDIALOG oDlgReg FROM 000,000 TO 337,600 TITLE OemToAnsi(STR0178) OF oMainWnd PIXEL 

  	oMark:=MsSelect():New("SA1TRB","A1_OK",,aCampos,,cMarca,{02,1,150,nMaxRight+4})
  	oMark:oBrowse:lhasMark := .t.
  	oMark:oBrowse:lCanAllmark := .t.
  	oMark:oBrowse:bAllMark := {|| Fs_Inverte(cMarca,@oMark)}

	If !lPreview
		DEFINE SBUTTON oBtnOk 	TYPE 01 FROM 153,002 OF oDlgReg ENABLE ONSTOP OemToAnsi(STR0179) ACTION Processa( { || FS_GRVREGRA()} )
	Endif   
	DEFINE SBUTTON oBtnCanc TYPE 02 FROM 153,040 OF oDlgReg ENABLE ONSTOP OemToAnsi(STR0010) ACTION FS_CANCREG() 

ACTIVATE MSDIALOG oDlgReg VALID FS_CANCREG() CENTER 

SA1TRB->(Dbclosearea())
If File(cArqTrab+GetDBExtension())
	Ferase(carqTrab+GetDBExtension())
Endif	
If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif	

cArqTrab := ""
cIndex := ""

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_CANCREGบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCancela/Finaliza a visualizacao do resultado da regra.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_CANCREG()
	If MsgYesNo(OemToAnsi(STR0180))
		oDlgReg:End()
	Else
		Return (.F.)
	Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRAVAREG       ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a chamada para a funcao de geracao de listas no CRM  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function FS_GRAVAREG()

SA1TRB->(Dbgotop())
Do While !SA1TRB->(Eof())
	If SA1TRB->A1_ok == cMarca // Esta Selecionado
		FS_GraCRM(aRegra[oLstregra:nAt,1],SA1TRB->A1_COD,SA1TRB->A1_LOJA) // Funcao que integra com o CRM
	Endif	
	SA1TRB->(Dbskip())
Enddo

Return
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_INVERTEบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTratamento de invercao de marcacao na MarkBrowse            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_Inverte(cMar,oMar)

Local nReg := SA1TRB->(Recno())

dbSelectArea("SA1TRB")
dbGoTop()
While !Eof() 
	RecLock("SA1TRB",.F.)
	IF A1_OK == cMar
		SA1TRB->A1_OK := "  "
	Else
		SA1TRB->A1_OK := cMar
	Endif
	MsUnlock()
	dbSkip()
Enddo
SA1TRB->(dbGoto(nReg))
oMar:oBrowse:Refresh(.t.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_LAODCLIบAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a carga dos clientes filtrados para geracao de lista บฑฑ
ฑฑบ          ณno CRM conforme a opcao selecionada e os preenchimento dos  บฑฑ
ฑฑบ          ณparametros do usuario.                                      บฑฑ
ฑฑบParametrosณlPreview = .T./.F. indica se utilizara as variaveis de memo บฑฑ
ฑฑบ          ณmoria ou ja gravada no arquivo                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Fs_LoadCli(lPreview)
Local nTipo, cRegra,nPos, nwnk,nVezes, nwnk2,cPict,nPosIni,nTam,nCalc
Private cVar,aDados := {} 

If lPreview
	nTipo := Iif(nRadio1==1,nRadio11,Iif(nRadio1==2,nRadio21,nRadio31))
	nTipo += Iif(nRadio1==1,10,Iif(nRadio1==2,20,30))
	nPos := Ascan(aPosicao,{|x| x == nTipo})
	For nwnk := 1 to Len(aPesqVar[nPos])
		Aadd(aDados,aPesqVar[nPos,nwnk])		
	Next
Else
	cRegra := aRegras[oLstRegra:nAt,1]
	VCE->(Dbseek(xFilial("VCE")+cRegra))
	nTipo := Val(Substr(VCE->VCE_REGRA,1,2))
	nTipo := Val(Substr(VCE->VCE_REGRA,4,2))+IIf(nTipo==1,10,IIf(nTipo==2,20,30))			
	nPosIni := 7	
	nwnk2 := Ascan(aEscolha,{|x| x[1]==nTipo})
	If Strzero(nTipo,2) $ "21,22,23,24,25" // estas opcoes dao get em 1 campo
		nVezes := 1
	Elseif Strzero(nTipo,2) $ "26,27,31,32,33" // estas opcoes dao get em 2 campos
		nVezes := 2
	Elseif Strzero(nTipo,2) $ "11,13,14,17" // esta opcao da get em 3 campos
		nVezes := 3
	Elseif Strzero(nTipo,2) $ "12,15,16,28" // estas opcoes dao get em 4 campos
		nVezes := 4
	Endif

	For nwnk := 1 to nVezes
		cPict := aEscolha[nwnk2,3]
		nTam  := aEscolha[nwnk2,5]
		nPos := At("|",Subs(VCE->VCE_REGRA,nPosIni,100))
		If nPos > 0
			If cPict=="C"
				nCalc := nTam-Len(Alltrim(Subs(VCE->VCE_REGRA,nPosini,nPos-1)))
			Endif
			aAdd(aDados,Iif(cPict=="C",Alltrim(Subs(VCE->VCE_REGRA,nPosini,nPos-1))+Space(nCalc),;
							Iif(cPict=="D",cTod(Subs(VCE->VCE_REGRA,nPosini,nPos-1)),;
												Val(Subs(VCE->VCE_REGRA,nPosini,nPos-1)))))
			nPosIni += nPos
		Else                
			If Len(Alltrim(Subs(VCE->VCE_REGRA,nPosini,100))) >0
				If cPict=="C"
					nCalc := nTam-Len(Alltrim(Subs(VCE->VCE_REGRA,nPosini,nPos-1)))
				Endif
				aAdd(aDados,Iif(cPict=="C",Alltrim(Subs(VCE->VCE_REGRA,nPosini,100))+Space(nCalc),;
								Iif(cPict=="D",cTod(Subs(VCE->VCE_REGRA,nPosini,100)),;
													 Val(Subs(VCE->VCE_REGRA,nPosini,100)))))
			Else
				aAdd(aDados,Iif(cPict=="C",Space(nTam),;
								Iif(cPict=="D",cTod(""),0)))
			Endif
		Endif		  
		nWnk2++
	Next
Endif

// Executa funcao conforme a Opcao
Do Case
	Case nTipo==11
		FS_GRVTI11()
   Case nTipo==12
		FS_GRVTI12()   
   Case nTipo==13
		FS_GRVTI13()   
   Case nTipo==14
		FS_GRVTI14()   
   Case nTipo==15
		FS_GRVTI15()   
   Case nTipo==16
		FS_GRVTI16()   
   Case nTipo==17
		FS_GRVTI17()   
   Case nTipo==21
		FS_GRVTI21()   
   Case nTipo==22
		FS_GRVTI22()   
   Case nTipo==23
		FS_GRVTI23()   
   Case nTipo==24
		FS_GRVTI24()   
   Case nTipo==25
		FS_GRVTI25()   
   Case nTipo==26
		FS_GRVTI26()   
   Case nTipo==27
		FS_GRVTI27()   
   Case nTipo==28 
		FS_GRVTI28()   
   Case nTipo==31 
		FS_GRVTI31()   
   Case nTipo==32 
		FS_GRVTI32()   
   Case nTipo==33 
		FS_GRVTI33()   
End Case

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI11บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Tipo de Servico              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI11()
Local cTipSer,dDatIni,dDatFin, cInd,cChav,nInd

DbselectArea("VO4")
cInd := CriaTrab(,.f.)
cChav:= "VO4_FILIAL+DTOS(VO4_DATFEC)"
IndRegua("VO4",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VO4")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

cTipSer := aDados[1]
dDatIni := aDados[2]
dDatFin := aDados[3]

If !Empty(cTipSer) .and. !Empty(dDatIni)
	VO2->(DbsetOrder(2))
	VO1->(DbsetOrder(1))
	DbselectArea("VO4")
	Dbseek(xFilial("VO4")+Dtos(dDatIni),.T.)

	Do While xFilial("VO4")+dTos(VO4->VO4_DATFEC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO4->(Eof())

		If !Empty(VO4->VO4_DATCAN) .or. VO4->VO4_TIPSER<>cTipSer
			VO4->(Dbskip())		
			Loop
		Endif	

		If VO2->(Dbseek(xFilial("VO2")+	VO4->VO4_NOSNUM)) .and.;
			VO1->(Dbseek(xFilial("VO1")+VO2->VO2_NUMOSV))
			FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)
	 	Endif		
		VO4->(Dbskip())		

	Enddo
	RetIndex("VO4")
	Ferase(cInd+OrdBagExt())

Endif

Return                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI11บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Grupo de Pecas / Codigo Pecasบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI12()
Local cCodGrp,cCodIte,dDatIni,dDatFin

cCodGrp := aDados[1]
cCodIte := aDados[2]
dDatIni := aDados[3]
dDatFin := aDados[4]

If !Empty(cCodGrp) .and. !Empty(dDatIni)
	VO2->(DbsetOrder(2))
	VO1->(DbsetOrder(1))
	DbselectArea("VO3")
	DbsetOrder(3)
	Dbseek(xFilial("VO3")+Dtos(dDatIni),.T.)

	Do While xFilial("VO3")+dTos(VO3->VO3_DATFEC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO3->(Eof())

		If !Empty(VO3->VO3_DATCAN) 
			VO3->(Dbskip())		
			Loop
		Endif	
		If VO3->VO3_GRUITE<>cCodGrp 
			VO3->(Dbskip())		
			Loop
		Endif			
		If !Empty(cCodIte)
			If VO3->VO3_CODITE<>cCodIte
				VO3->(Dbskip())		
				Loop
			Endif				
		Endif

		If VO2->(Dbseek(xFilial("VO2")+	VO3->VO3_NOSNUM)) .and.;
			VO1->(Dbseek(xFilial("VO1")+VO2->VO2_NUMOSV))
			FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)
	 	Endif		
		VO3->(Dbskip())		

	Enddo

Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI13บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Tipo de Pagamento            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI13()
Local cTipPag,dDatIni,dDatFin, cInd,cChav,nInd

DbselectArea("VO4")
cInd := CriaTrab(,.f.)
cChav:= "VO4_FILIAL+DTOS(VO4_DATFEC)"
IndRegua("VO4",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VO4")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

cTipPag := aDados[1]
dDatIni := aDados[2]
dDatFin := aDados[3]

If !Empty(cTipPag) .and. !Empty(dDatIni)
	VO2->(DbsetOrder(2))
	VO1->(DbsetOrder(1))
	SF2->(DbSetOrder(1))
	DbselectArea("VO4")
	Dbseek(xFilial("VO4")+Dtos(dDatIni),.T.)

	Do While xFilial("VO4")+dTos(VO4->VO4_DATFEC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO4->(Eof())

		If !Empty(VO4->VO4_DATCAN) .or. Empty(VO4->VO4_NUMNFI)
			VO4->(Dbskip())		
			Loop
		Endif	

		If VO2->(Dbseek(xFilial("VO2")+	VO4->VO4_NOSNUM)) .and.;
			VO1->(Dbseek(xFilial("VO1")+VO2->VO2_NUMOSV)) .and.;
			SF2->(Dbseek(xFilial("SF2")+VO4->VO4_NUMNFI+VO4->VO4_SERNFI)) .and.;
			SF2->F2_COND==cTipPag
			FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)
	 	Endif		
		VO4->(Dbskip())		

	Enddo
	RetIndex("VO4")
	Ferase(cInd+OrdBagExt())

Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI14บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Numero de Passagens na Oficinaฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI14()
Local nNumPas,dDatIni,dDatFin,nTotPas,aClientes := {},nPos

nNumPas := aDados[1]
dDatIni := aDados[2]
dDatFin := aDados[3]

If !Empty(nNumPas) .and. !Empty(dDatIni)
	VO1->(DbsetOrder(5))
	DbselectArea("VO1")
	Dbseek(xFilial("VO1")+Dtos(dDatIni),.T.)

	Do While xFilial("VO1")+dTos(VO1->VO1_DATABE) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO1->(Eof())

		If VO1->VO1_STATUS=="C" // Cancelada
			VO1->(Dbskip())		
			Loop
		Endif	
		If (nPos := Ascan(aClientes,{|x| x[1]+x[2]==VO1->VO1_PROVEI+VO1->VO1_LOJPRO})) == 0
			Aadd(aClientes,{VO1->VO1_PROVEI,VO1->VO1_LOJPRO,VO1->VO1_CHAINT,1})
		Else
			If aClientes[nPos,3]<> VO1->VO1_CHAINT
				aClientes[nPos,4]++
			Endif	
	 	Endif		
		VO1->(Dbskip())		
	Enddo
	For nPos := 1 To Len(aClientes)
		If aClientes[nPos,4] >= nNumPas
			FS_GRASA1TRB(aClientes[nPos,1],aClientes[nPos,2])
		Endif	
	Next
Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI15บAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Marca, Familia, Modelo e Seg บฑฑ
ฑฑบ          ณmento                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI15()
Local cMarca,cFamilia,cModelo,cSegmento

cMarca 	:= aDados[1]
cFamilia := aDados[2]
cModelo	:= aDados[3]
cSegmento:= aDados[4]

VO1->(DbsetOrder(1))
DbselectArea("VO1")
Dbseek(xFilial("VO1"),.T.)
VV1->(dbSetOrder(1))

Do While xFilial("VO1") == VO1_FILIAL .and. !VO1->(Eof()) .and. !Empty(cMarca)

	If VO1->VO1_STATUS=="C" // Cancelada
		VO1->(Dbskip())		
		Loop
	Endif	
	If VV1->(Dbseek(xFilial("VV1")+VO1->VO1_CHAINT))
		If VV1->VV1_CODMAR<>cMarca
			VO1->(Dbskip())
			Loop
		Endif
		If !Empty(cModelo)
			If VV1->VV1_MODVEI<>cModelo
				VO1->(Dbskip())
				Loop
			Endif
		Endif
		If !Empty(cSegmento)
			If Alltrim(VV1->VV1_SEGMOD)<>Alltrim(cSegmento)
				VO1->(Dbskip())
				Loop
			Endif
		Endif									
		If !Empty(cModelo+cSegmento) .and. !Empty(cFamilia)	
			If VV2->(Dbseek(xFilial("VV2")+cMarca+cModelo+cSegmento))
				If VV2->(VV2_GRUMOD)<>cFamilia
					VO1->(Dbskip())
					Loop
				Endif	
			Endif                             
		Endif	
		FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)		
	Endif
	VO1->(Dbskip())		
Enddo

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI16ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Marca e Codigo de Servico    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI16()
Local cMarca,cCodSer,dDatIni,dDatFin, cInd,cChav,nInd

DbselectArea("VO4")
cInd := CriaTrab(,.f.)
cChav:= "VO4_FILIAL+DTOS(VO4_DATFEC)"
IndRegua("VO4",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VO4")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

cMarca  := aDados[1]
cCodSer := aDados[2]
dDatIni := aDados[3]
dDatFin := aDados[4]

If !Empty(dDatIni) .and. !Empty(cMarca)
	VO2->(DbsetOrder(2))
	VO1->(DbsetOrder(1))
	VV1->(DbsetOrder(1))
	DbselectArea("VO4")
	Dbseek(xFilial("VO4")+Dtos(dDatIni),.T.)

	Do While xFilial("VO4")+dTos(VO4->VO4_DATFEC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO4->(Eof())

		If !Empty(VO4->VO4_DATCAN) 
			VO4->(Dbskip())		
			Loop
		Endif	

		If VO2->(Dbseek(xFilial("VO2")+	VO4->VO4_NOSNUM)) .and.;
			VO1->(Dbseek(xFilial("VO1")+VO2->VO2_NUMOSV)) .and.;
			VV1->(Dbseek(xFilial("VV1")+VO1->VO1_CHAINT)) .and.;
			VV1->VV1_CODMAR==cMarca
			If !Empty(cCodSer) .and. cCodSer==VO4->VO4_CODSER
				FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)
			Elseif Empty(cCodSer)
				FS_GRASA1TRB(VO1->VO1_PROVEI,VO1->VO1_LOJPRO)
			Endif	
	 	Endif		
		VO4->(Dbskip())		

	Enddo
	RetIndex("VO4")
	Ferase(cInd+OrdBagExt())

Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI17ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Oficina por Tipo de Tempo                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI17()
Local cTipTem,dDatIni,dDatFin, cInd,cChav,nInd, aClientes := {}, nPos

DbselectArea("VO4")
cInd := CriaTrab(,.f.)
cChav:= "VO4_FILIAL+DTOS(VO4_DATFEC)"
IndRegua("VO4",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VO4")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

cTipTem := aDados[1]
dDatIni := aDados[2]
dDatFin := aDados[3]

If !Empty(dDatIni) .and. !Empty(cTipTem)
	VO2->(DbsetOrder(2))
	VO1->(DbsetOrder(1))

	DbselectArea("VO4")
	Dbseek(xFilial("VO4")+Dtos(dDatIni),.T.)

	Do While xFilial("VO4")+dTos(VO4->VO4_DATFEC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VO4->(Eof())

		If !Empty(VO4->VO4_DATCAN) .or. VO4->VO4_TIPTEM<>cTipTem
			VO4->(Dbskip())		
			Loop
		Endif	

		If VO2->(Dbseek(xFilial("VO2")+	VO4->VO4_NOSNUM)) .and.;
			VO1->(Dbseek(xFilial("VO1")+VO2->VO2_NUMOSV))

			If (nPos := Ascan(aClientes,{|x| x[1]+x[2]==VO1->VO1_PROVEI+VO1->VO1_LOJPRO})) == 0
				Aadd(aClientes,{VO1->VO1_PROVEI,VO1->VO1_LOJPRO})
	 		Endif		
		Endif
		VO4->(Dbskip())
	Enddo
	For nPos := 1 To Len(aClientes)
		FS_GRASA1TRB(aClientes[nPos,1],aClientes[nPos,2])
	Next
	RetIndex("VO4")
	Ferase(cInd+OrdBagExt())

Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI21ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Tipo de Seguro              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI21()
Local cTipSeg,cInd,cChav,nInd,cFor

cTipSeg  := aDados[1]
DbselectArea("VC6")
cInd := CriaTrab(,.f.)
cChav:= "VC6_FILIAL+VC6_TIPSEG"
cFor := "Alltrim(VC6_TIPSEG)=='"+Alltrim(cTipSeg)+"'"
IndRegua("VC6",cInd,cChav,,cFor,OemToAnsi(STR0173))
nInd := RetIndex("VC6")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)
Dbseek(xFilial("VC6"),.T.)

Do While xFilial("VC6")==VC6_FILIAL .and. !VC6->(Eof())
	FS_GRASA1TRB(VC6->VC6_CODCLI,VC6->VC6_LOJA)
	VC6->(Dbskip())		
Enddo

RetIndex("VC6")
Ferase(cInd+OrdBagExt())
Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI22ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Seguradora                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI22()
Local cTipSeg,cInd,cChav,nInd,cFor

cTipSeg  := aDados[1]
DbselectArea("VC6")
cInd := CriaTrab(,.f.)
cChav:= "VC6_FILIAL+VC6_SEGURA"
cFor := "Alltrim(VC6_SEGURA)=='"+Alltrim(cTipSeg)+"'"
IndRegua("VC6",cInd,cChav,,cFor,OemToAnsi(STR0173))
nInd := RetIndex("VC6")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)
Dbseek(xFilial("VC6"),.T.)

Do While xFilial("VC6")==VC6_FILIAL .and. !VC6->(Eof())
	FS_GRASA1TRB(VC6->VC6_CODCLI,VC6->VC6_LOJA)
	VC6->(Dbskip())		
Enddo

RetIndex("VC6")
Ferase(cInd+OrdBagExt())

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI23ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Tipo de Contato             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI23()
Local cTipCon,cInd,cChav,nInd,cFor

cTipCon  := aDados[1]
DbselectArea("VC1")
cInd := CriaTrab(,.f.)
cChav:= "VC1_FILIAL+VC1_TIPCON"
cFor := "Alltrim(VC1_TIPCON)=='"+Alltrim(cTipCon)+"' .and. !Empty(VC1_DATVIS)"
IndRegua("VC1",cInd,cChav,,cFor,OemToAnsi(STR0173))
nInd := RetIndex("VC1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)
Dbseek(xFilial("VC1"),.T.)

Do While xFilial("VC1")==VC1_FILIAL .and. !VC1->(Eof())
	FS_GRASA1TRB(VC1->VC1_CODCLI,VC1->VC1_LOJA)
	VC1->(Dbskip())		
Enddo

RetIndex("VC1")
Ferase(cInd+OrdBagExt())

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI24ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Tipo de Abordagem           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI24()
Local cTipAbo,cInd,cChav,nInd,cFor

cTipAbo  := aDados[1]
DbselectArea("VC1")
cInd := CriaTrab(,.f.)
cChav:= "VC1_FILIAL+VC1_CODABO"
cFor := "Alltrim(VC1_CODABO)=='"+Alltrim(cTipAbo)+"' .and. !Empty(VC1_DATVIS)"
IndRegua("VC1",cInd,cChav,,cFor,OemToAnsi(STR0173))
nInd := RetIndex("VC1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)
Dbseek(xFilial("VC1"),.T.)

Do While xFilial("VC1")==VC1_FILIAL .and. !VC1->(Eof())
	FS_GRASA1TRB(VC1->VC1_CODCLI,VC1->VC1_LOJA)
	VC1->(Dbskip())		
Enddo

RetIndex("VC1")
Ferase(cInd+OrdBagExt())

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI25ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Preferencia de Pagamento    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI25()
Local cPrePag,cInd,cChav,nInd,cFor

cPrePag  := aDados[1]
DbselectArea("VC1")
cInd := CriaTrab(,.f.)
cChav:= "VC1_FILIAL+VC1_PREPAG"
cFor := "Alltrim(VC1_PREPAG)=='"+Alltrim(cPrePag)+"' .and. !Empty(VC1_DATVIS)"
IndRegua("VC1",cInd,cChav,,cFor,OemToAnsi(STR0173))
nInd := RetIndex("VC1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)
Dbseek(xFilial("VC1"),.T.)

Do While xFilial("VC1")==VC1_FILIAL .and. !VC1->(Eof())
	FS_GRASA1TRB(VC1->VC1_CODCLI,VC1->VC1_LOJA)
	VC1->(Dbskip())		
Enddo

RetIndex("VC1")
Ferase(cInd+OrdBagExt())

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI26ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Veiculos Novos vendidos no  บฑฑ
ฑฑบ          ณperiodo                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI26()
Local dDatIni, dDatFin

dDatIni := aDados[1]
dDatFin := aDados[2]

DbselectArea("VV0")
VVA->(DbSetOrder(1))
VV0->(DbSetOrder(2))
VV0->(Dbseek(xFilial("VV0")+"0"+DTOS(dDatIni),.T.))

If !Empty(dDatIni)
	Do While VV0->VV0_FILIAL== xFilial("VV0") .and. ;
				Dtos(VV0->VV0_DATMOV) <= Iif(Empty(dDatFin),"99999999",Dtos(dDatFin)) .and.;
				!VV0->(Eof())
		If VV0->VV0_OPEMOV<>"0"
			Exit
		Endif	
		If VVA->(Dbseek(xFilial("VVA")+VV0->VV0_NUMTRA)) .and.;
			VVA->VVA_ESTVEI=="0" .and. VVA->VVA_SIMVDA == "V"
			FS_GRASA1TRB(VV0->VV0_CODCLI,VV0->VV0_LOJA)			
		Endif
		VV0->(Dbskip())
	Enddo
Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI27ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Veiculos Usados vendidos no บฑฑ
ฑฑบ          ณperiodo                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI27()
Local dDatIni, dDatFin

dDatIni := aDados[1]
dDatFin := aDados[2]

DbselectArea("VV0")
VVA->(DbSetOrder(1))
VV0->(DbSetOrder(2))
VV0->(Dbseek(xFilial("VV0")+"0"+DTOS(dDatIni),.T.))

If !Empty(dDatIni)
	Do While VV0->VV0_FILIAL== xFilial("VV0") .and. ;
				Dtos(VV0->VV0_DATMOV) <= Iif(Empty(dDatFin),"99999999",Dtos(dDatFin)) .and.;
				!VV0->(Eof())
		If VV0->VV0_OPEMOV<>"1"
			Exit
		Endif	
		If VVA->(Dbseek(xFilial("VVA")+VV0->VV0_NUMTRA)) .and.;
			VVA->VVA_ESTVEI=="1" .and. VVA->VVA_SIMVDA == "V"
			FS_GRASA1TRB(VV0->VV0_CODCLI,VV0->VV0_LOJA)			
		Endif
		VV0->(Dbskip())
	Enddo
Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI28ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Veiculos por Marca, Familia, Modelo e Segบฑฑ
ฑฑบ          ณmento                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVTI28()
Local cMarca,cFamilia,cModelo,cSegmento

cMarca 	:= aDados[1]
cFamilia := aDados[2]
cModelo	:= aDados[3]
cSegmento:= aDados[4]

VV1->(DbsetOrder(1))
DbselectArea("VV1")
Dbseek(xFilial("VV1"),.T.)

Do While xFilial("VV1") == VV1_FILIAL .and. !VV1->(Eof()) .and. !Empty(cMarca)

	If VV1->VV1_CODMAR<>cMarca
		VV1->(Dbskip())
		Loop
	Endif
	If !Empty(cModelo)
		If VV1->VV1_MODVEI<>cModelo
			VV1->(Dbskip())
			Loop
		Endif
	Endif
	If !Empty(cSegmento)
		If Alltrim(VV1->VV1_SEGMOD)<>Alltrim(cSegmento)
			VV1->(Dbskip())
			Loop
		Endif
	Endif									
	If !Empty(cModelo+cSegmento) .and. !Empty(cFamilia)	
		If VV2->(Dbseek(xFilial("VV2")+cMarca+cModelo+cSegmento))
			If VV2->(VV2_GRUMOD)<>cFamilia
				VV1->(Dbskip())
				Loop
			Endif	
		Endif                             
	Endif	
	FS_GRASA1TRB(VV1->VV1_PROATU,VV1->VV1_LJPATU)		
	VV1->(Dbskip())		

Enddo

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI31ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Pecas (balcao) dos orcamentos concretiza-บฑฑ
ฑฑบ          ณdos dentro de um periodo                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI31()
Local nInd,cInd,cChav,cCond,dDatIni,dDatFin
                                       
dDatIni 	:= aDados[1]
dDatFin	:= aDados[2]

DbselectArea("VS1")
cInd := CriaTrab(,.f.)
cChav:= "VS1_FILIAL+DTOS(VS1_DATORC)"
cCond:= "VS1_TIPORC=='1' .and. !Empty(VS1->VS1_NUMNFI)"
IndRegua("VS1",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VS1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

If !Empty(dDatIni)
	Dbseek(xFilial("VS1")+Dtos(dDatIni),.T.)

	Do While xFilial("VS1")+dTos(VS1->VS1_DATORC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VS1->(Eof())

		FS_GRASA1TRB(VS1->VS1_CLIFAT,VS1->VS1_LOJA)
		VS1->(Dbskip())		

	Enddo
	RetIndex("VS1")
	Ferase(cInd+OrdBagExt())

Endif

Return                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI32ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Pecas (balcao) dos orcamentos vencidos e บฑฑ
ฑฑบ          ณnao concretizados num periodos.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI32()
Local nInd,cInd,cChav,cCond,dDatIni,dDatFin
                                       
dDatIni 	:= aDados[1]
dDatFin	:= aDados[2]

DbselectArea("VS1")
cInd := CriaTrab(,.f.)
cChav:= "VS1_FILIAL+DTOS(VS1_DATORC)"
cCond:= "VS1_TIPORC=='1' .and. Empty(VS1->VS1_NUMNFI) .and. VS1->VS1_DATVAL < dDataBase"
IndRegua("VS1",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VS1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

If !Empty(dDatIni)
	Dbseek(xFilial("VS1")+Dtos(dDatIni),.T.)

	Do While xFilial("VS1")+dTos(VS1->VS1_DATORC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VS1->(Eof())

		FS_GRASA1TRB(VS1->VS1_CLIFAT,VS1->VS1_LOJA)
		VS1->(Dbskip())		

	Enddo
	RetIndex("VS1")
	Ferase(cInd+OrdBagExt())

Endif

Return                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVTI33ณAutor  ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a Regra de Pecas (balcao) dos orcamentos vendidos e บฑฑ
ฑฑบ          ณque sejam de clientes atacado.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRVTI33()
Local nInd,cInd,cChav,cCond,dDatIni,dDatFin
                                       
dDatIni 	:= aDados[1]
dDatFin	:= aDados[2]

DbselectArea("VS1")
cInd := CriaTrab(,.f.)
cChav:= "VS1_FILIAL+DTOS(VS1_DATORC)"
cCond:= "VS1_TIPORC=='1' .and. !Empty(VS1->VS1_NUMNFI)"
IndRegua("VS1",cInd,cChav,,,OemToAnsi(STR0173))
nInd := RetIndex("VS1")+1
#IFNDEF TOP
	dbSetIndex(cInd+OrdBagExt())
#ENDIF
dbSetOrder(nInd)

If !Empty(dDatIni)
	Dbseek(xFilial("VS1")+Dtos(dDatIni),.T.)
	VAI->(DbsetOrder(4))
	Do While xFilial("VS1")+dTos(VS1->VS1_DATORC) <= Iif(Empty(dDatFin),"99999999",dTos(dDatFin)) .and. !VS1->(Eof())
		If VAI->(Dbseek(xFilial("VAI")+VS1->VS1_CODVEN)) .and. VAI->VAI_TIPVEN=="2"
			FS_GRASA1TRB(VS1->VS1_CLIFAT,VS1->VS1_LOJA)
		Endif
		VS1->(Dbskip())		
	Enddo
	RetIndex("VS1")
	Ferase(cInd+OrdBagExt())

Endif

Return                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRASA1TRB      ณRicardo Farinelli   บ Data ณ  10/15/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o arquivo temporario para visualizacao dos clientes   บฑฑ
ฑฑบ          ณque irao para a lista do CRM                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao de Concessionarias                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_GRASA1TRB(cCli,cLoj)

SA1->(DbsetOrder(1))
If SA1->(Dbseek(xFilial("SA1")+cCli+cLoj))
	If !SA1TRB->(Dbseek(cCli+cLoj))
		Reclock("SA1TRB",.T.)
		SA1TRB->A1_COD := SA1->A1_COD
		SA1TRB->A1_LOJA:= SA1->A1_LOJA
		SA1TRB->A1_NOME:= SA1->A1_NOME
		MsUnlock()
	Endif	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFG_GRVREGRA    r  ณRicardo Farinelli   บ Data ณ  10/31/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera lista no CRM                                           บฑฑ
ฑฑบParametrosณcRegra   = opcional - posiciona na regra do VCE             บฑฑ
ฑฑบ          ณcCliente = opcional - passar cliente + loja                 บฑฑ
ฑฑบ          ณnTipo    = opcional - passar 1 - oficina, 2 - veiculos e    บฑฑ
ฑฑบ          ณ           3 - pecas                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function FS_GRVREGRA(cRegra,cCliente,nTipo)
Local aCab := {}, aItens := {},aAlias := sGetArea(),lRet := .T.
Local dDataGer := dDataBase // data pra frente a gerar a lista
If Type("lMsErroAuto") == "U"
	Private lMsErroAuto := .F.
Endif
If Type("lMsHelpAuto") == "U"
	Private lMsHelpAuto := .T.
Endif	
If Type("lMsFinalAuto") == "U"
	Private lMsFinalAuto := .F.
Endif	

Default cCliente := ""
Default nTipo := 0
Default cRegra := VCE->VCE_LISTA
sGetArea(aAlias,Alias())
sGetArea(aAlias,"AC8")

If !FG_PESQTAB("VCE") 
	If InTransact()
		lMsHelpAuto := .T.
		lMsErroAuto := .T.	
	Endif	
	Return .F.
Endif

If Substr(GetMv("MV_CRMVEI",,"N"),1,1)=="N"
	If InTransact()
		lMsHelpAuto := .T.
		lMsErroAuto := .T.	
	Endif	
	Help(" ",1,"NOCRMVEI")
	Return .F.
Endif	
If nTipo == 1
	If Substr(GetMv("MV_CRMVEI",,"N"),2,1)=="N"
		If InTransact()
			lMsHelpAuto := .T.
			lMsErroAuto := .T.	
		Endif	
		Help(" ",1,"NOCRMVEI")
		Return .F.            
	Endif	
	dDataGer += GetMv("MV_DATCRMO",,2)
Elseif nTipo == 2
   If Substr(GetMv("MV_CRMVEI",,"N"),3,1)=="N"
		If InTransact()
			lMsHelpAuto := .T.
			lMsErroAuto := .T.	
		Endif	
		Help(" ",1,"NOCRMVEI")
		Return .F.            
	Endif	
	dDataGer += GetMv("MV_DATCRMV",,2)
Elseif nTipo == 3
   If Substr(GetMv("MV_CRMVEI",,"N"),4,1)=="N"
		If InTransact()
			lMsHelpAuto := .T.
			lMsErroAuto := .T.	
		Endif	
		Help(" ",1,"NOCRMVEI")
		Return .F.            
	Endif	
	dDataGer += GetMv("MV_DATCRMP",,2)
Endif

// Posiciona na regra
VCE->(Dbseek(xFilial("VCE")+cRegra))

// Adiciona o Cabecalho
Aadd(aCab,{"U4_LISTA"    ,GetSxeNum("SU4","U4_LISTA"),nil}) 
Aadd(aCab,{"U4_DESC"    ,VCE->VCE_DESC,nil}) 
Aadd(aCab,{"U4_DATA"    ,dDataGer,nil}) 
Aadd(aCab,{"U4_TIPO"    ,VCE->VCE_TIPO,nil})
Aadd(aCab,{"U4_FORMA"    ,"1",nil}) 
Aadd(aCab,{"U4_TELE"    ,VCE->VCE_TELE,nil})
Aadd(aCab,{"U4_TIPOTEL"    ,VCE->VCE_TIPOTEL,nil})

If !Empty(VCE->VCE_CODCAM)
	Aadd(aCab,{"U4_CODCAMP"    ,VCE->VCE_CODCAMP,nil})
	Aadd(aCab,{"U4_DESCCAM"    ,VCE->VCE_DESCCA,nil})
Endif	
If !Empty(VCE->VCE_SCRIPT)
	Aadd(aCab,{"U4_SCRIPT"    ,VCE->VCE_SCRIPT,nil}) 
	Aadd(aCab,{"U4_EVENTO"    ,VCE->VCE_EVENTO,nil})
Endif

Aadd(aCab,{"U4_STATUS"    ,"1",nil}) 
Aadd(aCab,{"AUTENTIDADE"    ,"SA1",nil}) 


// Adiciona os Itens

AC8->(DbSetOrder(2))
If nTipo == 0 // Atravez do Wizard

	DbselectArea("SA1TRB")
	DbgoTop()
	Do While !Eof()
		If A1_OK == cMarca
			If AC8->(Dbseek(xFilial("AC8")+"SA1"+xFilial("SA1")+SA1TRB->(A1_COD+A1_LOJA)))
				Aadd(aItens,	{{"U6_FILENT"    ,'  ',nil},;  
									{"U6_ENTIDA"    ,"SA1",nil} ,;
									{"U6_CODENT"    ,A1_COD+A1_LOJA,nil} ,;
									{"U6_ORIGEM"    ,"1",nil} ,;
									{"U6_CONTATO"   ,AC8->AC8_CODCON,nil} ,;
									{"U6_STATUS"    ,"1",nil}}) 
			Endif							
		Endif
		Dbskip()
	Enddo
	ProcRegua(1)
Else // Oficina / Veiculos / Pecas
	If AC8->(Dbseek(xFilial("AC8")+"SA1"+xFilial("SA1")+cCliente))
		Aadd(aItens,	{{"U6_FILENT"    ,'  ',nil},;  
							{"U6_ENTIDA"    ,"SA1",nil} ,;
							{"U6_CODENT"    ,cCliente,nil} ,;
							{"U6_ORIGEM"    ,"1",nil} ,;
							{"U6_CONTATO"   ,AC8->AC8_CODCON,nil} ,;
							{"U6_STATUS"    ,"1",nil}}) 
	Endif							
Endif
	
If Len(aItens) > 0 
	If nTipo == 0 // wizard
		IncProc(OemToAnsi(STR0181)) // Aguarde... Processando CRM
	Endif
	Begin Transaction 

		MsExecAuto({|w,x,y|TMKA061(w,x,y)},aCab,aItens,3)

		If lMsErroAuto
			lRet := .F.
		Else 
			ConfirmSx8()
		EndIf

	End Transaction 
Else 
	lRet := .F.
Endif

sRestArea(aAlias)

If !InTransact() .and. lMsErroAuto
	MostraErro()
Endif	
lMsHelpAuto := .f.

Return lRet