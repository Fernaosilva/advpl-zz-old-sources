// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 64     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "Protheus.ch"
#Include "VEIVC140.ch"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  27/12/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "006248_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIVC140 ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta Movimentacao dos Veiculos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIVC140(cParCHASSI, cParChaInt)
Local aObjects  := {}, aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
//
Local aFilAtu     := FWArrFilAtu()
Local aSM0        := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt  := cFilAnt
Local nCont       := 0
Local nRadio      := 1
Local aVeiAux     := {}
Local lPEVC140VEI := ExistBlock("VC140VEI")
//
//
Private cPesqV  := space(30) // Pesquisa VEICULO
Private cChaInt := space(6) // ChaInt VEICULO
Private cChassi := "" // Chassi VEICULO
Private cPlaVei := "" // Placa VEICULO
Private cFilAtu := ""
Private aMov    := {} // Movimentacao Externa
Private aInt    := {} // Movimentacao Interna
Private aAte    := {} // Atendimentos
Private aVei    := {} // Informações Chassi - Descricao VEICULO
Private cAte    := "01/11" // VV0_OPEMOV ( 0-Venda / 1-Simulacao ) / VV0_SITNFI ( 1-Valida )
Private cSitVei := ""
Private cSitVVF := ""
Private cOpeVVF := ""
Private cSitVV0 := ""
Private cOpeVV0 := ""
Private aFil    := {}
Private aNFCanE := {} // NFs canceladas Entrada
Private aNFCanS := {} // NFs canceladas Saida
Private cCadastro  := STR0001 //Atendimentos de Veiculo
Private oBR_VERDE  := LoadBitmap( GetResources(), "BR_VERDE")
Private oBR_OCEAN  := LoadBitmap( GetResources(), "lbok_ocean")
Private oBR_PRETO  := LoadBitmap( GetResources(), "BR_PRETO")
Private oBR_AMARELO:= LoadBitmap( GetResources(), "BR_AMARELO")
Private oBR_LARANJA:= LoadBitmap( GetResources(), "BR_LARANJA")
Private oBR_BRANCO := LoadBitmap( GetResources(), "BR_BRANCO")
Private oBR_AZUL   := LoadBitmap( GetResources(), "BR_AZUL")
Private oBR_VERMELHO := LoadBitmap( GetResources(), "BR_VERMELHO")
Private lVendid    := .f.
Private lReqOS     := .f.
Private lBotBloq   := .f.
Private lBotDesB   := .f.
Private lVNFComp   := .f.
Private lVNFFret   := .f.
Private lVNFCanc   := .t.
Private lBuscChaInt := .F.

Default cParCHASSI := cPesqV
Default cParChaInt := cChaInt

//Ponto de entrada para verificação se permite utilizar a rotina.
if ExistBlock("VC140VRF")
	if !ExecBlock("VC140VRF",.f.,.f.)
		Return
	Endif
Endif

if !Empty(cParChaInt)
	lBuscChaInt := .T.
	cPesqV := cParChaInt
	cChaInt := cParChaInt
elseif ! Empty(cParCHASSI)
	cPesqV := left(cParCHASSI+space(30),30)
end
//
For nCont := 1 to Len(aSM0)

	cFilAnt := aSM0[nCont]
	aAdd(aFil,{ cFilAnt , FWFilialName() })

Next
cFilAnt := cBkpFilAnt
//

// Arrays Listbox
Aadd(aMov, { ctod("") , "" , "   " , "" , "" , "" , "" , 0 ,   "" , "" , "", 0, -1 })
Aadd(aInt, { ctod("") , "" , "" , "" , "" })
Aadd(aAte, { "O" , ctod("") , "" , "" , "" , 0 , "" })

// Ponto de Entrada para retorno de informações customizadas do Veículo
// Retorna: títulos das colunas e tamanhos das colunas
If lPEVC140VEI
	aVeiAux := ExecBlock("VC140VEI", .f., .f., { 0, "", "" })
EndIf

// Array Listbox (Padrão)
Aadd(aVei, { STR0062, 25, "" }) // Marca
Aadd(aVei, { STR0063, 50, "" }) // Modelo
Aadd(aVei, { STR0064, 50, "" }) // Cor
Aadd(aVei, { STR0065, 35, "" }) // Fabr/Mod
Aadd(aVei, { STR0066, 25, "" }) // Placa

// Colunas customizadas pelo Ponto de Entrada referente ao Veículo
If lPEVC140VEI
	For nCont := 1 to Len(aVeiAux)
		Aadd(aVei, { aVeiAux[nCont,1], aVeiAux[nCont,2], "" })
	Next
EndIf

// Pesquisa
If !Empty(cParCHASSI) .OR. !Empty(cParChaInt)
	FS_PESQVV1(0, aPos, lPEVC140VEI)
EndIf

aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ], aSizeHalf[ 3 ], aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 15 , .T. , .F. } ) // Topo
aAdd( aObjects, { 0 ,  0 , .T. , .T. } ) // ListBox Movimentacoes Externas
aAdd( aObjects, { 0 , 80 , .T. , .F. } ) // ListBox Movimentacoes Internas / Atendimentos
aAdd( aObjects, { 0 , 35 , .T. , .F. } ) // Rodape
aPos := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oMovVei FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (STR0004) OF oMainWnd;
	PIXEL STYLE DS_MODALFRAME STATUS //Movimentos / Atendimentos do Veiculo

	oMovVei:lEscClose := .F.

	// Veículo
	@ aPos[1,1] - 003, aPos[1,2] + 001 TO aPos[1,1] + 015, aPos[1,4] - 055 LABEL (" " + STR0005 + " ") OF oMovVei PIXEL // Veiculo
	@ aPos[1,1] + 004, aPos[1,2] + 006 SAY STR0006 SIZE 30,08 OF oMovVei PIXEL COLOR CLR_BLUE // Chassi:

	@ aPos[1,1] + 003, aPos[1,2] + 027 MSGET oPesq VAR cPesqV VALID FS_PESQVV1(1, aPos, lPEVC140VEI) .and. FS_ORDEM(nRadio) PICTURE "@!";
		F3 "VV1" SIZE 80,06 OF oMovVei PIXEL COLOR CLR_BLUE WHEN Empty(cParCHASSI)

	@ aPos[1,1] + 004, aPos[1,2] + 113 SAY ( cSitVei + " " + IIf(!lReqOS, cFilAtu, "") ) SIZE 400,08 OF oMovVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1] + 004, aPos[1,4] - 097 SAY "<< " + cChaInt + " >>" SIZE 50,08 OF oMovVei PIXEL COLOR CLR_RED
	@ aPos[1,1] + 003, aPos[1,4] - 050 BUTTON oGrpSair PROMPT STR0019 OF oMovVei SIZE 50,10 PIXEL ACTION oMovVei:End() //SAIR
	// Fim Veículo

	// Movimentações Fiscais
	@ aPos[2,1] - 003, aPos[2,2] TO aPos[2,3], aPos[2,4] + 001 LABEL (" " + STR0032 + " ") OF oMovVei PIXEL // Movimentacoes Fiscais

	@ aPos[2,1] + 005, aPos[2,2] + 003 CHECKBOX oVNFCanc VAR lVNFCanc PROMPT STR0054 OF oMovVei ON CLICK ( FS_PESQVV1(1, aPos, lPEVC140VEI) );
		SIZE 200,08 PIXEL WHEN !Empty(cPesqV) // Exibir NFs Canceladas

	@ aPos[2,1] + 015, aPos[2,2] + 003 CHECKBOX oVNFComp VAR lVNFComp PROMPT STR0055 OF oMovVei ON CLICK ( FS_PESQVV1(1, aPos, lPEVC140VEI) );
		SIZE 200,08 PIXEL WHEN !Empty(cPesqV) // Exibir NFs de complemento em linhas separadas

	@ aPos[2,1] + 025, aPos[2,2] + 003 CHECKBOX oVNFFret VAR lVNFFret PROMPT STR0056 OF oMovVei ON CLICK ( FS_PESQVV1(1, aPos, lPEVC140VEI) );
		SIZE 200,08 PIXEL WHEN !Empty(cPesqV) // Exibir NFs de frete em linhas separadas

	@ aPos[2,1] + 008, aPos[2,2] + 165 SAY STR0057 SIZE 50,08 OF oMovVei PIXEL
	@ aPos[2,1] + 007, aPos[2,2] + 185 RADIO oRadio VAR nRadio PROMPT STR0058, STR0059 3D OF oMovVei PIXEL SIZE 075,10 // Cronológica / Cronológica Inversa
	oRadio:bChange := {|| FS_ORDEM(nRadio) }

	// Listbox Movimentações Fiscais
	@ aPos[2,1] + 035, aPos[2,2] + 001 LISTBOX oLbMov FIELDS HEADER STR0007, STR0008, STR0009, STR0010, STR0011, STR0012, STR0013,; //Data # Filial # Tipo # Operacao # TES # Status # NF/Serie
		STR0014, STR0047, STR0015, STR0016 COLSIZES 25, 27, 23, 42, 45, 23, 43, 42, 42, 120, 40 SIZE aPos[2,4] - 4, aPos[2,3] - (aPos[2,1] + 36); // Valor # Custo+Frete # Fornecedor/Cliente # Transacao/Atendimento/OS
		OF oMovVei PIXEL ON DBLCLICK FS_DRILLIN(aMov[oLbMov:nAt,13], aMov[oLbMov:nAt,3], Left(aMov[oLbMov:nAt,2], Len(cFilAnt)))

	oLbMov:SetArray(aMov)
	oLbMov:bLine := { || { Transform(aMov[oLbMov:nAt,1], "@D"),                             ;
							aMov[oLbMov:nAt,2],                                             ;
							substr(aMov[oLbMov:nAt,3], 3),                                  ;
							aMov[oLbMov:nAt,4],                                             ;
							aMov[oLbMov:nAt,5],                                             ;
							aMov[oLbMov:nAt,6],                                             ;
							aMov[oLbMov:nAt,7],                                             ;
							FG_AlinVlrs(Transform(aMov[oLbMov:nAt,8], "@E 99,999,999.99")), ;
							FG_AlinVlrs(Transform(aMov[oLbMov:nAt,12], "@E 99,999,999.99")),;
							aMov[oLbMov:nAt,9],                                             ;
							aMov[oLbMov:nAt,10] }}
	// Fim Listbox Movimentações Fiscais
	// Fim Movimentações Fiscais

	// Movimentações Internas
	@ aPos[3,1] - 003, aPos[3,2] TO aPos[3,3], (aPos[3,4] * 0.3) + 002 LABEL (" " + STR0033 + " ") OF oMovVei PIXEL // Movimentacoes Internas

	// Listbox Movimentações Internas
	@ aPos[3,1] + 004, aPos[3,2] + 001 LISTBOX oLbInt FIELDS HEADER STR0007, STR0008, STR0034, STR0035 COLSIZES 25, 27, 15, 60; //Data # Filial # Arm. # Localizacao
		SIZE ((aPos[3,4] - aPos[3,2]) * 0.3) - 2, aPos[3,3] - aPos[3,1] - 5 OF oMovVei PIXEL

	oLbInt:SetArray(aInt)
	oLbInt:bLine := { || {  Transform(aInt[oLbInt:nAt,1], "@D"),;
							aInt[oLbInt:nAt,2],                 ;
							aInt[oLbInt:nAt,3],                 ;
							aInt[oLbInt:nAt,4] }}
	// Fim Listbox Movimentações Internas
	// Fim Movimentações Internas

	// Atendimentos Não Finalizados
	@ aPos[3,1] - 003, aPos[3,2] + (aPos[3,4] * 0.3) TO aPos[3,3], aPos[3,4] + 001 LABEL (" " + STR0036 + " ") OF oMovVei PIXEL // Atendimentos Nao Finalizados

	// Listbox Atendimentos Não Finalizados
	@ aPos[3,1] + 004, aPos[3,2] + 001 + (aPos[3,4] * 0.3) LISTBOX oLbAte FIELDS HEADER "", STR0007, STR0008, STR0017, STR0011,; // Data # Filial # Atendimento # TES
		STR0014, STR0018 COLSIZES 10, 25, 27, 35, 45, 45, 150 SIZE ((aPos[3,4] - aPos[3,2]) * 0.7) - 2, aPos[3,3] - aPos[3,1] - 5; // Valor # Cliente
			OF oMovVei PIXEL ON DBLCLICK FS_VERATEND(aAte[oLbAte:nAt,3], aAte[oLbAte:nAt,4])

	oLbAte:SetArray(aAte)
	oLbAte:bLine := { || {  IIf(aAte[oLbAte:nAt,1] == "A", oBR_VERDE,                      ;
								IIf(aAte[oLbAte:nAt,1] == "X", oBR_OCEAN,                  ;
								IIf(aAte[oLbAte:nAt,1] == "F", oBR_PRETO,                  ;
								IIf(aAte[oLbAte:nAt,1] == "P", oBR_AMARELO,                ;
								IIf(aAte[oLbAte:nAt,1] == "R", oBR_LARANJA,                ;
								IIf(aAte[oLbAte:nAt,1] == "O", oBR_BRANCO,                 ;
								IIf(aAte[oLbAte:nAt,1] == "L", oBR_AZUL,                   ;
								oBR_VERMELHO))))))),                                       ;
							Transform(aAte[oLbAte:nAt,2], "@D"),                           ;
							aAte[oLbAte:nAt,3],                                            ;
							aAte[oLbAte:nAt,4],                                            ;
							aAte[oLbAte:nAt,5],                                            ;
							FG_AlinVlrs(Transform(aAte[oLbAte:nAt,6], "@E 99,999,999.99")),;
							aAte[oLbAte:nAt,7] }}
	// Fim Listbox Atendimentos Não Finalizados
	// Fim Atendimentos Não Finalizados

	// Informações Chassi
	@ aPos[4,1] - 003, aPos[4,2] TO aPos[4,3] + 003, aPos[4,4] - 125 LABEL (" " + STR0067 + " ") OF oMovVei PIXEL // Informações Chassi

	// Listbox Informações Chassi
	FS_OLBVEI(0, aPos)
	// Fim Listbox Informações Chassi
	// Fim Informações Chassi

	// Botões
	@ aPos[4,1] + 005, aPos[4,4] - 120 BUTTON oGrpDesBlo PROMPT (STR0068 + CHR(13) + CHR(10) + STR0070) OF oMovVei SIZE 65,25 PIXEL ACTION FS_BLOQVEI() // Veículo Desbloqueado / Visualiza Histórico
	oGrpDesBlo:lVisible := lBotDesB

	@ aPos[4,1] + 005, aPos[4,4] - 120 BUTTON oGrpBloque PROMPT (STR0069 + CHR(13) + CHR(10) + STR0070) OF oMovVei SIZE 65,25 PIXEL ACTION FS_BLOQVEI() // Veículo Bloqueado / Visualiza Histórico
	oGrpBloque:lVisible := lBotBloq

	@ aPos[4,1] + 005, aPos[4,4] - 050 BUTTON oGrpNFCanc PROMPT STR0020 OF oMovVei SIZE 50,10 PIXEL ACTION FS_NFCANC('V') WHEN ( len(aNFCanE) > 0 .or. len(aNFCanS) > 0 ) //NFs Canceladas
	@ aPos[4,1] + 020, aPos[4,4] - 050 BUTTON oGrpLegend PROMPT STR0021 OF oMovVei SIZE 50,10 PIXEL ACTION VXA018LEG() //Legenda
	// Fim Botões

