#INCLUDE "sm1m300.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M300  ³ Autor ³ Edson Maricate        ³ Data ³ 09.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importar Extrato ( Formato Quicken )                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M300()
Local cArq		:= SPACE(100)
Local cBco		:= CriaVar('SA6','A6_BANCO') 
Local cAgencia	:= CriaVar('SA6','A6_AGENCIA')
Local cConta	:= CriaVar('SA6','A6_CONTA')
Local oDlg
Local oCombo
Local aCombo	:= {'Arquivos OFC / QIF / OFX'}
Local cCombo	:= ''
Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 107,99  TO 400,500 TITLE STR0001 Of oMainWnd PIXEL //"Importação de Arquivos do Quicken"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

   @ 8 ,53 SAY STR0002 of oDlg SIZE 80,9 PIXEL FONT oBold //'Importar Extrato Bancário'
   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
   @ 20, 53 SAY STR0003 SIZE 160,200 Of oDlg PIXEL //'Esta rotina tem o objetivo de importar um arquivo de extrato bancário e efetivar o pagamento das despesas/receitas cadastradas.'
   @ 56, 53 SAY STR0004 Of oDlg PIXEL  //'Arquivo'
   @ 56, 80 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 80,9
   @ 56,160 BUTTON STR0005 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0006,STR0007,,,.T.,GETF_LOCALHARD+GETF_LOCALFLOPPY))  OF oDlg PIXEL  //'&Procurar'###"Arquivos OFC | *.OFC | Todos os Arquivos | *.* |"###"Abrir"
   @ 75, 53 SAY STR0008 Of oDlg PIXEL  //'Formato'
   @ 75, 80 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 76 ,50 OF oDlg PIXEL 
   @ 94,53 SAY STR0009 Of oDlg PIXEL //'Banco'
   //@ 94, 80 MSGET cBco F3 'SA6' VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg HASBUTTON
   @ 94, 80 MSGET oBco VAR cBco VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg
   // --------------------------------------------------------------
   // Cria a consulta padrão para o objeto
   // --------------------------------------------------------------
   FstLookUp("SA6", cBco, oBco)
   
   @ 94,113 MSGET cAgencia SIZE 30,9 VALID Vazio(cAgencia).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg
   @ 94,143 MSGET cConta SIZE 30,9 VALID Vazio(cConta).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg

	
   @130,155 BUTTON STR0010 SIZE 35 ,10   FONT oDlg:oFont ACTION (If(PF110Imp(cArq,cBco,cAgencia,cConta),oDlg:End(),Nil))  OF oDlg PIXEL  //'Confirma >>'
   @130,117 BUTTON STR0011 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL  //'<< Cancela'

	
ACTIVATE MSDIALOG oDlg CENTERED


Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PF110Imp  ºAutor  ³Edson Maricate      º Data ³  09/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importa o Extrato e Seleciona titulos para conciliacao      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PF110Imp(cArq,cBco,cAgencia,cConta)

Local cString
Local cTemp   := Substr(CriaTrab(,.F.),1,8)
Local cLine
Local oOk			:= LoadBitMap(GetResources(), "LBTIK")
Local oNo			:= LoadBitMap(GetResources(), "LBNO")
Local lRet 		:= .F.
Local cTipo 	:= "0"
Local oDlg
Local dDtIni   := CTOD(Space(8))
Local nSldIni  := 0
Local nPosIni  := 0 

Private aExtrato:= {}
Private nItem := 0

If !File(cArq)
	Help(2,"NOARQ",STR0012) //"Arquivo inválido. Verifique o arquivo."
	Return .F.
EndIf
dbSelectArea('SA6')
dbSetOrder(1)
If !dbSeek(xFilial("SA6")+cBco+cAgencia+cConta)
	HELP(2,"BCOINVALID",STR0013) //"Conta Inválida. Informe uma conta válida."
	Return .F.
EndIf


//cString := LoadBmp(cArq)
//__CopyFile( cArq,"\"+cTemp+'.ETR' )

//nHdl := MSfCreate(cTemp+'.ETR')
//FWrite(nHdl,cString,Len(cString))
//FClose(nHdl)

FT_FUSE(cArq)
FT_FGOTOP()
While !FT_FEOF()
	cLine := FT_FREADLN()
	If 'STMTTRN'$UPPER(AllTrim(cLine))
		cTipo := "1"
		Exit
	ElseIf '!TYPE:BAN'$UPPER(AllTrim(cLine))
		cTipo := "2"
		Exit
	EndIf
	FT_FSKIP()	
End

If cTipo == "0"
	Help(2,"TIPOERR",STR0045)
	Return .F.
EndIf	


If cTipo == "1"
	FT_FGOTOP()
	While !FT_FEOF()
		cLine := FT_FREADLN()
		If 'DTEND'$cLine
			dDtIni:=STOD(Substr(FT_FREADLN(),10,8))
			While !FT_FEOF() .And.!('LEDGER'$cLine)
				FT_FSKIP()
				cLine := FT_FREADLN()			
			End

			nPosIni := At("<LEDGER>",cLine) + 8 			
			
			nSldIni:= Val(Substr(FT_FREADLN(), nPosIni,Len(FT_FREADLN()) - ( nPosIni - 1 ) ) )
		EndIf
		If 'STMTTRN'$cLine
			While !FT_FEOF().And.!('DTPOSTED'$cLine)
				FT_FSKIP()
				cLine := FT_FREADLN()			
			End 
			
			nPosIni := At("<DTPOSTED>",cLine) + 10 
			
			dData := STOD(Substr(FT_FREADLN(),nPosIni,8))
			While !FT_FEOF().And.!('TRNAMT'$cLine)
				FT_FSKIP()
				cLine := FT_FREADLN()			
			End
			
			nPosIni := At("<TRNAMT>",cLine) + 8 				
			
			If "," $ FT_FREADLN()
				nValor := Val(Substr(StrTran(FT_FREADLN(),",","."), nPosIni,Len(FT_FREADLN()) - ( nPosIni - 1 ) ) )
			Else
			nValor := Val(Substr(FT_FREADLN(), nPosIni,Len(FT_FREADLN()) - ( nPosIni - 1 ) ) )
			EndIf

			While !FT_FEOF().And.!('MEMO'$cLine)
				FT_FSKIP()
				cLine := FT_FREADLN()			
			End           
			
			nPosIni := At("<MEMO>",cLine) + 6
			
			cMemo := Substr(FT_FREADLN(), nPosIni,Len(FT_FREADLN()) - ( nPosIni - 1 ))	
			If !Empty(dData)
				aAdd(aExtrato,{.F.,ddata,nValor,cMemo, {}, {}})
			EndIf
		EndIf
		FT_FSKIP()
	End
