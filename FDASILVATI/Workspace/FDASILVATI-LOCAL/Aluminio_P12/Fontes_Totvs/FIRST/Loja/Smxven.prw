#INCLUDE "smxven.ch"
#INCLUDE "Protheus.ch"
#Include "TCBROWSE.CH"
#INCLUDE "SDIC.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJGetStation³ Autor ³ Daniel / Sergio     ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o conteudo dos campos da tabela de estacao (SLG)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJGetStation(aCampos)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCampos - Array contendo os campos  a serem retornados     ³±±
±±³          ³ caso seja recebido uma string com o nome do campo ou se for³±±
±±³          ³ passado apenas um campo no array sera retornado apenas o   ³±±
±±³          ³ conteudo do campo em forma de string, caso o a array conte-³±±
±±³          ³ mais de 1 elemento retornara um array com os valores dos   ³±±
±±³          ³ campos.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJGetStation(uCampos)

Local aArea    := GetArea() 

Local cNewPar  := 0 
Local cEstacao := PadR( GetComputerName(), Len( SLG->LG_ESTACAO ) ) 

Local uRet
Local xRet
Local nI       := 0
                     
// Busca na tabela de estacoes pelo nome do computador 

DbSelectArea("SLG")
DbSetOrder(2)
Dbseek(cEstacao)
If ValType(uCampos) == "A"
	uRet := {}
	For nI := 1 to len(uCampos)
		xRet := FieldGet( FieldPos( If(! Left(uCampos[nI],3) == "LG_","LG_","")+uCampos[nI]))
		If ValType(xRet) == "C"
			xRet := Upper(AllTrim(xRet))
		EndIf
		If Upper(uCampos[nI]) == "SERIE"
			cNewPar := GetMV("MV_LJSERIE")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Este parametro permite que seja criada uma regra para o preenchimento   ³
			//³ do Numero de Serie do cupom:                                            ³
			//³ Por exemplo:                                                            ³
			//³ MV_LJSERIE = "Chr(64+Val(cFilAnt))+StrZero(Val(LJGetStation("PDV")),2)" ³
			//³ Ira gerar o numero "A01", onde "A" e a Filial e "01" e o numero do ECF. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cNewPar)
				xRet := &(cNewPar)
			EndIf
			// formata a variavel de retorno conforme o tamanho do campo
			Padr(xRet, FieldDic("LG_SERIE",SD_FSIZE,"SLG"))
		EndIf
		AAdd(uRet,xRet)
	Next nI
Else
	uRet := FieldGet( FieldPos( If(! Left(uCampos,3) == "LG_","LG_","")+uCampos))
	If Valtype(uRet) == "C"
		uRet := Upper(AllTrim(uRet))
	EndIf
	If Upper(uCampos) == "SERIE"
		cNewPar := GetMV("MV_LJSERIE")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Este parametro permite que seja criada uma regra para o preenchimento   ³
		//³ do Numero de Serie do cupom:                                            ³
		//³ Por exemplo:                                                            ³
		//³ MV_LJSERIE = "Chr(64+Val(cFilAnt))+StrZero(Val(LJGetStation("PDV")),2)" ³
		//³ Ira gerar o numero "A01", onde "A" e a Filial e "01" e o numero do ECF. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cNewPar)
			uRet := &(cNewPar)
		EndIf
		// formata a variavel de retorno conforme o tamanho do campo
		Padr(uRet, FieldDic("LG_SERIE",SD_FSIZE,"SLG"))
	EndIf
EndIf

RestArea( aArea ) 

Return uRet    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJChkStation³ Autor ³ Sergio Silveira     ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a estacao atual esta cadastrada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LJChkStation()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Validacao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJChkStation()

Local aArea    := GetArea() 
Local cEstacao := PadR( GetComputerName(), Len( SLG->LG_ESTACAO ) ) 
Local lRet     := .F.
                     
// Busca na tabela de estacoes pelo nome do computador 

SLG->( dbSetOrder( 2 ) )
lRet := SLG->( MsSeek(cEstacao) ) 

If !lRet 
	Aviso( "Atencao !", "Estacao '" + RTRIM( cEstacao ) + "' nao cadastrada na base de dados !", { "Ok" }, 2 ) 
EndIf 

RestArea( aArea ) 

Return( lRet ) 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjMsgRun	³ Autor ³ Sergio Silveira       ³ Data ³ 20/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa um Bloco de c¢digo e aguarda o retorno.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Firstloja																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
function LjMsgRun( cCaption, cTitle, bAction, cCor )
           
Local nWidth := 0 

Local oDlg
Local oFont      

Local xRet 

DEFINE FONT oFont NAME "Arial" SIZE 6,14 BOLD

DEFAULT cCaption	:= STR0098  //"Aguarde por favor..."
DEFAULT bAction	:= { || Inkey( 1 ) }

If cTitle == NIL
	DEFINE DIALOG oDlg FROM 0,0 TO 3, Len( cCaption ) + 8 STYLE nOr( DS_MODALFRAME, WS_POPUP )
	oDlg:SetFont(oFont)
	nWidth := oDlg:nRight - oDlg:nLeft
	@ 2,0 Say Padc(cCaption,nWidth) 	 of oDlg PIXEL
Else
	DEFINE DIALOG oDlg FROM 0,0 TO 4, Max( Len( cCaption ), Len( cTitle ) ) + 8 TITLE cTitle STYLE DS_MODALFRAME
	oDlg:SetFont(oFont)
	nWidth := oDlg:nRight - oDlg:nLeft
	@ 2,0 Say Padc(cCaption,nWidth) 	 of oDlg PIXEL
EndIf

oDlg:cMsg	:= cCaption                      

ACTIVATE DIALOG oDlg CENTER ON INIT ( xRet := Eval( bAction ), oDlg:End() )  
//	ON PAINT oDlg:Say( 1, 0, PadC( oDlg:cMsg, nWidth ),CLR_RED )

oFont:End()

Return xRet 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjSetAliq ³ Autor ³ Adriano Sacomani      ³ Data ³ 08/08/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega aliquotas da impressora fiscal para aIcms          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Firstloja                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjSetAliq(cTipo)
Local nRet
Local cAliquotas := Space(100)
Local aAliq := {}
Local cImpressora	:= LJGetStation("IMPFISC")
Local cPorta		:= LJGetStation("PORTIF")

//Local oMainWnd		:= GetMainWnd()

If PCount() = 0
	cTipo = 'ICMS'
Endif

If cTipo == 'ICMS'
	nHdlECF := IFAbrir( cImpressora,cPorta )
	nRet := IfAbrECF( nHdlECF )
	If nRet <> 0
	 	lFiscal := .F.
	  	Final( STR0101 )		//"Falha na comunicação com o ECF"
	EndIf
	nRet := IFLeAliq( nHdlECF, @cAliquotas )
Else
	nRet := IFLeAliIss( nHdlECF, @cAliquotas )
Endif

Do While .t.
	nPos := At('|',cAliquotas)
	if nPos > 0
		aAdd( aAliq, { Val(Subst(cAliquotas,1,nPos-1)) } )
		cAliquotas := Subst(cAliquotas,nPos+1,Len(cAliquotas))
	Else
		If !Empty( cAliquotas )
			aAdd( aAliq, { Val(cAliquotas) } )
		Endif
		exit
	Endif
Enddo

Return(aAliq)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjOpenDevi³ Autor ³ Fernando Godoy        ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria Variaveis do Sistema                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjOpenDevices()

Local aPinPad		:= {}
Local aCMC7			:= {}
Local aLeitor		:= {}
Local aImpCupom   := {}
Local aDisplay    := {}
Local aBalanca    := {}

Local cImpressora	:= LJGetStation("IMPFISC")
Local cPorta		:= LJGetStation("PORTIF")
Local nRet 			:= 0
Local cNumPdv     := Space(FieldDic("LG_PDV",SD_FSIZE,"SLG"))
Local cNumCaixa 	:= xNumCaixa()
Local cData			:= Space(8)   
Local dData	      := dDataBase                               

// O nome da impressora foi alterada na DLL depois de enviado para producao
// Foi criada a impressora BEMATECH MP20FI I e foi preciso acrescentar o II para diferenciar.

If cImpressora == "BEMATECH MP20FI"
	cImpressora := "BEMATECH MP20FI II" 
EndIf

lUsaCmc7    := !Empty(LJGetStation("CMC7")) 
lUsaCH		:= !Empty(LJGetStation("IMPCHQ"))
lUsaLeitor	:= !Empty(LjGetStation('OPTICO'))
lUsaDisplay := !Empty(LjGetStation("DISPLAY"))
lImpCup		:= !Empty(LjGetStation("IMPCUP"))
lUsaTef		:= .F.	//LJProFile(2) // retirado - pois não irá utilizar TEF
lFiscal		:= LJProFile(1)
lGaveta		:= !Empty(LjGetStation('GAVETA'))
cTipTEF		:= LjGetStation("TIPTEF")
ltTefAberto :=.F.
lUsaBalanca := SLG->(FieldPos("LG_PORTBAL")) > 0 .And. !Empty(LjGetStation('BALANCA')+LjGetStation('PORTBAL'))

If ! lFiscal
	nHdlECF := -1
EndIf

If lGaveta .and. LJGetStation("PORTIF")<>LJGetStation("PORTGAV") .And. LjSetGet( "NHDLGAVETA" ) == -1
	nHdlGaveta := GavetaAbr(LJGetStation("GAVETA"),LJGetStation("PORTGAV")) 
	
	LjSetGet( "NHDLGAVETA", nHdlGaveta )
	
	If nHdlGaveta < 0
		lGaveta := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se utiliza Leitor Optico via serial, pois a maioria e via teclado               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLeitor:=LJGetStation({"OPTICO","PORTOPT"})
If lUsaLeitor .And. !Empty(aLeitor[1]).and. !Empty(aLeitor[2]) .And. nHdlLeitor == -1
	nHdlLeitor:=LeitorAbr(aLeitor[1],aLeitor[2],'F') 
	If nHdlLeitor < 0
		lUsaLeitor := .F.
	EndIf
EndIf                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se utiliza Leitor Optico via serial, pois a maioria e via teclado               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SLG->(FieldPos("LG_PORTBAL")) > 0
	aBalanca:=LJGetStation({"BALANCA","PORTBAL"})
	If lUsaBalanca .And. !Empty(aBalanca[1]).and. !Empty(aBalanca[2]) .And. nHdlBalanca == -1
		nHdlBalanca:=BalancaAbr(aBalanca[1],aBalanca[2],'F') 
		If nHdlBalanca < 0
			lUsaBalanca := .F.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura do Display ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDisplay := LJGetStation({"DISPLAY","PORTDIS"})
If lUsaDisplay .And. !Empty(aDisplay[1]) .And. !Empty(aDisplay[2]) .And. StatDisplay() == -1
	StatDisplay(DisplayAbr(aDisplay[1], aDisplay[2]))
	If StatDisplay() < 0
		lUsaDisplay := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibir Mensagem de Inicializacao no Display ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgDisplay(1)
	EndIf
EndIf

If lUsaCmc7 .and. nHdlCMC7 == -1
	aCMC7 := LJGetStation({"CMC7","PORTMC7"})
	nHdlCMC7 := CMC7Abr(aCMC7[1],aCMC7[2]) 
	If nHdlCMC7 < 0
		MsgStop(STR0099)		// "Falha na comunicação com o Leitor de CMC7."
		lUsaCmc7 := .F.
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura da Impressora de Cheque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaCH .And. !Empty(LJGetStation("PORTCHQ")) .And. nHdlCH == -1
	nHdlCH := CHAbrir( LJGetStation("IMPCHQ"), LJGetStation("PORTCHQ") )
    If nHdlCH < 0
    	MsgStop(STR0100)		// "Falha na comunicação com a Impressora de Cheque."
    	lUsaCH := .F.
    Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estabelece comunicação com a impressora                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsCaixaLoja( cNumCaixa )
	If lFiscal .And. nHdlECF == -1
	    nHdlECF := IFAbrir( cImpressora,cPorta )
	    nRet := IfAbrECF( nHdlECF )
	    If nRet <> 0
	    	lFiscal := .F.
	    	Final( STR0101 )		//"Falha na comunicação com o ECF"
		Else
			IFPegPDV(nHdlECF, @cNumPdv)
			If ! AllTrim(cNumPdv) == AllTrim(LJGetStation("PDV"))
				MsgStop( STR0102 )		// "O Número de PDV do equipamento é diferente do cadastrado na estação."
				Final( STR0103 )		// "Término Normal"
			EndIf
			If LjAnalisaLeg(3)[1]
				IfStatus(nHdlEcf,'2',@cData)                       
				dData := dDataBase 
				If ! CToD(cData) == dData
					LjMsgLeg(LjAnalisaLeg(3))
					Final( STR0104 )	//"Data do Sistema diferente da data do ECF."
				EndIf
				If ! VerifHora() 
					LjMsgLeg(LjAnalisaLeg(3))
					Final( STR0105 )	//"Hora do Sistema diferente da hora do ECF."
				EndIf
		    Endif
	    Endif
	    If Empty(LjGetStation("SERIE"))
	    	MsgStop( STR0106 )		// "O Número de Série desta estação está em branco."
	    	Final( STR0103 )		// "Término Normal"
	    Endif
	    LjVldSerie()
	Endif

	If lUsaTEF 
	    If cTipTEF $ "2;3;4" // Sem Client / Com Client / Discado
			Private aTefDados := {}
			If cTipTEF == "2" .And. nHdlPinPad == -1
				aPinPad:=LJGetStation({"PINPAD","PORTPAD"})
				nHdlPinPad:=PinPadAbr(aPinPad[1],aPinPad[2]) 
			EndIf
			lUsaTef := Loja010T( "A" )
		Elseif cTipTEF $ "DEDICADO;DISCADO;LOTE"
			MsgStop(STR0107) // Atualize os dados sobre TEF no cadastro de estações.
			lUsaTEF := .F.
		EndIf
	EndIf
	
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se utiliza Impressora de cupom via serial         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "COM" $ Upper(LjGetStation("PORTICP")) .And. nHdlCupom == -1
	aImpCupom := LjGetStation({"IMPCUP","PORTICP"})
	nHdlCupom := ImpCupAbr(aImpCupom[1],aImpCupom[2])
	If nHdlCupom < 0
		lImpCup := .F.
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe log de Orcamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjMsgRun(STR0108,,{|| LjLogOrc() } )		// "Monitorando a Base de Dados"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³StartLoja	³ Autor ³ Cesar Eduardo Valadao ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa as funcoes padroes do Loja                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Esta funcao eh chamada diretamente da LIB e eh utilizada   ³±±
±±³          ³ somente com a interface MDI                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function StartLoja
If SetMDIChild()
	OpenLoja()
EndIf
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ LOJLoad  ³ Autor ³ Cesar Eduardo Valadao ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa as funcoes padroes do Loja                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Esta funcao eh chamada diretamente da LIB e eh utilizada   ³±±
±±³          ³ somente com a interface SDI                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJLoad
If !SetMDIChild()
	OpenLoja()
EndIf
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ OpenLoja ³ Autor ³ Cesar Eduardo Valadao ³ Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa as funcoes padroes do Loja                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function OpenLoja
Local cLock 	:= cUsuario()+cEstacao
Local cUserId	:= GetUserID()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para evitar mensagem warning, foi eliminado a funcao      ³
//³ LJREADVR e declarado a variavel como Public.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³					ATENCAO !!!                                   ³
//³Qualquer nova variavel PUBLIC precisa ser criada tambem no     ³
//³CALL CENTER e outros modulos que usam o TEF da Software Express³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Public lTTEFAberto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle para executar a StartLoja somente uma unica vez. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Public lStartLoja
If ValType(lStartLoja) == "L"
	Return(NIL)
EndIf
lStartLoja := .T.

If cUserId=="000000"
	cStrAcesso:="122"
    LjAtvStat()	
Else
	If cUsuario()==SLF->LF_USU
		cStrAcesso:=LF_ACESSO
	Else
		cStrAcesso := Repl("2", FieldDic("LF_ACESSO",SD_FSIZE,"SLF"))
	Endif
EndIf

//Cria Motivo padrao do LOJA
LjCriaMot()

CriaPadrao()

If SetMDIChild() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o controle via LockByName para evitar que um usuário acesse       ³
	//³ 2 vezes uma rotina que use os periféricos de automação, evitando assim³
	//³ a concorrência dos mesmos.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Alltrim(FunName()) $ _LJLOCKBYNAME
		If LockByName( cLock )
			LjOpenDevices()
		Else
			HELP(2,"LJLCKBNAME",STR0176,STR0177)
		Endif
	Endif
Else
	LjOpenDevices()
Endif

If LjGetProfile("MULTIMI") == "S"
	LJ060Vis(.T.)
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ xNumCaixa³ Autor ³ Antonio Maniero Jr.   ³ Data ³ 28.07.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve o Numero do Caixa Ativo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := xNumcaixa()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function xNumCaixa()
Local cNumCaixa
Local cUserID	:= GetUserID()


SLF->( DbSetOrder(2) ) 
cNumCaixa := If(SLF->(MsSeek(cUserID)),SLF->LF_COD, Space( Len( SLF->LF_COD ) ) )  

