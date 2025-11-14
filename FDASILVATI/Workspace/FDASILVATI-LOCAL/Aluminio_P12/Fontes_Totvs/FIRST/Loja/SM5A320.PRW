#INCLUDE "SM5A320.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM5A320  ³ Autor ³ Jos‚ Fernandes        ³ Data ³ 16/10/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Leitura Z                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³07/03/03  ³xxxxxx³Edilson ³Acerto na solicitacao da autorizacao do     ³±±
±±³          ³      ³        ³superior na emissao da Reducao Z.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LojA160

LOCAL nOpca 		:= 0
LOCAL cImpressora 	:= LJGetStation("IMPFISC")
LOCAL oDlg
Local cLock 		:= cUsuario()+cEstacao

PRIVATE cCadastro := OemToAnsi(STR0001)
Private oMainWnd	:=GetMainWnd()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o controle via LockByName para evitar que um usuário acesse       ³
//³ 2 vezes uma rotina que use os periféricos de automação, evitando assim³
//³ a concorrência dos mesmos.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SetMDIChild() .And. !LockByName( cLock )
	Return Nil
Endif

If !lFiscal
	// Para Emitir a Redu‡„o Z da Impressora fiscal, deve-se
	// estar cadastrado como usu rio fiscal e com os parƒmetros da impressora corretos.
	// Aten‡„o
	MsgStop(Oemtoansi(STR0002)+;
	Oemtoansi(STR0003),;
	Oemtoansi(STR0004))
	Return .F.
EndIf

If !lFiscal
	Help(" ",1,"LJ160NOFIS" )
	Return( Nil )
EndIf

If LJProFile(6)
	
	DEFINE MSDIALOG oDlg FROM 39,85 TO 210,340 TITLE OemToAnsi(cCadastro) PIXEL OF oMainWnd
	DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
	// Objetivo do Programa
	// 				Este programa tem como
	// objetivo  efetuar  a  impress„o	de
	// cupom de leitura	Z	da impressora
	// fiscal
	@ 7, 4 TO 60, 121 LABEL STR0005 OF oDlg  PIXEL
	@ 19, 15 SAY OemToAnsi(STR0006 +;
	STR0007 +;
	STR0008 + cImpressora + ".") SIZE 100, 40 OF oDlg PIXEL FONT oFont
	
	DEFINE SBUTTON FROM 65, 65 TYPE 1;
	ACTION (nOpca := 1,IF(MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011)),oDlg:End(),nOpca:=0)) ENABLE OF oDlg
	DEFINE SBUTTON FROM 65, 94 TYPE 2;
	ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpca == 1
		Processa({|lEnd| lj160Leitura()})
	Endif
	
	oFont:End()
	
	If ExistBlock("LOJA160")
		ExecBlock("LOJA160",.F.,.F.)
	Endif
	
EndIf