EndIf

If cTipo == "2"
	FT_FGOTOP()
	While !FT_FEOF()
		cLine := FT_FREADLN()
		If '!TYPE:BAN'$UPPER(AllTrim(cLine))
			While !FT_FEOF()
				While !FT_FEOF().And.!('^'$Substr(cLine,1,1))
					If 'D'$Substr(cLine,1,1)
						dData := CTOD(Substr(cLine,5,2)+"/"+Substr(cLine,2,2)+"/"+Substr(cLine,8,2))
					EndIf
					If 'T'$Substr(cLine,1,1)
						nValor := Val(Substr(cLine,2,Len(FT_FREADLN())-1))	
					EndIf
					If 'M'$Substr(cLine,1,1)
						cMemo := Substr(cLine,2,Len(FT_FREADLN())-1)
					EndIf
					If 'P'$Substr(cLine,1,1)
						cMemo := Substr(cLine,2,Len(FT_FREADLN())-1)
					EndIf
					FT_FSKIP()
					cLine := FT_FREADLN()
	            End
				If !Empty(dData)
					aAdd(aExtrato,{.F.,ddata,nValor,cMemo, {}, {}})
					dData := CTOD("  /  /  ")
				EndIf
				FT_FSKIP()
				cLine := FT_FREADLN()
				If '!'$UPPER(AllTrim(cLine))
					Exit
				EndIf
			End
		EndIf
		FT_FSKIP()		
	End
EndIf 
		
FT_FUSE()
Ferase(cTemp+'.ETR')

