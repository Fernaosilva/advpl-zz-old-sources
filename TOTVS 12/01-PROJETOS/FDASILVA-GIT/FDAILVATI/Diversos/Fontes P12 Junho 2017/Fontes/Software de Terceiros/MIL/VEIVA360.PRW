// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 03     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#Include "Protheus.ch"
#Include "VEIVA360.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ VEIVA360 ³ Autor ³ Thiago                ³ Data ³ 24/10/13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Alteracao no código do chassi.				 		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Oficina                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIVA360()

Private aRotina := MenuDef()
Private aCampos := {}						// CAMPOS QUE SERAO VISTOS NO BROWSE
Private cCadastro := STR0019 				// "Veiculos"

dbSelectArea("VV1")

mBrowse( 6, 1,22,75,"VV1",,,,,,)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VA360A  ³ Autor ³ Thiago ³ 							  Data ³ 22/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chamada da tela de Alteração do Chassi.		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VA360A()
Local cChaAtu := space(TamSx3("VV1_CHASSI")[1])

cCodMar := VV1->VV1_CODMAR
dbSelectArea("VE1")
dbSetOrder(1)
dbSeek(xFilial("VE1")+VV1->VV1_CODMAR)
cDesMar := VE1->VE1_DESMAR
cChassi := VV1->VV1_CHASSI
cModVei := VV1->VV1_MODVEI
dbSelectArea("VV2")
dbSetOrder(1)
dbSeek(xFilial("VV2")+VV1->VV1_CODMAR+VV1->VV1_MODVEI)
cDesMod := VV2->VV2_DESMOD
cAnoFab := substr(VV1->VV1_FABMOD,1,4)
cAnoMod := substr(VV1->VV1_FABMOD,5,4)
cFabMod := cAnoFab+"/"+cAnoMod
cCor    := VV1->VV1_CORVEI
dbSelectArea("VVC")
dbSetOrder(1)
dbSeek(xFilial("VVC")+VV1->VV1_CODMAR+VV1->VV1_CORVEI)
cDesCor  := VVC->VVC_DESCRI
cCliente := VV1->VV1_PROATU
cLoja    := VV1->VV1_LJPATU
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+VV1->VV1_PROATU+VV1->VV1_LJPATU)
cNome    := SA1->A1_NOME
cChaAtu  := VV1->VV1_CHASSI

aMovVV1 := FGX_VEIMOVS( ( VV1->VV1_CHASSI ) , "SE" , ) // Retorna todas as movimentacoes do veiculo ( Entrada / Saida )
if Len(aMovVV1) > 0
	If !MsgYesNo(STR0014,STR0015)
		Return(.f.)
	Endif
Endif

DEFINE MSDIALOG oDlgCha TITLE STR0001 FROM  08,20 TO 35,130 OF oMainWnd

@ 003,006 SAY STR0002 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 003,042 MSGET oCodMar VAR cCodMar PICTURE "@!" SIZE 40,8 OF oDlgCha PIXEL When .f.
@ 003,180 SAY STR0003 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 003,220 MSGET oDesMar VAR cDesMar PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.

@ 015,006 SAY STR0004 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 015,042 MSGET oChassi VAR cChassi PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.
@ 015,180 SAY STR0005 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 015,220 MSGET oModVei VAR cModVei PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.

@ 027,006 SAY STR0006 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 027,042 MSGET oDesMod VAR cDesMod PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.
@ 027,180 SAY STR0007 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 027,220 MSGET oFabMod VAR cFabMod PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.

@ 039,006 SAY STR0008 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 039,042 MSGET oCor VAR cCor PICTURE "@!" SIZE 40,8 OF oDlgCha PIXEL When .f.
@ 039,180 SAY STR0009 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 039,220 MSGET oDesCor VAR cDesCor PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.

@ 051,006 SAY STR0010 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 051,042 MSGET oCliente VAR cCliente PICTURE "@!" SIZE 40,8 OF oDlgCha PIXEL When .f.
@ 051,180 SAY STR0011 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 051,220 MSGET oLoja VAR cLoja PICTURE "@!" SIZE 40,8 OF oDlgCha PIXEL When .f.

@ 063,006 SAY STR0012 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 063,042 MSGET oNome VAR cNome PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL When .f.
@ 063,180 SAY STR0013 OF oDlgCha  PIXEL COLOR CLR_BLUE
@ 063,220 MSGET oChaAtu VAR cChaAtu PICTURE "@!" SIZE 100,8 OF oDlgCha PIXEL