ACTIVATE MSDIALOG oMovVei

DbSelectArea("VV1")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_PESQVV1³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levantamento do Nome do Cliente 			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTip = Tipo de Chamada (0 - Inicial / 1 - Pesquisa)        ³±±
±±³          ³ aPos = Posição do objeto na tela principal                 ³±±
±±³          ³ lPEVC140VEI = Existência do Ponto de Entrada VC140VEI      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_PESQVV1(nTip, aPos, lPEVC140VEI)
Local aRet      := {}
Local lRet      := .f.
Local nTam      := 0
Local cNome     := ""
Local cFilMov   := ""
Local cQuery    := ""
Local cQAlVV1   := "SQLVV1"  // VV1
Local cQAlVO3   := "SQLVO3"  // VO3
Local cQAlSB1   := "SQLSB1"  // SB1
Local cQAlSB2   := "SQLSB2"  // SB2
Local cQAlVVFG  := "SQLVVFG" // VVF/VVG
Local cQAlVV0A  := "SQLVV0A" // VV0/VVA/VV9
Local cQAlAux   := "SQLAux"  // Auxiliar
Local cQAlSD1   := "SQLSD1"  // SD1
Local cQAlSD2   := "SQLSD2"  // SD2
Local cQAlSD3   := "SQLSD3"  // SD3
Local cSTATUS   := ""
Local aVV1      := {}
Local cGetKey   := Alltrim(cPesqV)
Local cNroNF    := ""
Local cSerNF    := ""
Local cB1COD    := ""
Local lAchouVV1 := .f.
Local nCont     := 0
Local cGruVei   := PadR(GetMv("MV_GRUVEI"),SX3->(TamSX3('B1_GRUPO')[1])) // Grupo do Veiculo
Local lTIPMOV	:= ( VV0->(FieldPos("VV0_TIPMOV")) > 0 ) // Tipo de Movimento ( Normal / Agregacao / Desagregacao )
//
Local cNamSB1   := RetSqlName("SB1")
Local cNamSB2   := RetSqlName("SB2")
Local cNamSD1   := RetSqlName("SD1")
Local cNamSD2   := RetSqlName("SD2")
Local cNamSD3   := RetSqlName("SD3")
Local cNamSA1   := RetSqlName("SA1")
Local cNamSA2   := RetSqlName("SA2")
Local cNamVVF   := RetSqlName("VVF")
Local cNamVVG   := RetSqlName("VVG")
Local cNamVV9   := RetSqlName("VV9")
Local cNamVV0   := RetSqlName("VV0")
Local cNamVVA   := RetSqlName("VVA")
Local cNamSF4   := RetSqlName("SF4")
Local cNamVOO   := RetSqlName("VOO")
Local cNamSF5   := RetSqlName("SF5")
//
Local cFilSA1   := ""
Local cFilSA2   := ""
Local cFilSF4   := ""
//
Local cAgrDes   := ""
Local cDescTES  := ""
//
Local aFilAtu	:= {} // Informacoes da Filial Atual ...
Local aSM0		:= {} // Filiais para Executar SELECT
Local cBkpFilAnt := cFilAnt
Local cAuxEmpresa := ""
//
Local nRECVOO   := 0
Local lD3DVEI   := ( VOO->(FieldPos("VOO_D3DVEI")) > 0 )
//
Local lVVF_TIPDOC := ( VVF->(FieldPos("VVF_TIPDOC")) > 0 )
Local lVV0_TIPDOC := ( VV0->(FieldPos("VV0_TIPDOC")) > 0 )
//
Local xOrd01    := ctod("")
Local xOrd11    := ""
//
Local nTamPadrao := 0
Local aVeiAux := {} // Informações Chassi - Descricao VEICULO (Customizado)
//
aMov     := {}
aInt     := {}
aAte     := {}
cChaInt  := left(cPesqV,len(VV1->VV1_CHAINT))
cChassi  := left(cPesqV,len(VV1->VV1_CHASSI))
cPlaVei  := left(cPesqV,len(VV1->VV1_PLAVEI))
cSitVei  := ""
cFilAtu  := ""
lBotDesB := .f.
lBotBloq := .f.
If nTip > 0
	oGrpDesBlo:lVisible := .f.
	oGrpBloque:lVisible := .f.
EndIf
If Empty(cPesqV)
	lRet := .t.