DEFINE MSDIALOG oDlg FROM 40,168 TO 480,730 TITLE STR0001 Of oMainWnd PIXEL //"Importação de Arquivos do Quicken"

	@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,300 NOBORDER When .F. PIXEL
	@ 6 ,62 SAY STR0014 of oDlg SIZE 80,9 PIXEL FONT oBold //'Lançamentos do Extrato'
	@ 13,60 TO 15,330 Label '' Of oDlg PIXEL
	@ 16,62 Say STR0015+; //'Relacione os lançamentos contidos no extrato enviado pelo banco com uma receita / despesa cadastrada no sistema. Ao selecionar um item, o sistema apresentará '
	 			STR0016 Of oDlg SIZE 220,300 PIXEL //'algumas sugestöes de despesas / receitas pendentes ou a opção de Incluir uma nova Receita/Despesa.'

	oListBox := TWBrowse():New( 45,60,216,162,,{"OK",STR0017,STR0018,STR0019,STR0020},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Data"###"Valor"###"Memo"###'Controle'
	oListBox:SetArray(aExtrato)
	oListBox:bLine := { || {If(aExtrato[oListBox:nAt,1],oOk,oNo),aExtrato[oListBox:nAT][2],TransForm(aExtrato[oListBox:nAT][3],'@E 999,999,999,999.99'),aExtrato[oListBox:nAT][4];
		,	IIF(Len(aExtrato[oListBox:nAT][5]) == 0, "", IIF(Len(aExtrato[oListBox:nAT][5]) == 1, aExtrato[oListBox:nAT][5,1], "Muitos"))}	 }
	oListBox:bLDblClick := { || nItem := oListBox:nAt,PF110Rec(aExtrato[oListBox:nAT][5])}

   @210,240 BUTTON STR0010 SIZE 35 ,10   FONT oDlg:oFont ACTION (If(PF110Bx(aExtrato,cBco,cAgencia,cConta,dDtIni,nSldIni),(lRet:=.T.,oDlg:End()),Nil))  OF oDlg PIXEL  //'Confirma >>'
   @210,200 BUTTON STR0011 SIZE 35 ,10   FONT oDlg:oFont ACTION (lRet:=.F.,oDlg:End())  OF oDlg PIXEL  //'<< Cancela'
	

ACTIVATE MSDIALOG oDlg CENTERED
                               
Return lRet

Function PF110Rec(aControleAnt)
Local oOk        := LoadBitMap(GetResources(), "LBOK")
Local oNo        := LoadBitMap(GetResources(), "LBNO")
Local cCateg     := SPACE(Len(SE2->E2_CODCAT))
Local nDias      := GetMv("MV_NDIASMB")
Local oDlg
Local nI
Private aSugere, oListBox2, lVazio := .T.

If Empty(nDias)
	nDias := 3
EndIf

dbSelectArea('SE5')
dbSetOrder(7)
If dbSeek(xFilial("SE5")+aExtrato[nItem][4]+SPACE(Len(SE5->E5_HISTORI)-Len(aExtrato[nItem][4])))
	While !Eof().And.SE5->E5_HISTORI==aExtrato[nItem][4]+SPACE(Len(SE5->E5_HISTORI)-Len(aExtrato[nItem][4])) .And. SE5->E5_FILIAL == xFilial("SE5")
		If SE5->E5_DATA == aExtrato[nItem][2]
			Aviso(STR0021,STR0022,{"Ok"},1) //"Atencao"###'Ja existem lançamentos efetuados com o histórico selecionado!!! Verifique se o extrato ja foi importado ou despreze esta mensagem para continuar a operação.'
			Exit  
		EndIf
		dbSkip()
	End
EndIf
dbSetOrder(1)

If aExtrato[nItem][3] > 0
	aSugere := aExtrato[nItem,6]

	If Len(aSugere) == 0
		// Verifica as Receitas
		XSELECT .F., #(E1_CODCAT), #(E1_DESCRI), #(E1_SALDO), #(STR(Recno(),10,0)) ;
			FROM (TAB SE1 WHERE DTOS(E1_VENCREA) <= ?pData? ;
					.And. E1_FILIAL == ?xFilial("SE1")? ;
					.And. E1_SALDO == ?pSaldo? ;
					.And. E1_TIPO < 'A' ;
				FOR aScan(aExtrato, {|aItem| aItem[3] > 0 ;
						.And. aScan(aItem[6], ;
							{|aSubIte| aTail(aSubIte) == Str(SE1->(RecNo()),10,0)}) }) == 0 ;
				ORDER 4) ;
		PARAMS {	{"pData", DTOS(aExtrato[nItem][2]+nDias) } ;
				,	{"pSaldo", Abs(aExtrato[nItem][3]) } } ;
		PROC (aAdd(aSugere, aLine)) 
	EndIf

	DEFINE MSDIALOG oDlg FROM 90,90  TO 450,620 TITLE STR0001 Of oMainWnd PIXEL //"Importação de Arquivos do Quicken"
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL
	@ 5 ,53 SAY STR0023 of oDlg SIZE 240,9 PIXEL FONT oBold //'Assistente de importação : SUGESTÃO DE RECEITAS DISPONÏVEIS'
	@ 13, 50 TO 15,330 Label '' Of oDlg PIXEL
	@ 19, 53 SAY STR0024  SIZE 200,200 Of oDlg PIXEL //'Selecione uma receita disponível ou utilize os Botoes LOCALIZAR ou INCLUIR para receitas nao sugeridas pelo assistente. '
				
	oListBox2 := TWBrowse():New( 37,53,210,75,,{"",STR0025,STR0026,STR0018,STR0027},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Categoria"###"Descricao"###"Valor"###"Controle"
	oListBox2:SetArray(aSugere)
	If !Empty(aSugere)
		lVazio := .F.
	Else
	   aAdd(aSugere, {.F.,STR0028,"","",""}) //"Nenhuma sugestao encontrada"
	EndIf
		
	oListBox2:bLine := { || {If(aSugere[oListBox2:nAt,1],oOk,oNo),aSugere[oListBox2:nAt,2],aSugere[oListBox2:nAT][3],TransForm(aSugere[oListBox2:nAT][4],'@E 999,999,999,999.99'),aSugere[oListBox2:nAT][5]}	 }
	oListBox2:blDblClick := {||M1M300Mark()}

	@ 118, 53 SAY "...ou informe o código da categoria no campo a seguir para incluir apenas um movimento bancário." SIZE 200,200 Of oDlg PIXEL //'Selecione uma receita disponível ou utilize os Botoes LOCALIZAR ou INCLUIR para receitas nao sugeridas pelo assistente. '

	@ 138,53 SAY "Categoria" of oDlg SIZE 60,9 PIXEL FONT oBold 
	//@ 138,88 MSGET cCateg Picture '@!' F3 "SED" Valid Vazio(cCateg).Or. (ExistCpo('SED',cCateg).and. SMVldCat(cCateg,"1")) Of oDlg PIXEL SIZE 58,9 HASBUTTON
	@ 138,88 MSGET oCateg VAR cCateg Picture '@!' Valid Vazio(cCateg).Or. (ExistCpo('SED',cCateg).and. SMVldCat(cCateg,"1")) Of oDlg PIXEL SIZE 58,9
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
   FstLookUp("SED", cCateg, oCateg)

	@ 139,150 SAY "Valor  "+Str(aExtrato[nItem][3],14,2) of oDlg SIZE 60,9 PIXEL FONT oBold 
	
	@ 138,174 MSGET aExtrato[nItem][3] Picture '@E 999,999,999,999.99' When .F. Of oDlg PIXEL SIZE 85,9 HASBUTTON

	@ 165,230 BUTTON STR0032	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Selec(cCateg),oDlg:End())  OF oDlg PIXEL //'Confirmar'
	@ 165,190 BUTTON STR0031	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Inclui("SE1"))  OF oDlg PIXEL //'Incluir'
	@ 165,150 BUTTON STR0030	SIZE 35 ,10   FONT oDlg:oFont ACTION (PF110Sele("SE1",aSugere,oListBox2:nAT,@aExtrato,nItem,oListBox2))  OF oDlg PIXEL //'Localizar'	
	@ 165,110 BUTTON STR0029	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Visu("SE1",Val(aSugere[oListBox2:nAt,5])))  OF oDlg PIXEL  //'Visualizar'




	ACTIVATE MSDIALOG oDlg 
