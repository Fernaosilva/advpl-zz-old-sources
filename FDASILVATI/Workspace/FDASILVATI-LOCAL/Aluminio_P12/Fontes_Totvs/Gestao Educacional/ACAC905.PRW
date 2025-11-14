#INCLUDE "Protheus.ch" 
#Include "acac905.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAC905   บAutor  ณDenis D. Almeida    บ Data ณ  15/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta de Familias X Membros X Veiculos                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAC905

Local nOpc		 	:= 0
Local lRet         	:= .T.
Local oRG
Local cRG           := ""
Local oCPF
Local cCPF          := ""
Local aTitles 	    := {STR0002,STR0003 }
Local aInfo 		:= {}

Private cCadastro   := STR0001
Private aSize     	:= MsAdvSize(,.F.,430)
Private aObjects  	:= {}
Private aPosObj   	:= {}
Private aPosGetD    := {}
Private oDlg
Private cCodAl      := Space(TamSX3("JA2_NUMRA")[1])
Private oFamil
Private cFamil      := Space(TamSX3("JHO_NOMFAM")[1])
Private aGerFlh     := {}
Private aListAlu    := {}
Private oListAlu
Private cListAlu    := ""
Private cListTot    := ""
Private oFolder
Private oListMem
Private oListVei
Private aListMem  	:= {}
Private aListVei  	:= {}
Private cVarMem 	:= ""
Private cVarVei 	:= ""
Private aListTot    := {}
Private oListTot
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Devolve o tamanho da tela atualmente no micro do usuario.             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aSizeAut 	:= MsAdvSize()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega definicoes de objetos para calculo automatico         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aObjects, { 200, 200, .T., .T. })
aAdd( aObjects, { 130, 130, .T., .T. })

aInfo    := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects, .T. )
aPosGetD := { 2, 2, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIncializa variแveis para posterior anแlise de informa็๕esณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg FROM  aSizeAut[7],00  TO aSizeAut[6],aSizeAut[5] TITLE cCadastro PIXEL

//ฺฤฤฤฤฤฤฤฤฤฤฟ
//ณAluno     ณ
//ภฤฤฤฤฤฤฤฤฤฤู
@ 020,005 SAY STR0004 SIZE 38,8 OF oDlg PIXEL
@ 020,028 MSGET cCodAl SIZE 45,7 OF oDlg PIXEL F3 "J66" VALID ExistCpo("JA2",cCodAl) .and. ACAC905Fil( @cCodAl )
@ 020,073 MSGET  if(!Empty(cCodAl),Posicione("JA2",1,xFilial("JA2")+cCodAl,"JA2_NOME"),Space(TamSX3("JA2_NOME")[1])) SIZE 100,7 OF oDlg PIXEL WHEN .F.

@ 020,190 SAY "Clใ" SIZE 38,8 OF oDlg PIXEL
@ 020,208 MSGET oFamil Var cFamil SIZE 100,7 OF oDlg PIXEL WHEN .F. PicTure PesqPict("JHO","JHO_NOMFAM")

@ 040,006 LISTBOX oListAlu VAR cListAlu Fields HEADER STR0005,STR0006,STR0007,STR0008,STR0009,STR0010,STR0011,STR0012,STR0013 SIZE aSizeAut[6]-iif(aSizeAut[6]==420,25,95), 40 OF oDlg PIXEL

if !Len(aGerFlh) > 0
	aAdd(aListAlu , {	Space(TamSx3("JAH_CURSO")[1]),;
						PADR(Space(TamSx3("JAF_DESC")[1]),35),;
						Space(TamSx3("JBE_PERLET")[1]),;
						Space(TamSx3("JA2_NUMRA")[1]),;
						Space(TamSx3("JAH_DESC")[1]),;
						Space(TamSx3("JAF_AREA")[1]),;
						Space(TamSx3("JAH_VERSAO")[1]),;
						Space(TamSx3("JAH_CARGA")[1]),;
						Space(TamSx3("JAH_TURNO")[1]) })   // Array com valores vazios para dar
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ    // Carga incial ao ListBox
	//ณMontagem inicial do ListBoxณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oListAlu:SetArray(aListAlu)
	oListAlu:bLine := { || {aListAlu[oListAlu:nAt,01],;
							aListAlu[oListAlu:nAt,02],;
							aListAlu[oListAlu:nAt,03],;
							aListAlu[oListAlu:nAt,04],;
							aListAlu[oListAlu:nAt,05],;
							aListAlu[oListAlu:nAt,06],;
							aListAlu[oListAlu:nAt,07],;
							aListAlu[oListAlu:nAt,08],;
							aListAlu[oListAlu:nAt,09] }}
endif

@ 090,006 LISTBOX oListTot VAR cListTot Fields HEADER STR0026,STR0027,STR0028,STR0029,STR0030,STR0031,STR0032 SIZE aSizeAut[6]-iif(aSizeAut[6]==420,25,95), 50 OF oDlg PIXEL

if !Len(aGerFlh) > 0
	aAdd(aListTot, {	Space(TamSx3("JA2_NUMRA")[1]),;
						PADR(Space(TamSx3("JA2_NOME")[1]),35),;
						Space(TamSx3("JBE_CODCUR")[1]),;
						Space(TamSx3("JAH_DESC")[1]),;
						Space(TamSx3("JBE_TURMA")[1]),;
						Space(TamSx3("JBE_PERLET")[1]),;
						Space(TamSx3("JBE_HABILI")[1]) })   // Array com valores vazios para dar
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ    // Carga incial ao ListBox
	//ณMontagem inicial do ListBoxณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oListTot:SetArray(aListTot)
	oListTot:bLine := { || {aListTot[oListTot:nAt,01],;
							aListTot[oListTot:nAt,02],;
							aListTot[oListTot:nAt,03],;
							aListTot[oListTot:nAt,04],;
							aListTot[oListTot:nAt,05],;
							aListTot[oListTot:nAt,06],;
							aListTot[oListTot:nAt,07] }}
endif

// Membros
If Empty(aListMem)
	Aadd(aListMem, { "", ""})
EndIf
// Veiculos
If Empty(aListVei)
	Aadd(aListVei, { "","","", "", "" })
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem dos Folders							 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{},oDlg,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)
oFolder:bSetOption := ( {|nNewOption| Ac905Option( nNewOption ) })
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do primeiro Folder - "Familia X Membros" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 2,2 LISTBOX oListMem VAR cVarMem Fields HEADER STR0014,STR0016 SIZE aPosObj[2,4]-9, aPosObj[2,3]-aPosObj[2,1]-17 OF oFolder:aDialogs[1] PIXEL
oListMem:SetArray(aListMem)
oListMem:bLine := { || { aListMem[oListMem:nAt][1], aListMem[oListMem:nAt,2] }}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do segundo Folder - "Familia X Veiculos" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 2,2 LISTBOX oListVei VAR cVarVei Fields HEADER STR0014,"Modelo",STR0020,STR0021,STR0022,STR0023 SIZE aPosObj[2,4]-9, aPosObj[2,3]-aPosObj[2,1]-17 OF oFolder:aDialogs[2] PIXEL
oListVei:SetArray(aListVei)
oListVei:bLine := { || { aListVei[oListVei:nAt][1], aListVei[oListVei:nAt,2],aListVei[oListVei:nAt,3],aListVei[oListVei:nAt,4],aListVei[oListVei:nAt,5] }}