Else

	if lBuscChaInt // se chaint foi passado por parametro
		dbSelectArea('VV1')
		dbSetOrder(1)
		lRet := dbSeek( xFilial('VV1') + cChaInt )
		lBuscChaInt := .f.
	else
		lRet := FG_POSVEI("cPesqV",)
	end

	If lRet
		If FindFunction("VM060VEIBLO")
			aRet := VM060VEIBLO(VV1->VV1_CHAINT,"B") // Verifica se o Veiculo esta Bloqueado.
		    If len(aRet) > 0
				lBotBloq := .t.
				If nTip > 0
					oGrpBloque:lVisible := .t.
				EndIf
		 	Else
				aRet := VM060VEIBLO(VV1->VV1_CHAINT,"D") // Verifica se o Veiculo esta Desbloqueado.
			    If len(aRet) > 0
					lBotDesB := .t.
					If nTip > 0
						oGrpDesBlo:lVisible := .t.
					EndIf
		 		EndIf
		 	EndIf
		EndIf
		lRet := .f.
		cChaInt:= VV1->VV1_CHAINT
		cPesqV  := left(VV1->VV1_CHASSI+space(30),30)
		cQuery := "SELECT VV1.VV1_CHAINT , VV1.VV1_CHASSI , VV1.VV1_PLAVEI , VV1.VV1_CODMAR , VV1.VV1_SITVEI , VV1.VV1_FABMOD , VV2.VV2_DESMOD , VVC.VVC_DESCRI "
		cQuery += "FROM "+RetSqlName("VV1")+" VV1 "
		cQuery += "JOIN "+RetSqlName("VV2")+" VV2 ON ( VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND VV2.VV2_CODMAR=VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' ) "
		cQuery += "JOIN "+RetSqlName("VVC")+" VVC ON ( VVC.VVC_FILIAL='"+xFilial("VVC")+"' AND VVC.VVC_CODMAR=VV1.VV1_CODMAR AND VVC.VVC_CORVEI=VV1.VV1_CORVEI AND VVC.D_E_L_E_T_=' ' ) "
		cQuery += "WHERE VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND "
		cQuery += "VV1.VV1_CHAINT='"+cChaInt+"' AND "
		cQuery += "VV1.D_E_L_E_T_=' ' "
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1, .F., .T. )
		If !( cQAlVV1 )->( Eof() )
			lRet := .t.
			cChassi := ( cQAlVV1 )->( VV1_CHASSI )
			cChaInt := ( cQAlVV1 )->( VV1_CHAINT )
			cPlaVei := ( cQAlVV1 )->( VV1_PLAVEI )

			// Informações Chassi - Descricao VEICULO (Padrão)
			aVei[1,3] := ( cQAlVV1 )->( VV1_CODMAR )
			aVei[2,3] := Alltrim(( cQAlVV1 )->( VV2_DESMOD ))
			aVei[3,3] := Alltrim(( cQAlVV1 )->( VVC_DESCRI ))
			aVei[4,3] := Transform(( cQAlVV1 )->( VV1_FABMOD ), "@R 9999/9999")
			aVei[5,3] := IIF(!Empty(cPlaVei), Transform(cPlaVei, X3Picture("VV1_PLAVEI")), "")

			// Ponto de Entrada para retorno de informações customizadas do Veículo
			If lPEVC140VEI
				nTamPadrao := 5 // Tamanho padrão do vetor "aVei" (Informações Chassi - Descricao VEICULO)

				aVeiAux := ExecBlock("VC140VEI", .f., .f., { 1, cChassi, cChaInt })

				// Colunas customizadas pelo Ponto de Entrada referente ao Veículo
				For nCont := 1 to Len(aVeiAux)
					aVei[nTamPadrao + nCont, 3] := aVeiAux[nCont,1] // Incluir apenas os dados
				Next
			EndIf

			cPesqV   := left(( cQAlVV1 )->( VV1_CHASSI )+space(30),30)
			cSitVei := STR0026+X3CBOXDESC("VV1_SITVEI",( cQAlVV1 )->( VV1_SITVEI ))+space(5) // Situacao:
			lVendid := .f.
			lReqOS  := .f.
			If ( cQAlVV1 )->( VV1_SITVEI ) == "1" // Vendido
				lVendid := .t.
			ElseIf ( cQAlVV1 )->( VV1_SITVEI ) == "9" // Requisitado na OS
				lReqOS := .t.
				cQuery := "SELECT VO3.VO3_NUMOSV , VO1.VO1_STATUS , VO3.VO3_FILIAL "
				cQuery += "FROM "+RetSqlName("VO3")+" VO3 "
				cQuery += "JOIN "+RetSqlName("VO1")+" VO1 ON ( VO1.VO1_FILIAL=VO3.VO3_FILIAL AND VO1.VO1_NUMOSV=VO3.VO3_NUMOSV AND VO1.D_E_L_E_T_=' ') "
				cQuery += "WHERE VO3.VO3_GRUITE='"+cGruVei+"' AND "
				cQuery += "VO3.VO3_CODITE='"+left(cChaInt+space(30),len(SB1->B1_CODITE))+"' AND "
				cQuery += "VO3.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY VO3.R_E_C_N_O_ DESC"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVO3, .F., .T. )
				If !( cQAlVO3 )->( Eof() )
					cSitVei += ( cQAlVO3 )->( VO3_NUMOSV )+" ( "+X3CBOXDESC("VO1_STATUS",( cQAlVO3 )->( VO1_STATUS ))+" ) - "+STR0008+": "+( cQAlVO3 )->( VO3_FILIAL ) // Filial
				EndIf
				( cQAlVO3 )->( dbCloseArea() )
			EndIf
		EndIf
		( cQAlVV1 )->( dbCloseArea() )
	EndIf
	If lRet
		// Levantamento do Codigo no SB1 //
		cQuery := "SELECT SB1.B1_COD "
		cQuery += "  FROM "+RetSqlName("SB1")+" SB1 "
		cQuery += " WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"'"
		cQuery += "   AND SB1.B1_GRUPO='"+cGruVei+"'"
		cQuery += "   AND SB1.B1_CODITE='"+left(cChaInt+space(30),len(SB1->B1_CODITE))+"'"
		cQuery += "   AND SB1.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSB1 , .F., .T. )
		If !( cQAlSB1 )->( Eof() )
			cB1COD := ( cQAlSB1 )->( B1_COD )  // Codigo do Produto (VEICULO)
		EndIf
		( cQAlSB1 )->( dbCloseArea() )

  		aFilAtu := FWArrFilAtu()
		aSM0 := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )

		For nCont := 1 to Len(aSM0)

			cFilAnt := aSM0[nCont]

			cFilSA1 := xFilial("SA1")
			cFilSA2 := xFilial("SA2")
			cFilSF4 := xFilial("SF4")

			If !Empty(cB1COD)
				// Em Estoque na Filial -> SB2 //
				// Rubens - 07/08/2009
				// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
				cQuery := "SELECT SB2.B2_FILIAL "
				cQuery += "  FROM "+cNamSB2+" SB2 "
				cQuery += " WHERE SB2.B2_FILIAL='"+xFilial("SB2")+ "'"
				cQuery += "   AND SB2.B2_COD='"+cB1COD+"'"
				cQuery += "   AND SB2.B2_QATU > 0 " // Somente Registros com Estoque
				cQuery += "   AND SB2.D_E_L_E_T_=' '"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSB2 , .F., .T. )
				If !( cQAlSB2 )->( Eof() )
					cFilAtu := STR0027 +( cQAlSB2 )->( B2_FILIAL )  // Em estoque na filial
					nTam := aScan(aFil,{|x| x[1] == cFilAnt })
					If nTam > 0
						cFilAtu += "-"+left(aFil[nTam,2]+space(20),20)
					EndIf
				EndIf
				( cQAlSB2 )->( dbCloseArea() )

		 		// Movimentacao Interna -> SD3 //
				// Rubens - 07/08/2009
				// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
				cQuery := "SELECT SD3.D3_FILIAL , SD3.D3_EMISSAO , SD3.D3_LOCAL , SD3.D3_LOCALIZ , SD3.D3_DOC , SD3.D3_NUMSEQ , SD3.D3_TM , SD3.D3_CUSTO1 "
				cQuery += "  FROM "+cNamSD3+" SD3 "
				cQuery += " WHERE SD3.D3_FILIAL='" + xFilial("SD3") + "'"
				cQuery += "   AND SD3.D3_COD='"+cB1COD+"' "
				cQuery += "   AND SD3.D3_TM IN ('499','"+Alltrim(GetNewPar("MV_MIL0065","_"))+"') "
				cQuery += "   AND SD3.D3_ESTORNO<>'S' " // Nao imprimir registros estornados
				cQuery += "   AND SD3.D_E_L_E_T_=' '"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD3 , .F., .T. )
				While !( cQAlSD3 )->( Eof() )
					cFilMov := ""
					nTam := aScan(aFil,{|x| x[1] == cFilAnt })
					If nTam > 0
						cFilMov += "-"+left(aFil[nTam,2]+space(20),20)
					EndIf
					If ( cQAlSD3 )->( D3_TM ) == '499' // Movimentacao Interna
						Aadd(aInt,{ stod(( cQAlSD3 )->( D3_EMISSAO )) , cFilAnt+cFilMov , ( cQAlSD3 )->( D3_LOCAL ) , ( cQAlSD3 )->( D3_LOCALIZ ) , ( cQAlSD3 )->( D3_NUMSEQ ) }) // Movimentacao Interna
					Else // Despesas do Veiculo
						If lD3DVEI
							nRECVOO := FM_SQL("SELECT R_E_C_N_O_ FROM "+cNamVOO+" WHERE VOO_FILIAL='"+xFilial("VOO")+"' AND VOO_D3DVEI='"+( cQAlSD3 )->( D3_NUMSEQ )+"' AND D_E_L_E_T_=' '")
							If nRECVOO > 0
								DbSelectArea("VOO")
								DbGoTo(nRECVOO)
								Aadd(aMov,{	stod(( cQAlSD3 )->( D3_EMISSAO )) , ;
											cFilAnt+cFilMov , ;
											"3-"+STR0051 , ;
											STR0052 , ;
											( cQAlSD3 )->( D3_TM )+"-"+FM_SQL("SELECT F5_TEXTO FROM "+cNamSF5+" WHERE F5_FILIAL='"+xFilial("SF5")+"' AND F5_CODIGO='"+( cQAlSD3 )->( D3_TM )+"' AND D_E_L_E_T_=' '") , ;
											STR0053 , ;
											( cQAlSD3 )->( D3_DOC )+"-"+( cQAlSD3 )->( D3_NUMSEQ ) , ;
											( cQAlSD3 )->( D3_CUSTO1 ) , ;
											"" , ;
											VOO->VOO_NUMOSV , ;
											dtoc(stod(( cQAlSD3 )->( D3_EMISSAO ))) , ;
											( cQAlSD3 )->( D3_CUSTO1 ) , ;
											nRECVOO }) // SD3/VOO
							EndIf
						EndIf
					EndIf
				  	( cQAlSD3 )->( DbSkip() )
				EndDo
				( cQAlSD3 )->( dbCloseArea() )

				// Movimentacao Externa -> Entradas //
				// Rubens - 07/08/2009
				// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
				cQuery := "SELECT VVF.VVF_FILIAL , VVF.VVF_DTHEMI , VVF.VVF_TRACPA , VVF.VVF_OPEMOV , VVF.VVF_SITNFI , VVF.VVF_DATMOV , VVF.VVF_CLIFOR , VVG.VVG_CODTES , VVF.VVF_NUMNFI , VVF.VVF_SERNFI , VVG.VVG_VALUNI , "
				cQuery += "VVF.VVF_NUMTRA , VVF.VVF_CODFOR , VVF.VVF_LOJA , VVF.VVF_NUMNFI , VVF.VVF_SERNFI , VVG.VVG_VALUNI , VVG.VVG_VCNVEI , VVG.VVG_VALFRE , VVF.R_E_C_N_O_ RECVVF "
				If lTIPMOV
					cQuery += ", VVF.VVF_TIPMOV "
				EndIf
				If lVVF_TIPDOC 
					cQuery += ", VVF.VVF_TIPDOC "
				EndIf
				cQuery += "FROM "+cNamVVG+" VVG "
				cQuery += "JOIN "+cNamVVF+" VVF ON ( VVF.VVF_FILIAL=VVG.VVG_FILIAL AND VVF.VVF_TRACPA=VVG.VVG_TRACPA AND VVF.D_E_L_E_T_=' ' ) "
				cQuery += "WHERE VVG.VVG_FILIAL='" + xFilial("VVG") + "' AND "
				cQuery += "VVG.VVG_CHAINT='"+cChaInt+"' AND "
				If !lVNFCanc // Nao mostrar NFs Canceladas
					cQuery += "VVF.VVF_SITNFI<>'0' AND "
				EndIf
				cQuery += "VVG.D_E_L_E_T_=' ' "
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVVFG , .F., .T. )
				While !( cQAlVVFG )->( Eof() )
					cSitVVF := left(X3CBOXDESC("VVF_SITNFI",( cQAlVVFG )->( VVF_SITNFI ))+space(15),15)
					cOpeVVF := ""
					cAgrDes := ""
					If lTIPMOV .and. ( cQAlVVFG )->( VVF_TIPMOV ) <> "0"
						cAgrDes := ( cQAlVVFG )->( VVF_TIPMOV )
			 		EndIf
		 			If !Empty(cAgrDes)
						cOpeVVF := IIf(cAgrDes=="1",STR0048,STR0049) // Agregacao / Desagregacao
					Else
						cOpeVVF := left(X3CBOXDESC("VVF_OPEMOV",( cQAlVVFG )->( VVF_OPEMOV ))+space(15),15)
					EndIf
					If !Empty(( cQAlVVFG )->( VVF_NUMNFI ))
						cDescTES := ( cQAlVVFG )->( VVG_CODTES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlVVFG )->( VVG_CODTES )+"' AND D_E_L_E_T_=' '"),18)
					Else
						cDescTES := STR0060 // Mov.Interna - Agrega/Desagrega
					EndIf
					cFilMov := ""
					nTam := aScan(aFil,{|x| x[1] == cFilAnt })
					If nTam > 0
						cFilMov += "-"+left(aFil[nTam,2]+space(20),20)
					EndIf
					cNome := ""
					If ( cQAlVVFG )->( VVF_CLIFOR ) == "C" // Cliente
						cNome := left(FM_SQL("SELECT A1_NOME FROM "+cNamSA1+" WHERE A1_FILIAL='"+cFilSA1+"' AND A1_COD='"+( cQAlVVFG )->( VVF_CODFOR )+"' AND A1_LOJA='"+( cQAlVVFG )->( VVF_LOJA )+"' AND D_E_L_E_T_=' '"),30)
					Else
						cNome := left(FM_SQL("SELECT A2_NOME FROM "+cNamSA2+" WHERE A2_FILIAL='"+cFilSA2+"' AND A2_COD='"+( cQAlVVFG )->( VVF_CODFOR )+"' AND A2_LOJA='"+( cQAlVVFG )->( VVF_LOJA )+"' AND D_E_L_E_T_=' '"),30)
					EndIf
					Aadd(aMov,{	stod(( cQAlVVFG )->( VVF_DATMOV )) , ;
								cFilAnt+cFilMov , ;
								"0-"+STR0030 , ;
								cOpeVVF , ;
								cDescTES , ;
								cSitVVF , ;
								( cQAlVVFG )->( VVF_NUMNFI )+"-"+( cQAlVVFG )->( VVF_SERNFI ) , ;
								( cQAlVVFG )->( VVG_VALUNI ) , ;
								( cQAlVVFG )->( VVF_CODFOR )+"-"+( cQAlVVFG )->( VVF_LOJA )+" "+cNome , ;
								( cQAlVVFG )->( VVF_TRACPA ) , ;
								( cQAlVVFG )->( VVF_DTHEMI ) , ;
								( cQAlVVFG )->( VVG_VCNVEI )+( cQAlVVFG )->( VVG_VALFRE ) , ;
								( cQAlVVFG )->( RECVVF ) }) //entrada
					// Variaveis utilizadas para agrupar o Frete com a NF de Entrada //
					xOrd01 := stod(( cQAlVVFG )->( VVF_DATMOV ))
					xOrd11 := left(( cQAlVVFG )->( VVF_DTHEMI ),15)+"XXX"
					//
					If lVNFComp .and. !Empty(( cQAlVVFG )->( VVF_NUMNFI )) .and. ( !lVVF_TIPDOC .or. ( cQAlVVFG )->( VVF_TIPDOC ) <> '2' )
						cQuery := "SELECT SD1.D1_DTDIGIT , SD1.D1_TES , SD1.D1_DOC , SD1.D1_SERIE , SD1.D1_TOTAL , SD1.D1_FORNECE , SD1.D1_LOJA , SA2.A2_NOME , SD1.D1_EMISSAO , SD1.D1_TOTAL "
						cQuery += "FROM "+cNamSD1+" SD1 "
						cQuery += "JOIN "+cNamSA2+" SA2 ON ( SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_COD=SD1.D1_FORNECE AND SA2.A2_LOJA=SD1.D1_LOJA AND SA2.D_E_L_E_T_=' ' ) "
						cQuery += "WHERE SD1.D1_FILIAL='" + xFilial("SD1") + "' AND "
						cQuery += "SD1.D1_NFORI='"+( cQAlVVFG )->VVF_NUMNFI+"' AND "
						cQuery += "SD1.D1_SERIORI = '"+( cQAlVVFG )->VVF_SERNFI+"' AND "
						cQuery += "SD1.D1_COD = '"+cB1COD+"' AND "
						cQuery += "SD1.D_E_L_E_T_=' ' "
						dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD1 , .F., .T. )
						While !( cQAlSD1 )->( Eof() )
							Aadd(aMov,{	stod(( cQAlSD1 )->( D1_DTDIGIT )) , ;
										cFilAnt+cFilMov , ;
										"2-"+STR0030 , ;
										STR0050 , ;
										( cQAlSD1 )->( D1_TES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlSD1 )->( D1_TES )+"' AND D_E_L_E_T_=' '"),18) , ;
										cSitVVF , ;
										( cQAlSD1 )->( D1_DOC )+"-"+( cQAlSD1 )->( D1_SERIE ) , ;
										( cQAlSD1 )->( D1_TOTAL ) , ;
										( cQAlSD1 )->( D1_FORNECE )+"-"+( cQAlSD1 )->( D1_LOJA )+" "+( cQAlSD1 )->( A2_NOME ) , ;
										"" , ;
										dtoc(stod(( cQAlSD1 )->( D1_EMISSAO ))) , ;
										( cQAlSD1 )->( D1_TOTAL ) , ;
										-1 }) //Complemento
							dbSelectArea(cQAlSD1)
							( cQAlSD1 )->( DbSkip() )
						Enddo
						( cQAlSD1 )->( dbCloseArea() )
					EndIf
					//////////////////////////////////////////
					// Ver registro referente a NF de Frete //
					//////////////////////////////////////////
					If lVNFFret .and. !Empty(( cQAlVVFG )->( VVF_NUMTRA ))
						cQuery := "SELECT VVF_NUMNFI , VVF_SERNFI , VVF_CODFOR , VVF_LOJA "
						cQuery += "FROM "+cNamVVF+" "
						cQuery += "WHERE VVF_FILIAL='"+( cQAlVVFG )->( VVF_FILIAL )+"' AND "
						cQuery += "VVF_TRACPA='"+( cQAlVVFG )->( VVF_NUMTRA )+"' AND "
						If lVVF_TIPDOC
							cQuery += "VVF_TIPDOC <> '2' AND "
						EndIf
						cQuery += "D_E_L_E_T_=' '"
						dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlAux , .F., .T. )
						While !( cQAlAux )->( Eof() )
							cQuery := "SELECT SD1.D1_DTDIGIT , SD1.D1_TES , SD1.D1_DOC , SD1.D1_SERIE , SD1.D1_TOTAL , "
							cQuery += "SD1.D1_FORNECE , SD1.D1_LOJA , SA2.A2_NOME , SD1.D1_EMISSAO , SD1.D1_TOTAL "
							cQuery += "FROM "+cNamSD1+" SD1 "
							cQuery += "JOIN "+cNamSA2+" SA2 ON ( SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_COD=SD1.D1_FORNECE AND SA2.A2_LOJA=SD1.D1_LOJA AND SA2.D_E_L_E_T_=' ' ) "
							cQuery += "WHERE SD1.D1_FILIAL='" + xFilial("SD1") + "' AND "
							cQuery += "SD1.D1_DOC='"+( cQAlAux )->( VVF_NUMNFI )+"' AND "
							cQuery += "SD1.D1_SERIE='"+( cQAlAux )->( VVF_SERNFI )+"' AND "
							cQuery += "SD1.D1_FORNECE='"+( cQAlAux )->( VVF_CODFOR )+"' AND "
							cQuery += "SD1.D1_LOJA='"+( cQAlAux )->( VVF_LOJA )+"' AND "
							cQuery += "SD1.D1_COD = '"+cB1COD+"' AND "
							cQuery += "SD1.D_E_L_E_T_=' ' "
							dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD1 , .F., .T. )
							While !( cQAlSD1 )->( Eof() )
								Aadd(aMov,{	xOrd01 , ;
											cFilAnt+cFilMov , ;
											"2-"+STR0030 , ;
											STR0025 , ;
											( cQAlSD1 )->( D1_TES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlSD1 )->( D1_TES )+"' AND D_E_L_E_T_=' '"),18) , ;
											cSitVVF , ;
											( cQAlSD1 )->( D1_DOC )+"-"+( cQAlSD1 )->( D1_SERIE ) , ;
											( cQAlSD1 )->( D1_TOTAL ) , ;
											( cQAlSD1 )->( D1_FORNECE )+"-"+( cQAlSD1 )->( D1_LOJA )+" "+( cQAlSD1 )->( A2_NOME ) , ;
											"" , ;
											xOrd11 , ;
											( cQAlSD1 )->( D1_TOTAL ) , ;
											-1 }) //Frete
								dbSelectArea(cQAlSD1)
								( cQAlSD1 )->( DbSkip() )
							Enddo
							( cQAlSD1 )->( dbCloseArea() )
							( cQAlAux )->( DbSkip() )
						Enddo
						( cQAlAux )->( dbCloseArea() )
					EndIf
					dbSelectArea(cQAlVVFG)
				  	( cQAlVVFG )->( DbSkip() )
				EndDo
				( cQAlVVFG )->( dbCloseArea() )

	  		EndIf

			// Movimentacao Externa -> Saidas //
			// Rubens - 07/08/2009
			// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
			cQuery := "SELECT VV0.VV0_FILIAL , VV0.VV0_DTHEMI , VV0.VV0_NUMTRA , VV0.VV0_OPEMOV , VV0.VV0_SITNFI , VV0.VV0_DATMOV , VV0.VV0_CLIFOR , VVA.VVA_CODTES , VV0.VV0_TIPFAT , VV9.VV9_STATUS , "
			cQuery += "VV0.VV0_NUMNFI , VV0.VV0_SERNFI , VV0.VV0_NNFFDI , VV0.VV0_SNFFDI , VV0.VV0_CODCLI , VV0.VV0_LOJA , VVA.VVA_VALVDA , VVA.VVA_VCAVEI , VVA.VVA_VALFRE , VV0.R_E_C_N_O_ RECVV0 "
			If lTIPMOV
				cQuery += ", VV0.VV0_TIPMOV "
			EndIf
			If lVV0_TIPDOC 
				cQuery += ", VV0.VV0_TIPDOC "
			EndIf
			cQuery += "FROM "+cNamVVA+" VVA "
			cQuery += "JOIN "+cNamVV0+" VV0 ON ( VV0.VV0_FILIAL=VVA.VVA_FILIAL AND VV0.VV0_NUMTRA=VVA.VVA_NUMTRA AND VV0.D_E_L_E_T_=' ' ) "
			cQuery += "LEFT JOIN "+cNamVV9+" VV9 ON ( VV9.VV9_FILIAL=VVA.VVA_FILIAL AND VV9.VV9_NUMATE=VVA.VVA_NUMTRA AND VV9.D_E_L_E_T_=' ' ) "
			cQuery += "WHERE VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND "
			cQuery += "VVA.VVA_CHAINT='"+cChaInt+"' AND "
			If !lVNFCanc // Nao mostrar NFs Cacneladas
				cQuery += "VV0.VV0_SITNFI<>'0' AND "
			EndIf
			cQuery += "VVA.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV0A , .F., .T. )
			While !( cQAlVV0A )->( Eof() )
				cSitVV0 := left(X3CBOXDESC("VV0_SITNFI",( cQAlVV0A )->( VV0_SITNFI ))+space(15),15)
				cOpeVV0 := ""
				cAgrDes := ""
				If lTIPMOV .and. ( cQAlVV0A )->( VV0_TIPMOV ) <> "0"
					cAgrDes := ( cQAlVV0A )->( VV0_TIPMOV )
		 		EndIf
	 			If !Empty(cAgrDes)
					cOpeVV0 := IIf(cAgrDes=="1",STR0048,STR0049) // Agregacao / Desagregacao
				Else
					cOpeVV0 := left(X3CBOXDESC("VV0_OPEMOV",( cQAlVV0A )->( VV0_OPEMOV ))+space(15),15)
				EndIf
				cFilMov := ""
				nTam := aScan(aFil,{|x| x[1] == cFilAnt })
				If nTam > 0
					cFilMov += "-"+left(aFil[nTam,2]+space(20),20)
				EndIf
				cNroNF := ( cQAlVV0A )->( VV0_NUMNFI )
				cSerNF := ( cQAlVV0A )->( VV0_SERNFI )
				If ( cQAlVV0A )->( VV0_TIPFAT ) == "2" // Faturamento Direto
					cNroNF := ( cQAlVV0A )->( VV0_NNFFDI )
					cSerNF := ( cQAlVV0A )->( VV0_SNFFDI )
				EndIf
				If !Empty(cNroNF)
					cDescTES := ( cQAlVV0A )->( VVA_CODTES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlVV0A )->( VVA_CODTES )+"' AND D_E_L_E_T_=' '"),18)
				Else
					cDescTES := STR0060 // Mov.Interna - Agrega/Desagrega
				EndIf
				cSTATUS := ( cQAlVV0A )->( VV9_STATUS )
				If cSTATUS == "A" .and. lVendid
					cSTATUS := "X"
				EndIf
				If lVV0_TIPDOC .and. ( cQAlVV0A )->( VV0_TIPDOC ) == '2' // Mov.Interna SD3
					cSTATUS := "F" // F - Para entrar no vetor de Movimentações
				EndIf
				cNome := ""
				If ( cQAlVV0A )->( VV0_CLIFOR ) == "F" // Fornecedor
					cNome := left(FM_SQL("SELECT A2_NOME FROM "+cNamSA2+" WHERE A2_FILIAL='"+cFilSA2+"' AND A2_COD='"+( cQAlVV0A )->( VV0_CODCLI )+"' AND A2_LOJA='"+( cQAlVV0A )->( VV0_LOJA )+"' AND D_E_L_E_T_=' '"),30)
				Else
					cNome := left(FM_SQL("SELECT A1_NOME FROM "+cNamSA1+" WHERE A1_FILIAL='"+cFilSA1+"' AND A1_COD='"+( cQAlVV0A )->( VV0_CODCLI )+"' AND A1_LOJA='"+( cQAlVV0A )->( VV0_LOJA )+"' AND D_E_L_E_T_=' '"),30)
				EndIf
				If cSTATUS <> "F" .and. Empty( cNroNF+cSerNF ) .and. ( ( cQAlVV0A )->( VV0_OPEMOV )+( cQAlVV0A )->( VV0_SITNFI ) ) $ cAte
					Aadd(aAte,{ cSTATUS , stod(( cQAlVV0A )->( VV0_DATMOV )) , cFilAnt+cFilMov , ( cQAlVV0A )->( VV0_NUMTRA ) , ( cQAlVV0A )->( VVA_CODTES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlVV0A )->( VVA_CODTES )+"' AND D_E_L_E_T_=' '"),18) , ( cQAlVV0A )->( VVA_VALVDA ) , ( cQAlVV0A )->( VV0_CODCLI )+"-"+( cQAlVV0A )->( VV0_LOJA )+" " + cNome })
				Else
					Aadd(aMov,{ stod(( cQAlVV0A )->( VV0_DATMOV )) ,;
								cFilAnt+cFilMov ,;
								"1-"+STR0029 ,;
								cOpeVV0 ,;
								cDescTES ,;
								cSitVV0 ,;
								cNroNF+"-"+cSerNF ,;
								( cQAlVV0A )->( VVA_VALVDA ) ,;
								( cQAlVV0A )->( VV0_CODCLI )+"-"+( cQAlVV0A )->( VV0_LOJA )+" "+cNome ,;
								( cQAlVV0A )->( VV0_NUMTRA ) ,;
								( cQAlVV0A )->( VV0_DTHEMI ) ,;
								( cQAlVV0A )->( VVA_VCAVEI )+( cQAlVV0A )->( VVA_VALFRE ) ,;
								( cQAlVV0A )->( RECVV0 ) })//saida
					If lVNFComp .and. !Empty(( cQAlVV0A )->( VV0_NUMNFI )) .and. ( !lVV0_TIPDOC .or. ( cQAlVV0A )->( VV0_TIPDOC ) <> '2' )
						cQuery := "SELECT SD2.D2_EMISSAO , SD2.D2_TES , SD2.D2_DOC , SD2.D2_SERIE , SD2.D2_TOTAL , SD2.D2_CLIENTE , SD2.D2_LOJA , SA1.A1_NOME , SD2.D2_TOTAL "
						cQuery += "FROM "+cNamSD2+" SD2 "
						cQuery += "JOIN "+cNamSA1+" SA1 ON ( SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=SD2.D2_CLIENTE AND SA1.A1_LOJA=SD2.D2_LOJA AND SA1.D_E_L_E_T_=' ' ) "
						cQuery += "WHERE SD2.D2_FILIAL='" + xFilial("SD2") + "' AND "
						cQuery += "SD2.D2_NFORI='"+( cQAlVV0A )->VV0_NUMNFI+"' AND "
						cQuery += "SD2.D2_SERIORI = '"+( cQAlVV0A )->VV0_SERNFI+"' AND "
						cQuery += "SD2.D2_COD = '"+cB1COD+"' AND "
						cQuery += "SD2.D2_TIPO='C' AND "
						cQuery += "SD2.D_E_L_E_T_=' ' "
						dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD2 , .F., .T. )
						While !( cQAlSD2 )->( Eof() )
							Aadd(aMov,{	stod(( cQAlSD2 )->( D2_EMISSAO )) , ;
										cFilAnt+cFilMov , ;
										"1-"+STR0029 , ;
										STR0050 , ;
										( cQAlSD2 )->( D2_TES )+"-"+left(FM_SQL("SELECT F4_TEXTO FROM "+cNamSF4+" WHERE F4_FILIAL='"+cFilSF4+"' AND F4_CODIGO='"+( cQAlSD2 )->( D2_TES )+"' AND D_E_L_E_T_=' '"),18) , ;
										cSitVV0 , ;
										( cQAlSD2 )->( D2_DOC )+"-"+( cQAlSD2 )->( D2_SERIE ) , ;
										( cQAlSD2 )->( D2_TOTAL ) , ;
										( cQAlSD2 )->( D2_CLIENTE )+"-"+( cQAlSD2 )->( D2_LOJA )+" "+( cQAlSD2 )->( A1_NOME ) , ;
										"" , ;
										dtoc(stod(( cQAlSD2 )->( D2_EMISSAO ))) , ;
										( cQAlSD2 )->( D2_TOTAL ) , ;
										-1 }) //Complemento
							dbSelectArea(cQAlSD2)
							( cQAlSD2 )->( DbSkip() )
						Enddo
						( cQAlSD2 )->( dbCloseArea() )
					EndIf
				EndIf
			  	( cQAlVV0A )->( DbSkip() )
			EndDo
			( cQAlVV0A )->( dbCloseArea() )
		Next nCont
		cFilAnt := cBkpFilAnt
		FS_NFCANC('M',cGruVei,cNamSB1,cNamSD1,cNamSD2,cNamSA1,cNamSA2) // Monta Vetor das NF's Canceladas
	Else
		MsgStop(STR0028,STR0003) //Veiculo nao encontrado! # Atencao
		cPesqV := space(30) // Pesquisa VEICULO
		If nTip > 0
			oPesq:Refresh()
		EndIf
	EndIf