Else
	// Despesas
	aSugere := aExtrato[nItem,6]
	
	If Len(aSugere) == 0
		// Verifica as Receitas
		XSELECT .F., #(E2_CODCAT), #(E2_DESCRI), #(E2_SALDO), #(STR(Recno(),10,0)) ;
			FROM (TAB SE2 WHERE DTOS(E2_VENCREA) <= ?pData? ;
					.And. E2_FILIAL == ?xFilial("SE2")? ;
					.And. E2_SALDO == ?pSaldo? ;
					.And. E2_TIPO < 'A' ;
				FOR aScan(aExtrato, {|aItem| aItem[3] > 0 ;
						.And. aScan(aItem[6], ;
							{|aSubIte| aTail(aSubIte) == Str(SE2->(RecNo()),10,0)}) }) == 0 ;
				ORDER 4) ;
		PARAMS {	{"pData", DTOS(aExtrato[nItem][2]+nDias) } ;
				,	{"pSaldo", Abs(aExtrato[nItem][3]) } } ;
		PROC (aAdd(aSugere, aLine))
	EndIf
		
	DEFINE MSDIALOG oDlg FROM 90,90  TO 450,620 TITLE STR0001 Of oMainWnd PIXEL //"Importação de Arquivos do Quicken"
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL
	@ 5 ,53 SAY STR0033 of oDlg SIZE 240,9 PIXEL FONT oBold //'Assistente de importação : SUGESTÃO DE DESPESAS DISPONÏVEIS'
	@ 13, 50 TO 15,330 Label '' Of oDlg PIXEL
	@ 19, 53 SAY STR0034 SIZE 200,200 Of oDlg PIXEL //'Selecione uma das despesas disponíveis ou utilize os botões LOCALIZAR/INCLUIR para as despesas não sugeridas pelo assistente.'
				
	oListBox2 := TWBrowse():New( 37,53,210,75,,{"",STR0025,STR0026,STR0018,STR0027},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Categoria"###"Descricao"###"Valor"###"Controle"
	oListBox2:SetArray(aSugere)
	If !Empty(aSugere)
		lVazio := .F.
	Else
	   aAdd(aSugere, {.F.,STR0028,"","",""}) //"Nenhuma sugestao encontrada"
	EndIf

	oListBox2:bLine := { || {If(aSugere[oListBox2:nAt,1],oOk,oNo),aSugere[oListBox2:nAt,2],aSugere[oListBox2:nAT][3],TransForm(aSugere[oListBox2:nAT][4],'@E 999,999,999,999.99'),aSugere[oListBox2:nAT][5]}	 }
	oListBox2:blDblClick := {||M1M300Mark()}

	@ 118, 53 SAY "...ou informe o código da categoria no campo a seguir para incluir apenas um movimento bancário." SIZE 200,200 Of oDlg PIXEL 

	@ 139,53 SAY "Categoria" of oDlg SIZE 60,9 PIXEL FONT oBold 
	//@ 138,88 MSGET cCateg Picture '@!' F3 "SED" Valid Vazio(cCateg).Or. (ExistCpo('SED',cCateg).and. SMVldCat(cCateg,"2")) Of oDlg PIXEL SIZE 58,9 HASBUTTON
	@ 138,88 MSGET oCateg VAR cCateg Picture '@!' Valid Vazio(cCateg).Or. (ExistCpo('SED',cCateg).and. SMVldCat(cCateg,"2")) Of oDlg PIXEL SIZE 58,9
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SED", cCateg, oCateg)

	@ 139,150 SAY "Valor  "+Str(aExtrato[nItem][3],14,2) of oDlg SIZE 60,9 PIXEL FONT oBold 
	
	@ 138,174 MSGET aExtrato[nItem][3] Picture '@E 999,999,999,999.99' When .F. Of oDlg PIXEL SIZE 85,9 HASBUTTON

	@ 165,230 BUTTON STR0032	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Selec(cCateg),oDlg:End())  OF oDlg PIXEL //'Confirmar'
	@ 165,190 BUTTON STR0031	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Inclui("SE2"))  OF oDlg PIXEL //'Incluir'
	@ 165,150 BUTTON STR0030	SIZE 35 ,10   FONT oDlg:oFont ACTION (PF110Sele("SE2",aSugere,oListBox2:nAT,@aExtrato,nItem,oListBox2))  OF oDlg PIXEL //'Localizar'
	@ 165,110 BUTTON STR0029	SIZE 35 ,10   FONT oDlg:oFont ACTION (M1M300Visu("SE2",Val(aSugere[oListBox2:nAt,5])))  OF oDlg PIXEL  //'Visualizar'

	ACTIVATE MSDIALOG oDlg 

EndIf

Return

/*/{Protheus.doc} PF110Sele
Seleciona titulos para conciliacao com extrato	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param cAlias, character, Alias (SE1 ou SE2)
@param aSugere, array, Sugestões de títulos
@param nOpc, numerico, Opção escolhida
@param aExtrato, array, Array com itens do extrato
@param nItem, numerico, Item do extrato selecionado
@param oList, objeto, Objeto de Visualização da lista 

@return boolean, Verdadeiro se incluiu ao menos um dos títulos selecionados, falso caso contrário
/*/
Static Function PF110Sele(cAlias,aSugere,nOpc,aExtrato,nItem,oList)
Local oTH
Local nItemAnt := oList:nAt
//O bloco de código abaixo é para ignorar registros já inseridos em outro item de extrato
Local bFor     := {|| aScan(aExtrato, {|aItem| IIF(oTH:cTable == "SE1", aItem[3] > 0, aItem[3] <= 0) ;
					.And. aScan(aItem[6], {|aSubIte| aTail(aSubIte) == Str(oTH:Recno(),10,0)}) > 0 }) == 0 }
					//Não importa se xfilial for de se1 ou se2. Ambas seguem a mesma configuração de centralização
Local aTitulos := GetTitulos(cAlias, "FILIAL == ?xFilial('SE1')? .And. SALDO > 0 .And. TIPO < 'A'", 1, @oTH, bFor, 2)
Local nLen     := Len(aTitulos)
Local nRecno
Local nI
PRIVATE nRet	:= 0
				//