@ 002,002 TO  iif(aSizeAut[6]==420,200,170),aSizeAut[6]-iif(aSizeAut[6]==420,25,81)  LABEL STR0024 OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{||oDlg:End()})

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAC905FilบAutor  ณDenis Dias          บ Data ณ  15/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltra informa็๕es relacionando a consulta                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educaional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAC905Fil( cNumRA )

Local oEnable  		:= LoadBitmap( GetResources(), "ENABLE" )
Local oDisable 		:= LoadBitmap( GetResources(), "DISABLE" )
Local cCodFam   	:= ""

If (Empty(cNumRA)) .or. ( !Empty(cNumRA) )
	// Alimenta ListBox com Cursos do Aluno
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek(xFilial("JBE") + cNumRA ) )
	aListAlu := {}
	aListMem := {}
	aListVei := {}
	aListTot := {}
	
	while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA == xFilial("JBE")+cNumRA )
		if JBE->JBE_ATIVO == "1" .and. JBE->JBE_SITUAC == "2"
			aAdd(aListAlu , {	Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_COD" ),;
								Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_DESC" ),;
								padr(JBE->JBE_PERLET,TamSX3("JBE_PERLET")[1]),;
								cNumRA,;
								Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC"),;
								Posicione("JAG",1,xFilial("JAG")+Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_AREA" ),"JAG_DESC"),;
								Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_VERSAO"),;
								Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_CARGA"),;
								Tabela("F5",Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_TURNO"),.F.) })  // Array com valores trazidos da JBE
		endif
		JBE->( dbSkip() )
	end
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontagem inicial do ListBoxณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if Len(aListAlu) > 0
		oListAlu:SetArray(aListAlu)
		oListAlu:bLine := { || {aListAlu[oListAlu:nAt,01],;
								aListAlu[oListAlu:nAt,02],;
								aListAlu[oListAlu:nAt,03],;
								aListAlu[oListAlu:nAt,04],;
								aListAlu[oListAlu:nAt,05],;
								aListAlu[oListAlu:nAt,06],;
								aListAlu[oListAlu:nAt,07],;
								aListAlu[oListAlu:nAt,08],;
								aListAlu[oListAlu:nAt,09]}}
		oListAlu:Refresh()
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a entrada de dados do arquivo                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Private aTELA[0][0],aGETS[0]
	if JA2->( FieldPos("JA2_CODFAM") ) > 0
		cCodFam := Posicione("JA2",1,xFilial("JA2")+cNumRA,"JA2_CODFAM")
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEfetua listagem de Alunos que tem vinculo com a Familia relacionada a consulta efetuada para o RA subsequente.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JA2->( dbOrderNickName("JA210") )
	JA2->( dbSeek(xFilial("JA2")+cCodFam ) )
	
	while JA2->( !eof() .and. JA2_FILIAL+JA2_CODFAM == xFilial("JA2")+cCodFam )
		if JA2->JA2_NUMRA != cNumRA
			aAdd(aListTot, {	JA2->JA2_NUMRA,;
								PADR(JA2->JA2_NOME,35),;
								Posicione("JBE",3,xFilial("JBE")+"1"+JA2->JA2_NUMRA,"JBE_CODCUR"),;
								Posicione("JAH",1,xFilial("JAH")+Posicione("JBE",3,xFilial("JBE")+"1"+JA2->JA2_NUMRA,"JBE_CODCUR"),"JAH_DESC"),;
								Posicione("JBE",3,xFilial("JBE")+"1"+JA2->JA2_NUMRA,"JBE_TURMA"),;
								Posicione("JBE",3,xFilial("JBE")+"1"+JA2->JA2_NUMRA,"JBE_PERLET"),;
								Posicione("JDK",1,xFilial("JDK")+Posicione("JBE",3,xFilial("JBE")+"1"+JA2->JA2_NUMRA,"JBE_HABILI"),"JDK_DESC") })   // Array com valores vazios para dar
		endif
		JA2->( dbSkip() )
	end
	
	if Len(aListTot) > 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ    // Carga incial ao ListBox
		//ณMontagem inicial do ListBoxณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oListTot:SetArray(aListTot)
		oListTot:bLine := { || {aListTot[oListTot:nAt,01],;
								aListTot[oListTot:nAt,02],;
								aListTot[oListTot:nAt,03],;
								aListTot[oListTot:nAt,04],;
								aListTot[oListTot:nAt,05],;
								aListTot[oListTot:nAt,06],;
								aListTot[oListTot:nAt,07] }}
		oListTot:Refresh()   
	else
	    AaDD( aListTot, { "","","","","","","" } )
	    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ    // Carga incial ao ListBox
		//ณMontagem inicial do ListBoxณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oListTot:SetArray(aListTot)
		oListTot:bLine := { || {aListTot[oListTot:nAt,01],;
								aListTot[oListTot:nAt,02],;
								aListTot[oListTot:nAt,03],;
								aListTot[oListTot:nAt,04],;
								aListTot[oListTot:nAt,05],;
								aListTot[oListTot:nAt,06],;
								aListTot[oListTot:nAt,07] }}
		oListTot:Refresh()   
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera ListBox do Folder "Membros"           				   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JHP")			// Contas a receber
	dbSetOrder(1)				// Ordem: RA + Vencimento + Prefixo
	dbSeek(xFilial("JHP")+cCodFam)
	
	While JHP->JHP_FILIAL+JHP->JHP_CODFAM == xFilial("JHP")+cCodFam
		Aadd(aListMem, {JHP->JHP_ITEM,;
						JHP->JHP_NOMMEM })
		JHP->( dbSkip() )
	Enddo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se nao houver valores, adiciona ao array um elemento em branco.          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty(aListMem)
		Aadd(aListMem, { "", "" })
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera array para ListBox do Folder "Veiculos"     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JHQ")			// Contas a receber
	dbSetOrder(1)				// Ordem: RA + Vencimento + Prefixo
	dbSeek(xFilial("JHQ")+cCodFam)
	
	While JHQ->JHQ_FILIAL+JHQ->JHQ_CODFAM == xFilial("JHQ")+cCodFam
		Aadd(aListVei, {JHQ->JHQ_ITEM,;
						JHQ->JHQ_MODELO,;
						JHQ->JHQ_PLACA,;
						JHQ->JHQ_COR,;
						JHQ->JHQ_ANO } )
		JHQ->( dbSkip() )
	Enddo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se nao houver valores, adiciona ao array um elemento em branco.          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty(aListVei)
		Aadd(aListVei, { "","","", "", "" })
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDados do primeiro Folder - "Familia X Membros" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if Len(aListMem) > 0
		oListMem:SetArray(aListMem)
		oListMem:bLine := { || { aListMem[oListMem:nAt][1], aListMem[oListMem:nAt,2] }}
		oListMem:Refresh()
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDados do segundo Folder - "Familia X Veiculos" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if Len(aListVei) > 0
		oListVei:SetArray(aListVei)
		oListVei:bLine := { || { aListVei[oListVei:nAt][1], aListVei[oListVei:nAt,2],aListVei[oListVei:nAt,3],aListVei[oListVei:nAt,4],aListVei[oListVei:nAt,5] }}
		oListVei:Refresh()
	endif
	
endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca905OptionบAutorณDenis D. Almeida    บ Data ณ  04/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica a mudanca dos folders para identificar qual aCols  บฑฑ
ฑฑบ          ณdeve ser utilizado                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac905Option( nNewOption )
Local lRet := .T.

If lRet
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDesabilita os controles ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If oFolder:nOption == 1
		oFolder:Refresh(.T.)
	ElseIf oFolder:nOption == 2
		oFolder:Refresh(.T.)
	Endif
	
	nEstou := nNewOption
Endif

Return lRet