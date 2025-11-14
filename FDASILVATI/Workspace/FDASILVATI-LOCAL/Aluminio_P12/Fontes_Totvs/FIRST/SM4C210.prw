#include 'PROTHEUS.CH' 
#include 'SM4C210.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4C210
@Impressão de etiquetas
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Function SM4C210()

Local cPerg     := "IMPETQ"
Local cPerg2    := "IMPET2"
Local aPerg     := {}
Local aPerg2    := {}
Private oImprEtq

//Perguntes para o documento de saída
AAdd(aPerg,{cPerg,"01",STR0001,STR0001,STR0001,"mv_ch1","C",6,0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"}) //"Pessoa De         ?"###"¨Pessoa De        		?"###"Pessoa De         ?"
AAdd(aPerg,{cPerg,"02",STR0002,STR0002,STR0002,"mv_ch2","C",6,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"}) //"Pessoa Até        ?"###"¨Pessoa Até       		?"###"Pessoa Até        ?"
AAdd(aPerg,{cPerg,"03",STR0003,STR0003,STR0003,"mv_ch3","N",3,0,1,"G","","mv_par03","","","","1","","","","","","","","","","","","","","","","","","","","",""}) //"Qtde de Etiquetas  ?"###"¨Qtde de Etiquetas       ?"###"Qtde de Etiquetas  ?"
AAdd(aPerg,{cPerg,"04",STR0006,STR0006,STR0006,"mv_ch4","C",9,0,0,"G","","mv_par04","","","","         ","","","","","","","","","","","","","","","","","","","","",""})//"Nota Fiscal De            ? "
AAdd(aPerg,{cPerg,"05",STR0007,STR0007,STR0007,"mv_ch5","C",9,0,0,"G","","mv_par05","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""})//"Nota Fiscal Até           ? "
AAdd(aPerg,{cPerg,"06",STR0008,STR0008,STR0008,"mv_ch6","C",3,0,0,"G","","mv_par06","","","","   ","","","","","","","","","","","","","","","","","","","","",""})//"Série De                        ? "
AAdd(aPerg,{cPerg,"07",STR0009,STR0009,STR0009,"mv_ch7","C",3,0,0,"G","","mv_par07","","","","ZZZ","","","","","","","","","","","","","","","","","","","","",""})//"Série Até                       ? "
AAdd(aPerg,{cPerg,"08",STR0010,STR0010,STR0010,"mv_ch8","D",8,0,0,"G","","mv_par08","","","","01/01/2013","","","","","","","","","","","","","","","","","","","","",""})//"Data de Emissão De                 ? "
AAdd(aPerg,{cPerg,"09",STR0011,STR0011,STR0011,"mv_ch9","D",8,0,0,"G","","mv_par09","","","","31/12/2013","","","","","","","","","","","","","","","","","","","","",""})//"Data de Emissão Até                ? "
AAdd(aPerg,{cPerg,"10",STR0016,STR0016,STR0016,"mv_chA","N",3,0,1,"G","","mv_par10","","","","1","","","","","","","","","","","","","","","","","","","","",""}) //"Inicia Impressão   ?##Inicia Impressão   ?##Inicia Impressão   ?

//Perguntes para o cadastro de pessoa
AAdd(aPerg2,{cPerg2,"01",STR0001,STR0001,STR0001,"mv_ch1","C",6,0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"}) //"Pessoa De         ?"###"¨Pessoa De        		?"###"Pessoa De         ?"
AAdd(aPerg2,{cPerg2,"02",STR0002,STR0002,STR0002,"mv_ch2","C",6,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"}) //"Pessoa Até        ?"###"¨Pessoa Até       		?"###"Pessoa Até        ?"
AAdd(aPerg2,{cPerg2,"03",STR0003,STR0003,STR0003,"mv_ch3","N",3,0,1,"G","","mv_par03","","","","1","","","","","","","","","","","","","","","","","","","","",""}) //"Qtde de Etiquetas  ?"###"¨Qtde de Etiquetas       ?"###"Qtde de Etiquetas  ?"
AAdd(aPerg2,{cPerg2,"04",STR0016,STR0016,STR0016,"mv_ch4","N",3,0,1,"G","","mv_par04","","","","1","","","","","","","","","","","","","","","","","","","","",""}) //"Inicia Impressão   ?##Inicia Impressão   ?##Inicia Impressão   ?


CreateSX1(aPerg)
CreateSX1(aPerg2)

If Pergunte(Iif(FunName() == "SM4M030",cPerg,cPerg2),.T.)

	oImprEtq := TMSPrinter():New(STR0004)//"Impressão de Etiquetas"
	oImprEtq:SetPortrait()
	RptStatus({|lEnd| ImpRelEtc()},STR0005)//Imprimindo Etiquetas....
	ImpRelEtc()

EndIf

If FunName() == "SM4M030"
	Pergunte("IMP_NF",.F.)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpRelEtc
@Impressão de etiquetas
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Static Function ImpRelEtc()
Local aLayout    := {}
Local aLayoutBkp := {}
Local aImp       := {}
Local aRecnos    := {}
Local nI         := 0
Local nX         := 0
Local nPess      := 0
Local nAlter     := 1
Local nMaxAlter  := 2
Local nMaxEtq    := 20
Local nEtq       := 1
Local nCountEtq  := 1
Local nIniEtq    := Iif(FunName() $ "SM4M030", mv_par10, mv_par04)
Local lOpc       := .T.

//cria o arquivo de layout padrão
CriaArq()

//Cria arquivo temporário para armazenar os recnos da SA1 que serão impressos.
PArrayRec(@aRecnos)

If Len(aRecnos) > 0

	lOpc := MontTela(@aRecnos)
	
	If lopc
		
		oImprEtq:Setup()
		oImprEtq:StartPage()
		oImprEtq:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
		oFont1 := TFont():New('Courier new',,-10,.T.)  
		
		aLayout    := RFile()
		aLayoutBkp := Aclone(aLayout)
		
		/*
		* para duas colunas
		* numero máximo de colunas ~ 2400
		* salto linha  = 300
		*/
		
		For nPess := 1 To Len(aRecnos)
			
			If aRecnos[nPess][4]
				If !Empty(aRecnos[nPess][5])
					SF2->(DBGoTo(aRecnos[nPess][5]))
				EndIf
				DbSelectArea("SA1")
				DBGoTo(aRecnos[nPess][1])
				
				For nX := 1 To mv_par03
					
					If nEtq > nMaxEtq
						//inicia nova pagina
						oImprEtq:EndPage()
						oImprEtq:StartPage()
						//recomeça o array com o layout baseado no array de backup
						aLayout := Aclone(aLayoutBkp)
						nEtq    := 1
					EndIf
					
					For nI := 1 To Len(aLayout)
						
						//Verifica qual a etiqueta inicia a impressão
						If nCountEtq >= nIniEtq
							oImprEtq:Say( aLayout[nI][1],aLayout[nI][2],Eval(aLayout[nI][3]),oFont1)
						EndIf
						
						//Altera o array para a próxima linha que será impressa
						If nAlter < nMaxAlter
							aLayout[nI][2] += 1200
						Else
							aLayout[nI][2] -= 1200
							aLayout[nI][1] += 300
						EndIf
						
					Next nI
					
					If nCountEtq < nIniEtq
						//caso nao imprima a linha volta os valores dos loops para nao pular nenhum dado
						nX--
					EndIf
					
					//Valor da nAlter indica qual coluna será impressa
					If nAlter < nMaxAlter
						nAlter += 1
					Else
						nAlter := 1
					EndIf
					
					nEtq++
					nCountEtq++
					
				Next nX
			EndIf
		Next nPess	
		
		oImprEtq:EndPage()
		oImprEtq:Preview()
		
	EndIf
Else
	Help(2,"IMPETQ",STR0017,STR0018)
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RFile
@Efetua a leitura do arquivo impetq.lay e retorna um array com 
@os campos a serem imrpessos.
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Static Function RFile()
Local cBuffer    := ""
Local cArqLay    := "impetq.lay"
Local aRet       := {}

If !File( cArqLay )
	cMsg := STR0012 + cArqLay +  STR0013 //'Nao existe o arquivo de configuração '###'. Por favor verifique.'
	MsgStop(cMsg)
Else
	FT_FUSE( cArqLay )
	FT_FGOTOP()
	
	While !KillApp() .AND. !FT_FEOF()
		cBuffer := FT_FREADLN()
		
		If !Empty( cBuffer )
			If !Empty(SubStr( cBuffer, 1, 6 ))
				aAdd( aRet, {;
							Val( SubStr( cBuffer, 1, 4 )),;
							Val( SubStr( cBuffer, 5, 8 )),;
							&( '{|x| ' + AllTrim( SubStr( cBuffer, 9, 500 ) ) + '} ' );
							} )
			EndIf
			
		EndIf
		FT_FSKIP()
		
	End
	FT_FUSE()
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PArrayRec(aParam1)
@Preenche o array aRecnos com as pessoas a serem impressas. 
@  - saParam1 -> Array aRecnos passado por referencia
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Static Function PArrayRec(aRecnos)

If FunName() $ "SM4M030"
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+mv_par04, .T.)
	
	While !EOF() .And. SF2->F2_DOC >= mv_par04 .And. SF2->F2_DOC <= mv_par05 
		If SF2->F2_SERIE < mv_par06 .Or. SF2->F2_SERIE > mv_par07
			DbSkip()
			Loop
		EndIf
		
		If SF2->F2_EMISSAO < mv_par08 .Or. SF2->F2_EMISSAO > mv_par09
			DbSkip()
			Loop
		EndIf
		
		If SF2->F2_PESSOA < mv_par01 .Or. SF2->F2_PESSOA > mv_par02
			DbSkip()
			Loop
		EndIf
		
		If SA1->(DbSeek(xFilial("SA1")+SF2->F2_PESSOA))
			Aadd(aRecnos,{SA1->(Recno()),SA1->A1_PESSOA,SA1->A1_NOME,.T.,SF2->(Recno())})
		EndIf
		DbSkip()
	EndDo	
Else	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+mv_par01, .T.)
	
	While !EOF() .And. SA1->A1_PESSOA >= mv_par01 .And. SA1->A1_PESSOA <= mv_par02
		Aadd(aRecnos,{Recno(),SA1->A1_PESSOA,SA1->A1_NOME,.T.,""})
		DbSkip()
	EndDo
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MontTela(aParam1)
@Cria a tela de mark borwse com as pessoas a serem impressas. 
@  - saParam1 -> Array aRecnos
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Static Function MontTela(aRecnos)
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local lOpc       := .T.

DEFINE MSDIALOG oDlg FROM 1,1  TO 300,500 TITLE STR0004 PIXEL //Impressão de Etiquetas

@ 15,05 LISTBOX oBrw Fields HEADER "",STR0014,STR0015 PIXEL SIZE 245,130 ON DBLCLICK ( Iif(aRecnos[ oBrw:nAT,4 ],aRecnos[ oBrw:nAT,4 ] := .F.,aRecnos[ oBrw:nAT,4 ] := .T.)) 
		oBrw:SetArray( aRecnos )
		oBrw:bLine := { || {If(aRecnos[ oBrw:nAT,4 ],oOk,oNo),aRecnos[ oBrw:nAT,2 ],Alltrim(aRecnos[ oBrw:nAT,3 ])} }

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOpc := .T.,oDlg:End()},{||lOpc := .F.,oDlg:End()},,) CENTERED

Return lOpc

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaArq()
@Caso o arquivo impetq.lay não exista o sistema cria um padrão.
@author Guilherme Spadaccia 
@since 22/02/2013
/*/
//-------------------------------------------------------------------
Static Function CriaArq()
Local nHandle    := 0 

If !File("impetq.lay")
	nHandle := FCreate("impetq.lay")
	FWrite(nHandle,"01000100Left(SA1->A1_NOME,60)" + CRLF )
	FWrite(nHandle,"01400100SA1->A1_END" + CRLF )
	FWrite(nHandle,"01800100Transform(SA1->A1_CEP, '@R 99999-999')+' - '+Alltrim(SA1->A1_MUN)+' - '+SA1->A1_EST" + CRLF )
	FWrite(nHandle,"02200100Alltrim(SA1->A1_BAIRRO)+' - A/C '+LEFT(Alltrim(SA1->A1_CONTATO),20)" + CRLF )
	
	FClose(nHandle)
EndIf	

Return