Return cNumCaixa

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJGetProfile³ Autor ³ Marcos Alves        ³ Data ³22/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o conteudo dos campos da tabela de Perfil/Acesso   ³±±
±±³          ³ caixa (SLF)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJGetProFile(uCampos)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCampos - Array contendo os campos  a serem retornados     ³±±
±±³          ³ caso seja recebido uma string com o nome do campo ou se for³±±
±±³          ³ passado apenas um campo no array sera retornado apenas o   ³±±
±±³          ³ conteudo do campo em forma de string, caso o a array conte-³±±
±±³          ³ mais de 1 elemento retornara um array com os valores dos   ³±±
±±³          ³ campos.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA/FRONTLOJA                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJGetProfile(uCampos, cCaixa)
Local cArea := Alias()
Local uRet, xRet, nI

Default cCaixa := xNumCaixa()


SLF->( DbSetOrder(1) ) 
SLF->( Dbseek( cCaixa ) ) 
If ValType(uCampos) == "A"
	uRet := {}
	For nI := 1 to len(uCampos)
		xRet := SLF->( FieldGet( FieldPos( If(! Left(uCampos[nI],3) == "LF_","LF_","")+uCampos[nI])) )
		if Valtype(xRet) == "C"
			xRet := Upper(AllTrim(xRet))
		Endif
		Aadd(uRet,xRet)
	Next nI
Else
	uRet := SLF->( FieldGet( FieldPos( If(! Left(uCampos,3) == "LF_","LF_","")+uCampos)) )
	if Valtype(uRet) == "C"
		uRet := Upper(AllTrim(uRet))
	Endif
Endif

DbSelectArea(cArea)

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJVldSerieºAutor ³Edney Soares de Souzaº Data ³  07/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a consistencia do arquivo criptografado                º±±
±±º          ³ Conforme Convenio ICMS 50/00 Clausula 80a alineas c e d    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Firstloja - Venda Rapida - LojxECF - SCRFIS                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjVldSerie
Local cSerie 	:= Space(15)	// Buffer para captura do numero de serie atraves da impressora
Local cBuffer	:= Space(15)	// Buffer para captura do numero de serie atraves do arquivo
Local nRet 		:= 0           // Retorno da funcao IFPegSerie: 0 = OK | 1 = Erro
Local nHandle 	:= 0 			// Handle para tratamento do arquivo criptografado a ser lido
Local nSize 	:= 0			// Tamanho do arquivo a ser lido

If ! GetMV("MV_LJNSECF") .Or. !lFiscal
	Return (.T.)
EndIf

nRet := IfPegSerie(nHdlECF,@cSerie)

if ! nRet == 0
	// Ocorreu um erro ao ler o número de série do ECF ou a função de leitura de série não está disponível para este modelo de Impressora.
	MsgStop(STR0109)
	Return (.F.)
EndIF
	
nHandle := fOpen(GetClientDir()+"SIGALOJA.BIN")

If nHandle == -1
	// Ocorreu um ero ao ler o arquivo criptografado.
	MsgStop(STR0111)
	Return (.F.)
EndIf

//Le o arquivo criptografado
nSize 	:= FSeek( nHandle, 0, 2 )
FSeek( nHandle, 0 )
cBuffer := Space( nSize )
FRead( nHandle, @cBuffer, nSize )
fClose(nHandle)
cBuffer := Encript(cBuffer,1) // Descriptografa

// Se o numero lido do arquivo for o mesmo lido da impressora entao retorna .T.
If cBuffer == AllTrim(cSerie)
	Return (.T.)
EndIf

// O número de série gravado no arquivo é diferente do número de série da impressora.
MsgStop(STR0110)

Return (.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LjProfile  | Autor ³ Daniel / Sergio     ³ Data ³05/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verificar se usuario tem acesso aos processos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJProfile(nAcesso,cStrAcesso)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nAcesso    - Numero do Acesso do Processo                  ³±±
±±³          ³ cCaixaSup  - Nome do Caixa Superior                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJProfile(nAcesso, cCodSup, lShwMsgNeg)

Local aArea     := GetArea()
Local aPermissao
Local aPermiss  := LJ120Permi()
Local aconfig   :={,,,}

Local cSenhaSup := Space(6)
Local cSenha    := Space(6)      
Local cBitMap   := "LOGIN"
Local cCaixaAtu := Alltrim(cUsuario())
Local cTitle    := "" 
Local cFormDesc := GetMV("MV_LJFORMD")

Local lDesc 

Local cUserId :=GetUserID()

Local lRet      := .T.

Local nSA6Recno := SA6->(Recno())

Local oGetSup
Local oGetSenha
Local oDlgSenha
Local oBmpTop
Local oSayTop
Local oSay2
Local oGrp1

Local cCaixaSup  := Space(15)
Local aDesc      := {'V',0}
Local nDescPer   := 0
Local nDescLoj   := 0
Default lShwMsgNeg := .F.			// Define se ira exibir mensagem quando der acesso negado

cSenhaAnt	:= cSenha

If cUserId=="000000"
	cStrAcesso:="122"
Else

	SLF->( DbSetOrder(2) ) 
	If SLF->( dbseek(cUserId) ) 
		cStrAcesso := SLF->LF_ACESSO
	Else	
		cStrAcesso := Replicate("2", FieldDic("LF_ACESSO",SD_FSIZE,"SLF"))
	Endif
EndIf

If !( lRet := SubStr(cStrAcesso, nAcesso, 1) = "1" )

	If (SubStr(cStrAcesso, nAcesso, 1) = "3") .Or. (SubStr(cStrAcesso, nAcesso, 1) = " ") 

		lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

	    If lUsaDisplay
			DisplayEnv(StatDisplay(), "2C"+ STR0112 )     //"Informe a Senha do Superior"
		EndIf

		// Se tiver que entrar com o usuário e o cCaixaSup for menor que 15 posições, 
		// ajusta a variavel para o GET.		                
		//
		If Len(cCaixaSup) < 15
			cCaixaSup := PadR(cCaixaSup, 15, " ")
		EndIf

		aPermissao := LJ120Permi()
		cTitle  := STR0085+" "+aPermissao[AScan(aPermissao, {|x| x[1]==nAcesso})][2]	// Autorizacao de superior: # "Nome da Permissao"

		DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 10,20   
		DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 6,14
		
		oDlgSenha := MSDIALOG():Create()
		oDlgSenha:cName := "oDlgSenha"
		oDlgSenha:cCaption := cTitle
		oDlgSenha:nLeft := 0
		oDlgSenha:nTop := 0
		oDlgSenha:nWidth := 400
		oDlgSenha:nHeight := 300
		oDlgSenha:lShowHint := .F.
		oDlgSenha:lCentered := .F.
		
		oBmpTop:= TBITMAP():Create(oDlgSenha)
		oBmpTop:cName := "oBmpTop"
		oBmpTop:cCaption := "oBmpTop"
		oBmpTop:nLeft := 10
		oBmpTop:nTop := 10
		oBmpTop:nWidth := 0
		oBmpTop:nHeight := 0
		oBmpTop:lShowHint := .T.
		oBmpTop:lReadOnly := .F.
		oBmpTop:Align := 0
		oBmpTop:lVisibleControl := .T.
		oBmpTop:cResName := "AUTORIZ" 
		oBmpTop:lStretch := .F.
		oBmpTop:lAutoSize := .T.    
		
		oSayTop:= TSAY():Create(oDlgSenha)
		oSayTop:cName := "oSayTop"
		oSayTop:cCaption := STR0085  
		oSayTop:nLeft := 70
		oSayTop:nTop := 15
		oSayTop:nWidth := 300
		oSayTop:nHeight := 20
		oSayTop:lShowHint := .F.
		oSayTop:lReadOnly := .F.
		oSayTop:Align := 0
		oSayTop:lVisibleControl := .T.
		oSayTop:lWordWrap := .F.                                            
		oSayTop:lTransparent := .F.
		oSayTop:oFont := oFont1 
		oSayTop:nClrText := RGB( 160, 160, 160 )
		
		oSay2:= TSAY():Create(oDlgSenha)
		oSay2:cName := "oSay2"
		oSay2:cCaption := aPermissao[AScan(aPermissao, {|x| x[1]==nAcesso})][2]
		oSay2:nLeft := 70
		oSay2:nTop := 36
		oSay2:nWidth := 200
		oSay2:nHeight := 20
		oSay2:lShowHint := .F.
		oSay2:lReadOnly := .F.
		oSay2:Align := 0
		oSay2:lVisibleControl := .T.
		oSay2:lWordWrap := .F.                                            
		oSay2:lTransparent := .F.
		oSay2:oFont := oFont2    
		
		oGrp1:= TGROUP():Create(oDlgSenha)
		oGrp1:cName := "oGrp3"
		oGrp1:nLeft := 68
		oGrp1:nTop := 55
		oGrp1:nWidth := 320
		oGrp1:nHeight := 5
		oGrp1:lShowHint := .F.
		oGrp1:lReadOnly := .F.
		oGrp1:Align := 0
		oGrp1:lVisibleControl := .T.  
		
		@  42,35 SAY STR0086	PIXEL						                   // Caixa Atual
		@  52,35 MSGET cCaixaAtu WHEN .F. PIXEL SIZE 80,08
		
		@  67,35 SAY STR0087 PIXEL							               // Caixa Superior
		@  77,35 MSGET oGetSup VAR cCaixaSup PIXEL SIZE 80,08
		
		@  92,35 SAY STR0088 PIXEL                                          // Senha Superior
		@ 102,35 MSGET oGetSenha VAR cSenhaSup PASSWORD PIXEL SIZE 40,08 		
		
		DEFINE SBUTTON FROM 120,130 TYPE 1 ACTION ( If( lRet := LJSenhaSup(cSenhaSup,nAcesso,@cCaixaSup,@cCodSup),oDlgSenha:End(),  ) ) ENABLE OF oDlgSenha
		DEFINE SBUTTON FROM 120,164 TYPE 2 ACTION {|| lRet := .F., oDlgSenha:End() } ENABLE OF oDlgSenha
				
		ACTIVATE MSDIALOG oDlgSenha CENTERED
		
		aUsuario := {}
		
		DbSelectArea("SA6")
		DbSetOrder(2) 
		DbSeek(SubStr(Upper(cCaixaSup)+Space(40),1,40))
		
	EndIf
Else
   cCaixaSup := cUsuario()
EndIf

RestArea( aArea )

If SA6->(Recno()) != nSA6Recno		// Reposiciona somente se houve alteracao do recno
	SA6->(dbGoTo(nSA6Recno))
EndIf
If lShwMsgNeg .And. !lRet
	// "Acesso Negado", "O usuário " ### " não tem permissão para executar a seguinte operação:"
	Aviso(STR0091, STR0092 + AllTrim(Substr(cUsuario(),7,15)) + STR0093+Chr(13)+aPermiss[nAcesso][3], {"Ok"},, aPermiss[nAcesso][2])
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ120Permi ³ Autor ³ Daniel / Sergio     ³ Data ³03/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o array de Permissoes                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj120Permi()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ120Permi

//  1 - Usa Imp. Fiscal      Caixa tem acesso a utilizar Impressora Fiscal  Usa impressora fiscal
//  2 - Supervisão Caixa     Acesso para abrir e fechar o caixa             Abre/Fecha caixa
//  3 - Sangria/Troco        Acesso para fazer sangria e entrada de troco   Sangria e Entrada de troco
//  4 - Redução Z            Acesso para fazer Redução Z                    Redução Z
//  5 - Cancelamento Item    Acesso para cancelar item                      Cancelamento de Item
//  6 - Cancelamento Cupom   Acesso para cancelar o cupom                   Cancelamento de Cupom
//  7 - Alterar parcelas     Acesso para alterar parcelas na venda balc„o   Alterar parcelas
//  8 - Efetuar Descontos    Acesso para efetuar descontos                  Efetuar Descontos
//  9 - Relatorios Gerenciais Acesso aos relatorios gerenciais              Relatorios Gerenciais                   

aPermissao:= {{ 1,OemToAnsi(STR0118),OemToAnsi(STR0119),OemToAnsi(STR0120),"2","XXX"},;
				{ 2,OemToAnsi(STR0121),OemToAnsi(STR0122),OemToAnsi(STR0123),"2","XXX"},;
				{ 3,OemToAnsi(STR0124),OemToAnsi(STR0125),OemToAnsi(STR0126),"2","XXX"},;
				{ 4,OemToAnsi(STR0127),OemToAnsi(STR0128),OemToAnsi(STR0129),"2","XXX"},;
				{ 5,OemToAnsi(STR0130),OemToAnsi(STR0131),OemToAnsi(STR0132),"2","XXX"},;
				{ 6,OemToAnsi(STR0133),OemToAnsi(STR0134),OemToAnsi(STR0135),"2","XXX"},;
				{ 7,OemToAnsi(STR0136),OemToAnsi(STR0137),OemToAnsi(STR0138),"2","XXX"},;
				{ 8,OemToAnsi(STR0142),OemToAnsi(STR0143),OemToAnsi(STR0144),"2","XXX"},;
				{ 9,OemToAnsi(STR0219),OemToAnsi(STR0220),OemToAnsi(STR0221),"2","XXX"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MUITO CUIDADO, ao Criar Permissoes.                     ³
//³ Deve-se Usar a Mesma Sequencia Para Todas as Versoes.   ³
//³ Neste Caso, Pule os Numeros. A Permissao Numero X, Deve ³
//³ Ser a Mesma Para a 7.10, 8.11 e Versoes Posteriores...  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aPermissao)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJSenhaSup | Autor ³ Daniel / Sergio     ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicitacao de senha superior                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJSenhaSup(cSenhaSup,nAcesso,cCaixaSup)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cSenhaSup  - Senha digitada na funcao AcessoSenha          ³±±
±±³          ³ nAcesso    - Numero do Acesso do Processo                  ³±±
±±³          ³ cCaixaSup  - Nome do caixa de senha superior               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJSenhaSup(cSenhaSup,nAcesso,cCaixaSup,cCodCaixa)  

Local aArea      := GetArea() 
Local aAreaSLF   := SLF->( GetArea() ) 
Local aReg       := {}      

Local cCodUsrSup := "" 
Local cUserId    := GetUserID()

Local lRet       := .F.
Local nRegSLF    := 0
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o usuario + senha                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PswOrder(2)
lSeek := PswSeek(cCaixaSup) .and. PswName(cSenhaSup)

If lSeek      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa pelo caixa utilizando o cadastro de usuario                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aReg       := PswRet()
	cCodUsrSup := aReg[1]   
	
	If cCodUsrSup == "000000" 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se administrador, libera todos os acessos                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := .T.                                        
		cCodCaixa := "ADMINISTRADOR"
	Else 	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa pelo usuario no cadastro de caixas                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SLF->( dbsetorder(2) ) 
		If SLF->( MsSeek( cCodUsrSup ) ) 
		
			nRegSLF := SLF->( Recno() ) 
			
			If !( lRet := Substr(SLF->LF_ACESSO,nAcesso,1) == "1" )
				If lUsaDisplay
					DisplayEnv(StatDisplay(), "2C"+ STR0094)		//"Acesso Negado !!"
				EndIf
				TONE(3000,1)
				MsgStop(OemToAnsi(STR0094))		//"Acesso Negado !!"
				If lUsaDisplay
					DisplayEnv(StatDisplay(), "2C"+ STR0112)		//"Informe a Senha do Superior"
				EndIf                   
				
			Else 	
				cCodCaixa := SLF->LF_COD				
			EndIf
			
		Else 

			If lUsaDisplay
				DisplayEnv(StatDisplay(), "2C"+ "Nao existe caixa vinculado a este usuario !")	
			EndIf 				

			Aviso( "Atencao", "Nao existe caixa vinculado a este usuario !", { "Ok" }, 2 ) 				
			
		EndIf
		
	EndIf 		
	
Else

	If lUsaDisplay
		DisplayEnv(StatDisplay(), "2C" + "Usuario ou senha invalidos !" ) 	// "Usuario ou senha invalidos !"
   EndIf	

	Aviso( "Atencao", "Usuario ou senha invalidos !", { "Ok" } )

EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o usuario anterior                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PswOrder(1)
PswSeek( cUserID ) 

SLF->( RestArea( aAreaSLF ) ) 
RestArea( aArea )

Return lRet

**************************************************************************
*																								 *
*		  CRIA REGISTRO PADRAO CASO NAO EXISTA NO SA1,SA3,SF4,SE6			 *
*																								 *
**************************************************************************

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CriaClipad³ Autor ³ Fernando Godoy        ³ Data ³ 04/04/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria Cliente Padr„o para FIRSTLOJA                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaCliPad( )
Local cAlias := Alias( )
Local cCliPad
//"CLIENTE EFETIVO"###"CONSUMIDOR FINAL"###"CLIENTE PADRAO"
Local cNomeClie  := Iif(cPaisLoc == "SAL",STR0159,Iif(cPaisLoc == "GUA",STR0160,STR0161))

If Empty(GetMv("MV_CLIPAD"))
	PutMv("MV_CLIPAD","000001")
EndIf

cCliPad := GetMv("MV_CLIPAD")


SA1->( dbSetOrder(1) ) 
If !SA1->( dbSeek(cCliPad) ) 
	RecLock("SA1",.T.)
	SA1->A1_PESSOA  := cCliPad
	SA1->A1_NOME    := cNomeClie
	SA1->A1_NREDUZ  := cNomeClie
	If cPaisLoc $ "CHI|PAR"
		SA1->A1_TIPO := "1"
	ElseIf cPaisLoc $ "MEX|POR|EUA|DOM|COS|COL|GUA"	  //Inclui Mexico - Localizacoes - Jose Aurelio - 28/05/02
		SA1->A1_TIPO := "1"
	ElseIf cPaisLoc $ "URU|SAL"	   
	   SA1->A1_TIPO := "1"		   		
	Else
		SA1->A1_TIPO := "1"
	EndIf
	SA1->A1_END 	:= "R..."
	SA1->A1_MUN 	:= IIf(cPaisLoc=="BRA","SAO PAULO",".")
	SA1->A1_EST     := GetMv("MV_ESTADO")	
	If cPaisLoc != "BRA"
	    SA1->A1_END := "."	
	Endif		
	MsUnLock()
EndIf

dbSelectArea( cAlias )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o    ³ljCxAberto³ Autor ³ Daniel / Sergio       ³ Data ³01/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna se o Caixa esta aberto ou nao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ ljCxAberto(Mostra ou n„o o Help , Numero Caixa)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros³ 1 - Mostra ou n„o o Help                                   ³±±
±±³           ³ 2 - Numero Caixa (Caso queira verificar ou caixa)          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljCxAberto(lHelp,cCaixa)

Local aArea := GetArea() 

Local cHoraAbr
Local cUserID	   := GetUserID()

Local dDataAbr    := CToD("") 

Local lRet        := .T.
Local lMv_LjAbrCx := GetMv("MV_LJABRCX")


lHelp  := Iif(lHelp == NIL,.T.,lHelp)
cCaixa := Iif(cCaixa == NIL,xNumCaixa(),cCaixa)

SLF->( dbSetOrder(1) ) 
SLF->( MsSeek(AllTrim(cCaixa)) ) 
cHoraAbr := SLF->LF_HORAABR
dDataAbr := SLF->LF_DATAABR

If cUserID != "000000"
	If Empty(dDataAbr) .Or. cHoraAbr > Substr(Time(),1,5) .Or. dDataAbr > dDataBase .Or. dDataAbr < dDataBase
		If lHelp
			If dDataAbr != dDataBase .And. !Empty(dDataAbr)
				If lMv_LjAbrCx .And. MsgNoYes(STR0162)    // "Caixa anterior esta sem fechamento. Deseja abri-lo ?"
					If ! LJProFile(2)
						// "Usuário" ### "sem permissão para Abrir/Fechar o Caixa." ### "Atenção"
						MsgStop(OemToAnsi(STR0163) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0164), OemToAnsi(STR0016))
						lRet := .F.
					Else
						CxAbre_Fecha(cCaixa, "F")
						CxAbre_Fecha(cCaixa, "A")
					EndIf
				Else
					Help(2,"LJCXSEMFE",STR0174,STR0175)
					lRet := .F.
				EndIf
			ElseIf cHoraAbr > Substr(Time(),1,5)
				Help(2,"LJHORAABR",STR0180,STR0181)
				lRet := .F.
			Else
				If lMv_LjAbrCx .And. MsgNoYes(STR0165)    // "O Caixa esta fechado. Deseja abri-lo ?"
					If ! LJProFile(2)
						// "Usuário" ### "sem permissão para Abrir/Fechar o Caixa." ### "Atenção"
						MsgStop(OemToAnsi(STR0163) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0164), OemToAnsi(STR0016))
						lRet := .F.
					Else
						CxAbre_Fecha(cCaixa, "A")
					EndIf
				Else
					Help(2,"LJCXFECHA",STR0182,STR0183)
					lRet := .F.
				EndIf
			EndIf
			
		Else 
			lRet := .F. 	
		EndIf
	EndIf
EndIf

RestArea( aArea ) 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CarTabCon ³ Autor ³ F bio F. Pessoa       ³ Data ³ 02/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega tabela de conversao para teclado program vel. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aTabConv - Array que cont‚m a tabela de conversÆo.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CarTabCon(aTabConv)
Local cBuffer, nPos, cArq := "TECLAS.DEF"

If File(cArq)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHnd := FT_FUse( cArq )
	
	While !FT_FEof()
		
		cBuffer := Encript(FT_FReadLn(), 1)
		
		FT_FSkip()
		
		nPos := Rat(",", cBuffer)
		If !Empty(AllTrim(Substr(cBuffer, 4, nPos-4)))
			aAdd(aTabConv, {Substr(cBuffer, 1, 2	  ), Substr(cBuffer, 4, nPos-4)})
		EndIf
		
	End
	FT_FUse()
	
EndIf
Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LjRecLog ³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 09/06/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recupera dados atraves do Log de Recuperacao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJA010 / LOJA220                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function LjRecLog(cOrc)

Local lArroba	:= .F.
Local lTipo		:= .F.

Local cTipo 	:= ""
Local cCampo	:= ""
Local cRBuffer	:= ""
Local cModulo	:= ""

Local aColsRec	:= {{}}

Local nSize		:= 0
Local nHandle	:= 0
Local nItem		:= 0
Local n			:= 0
Local nLinha    := 0

// Verifica a existencia do diretorio de Log
ChkLogDir()

If LjExiLog( cOrc )[1]
		
	If MsgYesNo(STR0166)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre arquivo de Log Exclusivo. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nHandle := Fopen( LOG_DIR+LjExiLog( cOrc )[2], FO_EXCLUSIVE )
		If Ferror() != 0
			msgalert(STR0167, LjExiLog( cOrc )[2]) // "Nao foi possivel abrir arquivo de Monitoramento."
		Else
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Leitura do Log de Recuperacao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItem 	:= 1
			nSize 	:= Fseek(nHandle,0,2)
			Fseek (nHandle,0,0)
			For n := 0 to nSize
			
				cRBuffer 	:= Space(1)
				Fseek(nHandle,n,0)
				Fread(nHandle,@cRBuffer,1)
			
				If cRBuffer == "@"    		// Outro Produto do Log
					lArroba 	:= .T.
					nItem ++
					AAdd(aColsRec,{})
				ElseIf cRBuffer == CHR(10) 	// Outra Linha do Log
				    nLinha++
					If lArroba
						lArroba	:= .F.
					Else
					
						If nLinha == 2
							cVendLoja  := cCampo
						ElseIf nLinha == 3
							cCliente := cCampo
						ElseIf nLinha == 4
							cLojacli := cCampo
						ElseIf nLinha == 1 .Or. nLinha > 4

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³   Adiciona campo a matriz      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Left(cCampo,7) != "LOJA010" .and. Left(cCampo,7) != "LOJA220"
								If cTipo == "N"
									cCampo	:= Val(cCampo)
								ElseIf cTipo == "D"
									cCampo 	:= Ctod(cCampo)
								ElseIf cTipo == "L"
									cCampo := IIf(cCampo == ".T.",.T.,.F.)
								EndIf
								AADD( aColsRec[nItem], cCampo)
							Else

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³   Adiciona campo a matriz      ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cModulo	:= Left(cCampo,7)
								If cModulo # FunName() // Abandona se For outro Modulo
									Fclose( nHandle )
									Ferase( LOG_DIR+LjExiLog( cOrc )[2] )
									aColsRec := {{}}
									Return (aColsRec)
								EndIf
							EndIf
                        EndIf
						lTipo 		:= .T.
						cCampo 		:= ""
					EndIf
				
				ElseIf ( cRBuffer != chr(13) .and. cRBuffer != chr(10) .and. cRBuffer != "@" )
				
					If lTipo	// Indica se e' a posicao do tipo no Log
						lTipo := .F.
						cTipo := cRBuffer
					Else
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³   Monta campo da Matriz        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cCampo := cCampo + cRBuffer
					EndIf
				EndIf
			Next n
		
			If Empty( aColsRec[nItem] )
				Adel( aColsRec, nItem )
				Asize( aColsRec, nItem - 1 )
			EndIf
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³   Apaga o Log de Recuperacao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Fclose( nHandle )
	Ferase( LOG_DIR+LjExiLog( cOrc )[2] )

Endif

Return (aColsRec)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ChkLogDir³ Autor ³ Cesar Valadao         ³ Data ³ 26/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a existencia do diretorio de Log                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJA010 / LOJA220                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkLogDir

MakeDir("\AUTOCOM")
MakeDir("\AUTOCOM\LOG")

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LjExiLog ³ Autor ³ Edilson Mendes        ³ Data ³ 09/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a existencia de Log de recuperacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOrcamento: Núemro do Orça,emto                            ³±±
±±³          ³ cArqLog   : Iniciais do arquivo para verificacao "RC" "SL" ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJA010 / LOJA220                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function LjExiLog( cOrcamento,cArqLog )

Local LOG_DIR	 :="\AUTOCOM\LOG"
Local lLog      := SUBSTR( LJGetProfile( "LOGERRO" ), 4, 1) == "S" // Log de Recuperacao
Local aDirect   := DIRECTORY( LOG_DIR + iif(valtype(cArqLog)=="U","RC",cArqLog) + cOrcamento + '.' + xNumCaixa())
Local lRetValue := .F.
Local cArquivo  := ""

If lLog .And. !EMPTY( cOrcamento ) .And. !EMPTY( aDirect ) .And. (Type("lLogRecupera")=="U" .Or. !lLogRecupera)
   If !EMPTY( aDirect[1][1] ) .And. FILE( LOG_DIR+aDirect[1][1] )
      cArquivo  := aDirect[1][1]
      lRetValue := .T.
   EndIf
EndIf

Return( { lRetValue, cArquivo } )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220Quant³ Autor ³ Fernando Godoy        ³ Data ³ 05/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Multiplica a quantidade pelo pre‡o do produto.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpN1 - Quantidade.                                        ³±±
±±³          ³ ExpC1 - Produto.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja Windows                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJ220Quant(nQuant,nTmpQuant,oTmpQuant,oQuant,oTmpProd)
Local lRet	:= .T.

If (nTmpQuant <= 0)
	nTmpQuant:= 1
	MsgStop(STR0168) //"Nao e permitido valor negativo nesse campo."
	oTmpQuant:Refresh()
EndIf

nQuant := nTmpQuant
oTmpQuant:Disable()
oQuant:Refresh()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValProduto³ Autor ³ Sergio Silveira       ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o produto e dispara as funcoes para atualizacao dos ³±±
±±³          ³ itens de Venda.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValProduto()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValProduto(oProduto,;
							cBConta,;
							cProduto,;
							nPreco,;
							cDescrProd,;
							nVlrUnit,;
							oDescrProd,;
							oVlrUnit,;
							cTmpProd,;
							oTmpProd,;
							nQuant,;
							oQuant,;
							nVlrTotItem,;
							oVlrTotItem,;
							oFotoProd,;
							cLocal,;
							nDescItem,;
							nVlrTot,;
							oVlrTot,;
							nAltura,;
							nItem,;
							nPerDesItem,;
							nPassos,;
							lQuant,;
							cFotoImp,;
							oListFita,;
							oTmpQuant,;
							nTmpQuant,;
							oDlgRapid,;
							lTeclouF5,;
							lTeclouF6,;
							lTeclouF7,;
							lTeclouF9,;
							lTeclouF2,;
							lTeclouF11,;
							lTeclouF12,;
							lTeclouF8,;
							cOrcam,;
							cCliente,;
							nVlrIpi,;
							oCbx,;
							nQtdResult,;
							lCheckAlm)

Local lRet      := .T.  
Local nTamProd  := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))
// Local nVez := 1