EndIf
//
If len(aMov) <= 0
	Aadd(aMov,{ ctod("") , "" , "   " , "" , "" , "" , "" , 0 , "" , "" , "", 0, -1 })
Else
	aSort(aMov,1,,{|x,y| dtos(x[1])+substr(x[11],10,8) < dtos(y[1])+substr(y[11],10,8) })
EndIf
If len(aInt) <= 0
	Aadd(aInt,{ ctod("") , "" , "" , "" , "" })
Else
	aSort(aInt,1,,{|x,y| x[5] < y[5] })
	If !Empty(cFilAtu) .and. substr(cFilAtu,len(STR0027)+1,len(SB2->B2_FILIAL)) == substr(aInt[len(aInt),2],1,len(SD3->D3_FILIAL))                   //subtrisn + filial
		cFilAtu += " ( "+aInt[len(aInt),3]+" - "+aInt[len(aInt),4]+" )"
	EndIf
EndIf
If len(aAte) <= 0
	Aadd(aAte,{ "O" , ctod("") , "" , "" , "" , 0 , "" })
Else
	aSort(aAte,1,,{|x,y| dtos(x[2])+x[4]+x[3] < dtos(y[2])+y[4]+y[3] })
EndIf
If nTip > 0
	// Listbox Movimentações Fiscais
	oLbMov:nAt := 1
	oLbMov:SetArray(aMov)
	oLbMov:bLine := { || {  Transform(aMov[oLbMov:nAt,1], "@D"),                            ;
							aMov[oLbMov:nAt,2],                                             ;
							substr(aMov[oLbMov:nAt,3], 3),                                  ;
							aMov[oLbMov:nAt,4],                                             ;
							aMov[oLbMov:nAt,5],                                             ;
							aMov[oLbMov:nAt,6],                                             ;
							aMov[oLbMov:nAt,7],                                             ;
							FG_AlinVlrs(Transform(aMov[oLbMov:nAt,8], "@E 99,999,999.99")), ;
							FG_AlinVlrs(Transform(aMov[oLbMov:nAt,12], "@E 99,999,999.99")),;
							aMov[oLbMov:nAt,9],                                             ;
							aMov[oLbMov:nAt,10] }}
	oLbMov:SetFocus()
	oLbMov:Refresh()
	// Fim Listbox Movimentações Fiscais

	// Listbox Movimentações Internas
	oLbInt:nAt := 1
	oLbInt:SetArray(aInt)
	oLbInt:bLine := { || {  Transform(aInt[oLbInt:nAt,1], "@D"),;
							aInt[oLbInt:nAt,2],                 ;
							aInt[oLbInt:nAt,3],                 ;
							aInt[oLbInt:nAt,4] }}
	oLbInt:SetFocus()
	oLbInt:Refresh()
	// Listbox Movimentações Internas

	// Listbox Atendimentos Não Finalizados
	oLbAte:nAt := 1
	oLbAte:SetArray(aAte)
	oLbAte:bLine := { || {  IIF(aAte[oLbAte:nAt,1] == "A", oBR_VERDE,                      ;
								IIF(aAte[oLbAte:nAt,1] == "X", oBR_OCEAN,                  ;
								IIF(aAte[oLbAte:nAt,1] == "F", oBR_PRETO,                  ;
								IIF(aAte[oLbAte:nAt,1] == "P", oBR_AMARELO,                ;
								IIF(aAte[oLbAte:nAt,1] == "R", oBR_LARANJA,                ;
								IIF(aAte[oLbAte:nAt,1] == "O", oBR_BRANCO,                 ;
								IIF(aAte[oLbAte:nAt,1] == "L", oBR_AZUL,                   ;
								oBR_VERMELHO))))))),                                       ;
							Transform(aAte[oLbAte:nAt,2], "@D"),                           ;
							aAte[oLbAte:nAt,3],                                            ;
							aAte[oLbAte:nAt,4],                                            ;
							aAte[oLbAte:nAt,5],                                            ;
							FG_AlinVlrs(Transform(aAte[oLbAte:nAt,6], "@E 99,999,999.99")),;
							aAte[oLbAte:nAt,7] }}
	oLbAte:SetFocus()
	oLbAte:Refresh()
	oLbMov:SetFocus()
	// Fim Listbox Atendimentos Não Finalizados

	// Listbox Informações Chassi
	FS_OLBVEI(0, aPos)
	// Fim Listbox Informações Chassi