RETURN( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³lj160Leitu³ Autor ³ Jose Fernandes        ³ Data ³ 16/10/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua Leitura Z                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function lj160Leitura()

Local aReducao  := {}
Local cReducao:=space(800)
Local cTribut := ''
Local cNumero
Local i
Local dData2,dData, dDataMovto
Local nGTIni
Local nImpDebt := 0
Local nAt                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do retorno da variavel cReducao                      ³
//³---------------------------------------------------------------³
//³ 1 - XX/XX/XX            - Data do Movimento                   ³
//³ 2 - XXXX                - Numero do ECF                       ³
//³ 3 - XXXXXXXXXXXXX       - Serie do ECF                        ³
//³ 4 - XXXX                - Numero de reducoes                  ³
//³ 5 - XXXXXXXXXXXXXXXX.XX - Grande Total Final                  ³
//³ 6 - XXXXXX              - Numero doumento Inical              ³
//³ 7 - XXXXXX              - Numero doumento Final               ³
//³ 8 - XXXXXXXXXXXX.XX     - Valor do Cancelamento               ³
//³ 9 - XXXXXXXX.XX         - Valor Contabil ( Venda Liquida )    ³
//³10 - XXXXXXXX.XX         - Desconto                            ³
//³11 - XXXXXXXX.XX         - Nao tributado SUBSTITUIcao TRIB     ³
//³12 - XXXXXXXX.XX         - Nao tributado ISENTO                ³
//³13 - XXXXXXXX.XX         - Nao tributado Nao Tributado         ³
//³14 - XX/XX/XX            - Data da Reducao Z                   ³
//³15 - XXXXXX              - Contador de Ordem de Operação       ³
//³16 - 0000000000000000    - Outros Recebimentos                 ³
//³17 - XXX                 - Contador de Ordem de Reinicio       ³
//³18 - XX                  - Qtd de Aliquotas Programadas no ECF ³
//³19 - TXX,XX999999999.99  - Totas as Aliquotas e seus valores.. ³
//³                           que estao gravados no ECF           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cReducao := GetMv('MV_LJGRMR') + cReducao
IFReducaoZ( nHdlECF, @cReducao )
While Len(cReducao)>0 
	nAt := At("|", cReducao) 
	if nAt > 0  
		aaDD(aReducao, subs(cReducao,1,nAt-1))
		cReducao:= subs (cReducao,nAt+1, Len(cReducao))        	    
	else             
		cReducao := ''
	EndIf	
End

// "Gravação do Resumo Redução Z" ### "Confirma a gravação do registro de Resumo Redução Z?" ### "Cancelar"
If GetMv('MV_LJGRMR') == 'S' .And. Len(aReducao)>0 .And. Aviso(STR0012, STR0013, {"Ok", STR0014}) == 1
	DBSelectArea('SFI')
	SFI->( DBSetOrder(1) )
	SFI->( DBGotop() )
	
	dData2 := SFI->FI_DTMOVTO
    dData  := Ctod(aReducao[1])
    
	//-- Se retornou vazio considera a data base como data do movimento
    If Empty(dData)
    	dData := dDataBase
    EndIf
    
	nGTIni     := 0
   	dDataMovto := dData
	
	WHILE dData2 <= dData .AND. !EMPTY(dData2)
		dData := dData-1
		IF SFI->( DBSeek( xFilial('SFI') + DTOS( dData ) + SUBSTR(aReducao[2],2,3) ) )
			nGTIni := SFI->FI_GTFINAL
			Exit
		EndIf
	ENDDO
	
	If SFI->( !DBSeek( xFilial('SFI') + DTOS( dDataMovto ) + aReducao[2] ) )
		cNumero:=LJ200Num( dDataMovto )
		RecLock( "SFI", .T. )
		Replace FI_FILIAL   with xFilial('SFI')
		Replace FI_DTMOVTO  with dDataMovto
		Replace FI_PDV		with subs(aReducao[2],2,3) // PDV tem de ser 3 posicoes para geracao do Registro Tipo 60
		Replace FI_SERPDV	with aReducao[3]
		Replace FI_NUMREDZ	with aReducao[4]
		Replace FI_GTFINAL	with Val(aReducao[5])
		Replace FI_NUMINI	with aReducao[6]
		Replace FI_NUMFIM	with aReducao[7]
		Replace FI_CANCEL	with Val(aReducao[8])
		Replace FI_VALCON	with Val(aReducao[9])
		Replace FI_DESC		with Val(aReducao[10])
		Replace FI_SUBTRIB	with Val(aReducao[11])
		Replace FI_ISENTO	with Val(aReducao[12])
		Replace FI_NTRIB	with Val(aReducao[13])
		Replace FI_ISS		with Val(subs(aReducao[17],1,14))
        Replace FI_CRO		with aReducao[18]
		Replace FI_COO		with aReducao[15]
		Replace FI_OUTROSR	with Val(aReducao[16])
		Replace FI_NUMERO	with cNumero
		Replace FI_GTINI	with nGTIni
		
		For i:=1 to Val(aReducao[19])
			cTribut := cTribut + aReducao[19+i] + '|'
		Next
		
        While Len(cTribut)>0 
            cCampo:='FI_BAS'

            if Val(Subs(cTribut,2,2))>=10
                  cCampo+=Subs(cTribut,2,2)
            Else
                  cCampo+=Subs(cTribut,3,1)
               EndIf
            if Val(Subs(cTribut,5,2))>0
                  cCampo+=Subs(cTribut,5,2)
            Endif   
			if FieldPos(cCampo) > 0
				FieldPut(FieldPos(cCampo),FieldGet(FieldPos(cCampo))+Val(Subs(cTribut,8,14)))
               nImpDebt += Val(Subs(cTribut,23,13))
            Endif   
            cTribut:=Subs(cTribut,37)
        End
		Replace FI_IMPDEBT with nImpDebt
		Replace FI_SITUA   With "00"
		MsUnLock()
	EndIf
EndIf
Return NIL
