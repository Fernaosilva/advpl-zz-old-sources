#INCLUDE "PROTHEUS.CH"

#DEFINE CCGET_FILE GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "ม€" 
#DEFINE X3_RESER "þภ"  
#DEFINE X3_RESER_NUMERICO "๘ว"    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUPDCOT35  บAutor  ณMicrosiga           บ Data ณ  10/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdSFT ()
	cArqEmp 	:= "SigaMat.Emp"
	nModulo		:= 44
	__cInterNet := Nil

	PRIVATE cMessage
	PRIVATE aArqUpd	 		:= {}
	PRIVATE aREOPEN	 		:= {}
	PRIVATE oMainWnd 
	PRIVATE lMsFinalAuto 	:= .F.
	PRIVATE lOpen			:= .F.
	
	Set Dele On
	
	lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do dicionario para a tabela SFT (Livros Fiscais por Item) ? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Aten็ใo")
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0,0 TO 1,30 TITLE "Atualizacao do dicionario para a tabela SFT"
	
	ACTIVATE 	WINDOW oMainWnd ;
		ON INIT If(lHistorico,(Processa({|lEnd| FISProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())
	
Return (.T.) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFISProc   ณ Autor ณMicrosiga              ณ Data ณ01/12/02  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao dos arquivos           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao FIS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FisProc(lEnd,lOpen)
Local 	cTexto		:= 	''
Local 	cFile     	:=	""
Local 	cMask     	:= 	"Arquivos Texto (*.TXT) |*.txt|"
Local 	cCodigo   	:= 	"DM"
Local 	nRecno    	:= 	0
Local 	nI        	:= 	0
Local 	aRecnoSM0 	:= 	{}     
Local 	nX			:=	0
Local	cTextoAnt	:=	""
//Local	aMenus		:=	{}
Local	lJaPassou	:=	.T.
//Local	aTables		:=	{}
//
/*
aAdd (aMenus, {4,2,1, "SIGAFIS.XNU", {}})
nPos	:=	Len (aMenus)
aAdd (aMenus[nPos][5], '<Title lang="pt">Acertos SFT</Title>')
aAdd (aMenus[nPos][5], '<Title lang="es">Acertos SFT</Title>')
aAdd (aMenus[nPos][5], '<Title lang="en">Acertos SFT</Title>')
aAdd (aMenus[nPos][5], '<Function>AXSFT</Function>')
aAdd (aMenus[nPos][5], '<Type>1</Type>')
aAdd (aMenus[nPos][5], '<Tables>SFT</Tables>')
aAdd (aMenus[nPos][5], '<Access>xxxxxxxxxx</Access>')
aAdd (aMenus[nPos][5], '<Module>09</Module>')
*/
//
//aAdd (aTables, {{"SFT"}, "SIGAFIS.XNU", {"MATA910", "MATA920"}})
//aAdd (aTables, {{"SFT"}, "SIGAFAT.XNU", {"MATA460A"}})
//aAdd (aTables, {{"SFT"}, "SIGACOM.XNU", {"MATA103"}})
//
If (MyOpenSm0Ex ())
	DbSelectArea("SM0")
		SM0->(DbGotop())
	Do While !(SM0->(Eof ()))
		If aScan (aRecnoSM0, {|x| x[2]==SM0->M0_CODIGO})==0
			aAdd (aRecnoSM0, {SM0->(RECNO()), SM0->M0_CODIGO})
		EndIf
		SM0->(DbSkip ())
	EndDo
	//
	For nI := 1 To Len (aRecnoSM0)
		SM0->(DbGoto (aRecnoSM0[nI][1]))
		RpcSetType (2) 
		RpcSetEnv (SM0->M0_CODIGO, SM0->M0_CODFIL)
		RpcClearEnv ()
		If ! (lOpen := MyOpenSm0Ex ())
			Exit 
		EndIf 
	Next nI
	//
	If lOpen
		For nI := 1 To Len (aRecnoSM0)
			SM0->(DbGoto (aRecnoSM0[nI][1]))
			RpcSetType (2) 
			RpcSetEnv (SM0->M0_CODIGO, SM0->M0_CODFIL)
			cTexto	+= 	Replicate ("-",124)+CHR (13)+CHR (10)
			cTexto 	+=	"Empresa : "+SM0->M0_CODIGO+" - "+AllTrim (SM0->M0_NOME)
			//cTexto 	+=	"/Filial: "+SM0->M0_CODFIL+" - "+AllTrim (SM0->M0_FILIAL)+CHR (13)+CHR (10)
			cTexto	+=	CHR (13)+CHR (10)
			cTexto	+=	CHR (13)+CHR (10)
			//
			ProcRegua(1)
			//
			IncProc("Verificando integridade dos dicionarios....")
			//
			IncProc("Analisando Indices de Arquivos...")
			cTexto += FISAtuSIX()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os ํndices de arquivos.  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += FISAtuSX2()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionario de dados.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc("Analisando Dicionario de Dados...")
			cTexto += FISAtuSX3()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os parametros.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			IncProc("Analisando Tabelas...")
			//cTexto += FISAtuSX9()
			//			
			If lJaPassou
				lJaPassou	:=	.F.
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza os Menus.     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//	IncProc("Analisando Parametros...")
			//	cTexto := AtuMenu (aTables, {}/*aMenus*/)+cTexto
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica Programas que devem estar atualizadosณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				IncProc("Analisando Dicionario de Dados...")
				cTextoAnt	:= 	"                                        ATENวรO - MUITO IMPORTANTE                "
				cTextoAnt	+=	CHR (13)+CHR (10)
				cTextoAnt	+=	CHR (13)+CHR (10)
				cTextoAnt	+= 	"- Ap๓s concluir a atualiza็ใo do dicionแrio de dados, ้ necessแrio que seja efetuada "
				cTextoAnt	+= 	"a inclusใo da tabela SFT nos seguintes menus: LIVROS FISCAIS, FATURAMENTO "
				cTextoAnt	+= 	"E COMPRAS para que a rotina funcione corretamente. "
				cTextoAnt	+=	CHR (13)+CHR (10)
				cTextoAnt	+=	CHR (13)+CHR (10)
				//
				cTexto	:=	cTextoAnt+FISAtuPRG()+cTexto
			EndIf
			//
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida com sucesso!" From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			ACTIVATE MSDIALOG oDlg CENTER
	        
			__SetX31Mode (.F.)
			For nX := 1 To Len (aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select (aArqUpd[nx])>0
					DbSelectArea (aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
	Endif

Endif
    
Return Nil
		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISAtuSIX บAutor  ณMicrosiga           บ Data ณ  01/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualizando a tabela de Indices                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FISAtuSIX()
	Local	cTexto 	:= 	""
	Local 	lSIX	:= 	.F.
	Local 	lNew	:= 	.F.
	Local 	aSIX   	:= 	{}
	Local 	aEstrut	:= 	{}
	Local 	nI		:= 	0
	Local 	nJ      := 	0
	//
	aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","SHOWPESQ"}

	aAdd (aSIX, {"SFT","6","FT_FILIAL+FT_TIPOMOV+FT_NFISCAL+FT_SERIE",;
		"Filial + Tipo Mov + Nota Fiscal + Serie",;
		"Filial + Tipo Mov + Nota Fiscal + Serie",;
		"Filial + Tipo Mov + Nota Fiscal + Serie","S","S"})
	ProcRegua (Len (aSIX))
	//
	DbSelectArea ("SIX")
		SIX->(DbSetOrder (1))
	//
	For nI := 1 To Len (aSIX)
		If !(Empty (aSIX[nI][1]))
			If !SIX->(DbSeek(aSIX[nI][1]+aSIX[nI][2]))
				lNew	:=	.T.
			Else
				lNew	:=	.F.
			EndIf
			//
			lSIX := .T.
			//
			RecLock ("SIX", lNew)
				For nJ := 1 To Len (aSIX[nI])
					If (SIX->(FieldPos (aEstrut[nJ]))>0)
						SIX->(FieldPut (FieldPos(aEstrut[nJ]), aSIX[nI][nJ]))
					EndIf
				Next nJ
				dbCommit ()
			MsUnLock ()
			IncProc ("Atualizando Indices...")
		EndIf
	Next nI
	//
	If (lSIX)
		cTexto := "- Tabela de Indices foi alterada. Favor reindexar a tabela: SIX"+CHR(13)+CHR(10)
		cTexto += CHR(13)+CHR(10)
	EndIf
Return (cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณFISAtuSX2 ณ Autor ณMicrosiga              ณ Data ณ02/12/2002ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao do SX2                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao FIS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FISAtuSX2 ()
	Local 	aSX2   	:= 	{}
	Local 	aEstrut	:= 	{}
	Local 	nI     	:=	0
	Local 	nJ     	:= 	0
	Local 	lSX2 	:= 	.F.
	Local 	cPath	:=	""
	Local 	cNome	:=	""
	Local	cTexto	:=	""
	Local	lNew	:=	.F.
	//
	aEstrut := {"X2_CHAVE", "X2_PATH", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_MODO", "X2_PYME", "X2_UNICO"}
	//
	ProcRegua (Len (aSX2))
	//
	DbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	SX2->(DbSeek ("SF3"))
	//
	cPath	:=	SX2->X2_PATH
	cNome	:=	Substr(SX2->X2_ARQUIVO,4,5)
	Aadd(aSX2,{"SFT",;			//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Livro Fiscal Item",;		//X2_NOME
	"Livro Fiscal Item",;		//X2_NOMESPA
	"Livro Fiscal Item",;		//X2_NOMEENG
	SX2->X2_MODO,;				//X2_MODO
	"S",;						//X2_PYME
	"FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_ITEM+FT_PRODUTO"})	//X2_UNICO
	//
	For nI := 1 To Len (aSX2)
		If SX2->(DbSeek (aSX2[nI][1]))
			lNew	:=	.F.
		Else
			lNew	:=	.T.
		EndIf
		//
		lSX2	:= .T.
		//
		RecLock("SX2", lNew)
			For nJ := 1 To Len (aSX2[nI])
				If (SX2->(FieldPos (aEstrut[nJ]))>0)
					SX2->(FieldPut (FieldPos (aEstrut[nJ]), aSX2[nI, nJ]))
				EndIf
			Next nJ
			SX2->X2_PATH	:= 	cPath
			SX2->X2_ARQUIVO	:=	aSX2[nI][1]+cNome
		dbCommit()
		MsUnLock()
		//
		IncProc("Atualizando Dicionario de Arquivos...")
	Next nI
	//
	If (lSX2)
		cTexto := "- Cadastro de tabelas foi alterada. Favor reindexar a tabela: SX2"+CHR(13)+CHR(10)
		cTexto += CHR(13)+CHR(10)
	EndIf
Return (cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณFISAtuSX3 ณ Autor ณMicrosiga              ณ Data ณ 14.07.05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณFuncao de processamento da gravacao do SX3                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FISAtuSX3()
	Local 	aSX3   		:= 	{}
	Local 	aEstrut		:= 	{}
	Local 	nI      	:= 	0
	Local 	nJ      	:= 	0
	Local 	lSX3	 	:= 	.F.
	Local 	cTexto 		:= 	''
	Local 	cAlias 		:= 	''
	Local	aHlpP		:=	{}
	Local	aHlpE		:=	{}
	Local	aHlpS		:=	{}
	Local	aCmp		:=	{}
	//
	aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
		"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
		"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
		"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

	// FT_ISSMAT
	aHlpP	:=	{}
	aCmp	:=	RetTamCmp ('SF3', 'F3_ISSMAT', 'N', 14, 2)
	Aadd(aSX3,{'SFT','C3','FT_ISSMAT',	aCmp[1],	aCmp[2],		aCmp[3],;
		'ISS Mat.','ISS Mat.','ISS Mat.','Material Aplicado','Material Aplicado','Material Aplicado',;
		'@E 999,999,999.99','MaFisRef("LF_ISSMAT","MT100",M->FT_ISSMAT)','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Informar o valor da dedu็ใo ')
	aAdd (aHlpP, 'referente ao material aplicado ')
	aAdd (aHlpP, 'do documento fiscal. ')
	aHlpE	:=	aHlpS	:=	aHlpP
	PutHelp ('PFT_ISSMAT', aHlpP, aHlpE, aHlpS, .T.)
	// FT_RGESPST
	aHlpP	:=	{}
	Aadd(aSX3,{'SFT','C4','FT_RGESPST','C',1,0,;
		'Reg.Esp.ST','Reg.Esp.ST','Reg.Esp.ST','Regime Especial ST','Regime Especial ST','Regime Especial ST',;
		'@!','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Indica se a operacao deve ser tratada  ') 
	aAdd (aHlpP, 'como Regime Especial de Substituicao   ') 
	aAdd (aHlpP, 'Tributaria onde, mesmo nao existindo o ') 
	aAdd (aHlpP, 'calculo de Substituicao Tributaria no  ') 
	aAdd (aHlpP, 'lancamento do documento de entrada,    ') 
	aAdd (aHlpP, 'deverao ser gerados os registros 88 de ') 
	aAdd (aHlpP, 'Substituicao Tributaria do Sintegra de ') 
	aAdd (aHlpP, 'Minas Gerais. Este campo somente sera  ') 
	aAdd (aHlpP, 'utilizado nesta situacao.              ')
	aHlpE	:=	aHlpS	:=	aHlpP
	PutHelp ('PFT_RGESPST', aHlpP, aHlpE, aHlpS, .T.)
	// FT_VLFDSUL
	aHlpP	:=	{}
	Aadd(aSX3,{'SFT','C5','FT_VALFDS','N',14,2,;
		'Vl.Fundersul','Vl.Fundersul','Vl.Fundersul','Valor do Fundersul','Valor do Fundersul','Valor do Fundersul',;
		'@E 999,999,999.99','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Valor calculado no item referente ao   ')
	aAdd (aHlpP, 'Fundersul (Fundo de Desenvolvimento do ')
	aAdd (aHlpP, 'Sistema Rodoviแrio do Estado de Mato   ')
	aAdd (aHlpP, 'Grosso do Sul)                         ')
	aHlpE	:=	aHlpS	:=	aHlpP
	PutHelp ('PFT_VALFDS', aHlpP, aHlpE, aHlpS, .T.)
	// FT_PRFDSUL
	aHlpP	:=	{}                              
	Aadd(aSX3,{'SFT','C6','FT_PRFDSUL','N',12,8,;
		'Pr.Fundersul','Pr.Fundersul','Pr.Fundersul','Percentual Fundersul','Percentual Fundersul','Percentual Fundersul',;
		'@E 999.99999999','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Percentual da UFERMS (Unidade de Refe- ')
	aAdd (aHlpP, 'r๊ncia Fiscal do Estado do Mato Grosso ')
	aAdd (aHlpP, 'do Sul) utilizado no cแlculo do Funder-')
	aAdd (aHlpP, 'sul (Fundo de Desenvolvimento do Siste-')
	aAdd (aHlpP, 'ma Rodoviแrio do Estado de Mato Grosso ')
	aAdd (aHlpP, 'do Sul) do item.                       ')
	aHlpE	:=	aHlpS	:=	aHlpP
	PutHelp ('PFT_PRFDSUL', aHlpP, aHlpE, aHlpS, .T.)
	// FT_UFERMS
	Aadd(aSX3,{'SFT','C7','FT_UFERMS','N',14,2,;
		'UFERMS','UFERMS','UFERMS','Valor UFERMS','Valor UFERMS','Valor UFERMS',;
		'@E 999,999,999.999','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Valor da UFERMS (Unidade de Refer๊ncia ')
	aAdd (aHlpP, 'Fiscal do Estado do Mato Grosso do Sul)')
	aAdd (aHlpP, 'utilizado no cแlculo do Fundersul      ')
	aAdd (aHlpP, '(Fundo de Desenvolvimento do Sistema   ')
	aAdd (aHlpP, 'Rodoviแrio do Estado de Mato Grosso do ')
	aAdd (aHlpP, 'Sul) do item.                          ')
	aHlpE	:=	aHlpS	:=	aHlpP
	PutHelp ('PFT_UFERMS', aHlpP, aHlpE, aHlpS, .T.)
		
	//FT_ESTCRED
	aPHelpPor	:=	{"Informar o valor de estorno de    ",;
					"cr้dito/d้bito na aquisicao/venda  ",;
					"de uma determinada mercadoria.     ",;
					"Exemplo:                           ",;
					"Quando na saida interna incidir a  ",;
					"aliquota de 7%, a parcela do credi-",;
					"to fiscal utilizแvel deverแ corres-",;
					"ponder ao seguinte percentual:     ",;
					"                                   ",;
					"Aliq Int                 Credito   ",;
					"17% -------------------- 100%      ",;
					" 7% -------------------- X         ",;
					"                         X = 41,18%",;
					"                                   ",;
					"Portanto devera ser estornado o    ",;
					"percentual correspondente a 58,82% ",;
					"(100% - 41,18%) do credito na aqui-",;
					"si็ใo.                             ",;
					"Art.34, III, do Decreto n.14.876/91",;
					"(PE).                              "}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","C8","FT_ESTCRED","N",16,2,"Vl.Es.Cr/Deb","Vl.Es.Cr/Deb","Vl.Es.Cr/Deb",;
			"Valor Estorno Cred/Deb","Valor Estorno Cred/Deb","Valor Estorno Cred/Deb","@E 9,999,999,999.99",;
			'MaFisRef("LF_ESTCRED","MT100",M->FT_ESTCRED)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"","","","","","","","","","","",""})
	PutHelp("PFT_ESTCRED",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	//
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("FT_ESTCRED") .And. !SX3->X3_TITULO$"Vl.Es.Cr/Deb"
		RecLock("SX3")
		SX3->X3_TITULO 	:= "Vl.Es.Cr/Deb"
		SX3->X3_TITSPA 	:= "Vl.Es.Cr/Deb"
		SX3->X3_TITENG 	:= "Vl.Es.Cr/Deb"
		SX3->X3_DESCRIC := "Valor Estorno Cred/Deb"
		SX3->X3_DESCSPA := "Valor Estorno Cred/Deb"
		SX3->X3_DESCENG := "Valor Estorno Cred/Deb"
		MsUnLock()
	Endif

	//FT_CRDPRES
	aPHelpPor	:=	{"Valor do Cr้dito Presumido      "}					
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","C9","FT_CRDPRES","N",16,2,"Crd. Pres.","Crd. Pres.","Crd. Pres.",;
			"Credito Presumido","Credito Presumido","Credito Presumido","@E 9,999,999,999.99",;
			'MaFisRef("LF_CRDPRES","MT100",M->FT_CRDPRES)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"A","R","","","","","","","","","",""})
	PutHelp("PFT_CRDPRES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//FT_CRDTRAN
	aPHelpPor	:=	{"Valor do Cr้dito Presumido referen-",;
					"te เs presta็๕es de servi็os de     ",;
					"transporte.                         "}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","D0","FT_CRDTRAN","N",16,2,"Crd.Transp.","Crd.Transp.","Crd.Transp.",;
			"Cred. Pres. Transporte","Cred. Pres. Transporte","Cred. Pres. Transporte","@E 9,999,999,999.99",;
			'MaFisRef("LF_CRDTRAN","MT100",M->FT_CRDTRAN)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"A","R","","","","","","","","","",""})
	PutHelp("PFT_CRDTRAN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//FT_CRDZFM
	aPHelpPor	:=	{"Valor do Cr้dito Presumido referente",;
					"as entradas interestaduais para con- ",;
					"tribuintes da Zona Franca de Manaus. "}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","D1","FT_CRDZFM","N",16,2,"Cred. ZFM","Cred. ZFM","Cred. ZFM",;
			"Cred. Zona Franca Manaus","Cred. Zona Franca Manaus","Cred. Zona Franca Manaus","@E 9,999,999,999.99",;
			'MaFisRef("LF_CRDZFM","MT100",M->FT_CRDZFM)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"A","R","","","","","","","","","",""})
	PutHelp("PFT_CRDZFM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//FT_CRPRST
	aPHelpPor	:=	{"valor Credito Presumido Substituicao",;
					"Tributaria retido pelo contratante do",;
					"servico de transporte - Decreto      ",;
					"44.147/2005 (MG)                     "}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","D2","FT_CRPRST","N",16,2,"Cr Pr ST","Cr Pr ST","Cr Pr ST",;
			"Cred Pres ST Transporte","Cred Pres ST Transporte","Cred Pres ST Transporte","@E 9,999,999,999.99",;
			'MaFisRef("LF_CRPRST","MT100",M->FT_CRPRST)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"A","R","","","","","","","","","",""})
	PutHelp("PFT_CRPRST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//FT_CRPRELE
	aPHelpPor	:=	{"Valor do Cr้dito Presumido nas ope- ",;
					"ra็๕es de Saํda com o ICMS destacado ",;
					"sobre os produtos resultantes da     ",;
					"industrializa็ใo com componentes,    ",;
					"partes e pecas recebidos do exterior,",;
					"destinados a fabricacao de produtos  ",;
					"de informatica, eletronicos e tele-  ",;
					"comunicacoes, por estabelecimento    ",;
					"industrial desses setores. Trata-    ",;
					"mento conforme Art. 1บ do DECRETO    ",;
					"4.316 de 19 de Junho de 1995 (BA).  "}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","D3","FT_CRPRELE","N",16,2,"Vlr Cr Pr El","Vlr Cr Pr El","Vlr Cr Pr El",;
			"Vlr Crd Pres Eletronicos","Vlr Crd Pres Eletronicos","Vlr Crd Pres Eletronicos","@E 9,999,999,999.99",;
			'MaFisRef("LF_CRPRELE","MT100",M->FT_CRPRELE)',X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","S",;
			"A","R","","","","","","","","","",""})
	PutHelp("PFT_CRPRELE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSFT - Valor do credito presumido Simples Nacional - SC ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AADD(aSX3,{"SFT","D4","FT_CRPRSIM","N",16,2,"Cr Pres Simp","Cr Pres Simp","Cr Pres Simp",;
			"Crd Pres Simples","Crd Pres Simples","Crd Pres Simples","@E 9,999,999,999.99","",;
			X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","A","R","","","","","","","","","",""})
	
	aPHelpPor := {"Valor do Credito Presumido",;
			      "Simples Nacional - SC"}
	aPHelpEng := aPHelpSpa := aPHelpPor
	PutHelp("PFT_CRPRSIM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValores do ICMS referentes ao frete embarcador    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// FT_BASETST
	aHlpP	:=	{}
	aCmp	:=	RetTamCmp ('SF3', 'F3_BASETST', 'N', 14, 2)
	Aadd(aSX3,{'SFT','D1','FT_BASETST',	aCmp[1],	aCmp[2],		aCmp[3],;
		'Base ST tran','Base ST tran','Base ST tran',;
		'Base ICMS ST transporte','Base ICMS ST transporte','Base ICMS ST transporte',;
		'@E 999,999,999.99','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Base de cแlculo do ICMS de Substitui็ใo')
	aAdd (aHlpP, 'Tributแria calculado sobre o valor do  ')
	aAdd (aHlpP, 'frete aut๔nomo, valor esse calculado   ')
	aAdd (aHlpP, 'em separado do ICMS da mercadoria      ')
	aAdd (aHlpP, 'transportada.                          ')
	PutHelp ('PFT_BASETST', aHlpP, aHlpE, aHlpS, .T.)
	// FT_ALIQTST
	aHlpP	:=	{}
	Aadd(aSX3,{'SFT','D2','FT_ALIQTST','N',5,2,;                     
		'Aliq ST tran','Aliq ST tran','Aliq ST tran',;
		'Aliq. ICMS ST transporte','Aliq. ICMS ST transporte','Aliq. ICMS ST transporte',;
		'@E 99.99','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Alํquota do ICMS de Substitui็ใo       ')
	aAdd (aHlpP, 'Tributแria calculado sobre o valor do  ')
	aAdd (aHlpP, 'frete aut๔nomo, valor esse calculado   ')
	aAdd (aHlpP, 'em separado do ICMS da mercadoria      ')
	aAdd (aHlpP, 'transportada.                          ')
	PutHelp ('PFT_ALIQTST', aHlpP, aHlpE, aHlpS, .T.)
	// FT_VALTST
	aHlpP	:=	{}
	aCmp	:=	RetTamCmp ('SF3', 'F3_VALTST', 'N', 14, 2)
	Aadd(aSX3,{'SFT','D3','FT_VALTST',	aCmp[1],	aCmp[2],		aCmp[3],;
		'Val. ST tran','Val. ST tran','Val. ST tran',;
		'Valor ICMS ST transporte','Valor ICMS ST transporte','Valor ICMS ST transporte',;
		'@E 999,999,999.99','','€€€€€€€€€€€€€€ ','','',	1,'€','','','','N','A','','','','','','','','','','',''})
	aAdd (aHlpP, 'Valor do ICMS de Substitui็ใo          ')
	aAdd (aHlpP, 'Tributแria calculado sobre o valor do  ')
	aAdd (aHlpP, 'frete aut๔nomo, valor esse calculado   ')
	aAdd (aHlpP, 'em separado do ICMS da mercadoria      ')
	aAdd (aHlpP, 'transportada.                          ')
	PutHelp ('PFT_VALTST', aHlpP, aHlpE, aHlpS, .T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOperacoes referente a Antecipacao Tributaria de ICMS (Dif.Aliquota) ณ
	//ณDecreto 8.963/2004 - Bahia                                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//FT_ANTICMS
	AADD(aSX3,{"SFT","D4","FT_ANTICMS","C",1,0,"Antecip.ICMS","Antecip.ICMS","Antecip.ICMS",;
			"Antecipa็ใo Tribut. ICMS","Antecipa็ใo Tribut. ICMS","Antecipa็ใo Tribut. ICMS","@!","",;
			X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","","","","","","","","","","","","",""})
	aPHelpPor	:=	{"Indica se a opera็ใo deve ser tratada  ",; 
					 "como Antecipa็ใo Tributแria de ICMS.   ",; 
					 "Para essas operacoes                   ",;
					 "o valor da Antecipacao Tributaria      ",; 
					 " nใo serแ agregado ao valor 			 ",; 
					 "do custo no produto.                   ",;
					 "1=Sim - Indica opera็ใo com Antec.ICMS ",; 
					 "2=Nใo - Indica opera็ใo sem Antec.ICMS "}

	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PFT_ANTICMS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//FT_VALANTI
	AADD(aSX3,{"SFT","D5","FT_VALANTI","N",14,2,"Val Ant.ICMS","Val Ant.ICMS","Val Ant.ICMS",;
			"Valor Antecipa็ใo ICMS","Valor Antecipa็ใo ICMS","Valor Antecipa็ใo ICMS","@E 999,999,999.99",;
			"",X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","","","","","",;
			"",;
			"",;
			"",;
			"","","","",""})            		
	aPHelpPor	:=	{"Valor Antecipa็ใo Tributแria de ICMS. "}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PFT_VALANTI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//FT_CRPREPR
	aPHelpPor	:=	{"Valor do Credito Presumido conforme",;
					"RICMS - (Art. 4) - Anexo III - PR."}
	aPHelpEng	:=	aPHelpSpa	:=	aPHelpPor
	AADD(aSX3,{"SFT","","FT_CRPREPR","N",14,2,"Crd Pres PR","Crd Pres PR","Crd Pres PR",;
			"Cr้dito Presumido Paranแ","Cr้dito Presumido Paranแ","Cr้dito Presumido Paranแ","@E 9,999,999,999.99",;
			"",X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","",;
			"","","","","","","","","","","",""})
	PutHelp("PFT_CRPREPR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSFT - Valor do credito presumido Rondonia  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AADD(aSX3,{"SFT","","FT_CRPRERO","N",14,2,"Cr Pres RO","Cr Pres RO","Cr Pres RO",;
		"Cred. Presumido Rondonia","Cred. Presumido Rondonia","Cred. Presumido Rondonia","@E 999,999,999.99","",;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","A","R","","","","","","","","","",""})
	
	aPHelpPor := {"Valor do Credito Presumido conforme",;
					" Lei 1.473/2005 - RO."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	PutHelp("PFT_CRPRERO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	// FT_CHVNFE
	AADD(aSX3,{"SFT","D7","FT_CHVNFE","C",44,0,"Chave Nfe","Chave Nfe","Chave Nfe",;
			"Chave Nfe","Chave Nfe","Chave Nfe","@!",;
			"",X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","N","","","","","","","","","","","",""})
	// Help do Campo FT_CHVNFE
	aPHelpPor	:=	{"Numero da chave de acesso",;
	                 " da Nfe."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PFT_CHVNFE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//FT_CSTPIS
	AADD(aSX3,{"SFT","","FT_CSTPIS","C",2,0,"Sit.Trib.PIS","Sit.Trib.PIS","Sit.Trib.PIS",;
			"Cod.Sit.Trib. PIS","Cod.Sit.Trib. PIS","Cod.Sit.Trib. PIS","@!",;
			'',X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","","","","","",;
			"","","","","","","",""})  
	aPHelpPor	:=	{"Situa็ใo tributแria do PIS."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PFT_CSTPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	//FT_CSTCOF
	AADD(aSX3,{"SFT","","FT_CSTCOF","C",2,0,"Sit.Trib.COFINS","Sit.Trib.COFINS","Sit.Trib.COFINS",;
			"Cod.Sit.Trib. COF","Cod.Sit.Trib. COF","Cod.Sit.Trib. COF","@!",;
			'',X3_USADO_EMUSO,"","",1,;
			X3_RESER,"","","S","","","","","",;
			"","","","","","","",""})  
	aPHelpPor	:=	{"Situa็ใo tributแria do COFINS."}
	aPHelpEng := aPHelpPor
	aPHelpSpa := aPHelpPor
	PutHelp("PFT_CSTCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica็ใo do Tamanho e picture do campo FT_CODNFE ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(2)
 		If DbSeek("FT_CODNFE")
 		    RecLock("SX3")
			If  SX3->X3_PICTURE <> "@!"
				SX3->X3_PICTURE := "@!"
			EndIf
			If SX3->X3_TAMANHO == 8	
				SX3->X3_TAMANHO := 24
			EndIf    
			MsUnLock()
			aAdd(aArqUpd,"SFT")
		EndIf         
		
 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica็ใo do valid do campo FT_CTIPI.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(2)
 		If DbSeek("FT_CTIPI")
			If Alltrim(SX3->X3_VALID)<>'MAFISREF ("LF_CTIPI","MT100",M->FT_CTIPI)'
				RecLock("SX3")
				SX3->X3_VALID 	:= 'MAFISREF ("LF_CTIPI","MT100",M->FT_CTIPI)'
				MsUnLock()
			EndIf
		EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAltera็ใo no reserv do campo FT_PRCUNIT.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(2)
 		If DbSeek("FT_PRCUNIT")
			If Alltrim(SX3->X3_RESERV)<>X3_RESER
				RecLock("SX3")
				SX3->X3_RESERV 	:= X3_RESER
				MsUnLock()
			EndIf
		EndIf
			
		
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSFT - Valor do credito presumido Rondonia conforme "RICMS - (Art. 39) - Anexo IV - RO" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//FT_CRPRRON
	AADD(aSX3,{"SFT","","FT_CRPRRON","N",14,2,"Cr Pr RON","Cr Pr RON","Cr Pr RON",;
		"Cred. Pres. RO Art 39","Cred. Pres. RO Art 39","Cred. Pres. RO Art 39","@E 999,999,999.99","",;
		X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","A","R","","","","","","","","","",""})
	
	aPHelpPor := {"Valor do Credito Presumido conforme",;
					"RICMS - (Art. 39) - Anexo IV - RO."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	PutHelp("PFT_CRPRRON",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)



	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica็ใo do Tamanho e picture do campo FT_MARGEM ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(2)	
	If dbSeek("FT_MARGEM") .And. SX3->X3_TAMANHO < 6
		RecLock("SX3",.F.) 
		SX3->X3_TAMANHO	:= 6
		SX3->X3_PICTURE	:= "@e 999.99"
		MsUnLock()
	Else			
		AADD(aSX3,{"SFT","","FT_MARGEM","N",6,2,"Margem","Margem","Margem",;
			"Margem Solidแrio","Margem Solidแrio","Margem Solidแrio","@E 999.99","",;
			X3_USADO_EMUSO,"","",1,X3_RESER,"","","S","N","A","R","","","","","","","","","",""})
	EndIf
	aPHelpPor := {"Valor da Margem Solidแrio"}
	aPHelpEng := aPHelpSpa := aPHelpPor
	PutHelp("PFT_MARGEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	// FT_PAUTPIS
	aPHelpPor := {"Informe o valor da pauta do imposto."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	AADD(aSX3,{"SFT","","FT_PAUTPIS","N",12,2,"PIS Pauta","PIS Pauta","PIS Pauta",;
			"Valor do PIS de Pauta","Valor do PIS de Pauta","Valor do PIS de Pauta","@e 9,999,999.99","",X3_USADO_EMUSO,"","",1,;
			X3_RESER_NUMERICO,"","","S","N","A","R","","","","","","","","","",""})
	PutHelp("PFT_PAUTPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	// FT_PAUTCOF
	aPHelpPor := {"Informe o valor da pauta do imposto."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	AADD(aSX3,{"SFT","","FT_PAUTCOF","N",12,2,"Cofins Pauta","Cofins Pauta","Cofins Pauta",;
			"Valor do Cofins de Pauta","Valor do Cofins de Pauta","Valor do Cofins de Pauta","@e 9,999,999.99","",X3_USADO_EMUSO,"","",1,;
			X3_RESER_NUMERICO,"","","S","N","A","R","","","","","","","","","",""})
	PutHelp("PFT_PAUTCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
	// FT_PAUTIPI
	aPHelpPor := {"Informe o valor da pauta do imposto."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	AADD(aSX3,{"SFT","","FT_PAUTIPI","N",9,2,"IPI Pauta","IPI Pauta","IPI Pauta",;
			"Valor do IPI de Pauta","Valor do IPI de Pauta","Valor do IPI de Pauta","@e 99,999.99","",X3_USADO_EMUSO,"","",1,;
			X3_RESER_NUMERICO,"","","S","N","A","R","","","","","","","","","",""})
	PutHelp("PFT_PAUTIPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	// FT_PAUTIC
	aPHelpPor := {"Informe o valor da pauta do imposto."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	AADD(aSX3,{"SFT","","FT_PAUTIC","N",14,2,"ICMS Pauta","ICMS Pauta","ICMS Pauta",;
			"Valor do ICMS de Pauta","Valor do ICMS de Pauta","Valor do ICMS de Pauta","@e 999,999,999.99","",X3_USADO_EMUSO,"","",1,;
			X3_RESER_NUMERICO,"","","S","N","A","R","","","","","","","","","",""})
	PutHelp("PFT_PAUTIC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	// FT_PAUTST
	aPHelpPor := {"Informe o valor da pauta do imposto."}
	aPHelpEng := aPHelpSpa := aPHelpPor
	AADD(aSX3,{"SFT","","FT_PAUTST","N",14,2,"ICMS ST Pauta","ICMS ST Pauta","ICMS ST Pauta",;
			"Valor do ICMS ST de Pauta","Valor do ICMS ST de Pauta","Valor do ICMS ST de Pauta","@e 999,999,999.99","",X3_USADO_EMUSO,"","",1,;
			X3_RESER_NUMERICO,"","","S","N","A","R","","","","","","","","","",""})
	PutHelp("PFT_PAUTST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

	//
	DbSelectArea("SX3")
	ProcRegua (Len(aSX3))
	SX3->(DbSetOrder (2))
	For nI := 1 To Len (aSX3)
		If !Empty(aSx3[nI,3]) .And. !SX3->(dbSeek(PadR(aSX3[nI,3],Len(SX3->X3_CAMPO))))
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณA ordem sera analisada no momento da gravacao visto que    ณ
			//ณa base pode conter alguns dos campos informados neste      ณ
			//ณfonte para gravacao. Neste caso, se definissemos a ordem   ณ
			//ณno momento da criacao do array aSX3, algumas ordem ficariamณ
			//ณperdidas no SX3.                                           ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aSX3[nI,2] 	:= ProxOrdem(aSX3[nI,1])
			//
			lSX3	:= .T.
			If !(aSX3[nI, 1]$cAlias)
				cAlias	+=	aSX3[nI, 1]+"/"
				aAdd (aArqUpd, aSX3[nI, 1])			
			EndIf
			//
			RecLock("SX3", .T.)
				For nJ := 1 To Len (aSX3[nI])
					If (SX3->(FieldPos (aEstrut[nJ]))>0)
						SX3->(FieldPut (FieldPos (aEstrut[nJ]), aSX3[nI][nJ]))
					EndIf
				Next nJ
			dbCommit()
			MsUnLock()
			
		//Correcao dos campos que sairam com ordem "ZZ", pois o tratamento era diferente da versao 811 e passou despercebido.
		ElseIf (AllTrim(aSx3[nI,3])$"FT_ISSMAT/FT_RGESPST/FT_VALFDS/FT_PRFDSUL/FT_UFERMS")	
			lSX3	:= .T.
			If !(aSX3[nI, 1]$cAlias)
				cAlias	+=	aSX3[nI, 1]+"/"
				aAdd (aArqUpd, aSX3[nI, 1])			
			EndIf
		
			RecLock("SX3", .F.)
			SX3->X3_ORDEM	:=	aSx3[nI,2]
			dbCommit()
			MsUnLock()
		EndIf
		//
		IncProc ("Atualizando Dicionario de Dados...")
	Next nI
	//
	If (lSX3)
		cTexto	:=	"- Tabela de estruturas foi alterada. Favor reindexar a tabela: SX3"+CHR(13)+CHR(10)
		cTexto	+=	CHR(13)+CHR(10)
	EndIf
Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISAtuSX9 บAutor  ณMicrosiga           บ Data ณ  01/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualizando a tabela de relacionamentos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FISAtuSX9()
	Local	cTexto 	:= 	""
	Local 	lSX9	:= 	.F.
	Local 	lNew	:= 	.F.
	Local 	aSX9   	:= 	{}
	Local 	aEstrut	:= 	{}
	Local 	nI		:= 	0
	Local 	nJ      := 	0
	//
	aEstrut := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE"}
	//
	ProcRegua (Len (aSX9))
	//
	DbSelectArea ("SX9")
		SX9->(DbSetOrder (2))
	//
	For nI := 1 To Len (aSX9)
		If !SX9->(DbSeek (aSX9[nI][3]+aSX9[nI][1]))
			lNew	:=	.T.
		Else
			lNew	:=	.F.
		EndIf
		//
		lSX9 := .T.
		//
		RecLock ("SX9", lNew)
			For nJ := 1 To Len (aSX9[nI])
				If (FieldPos (aEstrut[nJ])>0)
					FieldPut (FieldPos(aEstrut[nJ]), aSX9[nI][nJ])
				EndIf
			Next nJ
			dbCommit ()
		MsUnLock ()
		IncProc ("Atualizando Indices...")
	Next nI
    //
	If (lSX9)
		cTexto := "- Tabela de Relacionamentos foi alterada. Favor reindexar a tabela: SX9"+CHR(13)+CHR(10)
		cTexto += CHR(13)+CHR(10)
	EndIf
Return (cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFISAtuPRG บAutor  ณMicrosiga           บ Data ณ  01/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se os programas envolvidos na criacao/alimentacao  บฑฑ
ฑฑบ          ณ da nova tabela estao compativeis                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FISAtuPRG()
	Local	cTexto 	:= 	"- Certifique-se que os programas MATXFIS.PRX e FISXFUN.PRX estejam atualizados com data a partir de 11/01/2006."+CHR(13)+CHR(10)
	//
	cTexto += CHR(13)+CHR(10)
Return (cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณMicrosiga             ณ Data ณ07/01/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao FIS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()

	Local nLoop := 0 
	//
	For nLoop := 1 To 20
		dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
		If !Empty( Select( "SM0" ) ) 
			lOpen := .T. 
			dbSetIndex("SIGAMAT.IND") 
			Exit	
		EndIf
		Sleep( 500 ) 
	Next nLoop 
	//
	If !lOpen
		Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
	EndIf                                 
Return (lOpen)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProxOrdem บAutor  ณMicrosiga           บ Data ณ  13/01/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica a proxima ordem no SX3 para criacao de novos camposบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigafis                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProxOrdem (cTabela, cOrdem)
	Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","Y","Z"}
	Local cProxOrdem:= ""
	Local nX		:= 0 
	Local aAreaSX3 := SX3->(GetArea())
    //
	Default cOrdem	:= ""
	//
	// Verificando a ultima ordem utilizada
	If Empty(cOrdem)
		dbSelectArea("SX3")
		dbSetOrder(1)
		MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Endif
	//
	// Criando a nova ordem para o cadastro do novo campo
	If Val(SubStr(cOrdem,2,1)) < 9
		cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
	Else
		For nX := 1 To Len(aOrdem)
			If aOrdem[nX] == SubStr(cOrdem,1,1)
				Exit
			Endif
		Next
		cProxOrdem 	:= aOrdem[nX+1] + "0"
	Endif 
	SX3->(RestArea(aAreaSX3))
Return (cProxOrdem)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetTamCmp บAutor  ณMicrosiga           บ Data ณ  13/01/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o tamanho padrao para um determinado campo conforme บฑฑ
ฑฑบ          ณ um outro passado como modelo.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigafis                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetTamCmp (cAls, cCampo, cTp, nTam, nDec)
	Local	aCmp	:=	{}
	Local aAreaSX3 := SX3->(GetArea())
	//
	If (cAls)->(FieldPos (cCampo))>0
		aAdd (aCmp, TamSx3(cCampo)[3])
		aAdd (aCmp, TamSx3(cCampo)[1])
		aAdd (aCmp, TamSx3(cCampo)[2])
		//
		SX3->(DbSetOrder (2))
		If (SX3->(DbSeek (cCampo)))
			aAdd (aCmp, SX3->X3_ORDEM)
		Else
			aAdd (aCmp, ProxOrdem (cAls))
		EndIf
	Else
		aAdd (aCmp, cTp)
		aAdd (aCmp, nTam)
		aAdd (aCmp, nDec)
		aAdd (aCmp, ProxOrdem (cAls))
	EndIf                              
	SX3->(RestArea(aAreaSX3))
Return (aCmp)