EndIf
DbSelectArea("VV1")
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_NFCANC ³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta Vetor / Visualiza Tela com as NF Canceladas do		  ³±±
±±³          ³ CHASSI selecionado 					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_NFCANC(cTip,cGruVei,cNamSB1,cNamSD1,cNamSD2,cNamSA1,cNamSA2)
Local aObjects   := {}, aInfo := {}, aPos := {}
Local aSizeHalf  := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local cQAlSD1    := "SQLSD1"
Local cQAlSD2    := "SQLSD2"
Local cFilSD1    := ""
Local cFilSD2    := ""
Local cFilSB1    := ""
Local nTam       := 0
Local cQuery     := ""
Local aFilAtu	 := {} // Informacoes da Filial Atual ...
Local aSM0		 := {} // Filiais para Executar SELECT
Local cBkpFilAnt := cFilAnt
Local cAuxEmpresa
Local nCont
Default cGruVei  := ""
Default cNamSB1  := ""
Default cNamSD1  := ""
Default cNamSD2  := ""
Default cNamSA1  := ""
Default cNamSA2  := ""

If cTip == 'M' // Monta Vetor das NF's Canceladas

	aNFCanE := {}
	aNFCanS := {}

	aFilAtu := FWArrFilAtu()
	aSM0 := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )

	For nCont := 1 to Len(aSM0)

		cFilAnt := aSM0[nCont]

		cFilSB1 := xFilial("SB1")

	    // ENTRADA
		// Rubens - 07/08/2009
		// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
		cQuery := "SELECT SD1.D1_DTDIGIT , SD1.D1_FILIAL , SD1.D1_DOC , SD1.D1_SERIE , SD1.D1_TOTAL , SD1.D1_FORNECE , SD1.D1_LOJA , SA2.A2_NOME , SD1.D1_TIPO "
		cQuery += " FROM "+cNamSB1+" SB1 "
		cQuery += " JOIN "+cNamSD1+" SD1 ON ( SD1.D1_FILIAL='"+xFilial("SD1")+"' AND SD1.D1_COD=SB1.B1_COD AND SD1.D_E_L_E_T_<>' ' ) "
		cQuery += " JOIN "+cNamSA2+" SA2 ON ( SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_COD=SD1.D1_FORNECE AND SA2.A2_LOJA=SD1.D1_LOJA AND SA2.D_E_L_E_T_=' ' ) "
		cQuery += " WHERE SB1.B1_FILIAL='"+cFilSB1+"' "
		cQuery += "   AND SB1.B1_GRUPO='"+cGruVei+"' "
		cQuery += "   AND SB1.B1_CODITE='"+left(cChaInt+space(30),len(SB1->B1_CODITE))+"' "
		cQuery += "   AND SB1.D_E_L_E_T_=' ' "
		cQuery += " ORDER BY SD1.D1_NUMSEQ"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD1 , .F., .T. )
		While !( cQAlSD1 )->( Eof() )
			cFilSD1 := ( cQAlSD1 )->( D1_FILIAL )
			nTam    := aScan(aFil,{|x| x[1] == cFilAnt })
			If nTam > 0
				cFilSD1 += "-"+left(aFil[nTam,2]+space(20),20)
			EndIf
			aAdd(aNFCanE,{stod(( cQAlSD1 )->( D1_DTDIGIT )),cFilSD1,( cQAlSD1 )->( D1_DOC )+"-"+( cQAlSD1 )->( D1_SERIE ),( cQAlSD1 )->( D1_TOTAL ),( cQAlSD1 )->( D1_FORNECE )+"-"+( cQAlSD1 )->( D1_LOJA )+" "+left(( cQAlSD1 )->( A2_NOME ),30) , STR0030+IIf(( cQAlSD1 )->( D1_TIPO )=="C"," - "+STR0050,"")})
		  	( cQAlSD1 )->( DbSkip() )
		EndDo
		( cQAlSD1 )->( dbCloseArea() )

		// SAIDA
		// Rubens - 07/08/2009
		// Se a VV1 for exclusiva, deve pesquisar pelo CHASSI do Veiculo
		cQuery := "SELECT SD2.D2_EMISSAO , SD2.D2_FILIAL , SD2.D2_DOC , SD2.D2_SERIE , SD2.D2_TOTAL , SD2.D2_CLIENTE , SD2.D2_LOJA , SA1.A1_NOME , SD2.D2_TIPO "
		cQuery += " FROM "+cNamSB1+" SB1 "
		cQuery += " JOIN "+cNamSD2+" SD2 ON ( SD2.D2_FILIAL='"+xFilial("SD2")+"' AND SD2.D2_COD=SB1.B1_COD AND SD2.D_E_L_E_T_<>' ' ) "
		cQuery += " JOIN "+cNamSA1+" SA1 ON ( SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=SD2.D2_CLIENTE AND SA1.A1_LOJA=SD2.D2_LOJA AND SA1.D_E_L_E_T_=' ' ) "
		cQuery += " WHERE SB1.B1_FILIAL='" + cFilSB1 + "' "
		cQuery += "   AND SB1.B1_GRUPO='"+cGruVei+"' "
		cQuery += "   AND SB1.B1_CODITE='"+left(cChaInt+space(30),len(SB1->B1_CODITE))+"' "
		cQuery += "   AND SB1.D_E_L_E_T_=' ' "
		cQuery += " ORDER BY SD2.D2_NUMSEQ"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSD2 , .F., .T. )
		While !( cQAlSD2 )->( Eof() )
			cFilSD2 := ( cQAlSD2 )->( D2_FILIAL )
			nTam    := aScan(aFil,{|x| x[1] == cFilAnt })
			If nTam > 0
				cFilSD2 += "-"+left(aFil[nTam,2]+space(20),20)
			EndIf
			aAdd(aNFCanS,{stod(( cQAlSD2 )->( D2_EMISSAO )),cFilSD2,( cQAlSD2 )->( D2_DOC )+"-"+( cQAlSD2 )->( D2_SERIE ),( cQAlSD2 )->( D2_TOTAL ),( cQAlSD2 )->( D2_CLIENTE )+"-"+( cQAlSD2 )->( D2_LOJA )+" "+left(( cQAlSD2 )->( A1_NOME ),30) , STR0029+IIf(( cQAlSD2 )->( D2_TIPO )=="C"," - "+STR0050,"") })
		  	( cQAlSD2 )->( DbSkip() )
		EndDo
		( cQAlSD2 )->( dbCloseArea() )

	Next nCont
    cFilAnt := cBkpFilAnt