if oProduto == NIL
	Return .T.
EndIf

nQtde := nQuant

If !lTeclouF5 .And. !lTeclouF6 .And. !lTeclouF7 .And. !lTeclouF11 .And. !lTeclouF12 .And. !lTeclouF2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o Produto nao esteja vazio executa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cTmpProd)

		If !lTeclouF8
			If Lj220Prod(oProduto,@cProduto,@nPreco,@cDescrProd,@nVlrUnit,;
					oDescrProd,oVlrUnit,@cTmpProd,oTmpProd,@nQuant,oQuant,;
					@nVlrTotItem,oVlrTotItem,oFotoProd,@cLocal,oDlgRapid,nDescItem,;
					@cBConta,@nVlrIpi,@lCheckAlm)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Incrementa os Itens de Venda ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcumulaItem(cBConta,;
					@cProduto,@nQuant,@nDescItem,@nPreco,@nVlrTot,;
					@nVlrTotItem,@nAltura, cDescrProd, @nItem,;
					@nPerDesItem,@nVlrUnit,@cLocal,@nPassos,@nVlrIpi,@lCheckAlm)
				
				oVlrTot:Refresh()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ativa a Anima‡ao da impressora ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//MudaBmp(oFotoImpre,@cFotoImp,@nVez,oTimerImp)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Muda o Bitmap do produto se for o Caso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//				lj220Paint( cProduto,oFotoProd) //RETIRADO, retorna erro pois não tem a ShowBitMap
				      

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Guarda a quantidade resultante do item. A quantidade resultante e a quantidade  ³
				//³ informada multiplicada pela quantidade do produto, que pode ser 1 (padrao) ou a ³				
				//³ quantidade da amarracao do codigo de barras                                     ³								
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQtdResult := nQuant	 
				oQuant:Refresh()			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso tenha alterado a quantidade pega a digitada.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQuant
					nQuant := 1.00
				Else
					nQuant := nTmpQuant
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Restaura a Quantidade para o Padrao ( 1.00 ) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				l220RestQua(oTmpQuant,@nTmpQuant,1 )
				
				If (nOrdProd < nOrdQtd)
					lQuant := .F.   // F8
				Else
					lQuant := .T.
				EndIf
				
			Else
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o produto nao e valido, restaura os dados ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRet       := .F.
				nQuant     := 1
				nTmpQuant  := 1      
				nQtdResult := 1
				oQuant:Refresh()
				oTmpQuant:Refresh()
			EndIf
		Else
			cTmpProd:= Space(nTamProd)
			oTmpProd:Refresh()
		EndIf
	EndIf
	
	SB1->( dbGoTop() ) 
EndIf

If !lTeclouF8
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ For‡a a tecla VK_TAB para Enter funcionar como TAB ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTmpProd:SetFocus()
EndIf

// Seta como falso para reentrar
lTeclouF5  := .F.
lTeclouF6  := .F.
lTeclouF7  := .F.
lTeclouF8  := .F.
lTeclouF9  := .F.
lTeclouF2  := .F.
lTeclouF11 := .F.
lTeclouF12 := .F.

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjTabPrec    ³ Autor ³ Sergio Silveira    ³ Data ³25/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a escolha da tabela de pre‡os                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjTabPrec(oTmpProd,cTmpProd)
 
Local aArea := GetArea() 

Local cCampo	:= CriaVar("SB1","B1_PRV1")

Local lOk		:= .T.
Local lSaida	:= .F.

Local nI 		:= 0
Local nTabela	:= Val(cTabPad)

Local oDlgLojaTabela
Local oDlgLoja
Local oTabelas
Local oFont

If Empty(cTmpProd)
	Help("2","LJSEMPRODU",STR0184,STR0185)
	SetFocus(oTmpProd:hWnd)
	lOk := .F. 
EndIf   

If lOk 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a busca do codigo do produto real a partir do codigo digitado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	SB1->( dbSetOrder( 1 ) ) 
	If SB1->( MsSeek(cTmpProd) ) 
		cTmpProd := SB1->B1_CODPROD 
	Else     
	
		SB1->( dbSetOrder( 5 ) ) 
		If SB1->( dbSeek(cTmpProd) ) 
			cTmpProd := SB1->B1_CODPROD 
		Else	
	
			SLK->(dbSetOrder(1))
			If SLK->(MsSeek( cTmpProd ))
			
				SB1->( dbSetOrder( 1 ) ) 
				If SB1->( dbSeek( SLK->LK_CODPROD ) )  
					cTmpProd := SB1->B1_CODPROD 
				Else 	
				  	lOk := .F. 
				EndIf
			Else
				lOk := .F.
			EndIf
		EndIf	
			
	EndIf

	If lOk 
	
		SB1->( dbSetOrder( 1 ) ) 
		SB1->( MsSeek( cTmpProd ) ) 
		SX6->( dbSetOrder( 1 ) ) 		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega a tabela de precos                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
		For nI := 1 To 3
			cCampo := "B1_PRV"+Str(nI,1)
			If SX6->( MsSeek( "  "+"MV_PRCVEN"+Str(nI,1) ) )
				aTabelas[nI,1] := SX6->X6_CONTEUD	
			EndIf
			aTabelas[nI,2] := SB1->( FieldGet( FieldPos( cCampo ) ) ) 
		Next nI
		
		//"Tabela de Pre‡os"
		DEFINE MSDIALOG oDlgLojaTabela TITLE OemToAnsi(STR0169) FROM 10,10 To 182,286 STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLoja PIXEL
		
		DEFINE FONT oFont NAME "Arial" SIZE 0, -11
		
		oTabelas := TCBROWSE():New(5,5,130,60, , , , , , , , , { || (lOk := .T.,lSaida := .T.,nTabela := oTabelas:nAt, oDlgLojaTabela:End())} ,,oFont, , , , , .F. , , .T. , , .F. , ,)
		oTabelas:SetArray(aTabelas)
		ADD COLUMN TO oTabelas HEADER OemToAnsi(STR0170) OEM DATA {|| AllTrim(aTabelas[oTabelas:nAt,1]) } SIZE 50 PIXEL //"Tabela"
		ADD COLUMN TO oTabelas HEADER OemToAnsi(STR0171) OEM DATA {||Transform(aTabelas[oTabelas:nAt,2],"@E 99,999,999.99")} SIZE 50 PIXEL   //"Pre‡o"
		oTabelas:bLine := { || {aTabelas[oTabelas:nAT,1],aTabelas[oTabelas:nAT,2] } }
		oTabelas:cToolTip := OemToAnsi(STR0172)	  //" Duplo Click do mouse para escolher a tabela"
		oTabelas:lNoHScroll := .F.
		oTabelas:nFreeze := 1

		DEFINE SBUTTON FROM 70,72 TYPE 1 ACTION (lOk := .T.,lSaida := .T.,	nTabela := oTabelas:nAt ,oDlgLojaTabela:End()) ENABLE OF oDlgLojaTabela
		DEFINE SBUTTON FROM 70,106 TYPE 2 ACTION (lOk := .F.,lSaida := .T.,oDlgLojaTabela:End()) ENABLE OF oDlgLojaTabela
		
		ACTIVATE MSDIALOG oDlgLojaTabela Valid lSaida CENTERED
		
		SetFocus(oTmpProd:hWnd)
	
		cTabPad := Str(nTabela,1)
		
	Else 	
	
		Help("2","NOPRECO",STR0186,STR0187)
		SetFocus(oTmpProd:hWnd)	
	
	EndIf 	
	