If nLen > 0
	For nI := 1 To Len(aTitulos)
		nRecno := Atail(aTitulos[nI])
		oTH:Goto(nRecno)
	
		If Ascan(aSugere, {|x|x[5]==Str(oTH:Recno(),10,0) } ) == 0
			nRet := 1
		   	If lVazio
		   		aSugere[1][1] := .F.
		   		aSugere[1][2] := oTH:Get("CODCAT")
		   		aSugere[1][3] := oTH:Get("DESCRI")
		   		aSugere[1][4] := oTH:Get("VALOR")
		   		aSugere[1][5] := Str(oTH:RecNo(),10,0)
		   		lVazio := .F.
		   	Else
				aAdd(aSugere,{.F., oTH:Get("CODCAT"), oTH:Get("DESCRI"), oTH:Get("VALOR"),Str(oTH:RecNo(),10,0)})
			EndIf
			M1M300Mark(Len(aSugere)) //marcar novo
		EndIf
	Next
	oList:nAt := nItemAnt
	oList:Refresh()
EndIf

Return (nRet==1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PF110Bx   ºAutor  ³Paulo Carnelossi    º Data ³  15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa as baixas dos lancamentos assinalados no list box  º±±
±±º          ³Extrato                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PF110Bx(aExtrato,cBco,cAgencia,cConta,dDtIni,nSldIni)
Local lOk := .T.

If lOk
	Processa({|| lOk := Pf110PrcBx(aExtrato,cBco,cAgencia,cConta,dDtIni,nSldIni)})
EndIf

Return lOk 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PF110PrcBxºAutor  ³Paulo Carnelossi    º Data ³  15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa as baixas dos lancamentos assinalados no list box  º±±
±±º          ³Extrato                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PF110PrcBx(aExtrato,cBco,cAgencia,cConta)
Local nx, nY
Local cMoedaBco, nDecsBco := 2, nDecs1 := MsDecimais("1")
Local aDadosAtu  := {}
Local nValor     := 0
Local nRet       := 0
Local aTotais    := {0,0,0}
Local oTH
Local nMoeda
Local nTotal
Local aHeader
Local oLog
Local cTable

ProcRegua(Len(aExtrato))
//Valida a moeda do banco e a do titulo
If cPaisLoc != "BRA"
	SA6->(DbSetOrder(1))
   If SA6->(DbSeek(xFilial("SA6")+cBco+cAgencia+cConta))
      cMoedaBco := Str(Max(Val(SA6->A6_MOEDA),1),1)
      nDecsBco  := MsDecimais(cMoedaBco)
  	EndIf
EndIf

oLog := Logger():New(STR0050)

For nx := 1 to Len(aExtrato)
	If aExtrato[nx][1]
		nTotal := 0
		If Len(aExtrato[nX,5]) == 1 .And. Left(aExtrato[nX,5,1], 3) == "CF:"
			nRet := 2
			Begin Transaction
				RecLock("SE5",.T.)
				SE5->E5_FILIAL 	:= xFilial("SE5")	
				SE5->E5_DATA   	:= aExtrato[nx,2]
				SE5->E5_CODCAT	:= Substr(aExtrato[nx,5,1],4,10)
				SE5->E5_BANCO	:= cBco
				SE5->E5_AGENCIA	:= cAgencia
				SE5->E5_CONTA	:= cConta
				SE5->E5_RECPAG	:= If(aExtrato[nx,3] > 0,"R","P")
				SE5->E5_HISTORI	:= aExtrato[nx,4]
				SE5->E5_NUMCHEQ	:= ""                          
				If aExtrato[nx][3] < 0
					nValor := aExtrato[nx][3]* -1
				Else                         
					nValor := aExtrato[nx][3]
				EndIf
				SE5->E5_VALPAG	:= Round(xMoeda(nValor,nMoeda,1,SE5->E5_DATA,nDecs1+1),nDecs1)
				SE5->E5_DTDIGIT := dDataBase()
				SE5->E5_MOVBCO  := "1"
				If cPaisLoc != "BRA"
				   	SE5->E5_VALBCO	:= Round(xMoeda(nValor,nMoeda,1/*Val(cMoedaBco)*/,SE5->E5_DATA,nDecsBco+1),nDecsBco)
				EndIf
				SE5->E5_FILORIG	:= cFilAnt
				SE5->E5_FLUXO		:= "1" //"Sim"
				SE5->E5_DTCRED   	:= aExtrato[nx,2]
				SE5->E5_CTRCOM      := SmGetSX8("SE5", "E5_CTRCOM", 12)
				MsUnlock()
				If cPaisLoc == "BRA"		    
			      	SmAtuSalBco(cBco, cAgencia, cConta, SE5->E5_DATA, SE5->E5_VALPAG, If(aExtrato[nx][3] > 0,"+","-"))
		    	Else
			      	SmAtuSalBco(cBco, cAgencia, cConta, SE5->E5_DATA, SE5->E5_VALBCO, If(aExtrato[nx][3] > 0,"+","-"))
		    	EndIf   
			End Transaction
			MsgInfo(STR0049)
		Else
			If aExtrato[nX,3] > 0
				oTH := TableHash():New("SE1")
				cTable := "SE1"
			Else
				oTH := TableHash():New("SE2")
				cTable := "SE2"
			EndIf
			For nY := 1 To Len(aExtrato[nX,5])
				oTH:Goto(Val(aExtrato[nx,5,nY]))
				nTotal += oTH:Get("SALDO")
			Next
			aDadosAtu := {}
			For nY := 1 To Len(aExtrato[nX,5])
				oTH:Goto(Val(aExtrato[nx,5,nY]))
				nAux := Round(xMoeda(Abs(aExtrato[nx][3])*oTH:Get("SALDO")/nTotal,nMoeda,1,aExtrato[nx,2],nDecs1+1),nDecs1)
				aAdd(aDadosAtu, ;
					{ ;
						oTH:Get("NUM")		;
					,	oTH:Get("SERIE")	;
					,	oTH:Get("SALDO")	;
					,	nAux ;
					,	oTH:Get("PARCELA")	;
					,	oTH:Get("PESSOA")	;
					,	oTH:Get("TIPO")		;
					,	oTH:Get("NOME")		;
					,	oTH:Recno()			;
					} ;
				)
			Next
			//Obtém o template básico de aHeader a partir do dicionário
			aHeader := oTH:GetHeader({ "NUM", "SERIE", "SALDO", "SALDO", "PARCELA", "PESSOA", "TIPO", "NOME" })
			aHeader[4] := aHeadUnic("E5_VALPAG")
			aHeader[4,1] := STR0048
			If SmGetDados(aHeader, aDadosAtu, {|oGetDados| ValidTitul(oGetDados, aExtrato[nx,3]) }, STR0046, ;
							STR0017 + ": " + DTOC(aExtrato[nX,2]) + ". " +;
							STR0059 + ": " + ApplyPict("E5_VALPAG",, aExtrato[nX,3])+". "+;
							STR0047,, { "E5_VALPAG" })
				nRet := 1
				oLog:Put(STR0053,	STR0054+": "+ApplyPict("E5_VALPAG",, Abs(aExtrato[nx,3]))+CRLF ;
								+	STR0055+"; "+IIF(aExtrato[nx,3] > 0, STR0056, STR0057))
        		For nY := 1 To Len(aExtrato[nX,5])
        			If aDadosAtu[nY,4] > 0
	        			oTH:Goto(Val(aExtrato[nX,5,nY]))
						nMoeda    := Max(Val(oTH:Get("MOEDA")),1)
						If cPaisLoc != "BRA" .And. oTH:Get("MOEDA") != AllTrim(cMoedaBco)
							Aviso(STR0021,STR0037+aDadosAtu[nY,1]+STR0036,) //"Atencao"###"Moeda do titulo "###" diferente da moeda do banco!"
						EndIf

						Begin Transaction
							RecLock("SE5",.T.)
							SE5->E5_FILIAL 	:= xFilial("SE5")
							SE5->E5_DATA		:= aExtrato[nX,2]
							SE5->E5_CODCAT	:= oTH:Get("CODCAT")
							SE5->E5_BANCO		:= cBco
							SE5->E5_AGENCIA	:= cAgencia
							SE5->E5_CONTA		:= cConta
							SE5->E5_RECPAG	:= If(aExtrato[nx,3] > 0,"R","P")
							SE5->E5_NUM		:= oTH:Get("NUM")
							SE5->E5_PARCELA	:= oTH:Get("PARCELA")
							SE5->E5_TIPO		:= oTH:Get("TIPO")
							SE5->E5_PESSOA	:= oTH:Get("PESSOA")
							SE5->E5_HISTORI	:= aExtrato[nX,4]
							SE5->E5_NUMCHEQ	:= ""
							SE5->E5_VALPAG	:= aDadosAtu[nY,4]
							If SE5->E5_VALPAG > oTH:Get("SALDO")
								SE5->E5_JUROS	:= SE5->E5_VALPAG - oTH:Get("SALDO")
							EndIf
							SE5->E5_DTDIGIT	:= dDataBase()
							SE5->E5_SERIE 	:= oTH:Get("SERIE")
							SE5->E5_MOVBCO	:= "1"
							SE5->E5_FILORIG	:= oTH:Get("FILORIG")
							SE5->E5_FLUXO		:= "1" //"Sim"
							SE5->E5_DTCRED	:= aExtrato[nX,2]
							SE5->E5_CTRCOM 	:= SmGetSX8("SE5", "E5_CTRCOM", 12)
							If cPaisLoc != "BRA"
								SE5->E5_VALBCO	:= Round(xMoeda(SE5->E5_VALPAG,nMoeda,1/*Val(cMoedaBco)*/,SE5->E5_DATA,nDecsBco+1),nDecsBco)
							EndIf
							MsUnlock()
							
							If cTable == "SE1" .And. !Empty(oTH:Get("VEND1")+oTH:Get("VEND2")+oTH:Get("VEND3"))
								DbSelectArea("SE1")
								DbSetOrder(1) //E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG
								SmSeek(xFilial("SE1")+oTH:Get("NUM")+oTH:Get("PARCELA")+oTH:Get("TIPO")+oTH:Get("PESSOA")+oTH:Get("SERIE")+oTH:Get("FILORIG"))
								PF110Comis()
							EndIf
							
							aTotais[1] += oTH:Get("SALDO")
							aTotais[2] += SE5->E5_VALPAG
							aTotais[3] += SE5->E5_JUROS
							oLog:Put(STR0051, oTH:Title("NUM")+": "+oTH:Get("NUM")+CRLF ;
								+	oTH:Title("SERIE")+": "+oTH:Get("SERIE")+CRLF ;
								+	oTH:Title("TIPO")+": "+oTH:Get("TIPO")+CRLF ;
								+	oTH:Title("PARCELA")+": "+oTH:Get("PARCELA")+CRLF ;
								+	oTH:Title("PESSOA")+": "+oTH:Get("PESSOA")+" - "+Posicione("SA1",1,oTH:Get("PESSOA"),"A1_NOME") + CRLF;
								+	oTH:Title("SALDO")+": "+oTH:MaskValue("SALDO")+CRLF ;
								+	TitleSX3("E5_VALPAG")+": "+ApplyPict("E5_VALPAG")+CRLF ;
								+	TitleSX3("E5_JUROS")+": "+ApplyPict("E5_JUROS"))
							//Atualiza a tabela de títulos
							oTH:Set( {;
										{ "SALDO", Max(0, oTH:Get("SALDO") - SE5->E5_VALPAG) } ;
									,	{ "STATUS", IIF(oTH:Get("SALDO") > SE5->E5_VALPAG, " ", "1")} ;
									,	{ "BANCO", cBco } ;
									,	{ "AGENCIA", cAgencia } ;
									,	{ "CONTA", cConta } ;
									} )
									    
							If cPaisLoc == "BRA"
								SmAtuSalBco(cBco, cAgencia, cConta, SE5->E5_DATA, SE5->E5_VALPAG, IIF(aExtrato[nx][3] > 0, "+", "-"))
							Else
								SmAtuSalBco(cBco, cAgencia, cConta, SE5->E5_DATA, SE5->E5_VALBCO, IIF(aExtrato[nx][3] > 0, "+", "-"))
							EndIf
						End Transaction
					EndIf
				Next
			EndIf
		EndIf
	EndIf
	IncProc()
Next

If ValType(oTH) == "O" .And. aTotais[2] > 0
	oLog:Put(STR0052, oTH:Title("SALDO")+": "+oTH:MaskValue("SALDO", aTotais[1])+CRLF ;
					+	TitleSX3("E5_VALPAG")+": "+ApplyPict("E5_VALPAG",, aTotais[2])+CRLF ;
					+	TitleSX3("E5_JUROS")+": "+ApplyPict("E5_JUROS",, aTotais[3]))
	oLog:Show()
ElseIf nRet != 2
	MsgInfo(STR0058)
EndIf
oLog:Finalize()

Return (nRet > 0)

		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LoadBmp   ºAutor  ³Microsiga           º Data ³  06/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LoadBmp(cBmp)

Local cRet	:= ''

nBmp := FOpen(cBmp)
nMax := fSeek(nBmp,0,2)
fSeek(nBmp,0,0)
FRead(nBmp,@cRet,nMax)

fClose(nBmp)

Return cRet	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M300Visu  ºAutor  ³Paulo Carnelossi   º Data ³ 15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Visualiza titulo posicionado no list box sugestao           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M300Visu(cAlias, nRecno)
Local cAliasAnt := Alias()
Local cArea := GetArea()
dbSelectArea(cAlias)
dbGoto(nRecno)
AxVisual(Alias(),If(cAlias == "SE1", STR0038, STR0039),2)  //"Contas a Receber"###"Contas a Pagar"
RestArea(cArea)
dbSelectArea(cAliasAnt)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M300IncluiºAutor  ³Paulo Carnelossi   º Data ³ 15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui um novo titulo e se atende ao lancto do extrato      º±±
±±º          ³insere no list box de sugestao de receitas ou despesas      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M300Inclui(cAlias)
Local cAliasAnt := Alias()
Local cArea := GetArea()
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()
dbSelectArea(cAlias)
Inclui := .T.
AxInclui(Alias(),If(cAlias == "SE1", STR0038, STR0039),3,,,,'M1M300List("'+cAlias+'")')  //"Contas a Receber"###"Contas a Pagar"
RestArea(cArea)
dbSelectArea(cAliasAnt)
Inclui := .F.
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M300Mark  ºAutor  ³Paulo Carnelossi   º Data ³ 15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou Desmarca List-Box Sugestao qdo pressionado         º±±
±±º          ³duplo clique  (nPos - quando por inclusao ou Localizar)     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M300Mark(nPos)
Local lConteudo

If nPos == NIL
	nPos := oListBox2:nAt
	lConteudo := !aSugere[oListBox2:nAt,1]
Else
	lConteudo := .T.
EndIf

aSugere[nPos,1] := lConteudo

oListBox2:nAt := nPos
oListBox2:refresh()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M300List  ºAutor  ³Paulo Carnelossi   º Data ³ 15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega para o array aSugere List Box Sugestao o titulo que º±±
±±º          ³foi incluido (botao Incluir)                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M300List(cAlias)   //deve ser function pois e chamado pelo axinclui()
Local oTH        := TableHash():New(cAlias)

If lVazio
   aSugere[1][1] := .F.
   		aSugere[1][2] := oTH:Get("CODCAT")
   		aSugere[1][3] := oTH:Get("DESCRI")
   		aSugere[1][4] := oTH:Get("VALOR")
   		aSugere[1][5] := Str(oTH:RecNo(),10,0)
   		lVazio := .F.
Else
	aAdd(aSugere,{.F.,oTH:Get("CODCAT"),oTH:Get("DESCRI"),oTH:Get("VALOR"),Str(oTH:RecNo(),10,0)})
EndIf
M1M300Mark(Len(aSugere)) //marcar codigo novo

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M300Selec ºAutor  ³Paulo Carnelossi   º Data ³ 15/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou Desmarca o list box principal - Extrato,  quando   º±±
±±º          ³pressionado botao confirma (listbox sugestao)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M300Selec(cCateg)
Local nQtd       := 0
Local aControle  := {}
Local nDel       := 0
Local nX

For nX := 1 To Len(aSugere)
	If ValType(aSugere[nX]) == "U"
		Exit //A partir daqui só tem registros deletados
	ElseIf aSugere[nX][1]
	   nQtd++
	   aAdd(aControle, Val(aSugere[nX][5]))
	Else
		aDel(aSugere, nX)
		nX--
		nDel++
	EndIf   
Next 

aSize(aSugere, Len(aSugere) - nDel)

If Len(aControle) == 0
	aControle := {}
	If lVazio .And. aExtrato[nItem][1]
		M1M300Tiket(aControle, .T.)
	ElseIf !lVazio .And. Aviso(STR0021, STR0042,{STR0043, STR0044},2)==1 //"Atencao"###"Nenhum lancamento foi selecionado ! Esta Correto?"###"Sim"###"Nao"
		M1M300Tiket(aControle, .T.)
	EndIf	
	If !Empty(cCateg)
		M1M300Tiket(,.T.,cCateg)
	EndIf
Else
	M1M300Tiket(aControle, .T.)
EndIf	

Return aControle

/*/{Protheus.doc} M1M300Tiket
Marca ou Desmarca o list box principal - Extrato
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@param aControle, array, Array com títulos selecionados para o item de extrato
@param lAtualiza, boolean, Determina se atualiza a lista de títulos associados
@param cCateg, character, Categoria a utilizar, quando não é para fazer baixa de título

/*/
Static Function M1M300Tiket(aControle, lAtualiza,cCateg)
DEFAULT aControle := {}
DEFAULT cCateg	:= ""
If lAtualiza
	If Empty(cCateg)
		If Len(aControle) > 0
			aExtrato[nItem][1] := .T.
			aExtrato[nItem][5] := XSELECT #(Str(pTab1, 10, 0)) FROM (arr aControle)
		Else
			aExtrato[nItem][1] := .F.
			aExtrato[nItem][5] := {}
		EndIf
	Else
		aExtrato[nItem][1] := .T.
		aExtrato[nItem][5] := { "CF:"+cCateg }
	EndIf
EndIf
	
Return 

/*/{Protheus.doc} ValidTitul
Valida a confirmação dos valores do título
	
@author thiago.santos
@since 18/10/2013
@version 1.0
		
@param oGetDados, objeto, MSGetDados
@param nTotal, numérico, Total

@return boolean, Se os valores são válidos ou não.
/*/
Static Function ValidTitul(oGetDados, nTotal)
Local lRet       := .T.
Local nSum       := XSELECT #SUM(pTab1[4]) FROM (ARR oGetDados:aCols)

If Abs(nTotal) < nSum
	Help(2,"TOTAL","A soma total é "+ApplyPict("E5_VALPAG",, nSum)+", ela  não pode exceder "+ApplyPict("E5_VALPAG",, Abs(nTotal)), "Ajuste os valores de cada item")
	lRet := .F.
EndIf

If lRet .And. nSum == 0
	Help(2,"TOTAL","Ao menos um dos itens deverá ter valor  preenchido", "Ajuste os valores de cada item")
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} PF110Comis
Geração de comissão de vendedores
	