Else// cTip == 'V' // Visualiza Tela com NF's Canceladas
	If len(aNFCanE) <= 0
		aAdd(aNFCanE,{ctod(""),"","",0,"",STR0030})
	EndIf
	If len(aNFCanS) <= 0
		aAdd(aNFCanS,{ctod(""),"","",0,"",STR0029})
	EndIf

	aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ], aSizeHalf[ 3 ], aSizeHalf[ 4 ], 3, 3 } // Tamanho Total da Tela
	aAdd( aObjects, { 0 , 35 , .T. , .F. } ) // Topo
	aAdd( aObjects, { 0 , 50 , .T. , .T. } ) // ListBox Entradas / Saidas
	aAdd( aObjects, { 0 , 50 , .T. , .T. } ) // ListBox Entradas / Saidas
	aPos := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oNFCanc FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (STR0020) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS //NF Canceladas

		// Informações Chassi
		@ aPos[1,1] - 003, aPos[1,2] TO aPos[1,3] + 003, aPos[1,4] - 055 LABEL (" " + STR0067 + " ") OF oNFCanc PIXEL // Informações Chassi

		// Listbox Informações Chassi
		FS_OLBVEI(1, aPos)
		// Fim Listbox Informações Chassi

		@ aPos[1,1] + 015, aPos[1,4] - 050 BUTTON oNFCSair PROMPT STR0019 OF oNFCanc SIZE 50,10 PIXEL ACTION oNFCanc:End() //SAIR
		// Fim Informações Chassi

		// Entrada - NF/Serie
		@ aPos[2,1], aPos[2,2] TO aPos[2,3] + 003, aPos[2,4] + 001 LABEL (" " + STR0030 + " - " + STR0013 + " ") OF oNFCanc PIXEL // Entrada - NF/Serie

		// Listbox Entrada - NF/Serie
		@ aPos[2,1] + 007, aPos[2,2] + 001 LISTBOX oLbNFCE FIELDS HEADER STR0007, STR0008, STR0009, STR0013, STR0014, STR0031; //data # filial # nf/serie # valor # fornecedor
			COLSIZES 25, 27, 70, 35, 45, 170 SIZE (aPos[2,4] - aPos[2,2]) - 1, (aPos[2,3] - aPos[2,1]) - 5 OF oNFCanc PIXEL

		oLbNFCE:nAt := 1
		oLbNFCE:SetArray(aNFCanE)
		oLbNFCE:bLine := { || { Transform(aNFCanE[oLbNFCE:nAt,1], "@D"),                           ;
								aNFCanE[oLbNFCE:nAt,2],                                            ;
								aNFCanE[oLbNFCE:nAt,6],                                            ;
								aNFCanE[oLbNFCE:nAt,3],                                            ;
								FG_AlinVlrs(Transform(aNFCanE[oLbNFCE:nAt,4], "@E 99,999,999.99")),;
								aNFCanE[oLbNFCE:nAt,5] }}
		// Fim Listbox Entrada - NF/Serie
		// Fim Entrada - NF/Serie

		// Saída - NF/Serie
		@ aPos[3,1], aPos[3,2] TO aPos[3,3] + 003, aPos[3,4] + 001 LABEL (" " + STR0029 + " - " + STR0013 + " ") OF oNFCanc PIXEL // Saida - NF/Serie

		// Listbox Saída - NF/Serie
		@ aPos[3,1] + 007, aPos[3,2] + 001 LISTBOX oLbNFCS FIELDS HEADER STR0007, STR0008, STR0009, STR0013, STR0014, STR0018; //data # filial # nf/serie # valor # cliente
			COLSIZES 25, 27, 70, 35, 45, 170 SIZE (aPos[3,4] - aPos[3,2]) - 1, (aPos[3,3] - aPos[3,1]) - 5 OF oNFCanc PIXEL

		oLbNFCS:nAt := 1
		oLbNFCS:SetArray(aNFCanS)
		oLbNFCS:bLine := { || { Transform(aNFCanS[oLbNFCS:nAt,1], "@D"),                           ;
								aNFCanS[oLbNFCS:nAt,2],                                            ;
								aNFCanS[oLbNFCS:nAt,6],                                            ;
								aNFCanS[oLbNFCS:nAt,3],                                            ;
								FG_AlinVlrs(Transform(aNFCanS[oLbNFCS:nAt,4], "@E 99,999,999.99")),;
								aNFCanS[oLbNFCS:nAt,5] }}
		// Fim Listbox Saída - NF/Serie
		// Saída - NF/Serie

	ACTIVATE MSDIALOG oNFCanc
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_BLOQVEI³ Autor ³  Andre Luis Almeida   ³ Data ³ 22/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Visualiza Tela com os Bloqueios/Desbloqueios do Veiculo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_BLOQVEI()
Local aObjects  := {}, aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.f.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local cQuery    := ""
Local cQAlVB0   := "SQLVB0"
Local cTitTela  := ""
Local aBloqVei  := {}
cQuery := "SELECT "
cQuery += "VB0.VB0_USUBLO , VB0.VB0_DATBLO , VB0.VB0_HORBLO , VB0.VB0_MOTBLO , "
cQuery += "VB0.VB0_USUDES , VB0.VB0_DATDES , VB0.VB0_HORDES , VB0.VB0_MOTDES , "
cQuery += "VB0.VB0_DATVAL , VB0.VB0_HORVAL "
cQuery += "FROM "+RetSQLName("VB0")+" VB0 WHERE VB0.VB0_FILIAL='"+xFilial("VB0")+"' AND VB0.VB0_CHAINT='"+VV1->VV1_CHAINT+"' AND VB0.D_E_L_E_T_=' ' "
cQuery += "ORDER BY VB0.VB0_DATBLO , VB0.VB0_HORBLO , VB0.VB0_DATDES , VB0.VB0_HORDES "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVB0 , .F., .T. )
While !( cQAlVB0 )->( Eof() )
    // BLOQUEIO //
	cTitTela := STR0046 // Veiculo Bloqueado - Visualiza Historico
	aAdd(aBloqVei,{ UPPER(STR0039) , UsrRetName(( cQAlVB0 )->( VB0_USUBLO )) ,;
					 Transform(stod(( cQAlVB0 )->( VB0_DATBLO )),"@D")+" "+Transform(( cQAlVB0 )->( VB0_HORBLO ),"@R 99:99")+" "+STR0037 ,;
					 Transform(stod(( cQAlVB0 )->( VB0_DATVAL )),"@D")+" "+Transform(( cQAlVB0 )->( VB0_HORVAL ),"@R 99:99")+" "+STR0037 ,;
					 ( cQAlVB0 )->( VB0_MOTBLO ) })
	// DESBLOQUEIO //
	If !Empty(( cQAlVB0 )->( VB0_USUDES ))
		cTitTela := STR0045 // Veiculo Desbloqueado - Visualiza Historico
		aAdd(aBloqVei,{ UPPER(STR0040) , UsrRetName(( cQAlVB0 )->( VB0_USUDES )) ,;
					Transform(stod(( cQAlVB0 )->( VB0_DATDES )),"@D")+" "+Transform(( cQAlVB0 )->( VB0_HORDES ),"@R 99:99")+" "+STR0037 ,;
					"",;
					( cQAlVB0 )->( VB0_MOTDES ) })
	EndIf
  	( cQAlVB0 )->( DbSkip() )