EndIf	
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ambiente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea ) 

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LJConvProd³ Autor ³ Sergio Silveira       ³ Data ³06/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte o codigo do produto digitado para para o codigo   ³±±
±±³          ³ do cadastro de produtos ( real )                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LjConvProd( ExpC1, ExpN1 )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Produto digitado / ExpN1 -> Quantidade digitada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := Produto encontrado                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJConvProd(cProduto,nQuant)    

Local aRet      := {}

Local lRet      := .T.

Local nOrder    := 1
Local nTmpQtd   := 0

Default nQuant  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa pelo codigo real no cadastro de produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SB1->(dbSetOrder( 1 ))
If !SB1->(MsSeek( cProduto ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa pelo codigo de barras no cadastro de produtos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB1->(dbSetOrder( 5 ))
	If SB1->(dbSeek( cProduto ))
		cProduto := SB1->B1_CODPROD
	Else 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa pelo de barras na amarracao produto x codigos de barras  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SLK->(dbSetOrder(1))
		If SLK->(MsSeek( cProduto ))
			cProduto := SLK->LK_CODPROD 
			
			If SLK->LK_QUANT > 1
				nQuant *= SLK->LK_QUANT
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o produto no cadastro de produtos real                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->( dbSetOrder( 1 ) ) 
			lRet := SB1->( dbSeek( cProduto ) ) 
		Else 
			lRet := .F. 			
		EndIf
	EndIf
EndIf                    

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220VerIc³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220VerIcm( nEl )

LOCAL cEstCli
LOCAL cInscrCli
LOCAL aAlias   := GetArea()
Local nPerRet	:= 0

nEl := if( nEl == NIL, 0 ,nEl )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SA1->( dbSetOrder(1) ) 
SA1->( MsSeek(cCliente) ) 

cEstCli	 := SA1->A1_EST
cInscrCli := SA1->A1_INSCR
If nEl > 0 .and. nEl <= len(aItensVenda)
	SB1->( dbSetOrder( 1 ) ) 
	SB1->( MsSeek(aItensVenda[nEl][nPosProd]))
	
	SF4->( dbSetOrder( 1 ) ) 
	SF4->( MsSeek( aItensVenda[nEl][nPosTes]) ) 
EndIf

RestArea( aAlias )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso Calcule Icms  Chama a Fun‡„o do FISXFUN.PRX para retornar ³
//³ a Aliquota correta para c lculo do Icms                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF cPaisLoc=="BRA" .and. SF4->F4_ICM == "1"
	nPerRet := AliqIcms("D","S",SA1->A1_TIPO,"I")
EndIf

Return(nPerRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ LjIcmsSol ³ Autor ³ Edney Soares de Souza ³ Data ³ 01/07/00³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para calcular Icms Solidario			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjIcmsSol(nVlrTotItem,nQuant,nVlUnit,cTipoNF)
Local aArea    := GetArea()
Local nBaseRet := 0
Local nValRet  := 0
Local nPerSol  := 0     
Local cTipoCli := ""
Default cTipoNF := "1"

//Caso o Solidario de Saida ou o ICMS de Pauta estejam preenchidos, retorno o valor de Substituicao
If SB1->B1_PICMRET > 0 .Or. SB1->B1_VLR_ICM > 0 .Or. !Empty( SB1->B1_GRTRIB )


	//Verifico o tipo da nota para efetuar o calculo
	cTipoCli := SA1->A1_TIPO
	If cTipoNF $ "DB"                      
		MaFisIni(SA1->A1_PESSOA,"F",cTipoNF,cTipoCli,,,.F.,)
	Else
		MaFisIni(SA1->A1_PESSOA, "C", "S", cTipoCli,,, .F.,)
	EndIf
	
 	MaFisAdd(SB1->B1_CODPROD, , nQuant,nVlUnit, 0, "", "",, 0, 0, 0, 0, nVlrTotItem, 0, SB1->(RecNo()))
	
	nBaseRet := MaFisRet(1,"IT_BASESOL")
	nValRet  := MaFisRet(1,"IT_VALSOL")
	nPerSol  := MaFisRet(1,"IT_ALIQSOL")

	MaFisEnd()
EndIf

RestArea( aArea )
Return ({nBaseRet,nValRet,nPerSol})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MoveList ³ Autor ³ Fernando Godoy        ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Move o listBox dos itens de venda para simular a impressao ³±±
±±³          ³ do Ticket fiscal.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MoveList( <@ExpN1> , <@ExpN2> )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpN1 - N£mero do passo de pintura atual                   ³±±
±±³          ³ ExpN2 - Altura atual do ListBox.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs       ³ Esta funcao dever  ser chamada sempre passando-se os dois  ³±±
±±³          ³ parƒmetros por referˆncia. A vari vel ser passada no pri-  ³±±
±±³          ³ meiro parƒmetro ‚ * nPassos * definida na  funca lj220Ate  ³±±
±±³          ³ O segundo parƒmetros ‚ a vari vel * Altura * tambem        ³±±
±±³          ³ definida na funcao Lj220Ate.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MoveList( nPassos, nAltura )

Local nTop := 230 	// Define o topo do listbox como 230.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a altura para congelar quando chegar ao m ximo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nAltura > 140
	nAltura := 140
EndIf

If nPassos <= 4
	If nPassos == 2
		nTop := 190
	ElseIf nPassos == 3
		nTop := 164
	ElseIf nPassos == 4
		nTop := 124
	EndIf
	// oListFita:Move(nTop,328,320,nAltura,.T.)
	nPassos ++
EndIf

oListFita:GoBottom()

nAltura += 35.5

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Paint³ Autor ³ Fernando Godoy        ³ Data ³ 09/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pinta bitmap do produto.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function lj220Paint( cProduto, oFotoProd )
Local aArea := GetArea()

// Caso utiliza foto de produto mostra na tela 

If lUsaFoto
	dbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(cProduto)
		If !Empty(SB1->B1_BITMAP)
			ShowBitMap(oFotoProd,SB1->B1_BITMAP,"SEMFOTO")
		Else
			ShowBitMap(oFotoProd,"SEMFOTO")
		EndIf
	Else
		ShowBitMap(oFotoProd,"LOJAWIN")
	EndIf
	oFotoProd:Refresh(.T.)
EndIf

RestArea(aArea)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MudaBmp  ³ Autor ³ Fernando Godoy        ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera o Bitmap da impressora fiscal.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MudaBmp                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MudaBmp(oFotoImpre,cFotoImp,nVez,oTimerImp)

cFotoImp := "FISCAL" + Str(nVez,1)  // Incrementa um Frame para o Bitmap
IF oFotoImpre == NIL
	Return (.F.)
ENDIF
oFotoImpre:SetBmp(cFotoImp)			// Informa o novo BitMap
oFotoImpre:Refresh() 					// Refresh do Objeto

nVez++

If nVez == 10
	nVez := 1
	cFotoImp := "FISCAL" + Str(nVez,1)
	oFotoImpre:SetBmp(cFotoImp)
	oFotoImpre:Refresh()
	oTimerImp:DeActivate()				// Desativa o Timer.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjExclUlt ³ Autor ³ Fernando Godo         ³ Data ³ 17.02.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exclui o ultimo item.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaLoja                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³26/01/02  ³xxxxxx³Edilson ³Incluida as funcoes LJ220ImpCli e           ³±±
±±³          ³      ³        ³LJ220ImpVen para exibicao dos dados do      ³±±
±±³          ³      ³        ³Cliente no instante da venda.               ³±±
±±³25/04/02  ³xxxxxx³Edilson ³Removida a declaracao para abatimento de    ³±±
±±³          ³      ³        ³desconto no valor base de ICM.              ³±±
±±³10/02/03  ³061918³Edilson ³Implementada a checagem de NF ja emitidas.  ³±±
±±³14/02/03  ³xxxxxx³Edilson ³Implementada o tratamento da excessao fiscal³±±
±±³          ³      ³        ³para o calculo de ICMS.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjExclUlt(oVlrTot,nVlrTot,nItem,nAltura,nPassos,oDlgRapid,nValorUnit,nValorTot)

Local lRet        := .T.
Local lEnd        := .F.

Local nOpcao      := 1
Local nGet        := If(Len(aItensVenda)>0,aItensVenda[Len(aItensVenda),nPosItem],0)
Local nVlrExcl    := 0.00
Local nItemExcl   := 0
Local nConta      := 0 			//Telesp Celular
Local nPos        := 0 
Local nICMSSol    := 0
Local nOpc        := 2
Local nCorBox     := RGB( 17, 31, 206 ) 

Local oDlgExclui
Local oBmpTop
Local oSayTop
Local oGrp1  
Local oLbx
Local oChk
Local oGet
Local cVar   
Local oBmpUp
Local oBmpDown 

If lRet .And. Empty(aItensVenda) 
   Help(2,"LOJA220B01",STR0197)  	//"Não existem itens registrados para se efetuar a exclusão"
	lRet := .F. 	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa a permissão do usuário para excluir itens  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. !LjProfile(5)
	MsgStop( STR0188 )		// "Usuário sem permissão para fazer o cancelamento de itens."
	lRet := .F. 
Endif          

If lRet 

	If lFiscal .and. (Len(aItensVenda) < 2 ) .and. cPaisLoc == "BRA"
		MsgStop(Oemtoansi(STR0189))
		// "Para cancelamento de itens,ha necessidade de no minimo 2 itens impressos"
		Return .T.
	Endif
	
	ActivDesact(.F.)
		
	DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 10,20   
	
	oDlgExclui := MSDIALOG():Create()
	oDlgExclui:cName := "oDlgExclui"
	oDlgExclui:cCaption := "Exclusao de itens" 
	oDlgExclui:nLeft := 0
	oDlgExclui:nTop := 0
	oDlgExclui:nWidth := 400
	oDlgExclui:nHeight := 382
	oDlgExclui:lShowHint := .F.
	oDlgExclui:lCentered := .F.
	
	oBmpTop:= TBITMAP():Create(oDlgExclui)
	oBmpTop:cName := "oBmpTop"
	oBmpTop:cCaption := "oBmpTop"
	oBmpTop:nLeft := 10
	oBmpTop:nTop := 10
	oBmpTop:nWidth := 0
	oBmpTop:nHeight := 0
	oBmpTop:lShowHint := .T.
	oBmpTop:lReadOnly := .F.
	oBmpTop:Align := 0
	oBmpTop:lVisibleControl := .T.
	oBmpTop:cResName := "EXCLITEM" 
	oBmpTop:lStretch := .F.
	oBmpTop:lAutoSize := .T.    
	
	oSayTop:= TSAY():Create(oDlgExclui)
	oSayTop:cName := "oSayTop"
	oSayTop:cCaption := "Exclusao de itens" 
	oSayTop:nLeft := 70
	oSayTop:nTop := 15
	oSayTop:nWidth := 300
	oSayTop:nHeight := 20
	oSayTop:lShowHint := .F.
	oSayTop:lReadOnly := .F.
	oSayTop:Align := 0
	oSayTop:lVisibleControl := .T.
	oSayTop:lWordWrap := .F.                                            
	oSayTop:lTransparent := .F.
	oSayTop:oFont := oFont2 
	oSayTop:nClrText := RGB( 160, 160, 160 )    
	
	
	oGrp1:= TGROUP():Create(oDlgExclui)
	oGrp1:cName := "oGrp1"
	oGrp1:nLeft := 68
	oGrp1:nTop := 40
	oGrp1:nWidth := 320
	oGrp1:nHeight := 5
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.    
	
	// Visualiza‡„o de Itens
	@ 38,6 SAY OemToAnsi(STR0191) SIZE 53, 7 OF oDlgExclui PIXEL //"Visualizaçäo de Itens"
	@ 48,6 LISTBOX oLbx VAR cVar ITEMS aItensTela SIZE 113, 96 OF oDlgExclui PIXEL
	
	// Exclus„o de Itens
	@ 46, 127 TO 85, 192 LABEL Oemtoansi(STR0192) OF oDlgExclui PIXEL COLOR nCorBox //"Exclusäo de Itens"
	//&Ultimo / &Outros
	@ 58, 132 RADIO oChk VAR nOpcao ITEMS Oemtoansi(STR0193),STR0194 SIZE 47, 10 OF oDlgExclui PIXEL ;
				ON CHANGE if(nOpcao=2, ( oBmpUp:Enable(),oBmpDown:Enable(),oGet:Enable() ),;
					( oBmpUp:Disable(),oBmpDown:Disable(),oGet:Disable() ) )	
	
	// &N£mero do Item
	@ 89, 127 TO 114, 192 LABEL Oemtoansi(STR0195) OF oDlgExclui PIXEL COLOR nCorBox //"Número do Item"
	@ 98, 142 MsGet oGet VAR nGet SIZE 25,8 OF oDlgExclui Valid (nGet > 0 .And. nGet <= nItem .And. VerifExcl(nGet,lEnd)) PICTURE "999" PIXEL

	@ 196, 334 BTNBMP oBmpUp   RESNAME "VCUP"   ACTION LjNextItem( @nGet, nItem ) SIZE 15, 10 OF oDlgExclui PIXEL  ADJUST BORDER
	@ 205, 334 BTNBMP oBmpDown RESNAME "VCDOWN" ACTION LjPrevItem( @nGet )        SIZE 15, 10 OF oDlgExclui PIXEL  ADJUST BORDER
	
	oBmpUp:Disable()
	oBmpDown:Disable() 
	oGet:Disable()

	DEFINE SBUTTON FROM 156,128 oButton2 TYPE 1 ENABLE OF oDlgExclui ACTION (nOpc := 1,oDlgExclui:End()) PIXEL
	DEFINE SBUTTON FROM 156,160 oButton3 TYPE 2 ENABLE OF oDlgExclui ACTION (nOpc := 2,oDlgExclui:End()) PIXEL
              
  	ACTIVATE MSDIALOG oDlgExclui CENTERED	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso tenha confirmado a exclusao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 1 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica qual o item eh para excluir  					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcao == 1
			nItemExcl := Len(aItensVenda)
		Else
			If ( nPos := ASCAN( aItensVenda, { |x| x[1] == nGet } ) ) > 0
				nItemExcl := nPos
			EndIf
		Endif
		If nGet > aItensVenda[Len(aItensVenda)][1]
			MsgStop(STR0196)	// 'Deve ser informado um número de item existente.'
		Else
			If lFiscal
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o cancelamento do item 							      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				iRet := IFCancItem( nHdlECF,;
				StrZero(aItensVenda[nItemExcl][1],3,0),;	// numero do item
				aItensVenda[nItemExcl][3],;	// codigo do produto
				aItensVenda[nItemExcl][5],;	// descricao
				Str(aItensVenda[nItemExcl][2],14,3),;	// quantidade
				Str(aItensVenda[nItemExcl][8],14,2),;	// vlr unitario
				Str(aItensVenda[nItemExcl][6],14,2),;	// vlr desconto
				aItensVenda[nItemExcl][22] )
				If L010AskImp(.F.,iRet)
					Return (.F.)
				EndIf
			EndIf
		Endif
	
		// Posiciona o arquivo de produtos para o retorno correto da função LJICMSSol.	
		SB1->(DBSetOrder(1))
		SB1->(MsSeek(aItensVenda[nItemExcl,03]))
		
		nICMSSol   := LJICMSSol(aItensVenda[nItemExcl,04],aItensVenda[nItemExcl,02],aItensVenda[nItemExcl,08])[02]
		nVlrExcl   := aItensVenda[nItemExcl][nPosVlrTot]
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Diminui do valor total o solidario de saida quando na TES indicar que o³
		//³solidario esta agregado ao total da NF (F4_INCSOL = "S")               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrTot	   -= ( aItensVenda[nItemExcl][nPosVlrTot] + IIf(SF4->F4_INCSOL=="1",nICMSSol,0) )
		nacRetICMS -= nICMSSol
	
		//-- Diminui o valor de abatimento do ISS.
		If LJ220AbISS()
			npValISS -= LJ220VlISS(nItemExcl)
		EndIf
	
		Aadd( aItensTela, Oemtoansi(STR0030) + StrZero(aItensVenda[nItemExcl][1],3) +TransForm(nVlrExcl,PesqPict("SL2","L2_VLRITEM") ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui o item da array                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Adel( aItensVenda, nItemExcl )
		Asize( aItensVenda, (Len(aItensVenda) - 1))
		
		If cPaisLoc != "BRA" .And. Len(aItensVenda) > 0
			//Exclui item do aCols
			Adel( aCols , nItemExcl )
			Asize( aCols , (Len(aCols) - 1))                        		
			//Exclui item do aImps                                          
			Adel( aImps , nItemExcl )
			Asize( aImps , (Len(aImps) - 1))                        		
			If Len(aItensVenda) > 0
				nValorUnit 	:= aItensVenda[Len(aItensVenda),nPosVlrUni]
				nValorTot    := aItensVenda[Len(aItensVenda),nPosVlrTot]
			EndIf   
		EndIf
		
		oListFita:SetItems( aItensTela )
		oListFita:GoBottom()
		oListFita:Refresh()
		oVlrTot:Refresh()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Func„o para movimentar o ListBox dos itens ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MoveList( @nPassos, @nAltura )
		
	Else
		lRet := .F. 	
	EndIf 
	
EndIf 	
	
ActivDesact(.T.)

lEnd := .T.

If lRet
	lDescItem := .F.
EndIf

Return lRet    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjNextItem³ Autor ³ Sergio Silveira       ³ Data ³09/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz o proximo item valido de venda                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1 := LjNextItem( ExpN1, ExpN2 )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 -> Item atual / ExpN2 -> Numero de itens              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Conseguiu avancar item                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjNextItem(nGet,nItem)

Local lAchou  := .F. 
Local nNewGet := nGet  

While nNewGet < nItem 

	nNewGet++ 

	If !Empty( AScan( aItensVenda, { |x| x[nPosItem] == nNewGet } ) ) 
		lAchou := .T.
		Exit
	EndIf
	
EndDo 

If lAchou
	nGet := nNewGet 	
EndIf

Return lAchou


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjPrevItem³ Autor ³ Sergio Silveira       ³ Data ³09/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz o item anterior valido de venda                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1 := LjPrevItem( ExpN1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 -> Item atual                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Conseguiu retroceder item                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjPrevItem(nGet)
                       
Local lAchou  := .F. 
Local nNewGet := nGet

While nNewGet > 1 

	nNewGet-- 

	If !Empty( AScan( aItensVenda, { |x| x[nPosItem] == nNewGet } ) ) 
		lAchou := .T.
		Exit
	EndIf
	
EndDo 

If lAchou
	nGet := nNewGet 	
EndIf

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ChangeImp ³ Autor ³ Fernando Godoy        ³ Data ³ 23/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativa o Timer para mudar Bitmap da impressora.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChangeImp                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ChangeImp(oTimerImp)

oTimerImp:Activate()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FinalizaVe³ Autor ³ Sergio Silveira       ³ Data ³ 11/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tratamento do encerramento da venda                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³True ou False                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinalizaVenda(cCaixa,cOrcam,cNumSX8,cProduto,cDescrProd,;
		cTmpProd,nVlrUnit,nQuant,nTmpQuant,nDescItem,nVlrTot,nPreco,;
		nVlrTotItem,nAltura,nItem,nPerDesItem,oCaixa,oOrcam,oProduto,;
		oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,oTmpProd,;
		oTmpQuant,oX,oSimb1,oSimb2,oSimb3,nPassos,oDlgRapid, oFotoProd, nKey,;
		oCbx,cMoeda,lTeclouF4,lTeclouF5,lTeclouF6,lTeclouF7,lTeclouF8,;
		lTeclouF9,lTeclouF2,lTeclouF11,lTeclouF12,nSaveSx8)
		
Local aTroco     	:= {}
Local lRet		  	:= .T.

Private lInfCheq 	:= GetMV("MV_INFCHEQ")

If Empty(aItensTela) .Or. Empty(aItensVenda)
	// N„o foram especificados itens para a Venda. Aten‡Æo
	MsgStop(OemToAnsi(STR0017),OemtoAnsi(STR0018))
	lRet := .F.
EndIf

nValorBase := nVlrTot

If lRet
	While .T.
		lRetJanela := DefinForma(nVlrTot, oVlrTot,oProduto,oQuant,oDescrProd,oVlrUnit,;
				oVlrTotItem,oX,oSimb1,oSimb2,oSimb3,oDlgRapid,oTmpProd,@cOrcam,@cCaixa,;
				@cNumSx8,@cProduto,@cDescrProd,@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,;
				@nDescItem,@nVlrtot,@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,;
				oCaixa,oOrcam,oTmpQuant,@nPassos,oFotoProd,@aTroco,@lTeclouF4,@lTeclouF5,;
				@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)
				
		If lRetJanela
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desativa todas as teclas de funcao especificas da venda ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ActivDesact(.T.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama a funcao de gravacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			lGravou := LjGrava(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
					@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
					@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
					oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
					oTmpProd,oTmpQuant,aTroco,nSaveSx8)
					
			If lGravou          
			
				Lj220Imp()                
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reinicializa os dados para uma nova venda               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
					@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
					@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
					oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
					oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
					@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)
				
				If (nOrdProd < nOrdQtd)
					SetFocus(oTmpProd:hWnd)
				Else
					SetFocus(oTmpQuant:hWnd)
				EndIf
				Exit

			//HOMOLOGACAO: LIMPAR A TELA EM CASO DE CANCELAMENTO DE CUPOM FISCAL
			ElseIf !lGravou .And. lCancelado

				Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
						@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nVlrTot,;
						@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
						oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
						oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
						@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)
				
				If (nOrdProd < nOrdQtd)
					SetFocus(oTmpProd:hWnd)
				Else
					SetFocus(oTmpQuant:hWnd)
				EndIf
				Exit
			
			Else

				Loop
				If __lSX8
					//While (GetSX8Len() > nSaveSx8)
						RollBackSx8()
					//EndDo
				EndIf

			EndIF
		Else
			lRet := .F.
			Exit
		EndIf
	EndDo 
Else
	lRet := .F.
EndIf      


lTefOk 	 := .F.
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DefinForma³ Autor ³ Sergio / Daniel       ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Janela de negociacao. Aqui sao definidas as condicoes,      ³±±
±±³          ³formas de pagamento e os descontos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DefinForma                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - Continua o Fechamento da Venda ".T." ou n„o ".F."   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FIRST - LOJA                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Autor     ³    Alteracoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³           ³                                                ³±±
±±³          ³           ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   

Function DefinForma(nVlrTot,;
							oVlrTot,;
							oProduto,;
							oQuant,;
							oDescrProd,;
							oVlrUnit,;
							oVlrTotItem,;
							oX,;
							oSimb1,;
							oSimb2,;
							oSimb3,;
							oDlgRapid,;
							oTmpProd,;
							cOrcam,;
							cCaixa,;
							cNumSx8,;
							cProduto,;
							cDescrProd,;
							cTmpProd,;
							nVlrUnit,;
							nQuant,;
							nTmpQuant,;
							nDescItem,;
							nValorTot,;
							nPreco,;
							nVlrTotItem,;
							nAltura,;
							nItem,;
							nPerDesItem,;
							oCaixa,;
							oOrcam,;
							oTmpQuant,;
							nPassos,;
							oFotoProd,;
							aTroco,;
							lTeclouF4,;
							lTeclouF5,;
							lTeclouF6,;
							lTeclouF7,;
							lTeclouF8,;
							lTeclouF9,;
							lTeclouF2,;
							lTeclouF11,;
							lTeclouF12,;
							nSaveSx8)


Local aCheques 	:= {}
Local aCondicoes	:= LjCondPag()
Local aTempCond	:= Aclone(aCondicoes)
Local aDadosCh 	:= {}
Local aItens      := {}
Local aTEfCh		:= {}  //tef
Local aTefCD		:= {}  //tef
Local aTefCC		:= {}  //tef
Local aDesc 		:= {}
 
Local bOk 

Local cItemForma	:= AllTrim(GetMv("MV_FORMPAD"))
Local cItemCond	:= LjItemCond(aCondicoes)
Local cRetorno    := "" 
Local cStrCupom   := STR0011 // "&Cupom de Controle"

Local lGetCheque	:= .F.
Local lRet        := .F.
Local lCheckBox	:= .F.
Local lVoltouCh	:= .F.
Local lDinheiro	:= .F.
Local lNegociada	:= .F.
Local lAvalia		:= .T.
Local lAltMoeda   := .F.
Local lUsaDisplay := .F.
Local lUsaTef     := .F.
Local lFiscal     := .T.

Local nTotal		:= ( nVlrTot - npValISS )
Local nTmpJuros	:= 0
Local nCh			:= 1
Local nDesPerTot	:= if((GetMV("MV_CONFCLI") == "S"),SA1->A1_DESC,00.00)
Local nDescTotal	:= if((GetMV("MV_CONFCLI") == "S"),( ( nVlrTot - npValISS ) * SA1->A1_DESC ) / 100,0.00)
Local nTotVenda   := ( nVlrTot - npValISS )
Local nBackMoeda  := nMoedaCor
Local nTotPgto    := 0
Local nI          := 1 
Local nLoop       := 0

Local oCheckBox  
Local oCheckImpr
Local oDlgFecha
Local oListCond
Local oButton2
Local oButton3
Local oDescTotal
Local oTotal
Local oCheck
Local oFntFecha
Local oFntFecha1
Local oFntFecha2
Local oFntFecha3
Local oFntFecha4
Local oFntFecha5
Local oDesPerTot

If lUsaDisplay
	MsgDisplay(6,{nVlrTot})
EndIf

nCheck := IIf(lFiscal,1,2)
aPgtos := {}

aItens := {}   
MonFormPag( @aItens, 2 )  
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa o Array aParcelas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParcelas := {}
nEntrada  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita alguns objetos p/ melhor visualizacao da tela de fechamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oProduto:Disable()
oQuant:Disable()
oDescrProd:Disable()
oVlrUnit:Disable()
oVlrTot:Disable()
oVlrTotItem:Disable()
oX:Disable()
oSimb1:Disable()
oSimb2:Disable()
oSimb3:Disable()

oProduto:Refresh()
oQuant:Refresh()
oDescrProd:Refresh()
oVlrUnit:Refresh()
oVlrTot:Refresh()
oVlrTotItem:Refresh()
oX:Refresh()
oSimb1:Refresh()
oSimb2:Refresh()
oSimb3:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desativa teclas de funcao tempor rimente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ActivDesact(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "ARIAL"        SIZE 19,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "ARIAL"        SIZE 7,16
DEFINE FONT oFntFecha2 NAME "ARIAL"        SIZE 11.5,22 BOLD
DEFINE FONT oFntFecha3 NAME "ARIAL" BOLD
DEFINE FONT oFntFecha4 NAME "Courier New"  SIZE 6,0
DEFINE FONT oFntFecha5 NAME "ARIAL"        SIZE 6,15 BOLD

While .T.
	DEFINE MSDIALOG oDlgFecha FROM 0,0 TO 296,700 TITLE OemtoAnsi(STR0019) PIXEL OF oDlgRapid	// "Fechamento da Venda"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Titulo da janela                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 15,30   
	
	@ 02, 05 BITMAP oBmp1 RESNAME "FINALIZA" SIZE 55,45 OF oDlgFecha PIXEL NOBORDER 
	
	@ 22, 38 TO 22, 251 OF oDlgFecha PIXEL       
	
	@ 04, 37 SAY OemtoAnsi(STR0019) of oDlgFecha COLOR RGB( 160, 160, 160 ) FONT oFont2 PIXEL SIZE 300,20
	
	bOk := {|| (lRet := .T., If(LjValAdm() .And. lj010ComVl(nTotal, nTotalAcrs, 0),oDlgFecha:End(),(.F.,lRet:=.F.))) }
	
	// Botoes para confirmacao - colocados aqui para que o foco apareca neles
	DEFINE SBUTTON FROM 131, 282 oButton2 TYPE 1 ENABLE OF oDlgFecha ACTION Eval( bOk ) PIXEL
	
	DEFINE SBUTTON FROM 131, 318 oButton3 TYPE 2 ENABLE OF oDlgFecha ACTION (lRet := .F.,oDlgFecha:End()) PIXEL

	                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Browse ( Lista ) das condicoes de pagamento                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@  30,  5 SAY STR0043 of oDlgFecha PIXEL 
	
	oListCond := TWBrowse():New( 40, 5, 120,75,,{ STR0198, STR0199 },,oDlgFecha,,,,,,,,,,,,.F.,,.T.,,.F.,,,) 
	                                     
	oListCond:SetArray(aCondicoes)
	oListCond:bLine   := { || { aCondicoes[oListCond:nAT,1], aCondicoes[oListCond:nAT,2] } }
	
	oListCond:bChange := { || 	lDescCond:= .T. , cItemCond := aCondicoes[oListCond:nAt,1], ;
					CalcCond( cItemCond, @nTotal, @nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot, oTotal, nVlrTot, "" ),;
					cItemForma := if(!Empty(SE6->E6_CODFORM),SE6->E6_CODFORM,If(!Empty(GetMv("MV_FORMPAD")),GetMv("MV_FORMPAD"),LjCodForma("DINH")))}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Browse ( Lista ) das parcelas e formas de pagamento              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 30,130 SAY STR0042 of oDlgFecha PIXEL 
	
	oPgtos := TWBrowse():New( 40, 130, 120,75,,{ STR0005, STR0006, STR0007 },,oDlgFecha,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  
	
   oPgtos:bLDblClick := { || lj220din(aItens,nTotal,oFntFecha,nEntrada,nFinanciado,oDlgFecha,@lNegociada,nVlrTot) }
	oPgtos:SetArray(aPgtos)
	oPgtos:bLine   := { || { aPgtos[oPgtos:nAt,1], Transform(aPgtos[oPgtos:nAt,2],"@E 999,999,999.99"),LjDescForm(aPgtos[ oPgtos:nAt,3 ] ) } }

	If cPaisLoc <> "BRA"
		ADD COLUMN TO oPgtos HEADER STR0023 OEM DATA {|| aPgtos[oPgtos:nAt,13] } ALIGN LEFT SIZE 100 PIXELS
	EndIf	
	 
	oPgtos:cToolTip := STR0008 // "Duplo clique para alterar a parcela"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valor total                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 118, 66 SAY oSayTot PROMPT STR0003 OF oDlgFecha PIXEL // "Total a Pagar final"		
	@ 124, 66 TO 124, 250 LABEL "" OF oDlgFecha PIXEL
	
	@ 129, 112 SAY oTotal PROMPT Transform(nTotal,PesqPict("SL1","L1_VLRTOT",17,nMoedaCor)) SIZE 141, 21 OF oDlgFecha PIXEL RIGHT COLOR CLR_HRED FONT oFntFecha

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Descontos                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 	28, 260 SAY STR0002 OF oDlgFecha PIXEL // "Descontos"	
	@  34, 260 TO 34, 347 OF oDlgFecha PIXEL // "Descontos"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desconto em valor                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	
	@ 37, 260 SAY STR0044 OF oDlgFecha PIXEL
	
	@ 47, 260 MSGET oDescTotal VAR nDescTotal SIZE 46, 10 OF oDlgFecha;
					PICTURE "@E 999,999.99" PIXEL;
					VALID LjMsgVal(nDescTotal,.T.).And. (if( ValDesconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
					oDesPerTot, oDescTotal, "V"), if( !lNegociada,CalcCond( cItemCond,;
					@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,;
					oTotal, nVlrTot, "DESCONTO" ),),.F.) )
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desconto em percentual                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                    
	@ 37, 310 SAY STR0045 OF oDlgFecha PIXEL

	@ 47, 310 MSGET oDesPerTot VAR nDesPerTot SIZE 35, 10 OF oDlgFecha;
					PICTURE "@E 99.99" PIXEL ;
					VALID LjMsgVal(nDesPerTot,.T.).And.;
					If (ValDesconto(@nDescTotal, @nVlrTot, oTotal, @nTotal,@nDesPerTot,;
					oDesPerTot, oDescTotal, "P"), if( !lNegociada,CalcCond( cItemCond,;
					@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,;
					oTotal, nVlrTot, "DESCONTO" ),),.F.) WHEN nDescTotal == 0 


	                               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@  62, 260 SAY STR0004 OF oDlgFecha PIXEL // "Total a Pagar final"		
	@  68, 260 TO 68, 347 OF oDlgFecha PIXEL
	           
	If lFiscal // Impressora Fiscal nao exibira a opcao Nao Imprimir
		
		lCheck := .T. 
		@ 72 , 260 CHECKBOX oCheck VAR lCheck PROMPT OemtoAnsi(STR0010) SIZE 65,10 OF oDlgFecha PIXEL
		oCheck:Disable() 
		
	Else 
		// &Nota Fiscal / Cupom &Fiscal / &Cupom de Controle / Não Imprimir
		@ 72 , 260 RADIO oCheck VAR nCheck ITEMS STR0009,STR0010,cStrCupom,STR0022 SIZE 68,10 OF oDlgFecha PIXEL
	Endif         

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime cheques                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 115, 260 CHECKBOX oCheckBox VAR lCheckBox PROMPT OemToansi(STR0012) SIZE 55,8 OF oDlgFecha PIXEL
	
	lUsaCH  := .F.
	if !lUsaCH
		oCheckBox:Disable()
	endif
	oCheckBox:oFont := oDlgFecha:oFont

	IF lAvalia
		ACTIVATE MSDIALOG oDlgFecha ON INIT ( LJ220INICND(lFiscal,oCheck,@nDescTotal,nVlrTot,oTotal,@nTotal,@nDesPerTot,oDesPerTot, oDescTotal,lNegociada,@cItemCond,@nTmpJuros), Eval(oListCond:bChange) ) CENTERED
	Else
		ACTIVATE MSDIALOG oDlgFecha ON INIT ( Eval(oListCond:bChange) ) CENTERED
	Endif
	
	
	If lFiscal // Impressora Fiscal nao exibira a opcao Nao Imprimir
		If !GetMv("MV_FISNOTA")
			nCheck := 2
		EndIf	  
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aParcelas (ARRAY com as formas e parcelas de pagto)³
	//³ 1 -	Data de Pagamento                             ³
	//³ 2 -	Valor 										          ³
	//³ 3 -	Codigo da Forma de Pagamento                  ³
	//³ 4 -	Codigo da Administradora                      ³
	//³ 5 -	Numero do Cartao / Cheque                     ³
	//³ 6 -	Agencia	- Cheque                             ³
	//³ 7 -	Conta 	- Cheque                             ³
	//³ 8 -	Rg 		- Cheque                             ³
	//³ 9 -	Telefone - Cheque                             ³
	//³10 -	Cheque Terceiro                               ³
	//³11 -	Moeda                                         ³
	//³12 -	Compensacao                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lRet
		ActivDesact(.F.)
		lCheck	  := lCheckBox 																		  // Atribui para a Var lCheck
		If cPaisLoc <> "BRA" .And. lAltMoeda //nTotal deve conter o valor da venda na moeda da fatura e nao do titulo(caso sejam diferentes)
			nTotal := nTotVenda
		EndIf
		nValorBase := nTotal 																			  // Atribui para o total real da venda.
		If cPaisLoc == "BRA"
			If nTotal < ( nVlrTot - npValISS )
				nTotalDesc:=Abs(nTotal- ( nVlrtot - npValISS ))
			EndIf																			  // Atribui para o total real da venda.
		Else
			If aDadosJur[9] > 0
				nTotalDesc:= aDadosJur[5]+aDadosJur[9]
				nVlrTot   := nTotal
			EndIf
		EndIf
		// O percentual de desconto a sera o mesmo digitado no campo, nao sera mais recalculado aqui
		// nTotalPerD := Round((100 - ((nTotal*100)/(nTotal+nDesconto+nDescTotal))),2)   // Atribui para a Var de Percent. de Descon.
		cCondicao  := cItemCond 																		  // Atribui para a Var cCondicao
		cFormaPg   := cItemForma
		nJuros     := nTmpJuros
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aParcelas  := aClone(aPgtos)
		nParcelas  := Len(aPgtos)
		lGetCheque := .F.
		nEntrada   := 0
		lDinheiro  := .F.
		lVoltouCh  := .F.
		nDinheiro  := 0
		nOutros	  := 0
		nConvenio  := 0
		nCartao	  := 0
		nFinanciado:= 0
		nVales	  := 0
		nValorDebi:= 0
		cFormaPg := aParcelas[1][3]
		For nLoop := 1 to Len(aParcelas)
			If LjIsForma( aParcelas[nLoop][3], "CHEQ" ) // Cheques 
				If !lGetCheque
					lGetCheque := .T.
					For nI := 1 to Len(aParcelas)
						If Alltrim(aParcelas[nI][3]) == cSimbCheq
							Aadd( aCheques, { aParcelas[nI][1],aParcelas[nI][2],;
							aParcelas[nI][3],aParcelas[nI][4],aParcelas[nI][5],;
							aParcelas[nI][6],aParcelas[nI][7],aParcelas[nI][8],;
							aParcelas[nI][9],aParcelas[nI][12] } )
						EndIf
					Next
					
					If lInfCheq
						aDadosCh   := Lj220GetCh(oDlgRapid,cOrcam,aCheques)
						
						If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
							aParcelas  := {}
							nCheques   := 0
							nParcelas  := 1
							nValorBase := 0
							nTotalDesc := 0
							cCondicao  := ""
							cFormaPg   := ""
							aCheques   := {}
							lRet := .F.
							lVoltouCh := .T.	// Controla a volta para atela anterior
							Exit
						EndIf
						
						nCh := 1
						
						For nI := 1 to Len(aParcelas)
							If aParcelas[nI][3] <> cSimbCheq
								Loop
							EndIf
							aParcelas[nI][4] := aDadosCh[nCh][2]	// Repassa o aParcelas
							aParcelas[nI][5] := aDadosCh[nCh][3]	// com os dados do cheque.
							aParcelas[nI][6] := aDadosCh[nCh][4]
							aParcelas[nI][7] := aDadosCh[nCh][5]
							aParcelas[nI][8] := aDadosCh[nCh][6]
							aParcelas[nI][9] := aDadosCh[nCh][7]
							aParcelas[nI][12] := aDadosCh[nCh][9]
							nCh ++
						Next nI
					EndIf
				EndIf
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nCheques += aParcelas[nLoop][2]
				Else
					nCheques += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
				aAdd(aTefCH,aParcelas[nLoop])
			ElseIf LjIsForma( aParcelas[nLoop][3], "CCRD" ) // CARTAO DE CREDITO 
				cFormaPg := "CC"
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nCartao += aParcelas[nLoop][2]
				Else
					nCartao += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
				aAdd(aTefCC,aParcelas[nLoop])
			ElseIf LjIsForma( aParcelas[nLoop][3], "CONV" ) // CONVENIO 
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nConvenio += aParcelas[nLoop][2]
				Else
					nConvenio += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
			ElseIf LjIsForma( aParcelas[nLoop][3], "VALE" ) // VALES 
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nVales += aParcelas[nLoop][2]
				Else
					nVales += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
			ElseIf IsMoney(aParcelas[nLoop,3]) // DINHEIRO 
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nDinheiro += aParcelas[nLoop][2]
				Else
					nDinheiro += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
				lDinheiro := .T.
			ElseIf LjIsForma( aParcelas[nLoop][3], "FINA" )
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nFinanciado += aParcelas[nLoop][2]
				Else
					nFinanciado += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
			ElseIf LjIsForma( aParcelas[nLoop][3], "CDEB" ) // CARTAO DE DEBITO 
				cFormaPg := "CD"
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nValorDebi += aParcelas[nLoop][2]
				Else
					nValorDebi += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
				aAdd(aTefCD,aParcelas[nLoop])
			Else
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nOutros += aParcelas[nLoop][2]
				Else
					nOutros += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				Endif
			EndIf
			If aParcelas[nLoop][1] == dDatabase
				If cPaisLoc == "BRA" .or. aParcelas[nLoop][11] == nMoedaCor
					nEntrada += aParcelas[nLoop][2]
				Else
					nEntrada += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
				EndIf
			EndIf
			
		Next nLoop
		nTotPgto := nDinheiro+nCheques+nCartao+nConvenio+nVales+nFinanciado+nValorDebi+nOutros+nTotalDesc
		If nTotPgto >0
			If nTotPgto < Round(( nVlrTot - npValISS ),nDecimais)
				MsgStop(STR0021) //"A soma do valor de parcelas e menor que o valor total da venda."
				lRet := .F.
				Loop
			EndIf
		EndIf			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se escolheu voltar na getcheques ³
		//³ retornar a tela anterior						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVoltouCh
			lRet := .F.
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If (lDinheiro .Or. nVales>0)               
		
			nTroco  := 0 
			lRet := GetTroco( oDlgRapid,lDinheiro, @nTroco )
			
			If !lRet
				If lDinheiro
					nDinheiro := 0
				Else
					nVales := 0
				EndIf

				cRetorno := ' '
				
				If IFStatus( nHdlECF,'5',@cRetorno ) == 0	// Verifica se tem cupom aberto.
					Lj220ReInit(@cCaixa,@cOrcam,@cNumSX8,@cProduto,@cDescrProd,;
					@cTmpProd,@nVlrUnit,@nQuant,@nTmpQuant,@nDescItem,@nValorTot,;
					@nPreco,@nVlrTotItem,@nAltura,@nItem,@nPerDesItem,oCaixa,;
					oOrcam,oProduto,oDescrProd,oQuant,oVlrTot,oVlrUnit,oVlrTotItem,;
					oTmpProd,oTmpQuant,@nPassos,oFotoProd,@lTeclouF4,@lTeclouF5,;
					@lTeclouF6,@lTeclouF7,@lTeclouF8,@lTeclouF9,@lTeclouF2,@lTeclouF11,@lTeclouF12,nSaveSx8)
					exit
				endif
				//Como existe desconto financeiro eh necessario
				//voltar o valor original...
				If (cPaisLoc <> "BRA") .And. (aDadosJur[9] > 0)
					nTotVenda  := aDadosJur[2]
                            	nVlrTot    := aDadosJur[2]
                            	nTotal     := aDadosJur[2]
                            	nValorBase := aDadosJur[2]
                            	nDesPerTot := aDadosJur[5]
                            	nDescTotal := aDadosJur[8]
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Retorna a janela de negociacao                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Loop
			EndIf
			
		EndIf
		
		//HOMOLOGACAO
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apos ser realizado a impressao do cupom TEF, eh gerado um  |
		//³ arquivo para a sua reimpressao, exceto VISANET. Este       |
		//³ arquivo deve ser apagado sempre que iniciar uma nova venda |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		L010DelImp()
            //Alteração do local pq nao pode haver inteface de tela antes da confirmação da transação TEF, loja010t('I'...
		
		Exit
	Else
		ActivDesact(.T.)
		Exit
	EndIf
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita novamente os objetos da venda  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oProduto:Enable()
oQuant:Enable()
oDescrProd:Enable()
oVlrUnit:Enable()
oVlrTot:Enable()
oVlrTotItem:Enable()
oX:Enable()
oSimb1:Enable()
oSimb2:Enable()
oSimb3:Enable()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refresh dos dados na tela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

oProduto:Refresh()
oQuant:Refresh()
oDescrProd:Refresh()
oVlrUnit:Refresh()
oVlrTot:Refresh()
oVlrTotItem:Refresh()
oX:Refresh()
oSimb1:Refresh()
oSimb2:Refresh()
oSimb3:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o Array aCondicoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCondicoes := Aclone(aTempCond)
If cPaisLoc <> "BRA"
	nMoedaCor   := nBackMoeda
EndIf

otmpProd:Refresh()
otmpProd:SetFocus()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³l220RestQu³ Autor ³ Fernando Godoy        ³ Data ³ 21/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Restaura o valor 1.00 para a quantidade.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function l220RestQua(oTmpQuant,nTmpQuant,nQuant)

nTmpQuant := if(nQuant<>Nil,nQuant,1)
oTmpQuant:Refresh()   

If (nOrdProd < nOrdQtd)
	oTmpQuant:Disable()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjCondPag ³ Autor ³ Sergio Silveira       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta Array com as condi‡”es de pagamento.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpU1 := LjCondPag( ExpL1 )                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 := .T. -> Indica se existe cadast. / .F. -> Ret.Array ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpU1 -> array com as condi‡”es cadastradas ou indica se    ³±±
±±³          ³existem condicoes cadastradas                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³FIRST LOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LjCondPag( lCheck )

Local uRetorno := NIL     

DEFAULT lCheck := .F. 

SE6->( dbSetOrder( 1 ) ) 
SE6->( dbGotop() )       

If lCheck           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a tabela esta preenchida     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	uRetorno := !SE6->( Eof() ) 
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega com as condi‡”es gravadas no SE6 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	uRetorno := {} 

	While !SE6->( Eof() ) 
		AAdd( uRetorno, { SE6->E6_CODCND, SE6->E6_DESCRI } )
		SE6->( dbSkip() ) 
	EndDo
EndIf 	
	
Return uRetorno 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ljItemCond³ Autor ³ Fernando Godoy        ³ Data ³ 03/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Condicao de pagamento padrao caso exista.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpA1 - Array contendo as Condicoes de pagtos cadastradas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja Windows                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjItemCond(aCondicoes)

Local cCond := GetMV("MV_CONDPAD")
Local nI 	:= 0
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Condicao de pagamento do cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cConfCli == "S")
	cCond := SA1->A1_COND
EndIf

If !Empty(cCond) .And. Len(aCondicoes) > 0
	For nI := 1 to Len(aCondicoes)
		If (cCond == AllTrim(aCondicoes[nI,1]))
			cCond := aCondicoes[nI,1]
			Exit
		EndIf
	Next nI
Else
	If Len(aCondicoes) > 0
		cCond := aCondicoes[1,1]
	Else
		Help(2,"NOCONDCAD",STR0208) //"Não há uma condição selecionada."
		cCond := ""
	EndIf
EndIf

Return cCond

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ActiveDesa³ Autor ³ Fernando Godoy        ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Desativa ou ativa todas as teclas F5 a F12 temporariamente  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExL1 - Ativar .T. ou Desativar .F.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ActivDesact(lAtiva)

If lAtiva
	lTabela    := .T.  // F4
	lFinaliza  := .T.  // F5
	lDescItem  := .T.  // F6
	//lEditaList := .F.  // F7
	lQuant     := .T.  // F8
	lExclui    := .T.  // F9
	lCliente   := .T.  // F11
	lVendedor  := .T.  // F12
Else
	lTabela    := .F.  // F4
	lFinaliza  := .F.  // F5
	lDescItem  := .F.  // F6
	//lEditaList := .F.  // F7
	
	If (nOrdProd < nOrdQtd)
		lQuant := .F.   // F8
	Else
		lQuant := .T.
	EndIf
	
	lExclui	  := .F.  // F9
	lCliente   := .F.  // F11
	lVendedor  := .F.  // F12
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220IniCnd³ Autor ³Luis Marcelo Kotaki    ³ Data ³16/08/99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tela de calculo da condi‡„o negociada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGLOJA - Venda Rapida                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function lj220inicnd(LfISCAL,OcHECK,NdESCtOTAL,NvLRtOT,OtOTAL,NtOTAL,NdESpERtOT,;
oDesPerTot, oDescTotal,lNegociada,cItemCond,nTmpJuros)

If !lFiscal
   oCheck:Enable(1)
   oCheck:Disable(2)
   oCheck:Enable(3)  
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Toda venda deve ser impressa. Caso ocorra ³
   //³ algum erro na impressao, deve anular a NF ³
   //³ e emitir outro doc. - Loc. Guatemala      ³   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
   If cPaisLoc == "GUA"
      oCheck:Disable(4)      
   EndIf   
Elseif cPaisLoc <> "BRA"
    oCheck:Disable(2)
Endif
oCheck:Refresh()

If ValDesconto(@nDescTotal,@nVlrTot,oTotal,@nTotal,@nDesPerTot,oDesPerTot,oDescTotal,"",.T.)
	If !lNegociada
		CalcCond( @cItemCond,@nTotal,@nTmpJuros, @nDescTotal,@nDesPerTot, oDescTotal, oDesPerTot,oTotal, nVlrTot)
	Else
		Return(.F.)
	Endif
Endif

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValDescont³ Autor ³ Sergio Silveira       ³ Data ³ 15/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida desconto no total da venda.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ValDescont                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValDesconto(nDescTotal, nVlrTot, oTotal, nTotal,nDesPerTot,oDesPerTot,oDescTotal,cTipo,lNProfile)


Local cFormDesc  := GetMV("MV_LJFORMD")

Local lArreFat   := (GetMv("MV_ARREFAT") == "S")
Local lRet       := .T. 

Local nI         := 0
Local nTotQtd    := 0    

DEFAULT lNProfile := .F. 


For nI := 1 To Len(aItensVenda)
	nTotQtd += aItensVenda[nI,nPosQuant]
Next nI

If Upper(cTipo) == "V"

	If lArreFat
		nDesPerTot := Round(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	Else
		nDesPerTot := NoRound(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	EndIf
ElseIf Upper(cTipo) == "P"
	If lArreFat
		nDescTotal := Round(((nDesPerTot * nVlrTot) /100),nDecimais)
	Else
		nDescTotal := NoRound(((nDesPerTot * nVlrTot) /100),nDecimais)
	EndIf
EndIf

If lRet
	If nDescTotal > nVlrTot-(0.01*nTotQtd)
		nDescTotal := nVlrTot - (0.01*nTotQtd)
	EndIf

	If lArreFat
		nDesPerTot := Round(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	Else
		nDesPerTot := NoRound(( nDescTotal * 100 ) / nVlrTot ,nDecimais)
	EndIf
Endif 

// Valida o Acesso do caixa 

cCodSup := "" 

lRet := lNProfile .Or. LjProfile( 8, @cCodSup, .T. ) 

If lRet  

	If cCodSup == "ADMINISTRADOR" 
	
		// Se for administrador, autoriza qualquer desconto 
	
		lRet := .T. 
		
	Else 
	
		If Empty( cCodSup ) 	
			cCodSup := NIL
		EndIf 

		If cFormDesc == "1"
		
			// Valida o desconto por valor ou por percentual 
		
			If Upper(cTipo) == "V"
		
				If nDescTotal > 0 .And. nDescTotal > LjGetProfile( "DESCVAL", cCodSup )						// Validacao do desconto em $
					// Valor do desconto nao permitido para o caixa atual / Desconto nao autorizado
					MsgStop( STR0089 , STR0090 )
					lRet:=.F.                                           		
				EndIf                                                   

			ElseIf Upper(cTipo) == "P"	
		
				If nDesPerTot > 0 .And. nDesPerTot > LjGetProfile( "DESCPER", cCodSup )    //  Critica do Desconto em % do caixa atual
					// Valor do desconto nao permitido para o caixa atual / Desconto nao autorizado
					MsgStop(  STR0089 , STR0090  )
					lRet:=.F.
				EndIf       
			EndIf 	
				
		Else
		
			// Valida ambos 
			
			If nDesPerTot > 0 .And. nDescTotal > 0 
				If ( nDesPerTot > LjGetProfile( "DESCPER", cCodSup ) .Or. ( nDescTotal > LjGetProfile( "DESCVAL", cCodSup ) ) ) 
					// Valor do desconto nao permitido para o caixa atual / Desconto nao autorizado
					MsgStop( STR0089, STR0090 )
					lRet:=.F.
				EndIf
			EndIf   
						
		EndIf         
		
	EndIf 
	
EndIf 

		
nTotal := nVlrTot
If lRet
	nTotal      -= nDescTotal
	lDescCond	:= .F.
Else
	nDescTotal	:= 0
	nDesPerTot	:= 0
	nTotal		:= nVlrTot
	nDesconto	:= 0
	lDescCond	:= .T.
EndIf

If oDesperTot != nil
	oDesPerTot:Refresh()
Endif
IF oDescTotal != nil
	oDescTotal:Refresh()
Endif
IF oTotal !=nil
	oTotal:Refresh()
Endif

nDescLog := nDescTotal // Desconto utilizado no Log de Monitoramento
nTotalPerD := nDesPerTot
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³IsMoney	³ Autor ³ Sergio Silveira       ³ Data ³13/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a forma de pagamento e dinheiro                ³±±
±±³			 ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := IsMoney(ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Forma de pagamento                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IsMoney(cForma)

Local lRet  := .T.
   
lRet := LjIsForma( cForma, "DINH" ) 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetNewPar    ³Autor ³ Wagner Xavier        ³Data³ 01/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Le um parametro ou assume um valor default (cRet)          ³±±
±±³          ³ Pode ser utlizado para ler um determinado parametro ou     ³±±
±±³          ³ assumir um valor preferencial quando da n„o existˆncia do  ³±±
±±³          ³ parametro em quest„o.                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetNewPar( cVar , cRet , cFil )
Return( GetMv( cVar , .F. , cRet , cFil ) )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³lj010DtPag³ Autor ³ Pilar S. Albaladejo   ³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se parcelas correspondem ao tipo de pagamento 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function Lj010DtPag(cComboPag,nParcela,aItens,dDataForm,lCheckPag)

Local lRet   := .T.
Local cForma := ""
Local nEl    := Ascan( aItens, { |x| x[1] = cComboPag } )

cForma := aItens[nEl][2]

If 	(IsMoney(cForma) .And. nParcela != 1 .And. IIf(cPaisLoc == "BRA",.T.,dDataForm > dDataBase)) .Or.;
	(IsMoney(cForma) .And. dDataForm > dDataBase .And. nParcela == 1)
	Help( 2, "LJNODINHEI", "A forma de pagamento DINHEIRO so pode ser utilizada para pagamentos a vista" )
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj010DinV ³ Autor ³ Adriano Sacomani      ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se a tela pode ou nÆo ser fechada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj010DinV(nValor,lOk,oDlgLojaPag,cComboPag,dDataForm)
Local lRet:=.T.

IF lRet
	lOk:=.T.
	oDlgLojaPag:End()
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj010Fill ³ Autor ³ Pilar S Albaladejo    ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche matriz de pagamentos com a forma escolhida        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj010Fill(oComboPag,cComboPag,aItens,dDataForm,;
		lCheckPag, nValor, nEntrada, oEntrada,;
		nFinanciado, oFinanciado,cNomeMoeda,aTmpPgtos,nTipoJur,nValFat)
                
Local cSimb

Local lRecalc   := .T.

// REVISAR 
// Local lUsaTroco := (GetNewPar("MV_LJTROCO",.F.) .And. cPaisLoc == "BRA")  // Determina se usa troco para diversas formas de pagamento
Local lUsaTroco := .F. 
Local lSintVisu := If(Alltrim(Upper(FunName()))=="FRTA010" .And. SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.)

Local nEl       := Ascan( aItens, { |x| x[1] = cComboPag } )
Local nI
Local i
Local nValTot
Local nValDif
Local nValPar
Local nValTPed
Local nPosMoeda := 0
Local nTmpEntr  := 0
Local nTmpFinan := 0
Local nValTaxa
Local nDivisor1
Local nParcelas
Local nTmpJuros
Local nMoedaParc
Local nDecs     := MsDecimais(Alltrim(str(nMoedaCor)))
Local nValParc  := 0
Local nValNCC   := 0
Local nTrocoTot := 0
Local nPosObj   := If(lSintVisu .And. Type("oPgtosAna")=="O",oPgtosAna:nAt,oPgtos:nAt)

If lVendaRapida
	nPosMoeda := 11
Else
	nPosMoeda := 4
EndIf

// Calcula o Total do Pedido
nValTPed := 0
For i := 1 To Len(aPgtos)
	If cPaisLoc == "BRA"
		nValTPed := nValTPed + aPgtos[i][2]
	Else
		nValTPed := nValTPed + xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
	EndIf
Next i

If cPaisLoc != "BRA"
	For i :=	1 To MoedFin()
		If(!(Empty(GetMv("MV_MOEDA"+Ltrim(STR(i))))))
			If GetMv("MV_MOEDA"+Ltrim(STR(i))) == cNomeMoeda
				aPgtos[nPosObj][nPosMoeda] := i
				Exit
			EndIf
		Else
			Exit
		Endif
	Next i
EndIf
aPgtos[nPosObj,1] := dDataForm
aPgtos[nPosObj,2] := nValor
aPgtos[nPosObj,3] := aItens[nEl][2]
nMoedaParc        := aPgtos[nPosObj][nPosMoeda]
If cPaisLoc != "BRA" .And. nMoedaParc > 1  //Mostra o simbolo da moeda correspondente para a parcela
	If IsMoney(aPgtos[nPosObj,3])
		cSimb := "MV_SIMB"+AllTrim(Str(nMoedaParc))
		aPgtos[nPosObj,3] := GetMv(cSimb)
	EndIf
EndIf

nTmpEntr    := nEntrada
nTmpFinan   := nFinanciado

If cPaisLoc == "BRA"
	If aPgtos[nPosObj,1] == dDataBase
		nEntrada    := NoRound(aPgtos[nPosObj][2])
	EndIf                

	//Caso utilize troco, nao retirar a entrada, caso contrario ficara com financiamento negativo
	If lUsaTroco .And. lVendaRapida .And. FunName() != "LOJA220"
		nFinanciado := 0
		aEval( aPgtos, { |ExpA1,nCnt| nFinanciado += IIf(nCnt == 1,0,ExpA1[2]) })
	Else                                        
		nFinanciado := Round(nValTPed - nEntrada, 2)
	EndIf                                       
	
	If nFinanciado < 0
		nFinanciado := 0
	EndIf

	If !lVendaRapida
		oEntrada:Refresh()
		oFinanciado:Refresh()
	EndIf

Else

	//Calcular a entrada e o valor financiado considerando multi-moeda
	nEntrada    := 0
	nFinanciado := 0
	For i := 1 To Len(aPgtos)
		If aPgtos[i,1] == dDataBase
			nEntrada    += xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
		EndIf
		nValParc += xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
	Next i
	nFinanciado := Max(Round(nValParc - nEntrada, nDecs),0)
	If !lVendaRapida
		oEntrada:Refresh()
		oFinanciado:Refresh()
	EndIf
EndIf

If Len(aPgtos) > nPosObj .And. !(lUsaTroco .And. FunName() != "LOJA220")
	
	// Calcula quanto ‚ o Valor Total at‚ a parcela alterada.
	nValTot := 0
	For i := 1 To nPosObj
		If cPaisLoc == "BRA"
			nValTot := nValTot + aPgtos[i][2]
		Else
			nValTot := nValTot + xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
		EndIf
	Next i
	
	// Calcula a diferen‡a
	nValDif := Max(nValTPed - nValTot,0)     //Localizacoes - permite valores das parcelas maior que valor da fatura
	nParcelas := (Len(aPgtos) - nPosObj) // Parcelas Restantes

	If nTxJuros == 0 .and. nValorBase < nValTPed
		nTmpJuros := SE6->E6_ACRSFIN
	Else
		nTmpJuros := nTxJuros
	EndIf
	
	If ! GETMV("MV_TXVISTA") == "1" .and. ! nTmpEntr == nEntrada .and. nTmpJuros > 0
		nValDif := nValorBase - nEntrada
		nValTaxa := nTmpJuros / 100
		If GETMV("MV_PRICE")   == "S"
			nDivisor1 := (1 + nValTaxa) ^ nParcelas
			nValDif := (nValDif * ((nDivisor1 * nValTaxa) / (nDivisor1 -1))) * nParcelas
		Else
			nValDif := nValorBase - nEntrada
			If nTipoJur = 1
				nValDif  := Round(nValDif + (nValDif * nValTaxa),2)
			ElseIf nTipoJur = 2
				nValDif  := Round(nValDif * (( 1 + nValTaxa ) ^ nParcelas) ,2)
			EndIf
		EndIf
		nFinanciado := nValDif
		nValTPed := nEntrada + nFinanciado
		nVlrAcrs := nValTPed - nValorBase
	EndIf
	
	If Type("nParcAtual") == "N" 
		If nParcAtual == nValor
			lRecalc := .F.
		EndIf
	EndIf
	
	If lRecalc
		nValPar := NoRound(nValDif / nParcelas,nDecs)
		
		For i := nPosObj+1 To Len(aPgtos)
			//Atualiza o valor da parcela considerando a moeda correspondente
			aPgtos[i][2] := xMoeda(nValPar,nMoedaCor,aPgtos[i][nPosMoeda],dDatabase,,nTaxaMoeda)
		Next i
		
		// Calcula o Valor Total atual
		nValTot := 0
		For i := 1 To Len(aPgtos)
			If cPaisLoc == "BRA"
				nValTot := nValTot + NoRound(aPgtos[i][2])
			Else
				nValTot := nValTot + xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
			EndIf
		Next i
		
		// Soma a diferen‡a na £ltima parcela
		If cPaisLoc == "BRA"
			aPgtos[Len(aPgtos)][2] := aPgtos[Len(aPgtos)][2] + (nValTPed - nValTot)
		Else
			nValNCC := IIf(Type("nNccUsada") != "N",0,nNccUsada)
			aPgtos[Len(aPgtos)][2] += xMoeda((nValTPed - nValNCC - nValTot),nMoedaCor,aPgtos[Len(aPgtos)][nPosMoeda],dDatabase,,nTaxaMoeda)
			//Apos o ajuste dos valores de acordo com a fatura atualizar os valores de entrada e financiado
			nEntrada    := 0
			nFinanciado := 0
			nValParc    := 0
			For i := 1 To Len(aPgtos)
				If aPgtos[i,1] == dDataBase
					nEntrada    += xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
				EndIf
				nValParc += xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
			Next i
			nFinanciado := Max(Round(nValParc - nEntrada, nDecs),0)
		EndIf
	EndIf

ElseIf lUsaTroco .And. lVendaRapida .And. FunName() != "LOJA220" //Alimento a variavel nTroco, pois no front loja, eh responsavel pela impressao do troco.

	aEval(aPgtos,{|x| nTrocoTot += x[2]} )
	If Type("nTroco") == "N" .And. Type("nTroco2") == "N"
		nTroco := nTroco2 := Abs( nTrocoTot - nValFat )
	EndIf

EndIf

If lCheckPag
	For nI := nPosObj To Len(aPgtos)
		aPgtos[nI][3] := aItens[nEl][2]
	Next nI
EndIf

If cPaisLoc != "BRA"
	For nI := 1 to Len(aPgtos)
		If aPgtos[nI][2] <= 0
			MsgStop(OemToAnsi(STR0207))  //"Nenhuma parcela pode ser menor ou igual a zero."
			For i:= nPosObj to Len(aPgtos)
				aPgtos[i][1] := aTmpPgtos[i][1]
				aPgtos[i][2] := aTmpPgtos[i][2]
				aPgtos[i][3] := aTmpPgtos[i][3]
				aPgtos[i][nPosMoeda] := aTmpPgtos[i][nPosMoeda]
			Next i
			nEntrada    := nTmpEntr
			nFinanciado := nTmpFinan
			If !lVendaRapida
				oEntrada:Refresh()
				oFinanciado:Refresh()
			EndIf
			Exit
		EndIf
	Next nI
EndIf

oPgtos:Refresh()
aParcTef := aClone(aPgtos)

If Type("oPgtosAna") == "O"
	oPgtosAna:Refresh()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³lj010ComVl³ Autor ³ F bio F. Pessoa       ³ Data ³ 19/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Compara os valores digitados nas parcelas com o valor total³±±
±±³          ³ do or‡amento, caso hajam divergˆncias retorna FALSE.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj010ComVl(nVlrAcrs, nVlrDesc)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nLiq     - Valor Liquido                                   ³±±
±±³          ³ nVlrAcrs - Valor de acrescimo                              ³±±
±±³          ³ nVlrDesc - Valor de desconto                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj010ComVl(nLiq, nVlrAcrs, nVlrDesc)
Local i, nValTot := 0
Local lRet := .T.
Local cTotal := ""
Local nPosMoeda  := 4
Local nDif      := 0
Local nVlrTotal := 0
Local nDifValor := 0
Local lArreFat  := (GetMv("MV_ARREFAT") == "S")
Local nTotal    := 0

If lVendaRapida
	nPosMoeda   := 11
EndIf

If cPaisLoc == "BRA"            

	//Na venda rapida, o desconto e o acrescimo ja e feito no valor total...
	If lVendaRapida
		If lArreFat
			cTotal := Str(Round(nLiq, nDecimais),15,nDecimais)
		Else
			cTotal := Str(NoRound(nLiq, nDecimais),15,nDecimais)
		EndIf
	Else

		//-- Trunca o valor, estou somando 0.1 ao valor por causa da divisão por 100... quando o valor fica sem casas
		//-- decimais na multiplicação, o INT esta diminuindo um do valor.
		nTotal := ( ( ( nLiq + ( nVlrAcrs - nVlrTxDesc ) ) * 100 ) + 0.1 )
		nTotal := ( Int(nTotal) / 100 )

		cTotal := Str(nTotal,15,nDecimais)

	EndIf

Else
	cTotal    := Iif(nVlrAcrs>0,Str((nLiq-aDadosJur[6])+aDadosJur[4]+aDadosJur[1],15,nDecimais),Str(nLiq,15,nDecimais))
	nVlrTotal := Val(cTotal)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa se a somat¢ria das parcelas est  igual ao valor Total ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (IIf(cPaisLoc == "BRA",.T.,lValTot))

	For i := 1 To Len(aPgtos)
	
		If lVendaRapida
			If lArreFat
				nValTot := nValTot + Round(xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
			Else
				nValTot := nValTot + NoRound(xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)
			EndIf
		Else
			nValTot := nValTot + Round(xMoeda(aPgtos[i][2],aPgtos[i][nPosMoeda],nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)		
		EndIf

	Next i
	
	If lTroca
		nValTot += nCredito
	EndIf
	
	If cPaisLoc != "BRA"
		nDif := (1/(10**nDecimais))   //Intervalo de tolerancia para diferencas de arredondamento na conversao de valores
		nDifValor := Abs(Round(nVlrTotal,nDecimais) - nValTot)
		If nDifValor <= nDif .And. nDifValor > 0
			nValTot := nVlrTotal              //Ha uma diferenca de arredondamento
		EndIf
	EndIf

	//-- Faz comparação com os valores truncados....
	nValTot := ( ( nValTot * 100 ) + 0.1 )
	nValTot := ( Int(nValTot) / 100 )
	
	If cTotal <> Str(nValTot,15,nDecimais)
		Help(" ",1,"SOMAPARCOK")
		lRet := .F.
	EndIf

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ LjMsgVal    ³ Autor ³ Marcos Alves       ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Apresenta mensagem  "valor invalido", no caso de valor neg.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LjMsgVal(uTemp,lZero)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna	 ³ uTemp -> Recebe o valor para validacao                     |±±
±±³          ³ lZero -> Aceita o valor zero                               |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LjMsgVal(uTemp,lZero)

Local lRet :=.T.
If Valtype( uTemp )='N'
    If ( lZero .And. uTemp<0 ) .or.( !lZero.and. uTemp<=0)
	   MsgInfo(OemToAnsi(STR0209)) // Valor invalido
       lRet:=.F.
    EndIf   
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GetTroco ³ Autor ³ Sergio Silveira       ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita a digita‡Æo do troco por parte do operador        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := GetTroco()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Se Confirmar   -> ExpN1 - Valor do troco                   ³±±
±±³          ³ Caso Contr rio -> ExpL1 - .F. Volta para a janela anterior ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetTroco(oDlgRapid,lDinheiro,nTroco)

Local lRet        := .F.
Local lValid      := .F. 
Local lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

Local nValor      := 0.00
Local nPagar      := 0.00
Local nVlrPag     := 0

Local oFonte
Local oDlgTroco
Local oButton2
Local oButton1
Local oPago
Local oSay
Local oSay_2

If cPaisLoc != "BRA" .And. Type("nDinMoedaCor") == "N"
   nDinheiro  := nDinMoedaCor 
EndIf

//Verifico se ‚ dinheiro ou vale
If lDinheiro
	nPagar := nDinheiro
Else
	nPagar := nVales
EndIf

If lUsaDisplay                   
	DisplayEnv(StatDisplay(), "1C"  + Upper( STR0210 ) )  //"Confira o valor pago e"
	DisplayEnv(StatDisplay(), "2C"  + Upper( STR0211 ) )  //"PRESSIONE <ENTER>  P/ FECHAR A VENDA"	
EndIf  

// Troco ao Consumidor
DEFINE MSDIALOG oDlgTroco FROM 0,0 TO 340,270 TITLE OemToAnsi(STR0212) PIXEL OF oDlgRapid

DEFINE FONT oFonte NAME "Arial" SIZE 16,26 Bold
DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 15,30   

@ 22, 38 TO 22, 126 OF oDlgTroco PIXEL  
@ 04, 37 SAY OemtoAnsi("Troco") of oDlgTroco COLOR RGB( 160, 160, 160 ) FONT oFont2 PIXEL SIZE 300,20

// Valor pago pelo cliente
@ 6, 04 BITMAP RESOURCE "TROCO" OF oDlgTroco PIXEL SIZE 27.5,22.5 ADJUST When .F. NOBORDER

@ 33, 07 SAY STR0213 OF oDlgTroco PIXEL //"Valor pago pelo cliente"
@ 40, 07 TO 43, 126 OF oDlgTroco PIXEL  

@ 50, 07 MSGET oPago VAR nVlrPag PICTURE PesqPict("SL1","L1_VLRTOT") SIZE 120,14 FONT oFonte PIXEL;
			OF oDlgTroco VALID LjAtuTroco(@nVlrPag,@nValor,oSay,lDinheiro)  

@ 75, 07 SAY STR0214 OF oDlgTroco PIXEL 
@ 82, 07 TO 85, 126 OF oDlgTroco PIXEL  

@ 90, 07 SAY oSay_2 PROMPT nPagar PICTURE PesqPict("SL1","L1_VLRTOT") PIXEL OF oDlgTroco SIZE 120,14;
			COLOR CLR_HBLUE FONT oFonte RIGHT

@ 107, 07 SAY STR0215 OF oDlgTroco PIXEL // "Troco ao consumidor"
@ 114, 07 TO 117, 126 OF oDlgTroco PIXEL  

@ 121, 07 SAY oSay PROMPT nValor PICTURE PesqPict("SL1","L1_VLRTOT") PIXEL OF oDlgTroco SIZE 120,14;
			COLOR CLR_HRED FONT oFonte RIGHT

// DEFINE SBUTTON FROM 1000, 1000 oButton3 TYPE 1 ENABLE OF oDlgTroco 
            
// oPago:bGotFocus := { || oButton2:Disable() } 
// oButton3:bGotFocus := { || oButton2:Enable(), oButton2:SetFocus() } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON FROM 150, 65 oButton2 TYPE 1 ENABLE OF oDlgTroco ;
ACTION (lRet := .T.,oDlgTroco:End()) PIXEL

DEFINE SBUTTON FROM 150, 101 oButton1 TYPE 2 ENABLE OF oDlgTroco ;
ACTION (lRet := .F.,oDlgTroco:End()) PIXEL   

// oButton2:Disable()  

ACTIVATE MSDIALOG oDlgTroco CENTERED

if nValor >= 0 .and. lRet
	lRet := LjEnvSup(nValor,nDinheiro)
	If nVlrPag > 0
		nPago := nVlrPag					// Carrega a Var nPago com o valor pago
	Else
		nPago := 0							// Carrega a Var nPago com o valor pago
	EndIf
	nTroco := nValor
Else
	lRet := .F.
EndIf

Return( lRet )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³L010DelImp   ³Autor  ³ Cesar Valadao      ³ Data ³ 09/06/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Apos ser realizado a impressao do cupom TEF, eh gerado um  |±±
±±³          ³ arquivo para a sua reimpressao, exceto VISANET. Este       |±±
±±³          ³ arquivo deve ser apagado sempre que iniciar uma nova venda |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Todas as interfaces de venda                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function L010DelImp()
Local cPTerm := StrZero( LjGetStation("TERMTEF") , 3 )
FErase("RX_PRN." + cPTerm)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VerifExcl³ Autor ³ Sergio Silveira       ³ Data ³09/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se ja exclui o item.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerifExcl( nItem )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerifExcl(nGet,lEnd)

Local lAchou := .F.

//Se quem chamou a fun‡Æo foi a saida da tela ou o release, retorna True
//pois nÆo ‚ para validar o item
If (lEnd == Nil)
	lEnd:= .F.
Else
	If lEnd
		Return .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Outro item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAchou := !Empty( AScan( aItensVenda, { |x| x[nPosItem] == nGet } ) ) 

If !lAchou
	Tone(3000,1)
	// Item informado j  foi Cancelado! / Aten‡„o
	MsgStop(Oemtoansi(STR0034),Oemtoansi(STR0018))
EndIf

Return lAchou


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GetUserID³ Autor ³ Daniel Sobreira       ³ Data ³ 01/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o ID do Usuário do Sistema.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FetUserID( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLoja                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetUserID()
Local cUserID
Local aInfUser

aInfUser	:=PswRet()
cUserID	:=aInfUser[1]

Return cUserID

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AliqIcms()³ Autor ³ Juan Jose Pereira     ³ Data ³ 30/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna aliquota de Icms para a Operacao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcos Simidu³26/11/97³11808A³Considerar Tipo cliente na venda.       ³±±
±±³ Marcelo Pime.³22/12/97³13811A³Ajuste na Aliquota de ICMS,qdo.cliente=F³±± 
±±³ Ben-Hur      ³21/01/98³14128A³Ajuste na Aliquota de ICMS,qdo.cliente=F³±±
±±³ Edson   M.   ³27/01/98³xxxxxx³Acerto do Calculo do ICMS,qdo.cliente=F ³±±
±±³ Marcos Simidu³27/04/98³XXXXXX³Desconsiderar tipo cliente F.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION AliqIcms(	cTpOper,; 	// Tipo de Operacao
							cTpNf,;		// Tipo de Nota ('E'ntrada/'S'aida)
							cTpCliFor,;	// Tipo do Cliente ou Fornecedor
							cTipoAliq)	// Tipo da Aliquota ("S"olidario/"I"cms)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis 					                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nAliquota	:=0
Local cEstCliFor	:=''
Local cInscr		:=''
Local nMV_ICMPAD	:=GetMv('MV_ICMPAD')
Local nPerIcm		:=SB1->B1_PICM
Local nMargemLucro:=0

Local cGrpCli  

Local lCalcIss		:= .F.

Private cMV_NORTE	:="AC/AL/AM/AP/BA/CE/DF/ES/GO/MA/MS/MT/PA/PB/PE/PI/SE/RN/RO/RR/TO"
Private cMV_ESTADO:=GetMv('MV_ESTADO')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados da pessoa                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cEstCliFor	:= SA1->A1_EST
cInscr		:= SA1->A1_INSCR
cTpCliFor   := If(Empty(cTpCliFor),SA1->A1_TIPO,cTpCliFor)
cGrpCli		:= "   " //SA1->A1_GRPTRIB

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo da Margem de Lucro para Icms Retido                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMargemLucro:=IIf(cTpNF=='S',SB1->B1_PICMRET,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca da aliquota de ICMS                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .t.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Exportacoes,verifica se h  exce‡„o fiscal, se houver, respeita-a, caso³
	//³ contr rio atribui 13% como valor default                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCliFor == "X") .And. (((cTpNF == "S") .And. (cTpOper # "D")) .Or. ((cTpNF == "E") .And. (cTpOper == "D")))
		nAliquota := 13
		Exit
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Importacoes       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCliFor == "X") .And. (((cTpNF == "E") .And. (cTpOper # "D")) .Or. ((cTpNF == "S") .And. (cTpOper == "D")))
		nAliquota := If( Empty( nPerICM ),nMV_ICMPAD,nPerICM )
		Exit
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excessao Fiscal                          ³
	//³ Utilizado pelo SIGAFAT e SIGALOJA.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpNf=="S" .and. nMargemLucro>0.and.cTpCliFor=="S".and.cTipoAliq=="S"
		If ( cTpOper$"DB" )
			nAliquota:=AliqDest(aExcecao,cMV_ESTADO)
		Else
			nAliquota:=AliqDest(aExcecao,cEstCliFor)
		EndIf
		If cMV_ESTADO==cEstCliFor.and.nPerIcm>0
			nAliquota:=nPerIcm
		Endif

		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pessoa Fisica         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nota de Saida sem inscr. Estadual ou isento						³
	//³ Nota de Devolucao de Saida e cliente Pessoa Fisica 			³
	//³ Nota de Devolucao de Entrada sem inscr. Estadual ou Isenta ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lCalcIss
		If (cTpNf=='S' .and. (Empty(cInscr).Or."ISENT"$Upper(cInscr))) .or. ;
			(cTpNf=='S' .and. cTpOper=='D'  .and. cTpCliFor =='F') .Or. ;
			(cTpNf=='E' .and. cTpOper=='D'  .and. (Empty(cInscr).Or."ISENT"$Upper(cInscr)))
			If (Empty(cInscr).Or."ISENT"$Upper(cInscr))
				If cTpNF=='S'

					If ( (cTpNf=='S' .and. !(cTpOper$'DB')) .Or. (cTpNf=='E' .and. (cTpOper$'DB')) ) .And. ;
						cMV_ESTADO != cEstCliFor .And. ( !Empty(SA1->A1_INSCR) .And. !("ISENT" $ SA1->A1_INSCR) )
						If cMV_ESTADO $ cMV_NORTE
							nAliquota:=12
						Else
							nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 7 , 12 )
						Endif
					Else     
						nAliquota:=IIf(nPerIcm>0,nPerIcm,nMV_ICMPAD)
					EndIf
					
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Quando for devolucao de vendas a aliquota da entrada deve  ³
					//³ ser igual a aliquota da Sa¡da.                     			³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpNf=='E' .and. cTpOper=='D'
						nAliquota := nMV_ICMPAD
					Else
						nAliquota:=If(nPerIcm>0,nPerIcm,AliqDest(aExcecao,cEstCliFor))
					EndIf
				Endif
			Else
				If cTpNf=='E' .and. cTpOper=='D'
					nAliquota := nMV_ICMPAD
				Else
					nAliquota:=IIf(nPerIcm>0,nPerIcm,nMV_ICMPAD)
				EndIf
			Endif                           
			
			
			/*
			If cEstCLiFor == cMV_ESTADO
				If ( Len(aExcecao) >= 1 )
					If ( aExcecao[1] ) != 0
						nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
					EndIf	
				EndIf				
			Else
				If ( Len(aExcecao) >= 2 ).And.!(Empty(cInscr).Or."ISENT"$Upper(cInscr))
					If (aExcecao[2]) != 0
						nAliquota := aExcecao[2] //Aliq. de ICMS Externa
					EndIf	
				Else 
					if Len(aExcecao) >0
						If (aExcecao[1]) != 0
							nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
						EndIf
					endif	
				EndIf				
			EndIf
			*/
			
			Exit
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Operacoes         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            

	/*
	IF cEstCLiFor == cMV_ESTADO
		If Len(aExcecao) >=1
		IF !Empty(aExcecao[1])
			nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
			Exit
		Endif
		Endif
	Else
		If Len(aExcecao) >= 2
		IF !Empty(aExcecao[2])
			nAliquota := aExcecao[2] //Aliq. de ICMS Externa
			Exit
			Endif
		Endif
	Endif
	*/

	If cEstCliFor==cMV_ESTADO.or.cTipoAliq=='S'
		nAliquota:=IIf( nPerIcm > 0 , nPerIcm , nMV_ICMPAD )
	Else
		If (cTpNF=='S' .and. !(cTpOper$'DB')) .or.;
			(cTpNF=='E' .and. cTpOper$'DB')
			If cMV_ESTADO $ cMV_NORTE
				nAliquota:=12
			Else
				nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 7 , 12 )
			Endif
		Else
			If cMV_ESTADO $ cMV_NORTE
				nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 12 , 7)
			Else
				nAliquota:=12
			Endif
		Endif	
	Endif
	Exit
End

Return (nAliquota)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjAtuTroco³ Autor ³ Sergio Silveira       ³ Data ³13/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o valor do troco ao consumidor                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjatuTroco                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Opera‡Æo OK ou Nao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Venda                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjAtuTroco(nVlrPag,nValor,oSay,lDinheiro)
Local lRet	 := .T.
Local nPagar := 0.00

Local lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf

If (Val(Str(nVlrPag)) < Val(Str(nPagar))) .And. (nVlrPag <> 0)
	Tone(3000,1)
	// Valor menor que o da compra. Informe um valor maior ou igual.
	MsgStop(STR0046,Oemtoansi(STR0018))
	lRet := .F.
EndIf

If lRet
	If nVlrPag == 0
		nVlrPag := nPagar
	EndIf
	nValor := nVlrPag - nPagar
	oSay:Refresh()
EndIf

If lUsaDisplay                   
	DisplayEnv(StatDisplay(), "1E"  + Upper( STR0072 + Str(nVlrPag,8,2)) )         //"VALOR RECEBIDO: "	
	DisplayEnv(StatDisplay(), "2E"  + Upper( STR0035 + ': ' + Str(nValor,8,2)))          //"Troco ao Consumidor"	
EndIf                                                       

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VerifHora ³ Autor ³ Sergio Silveira       ³ Data ³01/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a hora do ECF diverge em mais de 15 minutos    ³±±
±±³          ³ da hora do computador cliente ( remote )                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := VerifHora()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - .T. -> Horario valido / .F. -> Horario invalido    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                                          
Function VerifHora()

Local cHoraPC     := ""
Local cHoraECF		:= Space(8)

Local lRet        := .T. 

Local nHoraPC     := 0
Local nHoraECF	   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o horario do ECF                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IfStatus(nHdlEcf,'1',@cHoraECF)                       			  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o horario do computador cliente                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
cHoraPC := GetRmtTime()

nHoraPC  := ( Val( SubStr(cHoraPC , 1, 2))*60) + Val( SubStr(cHoraPC , 4, 2))
nHoraECF := ( Val( SubStr(cHoraECF, 1, 2))*60) + Val( SubStr(cHoraECF, 4, 2))

lRet := ( ABS(nHoraECF - nHoraPC) <= 15 ) 

Return( lRet ) 


Function RetStrSize( cString )   

Local aExcMaius := { { "I", 1 }, { "W", 10 }, { "T", 5 }, { "P", 5 } }
Local aExcMinus := { { "I", 1 }, { "W",  7 }, { "T", 2 }, { "F", 3 }, { "J", 1 }, { "R", 3 }, { "M", 7 }, { "W", 7 }, { "L", 1 }, { "K", 4 } }
     
Local nAddSize  := 0 
Local nSize     := 0 
Local nAsc      := 0
Local nLoop     := 0  
                                                       
Local cChar     := 0               

                
For nLoop := 1 To Len( cString )

	nAddSize := 7 
	
	cChar := SubStr( cString, nLoop, 1 ) 
	
	nAsc := ASC( cChar )
	
	Do Case
	Case nAsc == 32
		// Espaco
	
		nAddSize := 3
	Case nAsc >= 48 .And. nAsc <= 57 
		// Numeros 
		nAddSize := 5 
	Case nAsc >= 65 .And. nAsc <= 90
	
		// Maiusculas 
	
		If Empty( nScan := AScan( aExcMaius, { |x| x[1] == cChar } ) )
			nAddSize := 7									
		Else
			nAddSize := aExcMaius[ nScan, 2 ]  		
		EndIf 
	
	Case nAsc >= 97 .And. nAsc <= 122
	
		// Minusculas

		If Empty( nScan := AScan( aExcMinus, { |x| x[1] == Upper( cChar ) } ) )
			nAddSize := 5
		Else
			nAddSize := aExcMinus[ nScan, 2 ]  		
		EndIf 

	EndCase  
	
	// Adiciona o separador 
	
	nAddSize++ 
	
	nSize += nAddSize 

Next nLoop            

nSize /= 2 

Return( nSize )          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AbreGaveta³ Autor ³ Sergio Silveira       ³ Data ³28/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre a gaveta de Dinheiro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpN1 := AbreGaveta()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1 -> Status                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FIRST LOJA                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Abregaveta()

Local nRet:=0
If lFiscal .and. LJGetStation("PORTIF")==LJGetStation("PORTGAV")
	nRet := IFGaveta( nHdlECF )
ElseIf lGaveta 
	If "LPT" $ LJGetStation("PORTGAV")   
		If LJGetStation("PORTGAV")<>LJGetStation("PORTICP")
			MsgInfo(STR0216+Chr(13)+STR0217) //"A Porta Selecionada para a Gaveta.","Não é igual a Porta da Impressora de Cupom..."
		Else
			MsgInfo(STR0218) // "Pressione [ENTER] para efetuar a abertura da gaveta..."
			GavetaCup()
		EndIf
	Else 
		nRet := GavetaAci( LjSetGet( "NHDLGAVETA" ),LJGetStation("PORTGAV"))
	EndIf 
EndIf

Return nRet