@author jefferson.dias
@since 03/05/2017
@version 1.0
/*/
Static Function PF110Comis()
Local nRecOri
Local cChaveAtu
Local lVend
Local aAreaAtu
Local aTitOrig
Local nValRenOri
Local nRecSEZ
Local nTotOrig
Local i
Local cDocOrig
Local cSerOrig
Local cParcOrig
Local nValOri
Local nVlRen
Local nValBCom
Local nValPag := SE5->E5_VALPAG
Local nValorBx
Local nCtrCom := SE5->E5_CTRCOM
Local nDesc := SE5->E5_DESC
Local nJuros := SE5->E5_JUROS

If  SE1->E1_SERIE == "REN"
	// Gera comissão para titulo renegociado.
	nRecOri    := SE1->( Recno())
	cChaveAtu  := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
	lVend := M010ChVend(cChaveAtu)
	aAreaAtu := SE1->( GetArea() )
	aTitOrig := {}
	DbSelectArea("SEZ")
	DbsetOrder(2)//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
	If SEZ->( SMSeek(xFilial("SEZ")+"R"+cChaveAtu) )
		nValRenOri := SEZ->EZ_VALOR + SEZ->EZ_DESCREN
		nRecSEZ    := SEZ->( Recno())
		GetTitOri(cChaveAtu,@aTitOrig)
		DbSelectArea("SE1")
		DbSetOrder(1)
		nTotOrig := 0
		For i := 1 To Len(aTitOrig)
			If SE1->(SMSeek(aTitOrig[i]))
				nTotOrig += SE1->E1_VALOR
			EndIf
		Next
		For i := 1 To Len(aTitOrig)
			If SE1->(SMSeek(aTitOrig[i]))
				cDocOrig   := SE1->E1_NUM
				cSerOrig   := SE1->E1_SERIE
				cParcOrig  := SE1->E1_PARCELA
				nValOri    := SE1->E1_VALOR
				nVlRen   := M010GetTot(cChaveAtu,SEZ->EZ_CHORIG)
				nValBCom := ChkComiss(	SE1->E1_PESSOA, ;
										cDocOrig, ;
										cParcOrig, ;
										cSerOrig, ;
										Iif(nValOri > nValRenOri,nValOri,nValRenOri))
				nValBCom := NoRound(nValPag*(nValOri/nTotOrig),TamSx3("E1_VALOR")[2])
				If nValBCom > 0
					nValorBx   := nValBCom
					M130ComBx(	SE1->E1_NUM ;
							,	SE1->E1_SERIE ;
							,	Iif(SE1->E1_MOEDA<>"1" ;
									,	xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()) ;
									,	SE1->E1_VALOR);
							,	Iif(SE1->E1_MOEDA<>"1" ;
									,	xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()) ;
									,	nValorBx) ;
							,	nCtrCom ;
							,	cDocOrig, cSerOrig, cParcOrig, lVend, nVlRen, nValOri, nValPag, SE1->E1_IMPIPI, SE1->E1_IMPST,,nDesc,nJuros,SE1->E1_FILORIG)
				EndIf
			Endif
		Next
	EndIf
	RestArea( aAreaAtu )
Else
	cParcOri := SE1->E1_PARCELA
	nValorBx := nValPag
	// Gera comissão para titulo.
	M130ComBx(	SE1->E1_NUM ;
			,	SE1->E1_SERIE ;
			,	Iif(SE1->E1_MOEDA<>"1" ;
					,	xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR ;
					) ;
			,	Iif(SE1->E1_MOEDA<>"1" ;
					,	xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()) ;
					,	nValorBx ;
					) ;
			,	nCtrCom,,, cParcOri,,,,, SE1->E1_IMPIPI, SE1->E1_IMPST, SE1->E1_PESSOA,nDesc,nJuros)
	
EndIf
Return