EndDo
( cQAlVB0 )->( dbCloseArea() )
If len(aBloqVei) <= 0
	aAdd(aBloqVei,{"","","","",""})
EndIf

aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ], aSizeHalf[ 3 ], aSizeHalf[ 4 ], 3, 3 } // Tamanho Total da Tela
aAdd( aObjects, { 0 , 35 , .T. , .F. } ) // Topo
aAdd( aObjects, { 0 , 50 , .T. , .T. } ) // ListBox Entradas / Saidas
aPos := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oBloqV FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cTitTela) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS

	// Informações Chassi
	@ aPos[1,1] - 003, aPos[1,2] TO aPos[1,3] + 003, aPos[1,4] - 055 LABEL (" " + STR0067 + " ") OF oBloqV PIXEL // Informações Chassi

	// Listbox Informações Chassi
	FS_OLBVEI(2, aPos)
	// Fim Listbox Informações Chassi

	@ aPos[1,1] + 015, aPos[1,4] - 050 BUTTON oNFCSair PROMPT STR0019 OF oBloqV SIZE 50,10 PIXEL ACTION oBloqV:End() //SAIR
	// Fim Informações Chassi

	// Bloqueio/Desbloqueio do Veiculo
	@ aPos[2,1], aPos[2,2] TO aPos[2,3] + 003, aPos[2,4] + 001 LABEL (" " + STR0038 + " ") OF oBloqV PIXEL // Bloqueio/Desbloqueio do Veiculo

	// Listbox Bloqueio/Desbloqueio do Veiculo
	@ aPos[2,1] + 007, aPos[2,2] + 001 LISTBOX oLbBloqV FIELDS HEADER STR0009, STR0041, STR0042, STR0043, STR0044; // Tipo / Usuario / Data/Hora / Validade / Motivo
		COLSIZES 40, 50, 50, 50, 150 SIZE (aPos[2,4] - aPos[2,2]) - 1, (aPos[2,3] - aPos[2,1]) - 5 OF oBloqV PIXEL

	oLbBloqV:nAt := 1
	oLbBloqV:SetArray(aBloqVei)
	oLbBloqV:bLine := { || { aBloqVei[oLbBloqV:nAt,1],;
							 aBloqVei[oLbBloqV:nAt,2],;
							 aBloqVei[oLbBloqV:nAt,3],;
							 aBloqVei[oLbBloqV:nAt,4],;
							 aBloqVei[oLbBloqV:nAt,5] }}
	// Fim Listbox Bloqueio/Desbloqueio do Veiculo
	// Fim Bloqueio/Desbloqueio do Veiculo