ACTIVATE MSDIALOG oDlgCha ON INIT EnchoiceBar(oDlgCha,{|| If( FS_ALTCHASSI(cChaAtu) , oDlgCha:End() , .f. ) },{|| oDlgCha:End() }) CENTER

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ALTCHASSI ³ Autor ³ Thiago ³ 						  Data ³ 22/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alteracao do Chassi.							                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ALTCHASSI(cChaAtu)
Local cGruVei    := GetMv("MV_GRUVEI")+space(4-len(GetMv("MV_GRUVEI")))   
Local i := 0
Local aFilAtu    := FWArrFilAtu() // carrega os dados da Filial logada ( Grupo de Empresa / Empresa / Filial ) 
Local aSM0       := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. ) // Levanta todas as Filiais da Empresa logada (vetor utilizado no FOR das Filiais)
Local nCont      := 0
Local cBkpFilAnt := cFilAnt // salvar cFilAnt
Local cArquivo  := ""

if Empty(cChaAtu)
	MsgStop(STR0023)
	Return(.f.)
Endif	   

cChaAnt := VV1->VV1_CHASSI

DbSelectArea("SX2")
DbSetOrder(1) 
DbSeek("V")        
cArquivo := ""
While ( !EOF() .And. substr(SX2->X2_CHAVE,1,1) == "V" ) 

	cChave := SX2->X2_CHAVE
	DbSelectArea("SX3")
	DbSetOrder(2) 
	if DbSeek(cChave+"_CHASSI")     
		cArquivo += SX2->X2_CHAVE+"/"
	Endif	

	DbSelectArea("SX2")
	dbSkip()
EndDo
cArquivo  += "CD9/SC6/SD1/SD2/"

For nCont := 1 to Len(aSM0)
    cFilAnt := aSM0[nCont]   
    
	cTabela := cArquivo
	For i := 1 to Len(cArquivo)
		nPos := AT("/",cTabela)
		nPos1 := nPos
		if nPos > 0
			nPos -= 1
		Else	
			nPos := Len(cTabela)
		Endif
		cTab := alltrim(Substr(cTabela,1,nPos)) 
		cCam := cTab  
		if Empty(cTab)
			Exit
		Endif	
		if left(cCam,1) == "S"
			cCam := right(cCam,2)
		Endif		
		if !Empty(cChaAtu)
			If &(cTab+"->(FieldPos("+'"'+cCam+"_CHASSI"+'"'+"))") > 0
				cQuery := "SELECT "+cTab+".R_E_C_N_O_ RECARQ FROM "+ RetSqlName( ""+cTab+"" ) + " "+cTab+" WHERE "+cTab+"."+cCam+"_FILIAL='"+xFilial(""+cTab+"")+"' AND "+cTab+"."+cCam+"_CHASSI = '"+cChaAnt+"' AND "+cTab+".D_E_L_E_T_=' '"
				cAlias := "SQL"+cTab
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAlias, .T., .T. )
				Do While !( cAlias )->( Eof() )
					dbselectArea(""+cTab+"")                         
					DbGoTo(( cAlias )->RECARQ)
					RecLock(""+cTab+"",.f.)
					&(cTab+"->"+cCam+"_CHASSI") := cChaAtu 
					if cTab == "VV1"
						VV1->VV1_LOGALT := STR0020+cChaAnt+STR0021+__cUserID+STR0022+dtoc(dDatabase)+" "+time()
					Endif
					MsUnlock()
				   ( cAlias )->(DbSkip())
				EndDo
				( cAlias )->( dbCloseArea() )
			Endif
		Endif
		cTabela := alltrim(substr(cTabela,nPos+2,Len(cTabela)))
	Next
	nRecSB1 := FM_SQL("SELECT SB1.R_E_C_N_O_ FROM "+ RetSqlName( "SB1" ) + " SB1 WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.B1_GRUPO = '"+cGruVei+"' AND SB1.B1_CODITE = '"+VV1->VV1_CHAINT+"' AND SB1.D_E_L_E_T_=' '")
	if !Empty(nRecSB1)
		dbselectArea("SB1")
		DbGoTo(nRecSB1)
		RecLock("SB1",.f.)
		SB1->B1_DESC   := cChaAtu
		SB1->B1_CHASSI := cChaAtu
		MsUnlock()
	Endif
Next

cFilAnt := cBkpFilAnt // voltar cFilAnt salvo anteriormente

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MenuDef  ³ Autor ³ Thiago ³ 							  Data ³ 22/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Menu (AROTINA) 								                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {	{ STR0016, "axPesqui",    0, 1},;    // "Pesquisar"
{ STR0017, "VXA010V"  , 0, 2},;   // " Visualisar"
{ STR0018, "VA360A"  , 0, 4}}    // "Alterar"
Return aRotina