ACTIVATE MSDIALOG oBloqV
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_VERATEND | Autor ³  Andre Luis Almeida ³ Data ³ 22/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Visualiza Atendimento no VEIVM011                          |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VERATEND(cEmpFil,cAtend)
Local cFilSALVA:= cFilAnt
Private Inclui  := .f. // Variavel INTERNA utilizada no VEIVM011
Private Altera  := .f. // Variavel INTERNA utilizada no VEIVM011
Private lEmiNfi := .t. // Variavel INTERNA utilizada no VEIVM011
Private lNegPag := .t. // Variavel INTERNA utilizada no VEIVM011
Private lLibVei := .f. // Variavel INTERNA utilizada no VEIVM011
Private lAutFat := .f. // Variavel INTERNA utilizada no VEIVM011
Private _lVerBotoes := .f. // Variavel INTERNA utilizada no VEIVM011
Private bFiltraBrw := {|| Nil}
Private aCampos := {}
Private cCadastro := STR0017 // Atendimentos
Private aNewBot := {}
Private aRotina := {{"","PesqV011", 0, 1},;
	  			{"","ATEND011", 0, 2},;
				{"","ATEND011", 0, 3},;
				{"","ATEND011", 0, 4},;
				{"","ATEND011", 0, 5}}
DbSelectArea("VV9")
DbSetOrder(1)
cFilAnt := left(cEmpFil,len(VV9->VV9_FILIAL))
If DbSeek( xFilial("VV9") + cAtend )
	If !FM_PILHA("VEIXX002") .and. !FM_PILHA("VEIXX030")
		VEIXX002(NIL,NIL,NIL,2,)
	EndIf
EndIf
cFilAnt := cFilSALVA
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_DRILLIN  | Autor ³  Luis Delorme       ³ Data ³ 22/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz o drill na linha de movimentação para as nfs de ent/sai³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_DRILLIN(nRECNO, cTipo, cParFil)
Local cFilBkp := cFilAnt
If nRECNO <= 0
	Return
endif
nOpc := 2
aRotina := {{ "" ,"" , 0 , 1},;	// Pesquisar
			{ "" ,"" , 0 , 2},;	// Visualizar
			{ "" ,"" , 0 , 3},;	// Incluir
			{ "" ,"" , 0 , 5},;	// Cancelar
			{ "" ,"" , 0 , 6},;	// Legenda
			{ "" ,"" , 0 , 1}}	// Pesquisa Avancada ( S-Saida por 0-Venda )
cFilAnt := cParFil
Do Case
	Case Left(cTipo,1) == "0" // VVF
		DBSelectArea("VVF")
		DBGoTo(nRECNO)
		VEIXX000(NIL,NIL,NIL,2,"0")
	Case Left(cTipo,1) == "1" // VV0
		DBSelectArea("VV0")
		DBGoTo(nRECNO)
		VEIXX001(NIL,NIL,NIL,2,"0")
	Case Left(cTipo,1) == "2" // SD1
		DBSelectArea("SD1")
		DBGoTo(nRECNO)
		DBSelectArea("SF1")
		dbSetOrder(1)
		dbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE)
		MATA103(,,2)
	Case Left(cTipo,1) == "3" // VOO
		VISUALIZA := .T.
		INCLUI    := .F.
		ALTERA    := .F.
		EXCLUI    := .F.
		DBSelectArea("VOO")
		DBGoTo(nRECNO)
		DBSelectArea("VO1")
		DBSetOrder(1)
		DBSeek(xFilial("VO1")+VOO->VOO_NUMOSV)
		OFIOC060(.T.)
EndCase
cFilAnt := cFilBkp
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ORDEM  | Autor ³   Thiago		        ³ Data ³ 23/05/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ordena cronalogica ou cronologica inverso.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ORDEM(nRadio)
if nRadio == 1
	aSort(aMov,1,,{|x,y| dtos(x[1])+substr(x[11],10,8) < dtos(y[1])+substr(y[11],10,8) })
Else
	aSort(aMov,1,,{|x,y| dtos(x[1])+substr(x[11],10,8) > dtos(y[1])+substr(y[11],10,8) })
Endif
oLbMov:Refresh()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao ³ FS_OLBVEI | Autor ³ Fernando Vitor Cavani   ³ Data ³ 04/05/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Listbox da Descrição do Veículo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTip = Tipo de Chamada (0 - Inicial / 1 - Pesquisa)        ³±±
±±³          ³ aPos = Posição dos objetos nas telas (Principal /          ³±±
±±³          ³        NFCanceladas / Histórico Bloqueio/Desbloqueio )     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_OLBVEI(nTip, aPos)
Local nCont := 0

If nTip == 0
	// VEIVC140() / FS_PESQVV1()
	// Destruir o objeto
	oLbVei := Nil

	// Criar novamente o objeto Listbox (Informações Chassi)
	oLbVei := TWBrowse():New(aPos[4,1] + 004, aPos[4,2] + 001, (aPos[4,4] - 130), (aPos[4,3] - aPos[4,1] - 002);
		,,,, oMovVei,,,,, { || },,,,,,, .F.,, .T.,, .F.,,,)

	// Array
	For nCont := 1 To Len(aVei)
		oLbVei:addColumn( TCColumn():New( aVei[nCont,1], &("{ || aVei[" + Str(nCont) + ",3] }"),,,, "LEFT", aVei[nCont,2], .F., .F.,,,, .F.,) )
	Next

	oLbVei:nAT := 1
	oLbVei:SetArray(aVei)
	oLbVei:SetFocus()
	oLbVei:Refresh()
ElseIf nTip == 1
	// FS_NFCANC()
	// Destruir o objeto
	oLbNFVei := Nil

	// Criar novamente o objeto Listbox (Informações Chassi)
	oLbNFVei := TWBrowse():New(aPos[1,1] + 004, aPos[1,2] + 001, (aPos[1,4] - 060), (aPos[1,3] - aPos[1,1] - 002);
		,,,, oNFCanc,,,,, { || },,,,,,, .F.,, .T.,, .F.,,,)

	// Chassi
	oLbNFVei:addColumn( TCColumn():New( STR0061, &("{ || cPesqV }"),,,, "LEFT", 50, .F., .F.,,,, .F.,) ) // Chassi

	// Array
	For nCont := 1 To Len(aVei)
		oLbNFVei:addColumn( TCColumn():New( aVei[nCont,1], &("{ || aVei[" + Str(nCont) + ",3] }"),,,, "LEFT", aVei[nCont,2], .F., .F.,,,, .F.,) )
	Next

	oLbNFVei:nAT := 1
	oLbNFVei:SetArray(aVei)
	oLbNFVei:SetFocus()
	oLbNFVei:Refresh()
ElseIf nTip == 2
	// FS_BLOQVEI()
	// Destruir o objeto
	oLbBloqVei := Nil

	// Criar novamente o objeto Listbox (Informações Chassi)
	oLbBloqVei := TWBrowse():New(aPos[1,1] + 004, aPos[1,2] + 001, (aPos[1,4] - 060), (aPos[1,3] - aPos[1,1] - 002);
		,,,, oBloqV,,,,, { || },,,,,,, .F.,, .T.,, .F.,,,)

	// Chassi
	oLbBloqVei:addColumn( TCColumn():New( STR0061, &("{ || cPesqV }"),,,, "LEFT", 50, .F., .F.,,,, .F.,) ) // Chassi

	// Array
	For nCont := 1 To Len(aVei)
		oLbBloqVei:addColumn( TCColumn():New( aVei[nCont,1], &("{ || aVei[" + Str(nCont) + ",3] }"),,,, "LEFT", aVei[nCont,2], .F., .F.,,,, .F.,) )
	Next

	oLbBloqVei:nAT := 1
	oLbBloqVei:SetArray(aVei)
	oLbBloqVei:SetFocus()
	oLbBloqVei:Refresh()
EndIf
Return