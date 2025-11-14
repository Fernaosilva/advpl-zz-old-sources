#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIGAT "Á€" 
#DEFINE X3_NAOOBRIGAT "šÀ" 

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdFAT08  ³ Autor ³TOTVS                  ³ Data ³ 27/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Criação das tabelas a AGG e AGH no Faturamento  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaFAT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function UpdFAT08()  

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da base de dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| FATProc02(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATProc02 ³ Autor ³Kleber Dias Gomes      ³ Data ³27/09/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao Faturamento                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FATProc02(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 05 //SIGAFAT
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizando as tabelas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Criando novas tabelas...")
			cTexto += FATAtuSX2()
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += FATAtuSX3()
			

			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+FWGETCODFILIAL+"-"+SM0->M0_NOME) 
			cTexto += FATAtuSIX()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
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
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FATAtuSIX ³ Autor ³Kleber Dias Gomes      ³ Data ³27/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao SIGAFAT                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FATAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

//
// Tabela AGG
//
aAdd( aSIX, {'AGG','1','AGG_FILIAL+AGG_PEDIDO+AGG_FORNEC+AGG_LOJA+AGG_ITEMPD+AGG_ITEM','Documento +  Forn/Cliente + Loja + Item da PD + Item','Documento +  Forn/Cliente + Loja + Item da PD + Item','Documento +  Forn/Cliente + Loja + Item da PD + Item','S','','','S'} )
aAdd( aSIX, {'AGG','2','AGG_FILIAL+AGG_PEDIDO+AGG_ITEMPD+AGG_ITEM','Documento + Item da PD + Item','Documento + Item da PD + Item','Documento + Item da PD + Item','S','','','S'} )
//
// Tabela AGH
//
aAdd( aSIX, {'AGH','1','AGH_FILIAL+AGH_NUM+AGH_SERIE+AGH_FORNEC+AGH_LOJA+AGH_ITEMPD+AGH_ITEM','Documento + Serie + Forn/Cliente + Loja + Item da PD + Item ','Documento + Serie + Forn/Cliente + Loja + Item da PD + Item ','Documento + Serie + Forn/Cliente + Loja + Item da PD + Item ','S','','','S'} )
aAdd( aSIX, {'AGH','2','AGH_FILIAL+AGH_NUM+AGH_SERIE+AGH_ITEMPD+AGH_ITEM','Documento + Serie + Item da PD + Item ','Documento + Serie + Item da PD + Item ','Documento + Serie + Item da PD + Item ','S','','','S'} )

		
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ FATAtuSX3 ³ Autor ³ TOTVS ³ Data ³ 17/06/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATAtuSX3()
Local aSXG      := {}
Local aSX3      := {} // Novos campos
Local aSX3Ordem := {} // Redefine apenas a ordem dos campos informado no array
Local aEstrut   := {}
Local aSX3Copia := {}
Local i         := 0
Local j         := 0
Local lSX3	    := .F.
Local cTexto    := ''
Local cAlias    := ''
Local cUltCpo   := ''
Local nOrdSX3   := SX3->( IndexOrd() )
Local nTamFilial:= FATTamSXG("033",2)
Local nNumNota  := FATTamSXG("018",2)
Local nTamFornec:= FATTamSXG("001",6)
Local nTamLoja  := FATTamSXG("002",2)
Local nTamConta	:= FATTamSXG("003",20)
Local nTamCC	:= FATTamSXG("004",9)
Local nTamItem	:= FATTamSXG("005",9)
Local nTamClasse:= FATTamSXG("006",9)


aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
             "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
             "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
             "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"	  }

/* Identificando os campos do SX3 na matriz aEstrut
01-X3_ARQUIVO  02-X3_ORDEM	  03-X3_CAMPO    04-X3_TIPO     05-X3_TAMANHO  06-X3_DECIMAL  07-X3_TITULO  08-X3_TITSPA
09-X3_TITENG   10-X3_DESCRIC  11-X3_DESCSPA  12-X3_DESCENG  13-X3_PICTURE  14-X3_VALID    15-X3_USADO   16-X3_RELACAO
17-X3_F3       18-X3_NIVEL    19-X3_RESERV   20-X3_CHECK    21-X3_TRIGGER  22-X3_PROPRI   23-X3_BROWSE  24-X3_VISUAL
25-X3_CONTEXT  26-X3_OBRIGAT  27-X3_VLDUSER  28-X3_CBOX     29-X3_CBOXSPA  30-X3_CBOXENG  31-X3_PICTVAR 32-X3_WHEN
33-X3_INIBRW   34-X3_GRPSXG   35-X3_FOLDER   36-X3_PYME
*/

// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
// 1- campo filial
// 2-campo obrigatorio
// 3-campo nao obrigatorio
// 4-campo nao visivel 
aSX3Copia := {	{"CT5_FILIAL"}, {"A1_NOME"}, {"CT5_HIST"}, {"CTS_CODPLA"}, {"CTS_CTASUP"}} 

SX3->( DbSetOrder(2) )
For i := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[i,1]) )
	Aadd( aSX3Copia[i], SX3->X3_USADO )
	Aadd( aSX3Copia[i], SX3->X3_RESERV )
Next

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela AGG
//
aAdd( aSX3, {'AGG','01','AGG_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','','',aSX3Copia[01,2],'','',1,	aSX3Copia[01,3],'','','','N','V','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'AGG','02','AGG_PEDIDO','C',6,0,'Documento','Documento','Document','Numero do Documento/Nota','Numero del Documento/Nota','Document Number/Note','@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','03','AGG_FORNEC','C',nTamFornec,0,'Forn/Cliente','Prov/Cliente','Supp./Cus.','Codigo do Forn/Cliente','Cod.de Proveedor/Cliente','Supplier/Customer Code','@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','001','','S'} )
aAdd( aSX3, {'AGG','04','AGG_LOJA','C',nTamLoja,0,'Loja','Tienda','Unit','Loja do Forn/Cliente','Tienda Proveedor/Cliente',"Supplier/Customer's Unit",'@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','002','','S'} )
aAdd( aSX3, {'AGG','05','AGG_ITEMPD','C',TamSX3("C6_ITEM")[1],0,'Item da NF','Item Factura','NF Item','Item da Nota Fiscal','Item de Factura','NF Item','@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','06','AGG_ITEM','C',2,0,'Item','Item','Item','Item do Rateio por CC','Item de Prorrateo por CC','Prorate Item per CC','@!','',aSX3Copia[03,3],'','',1,	aSX3Copia[03,3],'','','','N','V','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','07','AGG_PERC','N',6,2,'% Rat.','% Prorrateo','Pror. %','% Rateio do Item','% Prorrateo del Item','Item Proration %','@E 9999.99','',aSX3Copia[03,2],'','',1,aSX3Copia[03,3],'','','','N','','','','Positivo()','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','08','AGG_CC','C',nTamCC,0,'C. de Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','(Vazio() .Or. CTB105CC())',aSX3Copia[03,2],'','CTT',1,aSX3Copia[03,3],'','','','N','','','','','','','','','','','004','','S'} )
aAdd( aSX3, {'AGG','09','AGG_CONTA','C',nTamConta,0,'C Contabil','C. Contable','Ledger Acct.','Conta Contabil','Cuenta Contable','Ledger Account','@!','vazio().or. Ctb105Cta()',aSX3Copia[03,2],'','CT1',1,aSX3Copia[03,3],'','','','N','','','','','','','','','','','003','','S'} )
aAdd( aSX3, {'AGG','10','AGG_ITEMCT','C',nTamItem,0,'Item Conta','Item Cuenta','Acc. Item','Item da Conta Contabil','Item de Cuenta Contable','Ledger Account Item','@!','Vazio().Or. Ctb105Item()',aSX3Copia[03,2],'','CTD',1,aSX3Copia[03,3],'','','','N','','','','','','','','','','','005','','S'} )
aAdd( aSX3, {'AGG','11','AGG_CLVL','C',nTamClasse,0,'Classe Valor','Clase Valor','Value Class','Classe Valor Contabil','Clase Valor Contable','Accounting Value Class','@!','Vazio().Or. Ctb105ClVl()',aSX3Copia[03,2],'','CTH',1,aSX3Copia[03,3],'','','','N','','','','','','','','','CtbInUse()','','006','','S'} )
aAdd( aSX3, {'AGG','12','AGG_CUSTO1','N',14,2,'Custo Moeda1','Costo Mon. 1','Cost Curr.1','Custo de Entrada Moeda 1','Costo de Entrada Moneda 1','Inflow Cost Currency 1','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','13','AGG_CUSTO2','N',14,2,'Custo Moeda2','Costo Mon. 2','Cost Curr.2','Custo de Entrada Moeda 2','Costo de Entrada Moneda 2','Inflow Cost Currency 2','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','14','AGG_CUSTO3','N',14,2,'Custo Moeda3','Costo Mon. 3','Cost Curr.3','Custo de Entrada Moeda 3','Costo de Entrada Moneda 3','Inflow Cost Currency 3','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','15','AGG_CUSTO4','N',14,2,'Custo Moeda4','Costo Mon. 4','Cost Curr.4','Custo de Entrada Moeda 4','Costo de Entrada Moneda 4','Inflow Cost Currency 4','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGG','16','AGG_CUSTO5','N',14,2,'Custo Moeda5','Costo Mon. 5','Cost Curr.5','Custo de Entrada Moeda 5','Costo de Entrada Moneda 5','Inflow Cost Currency 5','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )

//
// Tabela AGH
//
aAdd( aSX3, {'AGH','01','AGH_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','','',aSX3Copia[01,2],'','',1,	aSX3Copia[01,3],'','','','N','V','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'AGH','02','AGH_NUM','C',nNumNota,0,'Documento','Documento','Document','Numero do Documento/Nota','Numero del Documento/Nota','Document Number/Note','@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','018','','S'} )
aAdd( aSX3, {'AGH','03','AGH_SERIE','C',TAMSX3("F2_SERIE")[1],0,'Serie ','Serie ','Serie ','Serie ','Serie ','Serie ','@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','04','AGH_FORNEC','C',nTamFornec,0,'Forn/Cliente','Prov/Cliente','Supp./Cus.','Codigo do Forn/Cliente','Cod.de Proveedor/Cliente','Supplier/Customer Code','@!','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','V','','','','','','','','','','001','','S'} )
aAdd( aSX3, {'AGH','05','AGH_LOJA','C',nTamLoja,0,'Loja','Tienda','Unit','Loja do Forn/Cliente','Tienda Proveedor/Cliente',"Supplier/Customer's Unit",'@!','',aSX3Copia[04,2],'','',1,	aSX3Copia[04,3],'','','','N','V','','','','','','','','','','002','','S'} )
aAdd( aSX3, {'AGH','06','AGH_ITEMPD','C',TamSX3("D2_ITEM")[1],0,'Item da NF','Item Factura','NF Item','Item da Nota Fiscal','Item de Factura','NF Item','@!','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','07','AGH_ITEM','C',2,0,'Item','Item','Item','Item do Rateio por CC','Item de Prorrateo por CC','Prorate Item per CC','@!','',aSX3Copia[03,2],'','',1,aSX3Copia[03,3],'','','','N','V','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','08','AGH_PERC','N',6,2,'% Rat.','% Prorrateo','Pror. %','% Rateio do Item','% Prorrateo del Item','Item Proration %','@E 9999.99','',aSX3Copia[03,2],'','',1,aSX3Copia[03,3],'','','','N','','','','Positivo()','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','09','AGH_CC','C',nTamCC,0,'C. de Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','(Vazio() .Or. CTB105CC())',aSX3Copia[03,2],'','CTT',1,	aSX3Copia[03,3],'','','','N','','','','','','','','','','','004','','S'} )
aAdd( aSX3, {'AGH','10','AGH_CONTA','C',nTamConta,0,'C Contabil','C. Contable','Ledger Acct.','Conta Contabil','Cuenta Contable','Ledger Account','@!','vazio().or. Ctb105Cta()',aSX3Copia[03,2],'','CT1',1,aSX3Copia[03,3],'','','','N','','','','','','','','','','','003','','S'} )
aAdd( aSX3, {'AGH','11','AGH_ITEMCT','C',nTamItem,0,'Item Conta','Item Cuenta','Acc. Item','Item da Conta Contabil','Item de Cuenta Contable','Ledger Account Item','@!','Vazio().Or. Ctb105Item()',aSX3Copia[03,2],'','CTD',1,aSX3Copia[03,3],'','','','N','','','','','','','','','','','005','','S'} )
aAdd( aSX3, {'AGH','12','AGH_CLVL','C',nTamClasse,0,'Classe Valor','Clase Valor','Value Class','Classe Valor Contabil','Clase Valor Contable','Accounting Value Class','@!','Vazio().Or. Ctb105ClVl()',aSX3Copia[03,2],'','CTH',1,aSX3Copia[03,3],'','','','N','','','','','','','','','CtbInUse()','','006','','S'} )
aAdd( aSX3, {'AGH','13','AGH_CUSTO1','N',14,2,'Custo Moeda1','Costo Mon. 1','Cost Curr.1','Custo de Entrada Moeda 1','Costo de Entrada Moneda 1','Inflow Cost Currency 1','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','14','AGH_CUSTO2','N',14,2,'Custo Moeda2','Costo Mon. 2','Cost Curr.2','Custo de Entrada Moeda 2','Costo de Entrada Moneda 2','Inflow Cost Currency 2','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','15','AGH_CUSTO3','N',14,2,'Custo Moeda3','Costo Mon. 3','Cost Curr.3','Custo de Entrada Moeda 3','Costo de Entrada Moneda 3','Inflow Cost Currency 3','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','16','AGH_CUSTO4','N',14,2,'Custo Moeda4','Costo Mon. 4','Cost Curr.4','Custo de Entrada Moeda 4','Costo de Entrada Moneda 4','Inflow Cost Currency 4','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'AGH','17','AGH_CUSTO5','N',14,2,'Custo Moeda5','Costo Mon. 5','Cost Curr.5','Custo de Entrada Moeda 5','Costo de Entrada Moneda 5','Inflow Cost Currency 5','@E 999,999,999.99','',aSX3Copia[04,2],'','',1,aSX3Copia[04,3],'','','','N','','','','','','','','','','','','','S'} )

aAdd( aSX3, {'SC6',ProxSX3('SC6','C6_RATEIO'),'C6_RATEIO','C',1,0,'Rateio','Rateio','Rateio','Rateio','Rateio','Rateio','@!',"",aSX3Copia[03,2],"'2'",'',1,aSX3Copia[03,3],'','','','N','','','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S'} )
aAdd( aSX3, {'SD2',ProxSX3('SD2','D2_RATEIO'),'D2_RATEIO','C',1,0,'Rateio','Rateio','Rateio','Rateio','Rateio','Rateio','@!',"",aSX3Copia[03,2],"'2'",'',1,aSX3Copia[03,3],'','','','N','','','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S'} )

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_ARQUIVO' } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_ORDEM'   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_CAMPO'   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_TAMANHO' } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_GRPSXG'  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

dbSelectArea("SX3")
dbSetOrder(1)

ProcRegua(Len(aSx3))

For i:= 1 To Len(aSx3)
	If !Empty(aSx3[i][1])
		If !dbSeek(aSx3[i,1]+aSx3[i,2])
			lSX3	:= .T.
			If !(aSx3[i,1]$cAlias)
				cAlias += aSx3[i,1]+"/"
				If Ascan(aArqUpd,aSX3[i,1]) == 0
					aAdd(aArqUpd,aSX3[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") 	
		EndIf
	EndIf
Next i

If lSX3
	cTexto := 'Tabelas atualizadas : '+cAlias+CRLF 
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ FATAtuSX2 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX2                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela AGG
//
aAdd( aSX2, {'AGG',cPath,'AGG'+cEmpr,'Rateio Pedido de Venda','Rateio Pedido de Venda','Rateio Pedido de Venda',0,'E','E','E','S','AGG_FILIAL+AGG_PEDIDO+AGG_FORNEC+AGG_LOJA+AGG_ITEMPD+AGG_ITEM',"E","E"} )

//
// Tabela AGH
//
aAdd( aSX2, {'AGH',cPath,'AGH'+cEmpr,'Rateio Nota Fiscal Saida','Rateio Nota Fiscal Saida','Rateio Nota Fiscal Saida',0,'E','E','E','S','AGH_FILIAL+AGH_NUM+AGH_SERIE+AGH_FORNEC+AGH_LOJA+AGH_ITEMPD+AGH_ITEM',"E","E"} )


ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("CTQ")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2 := .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			//Comentado linha abaixo pois esta cadastrando todas
			//as tabelas com modo igual a "E", pois esta igua-
			//lando a tabela CTQ conforme definodo acima
			//SX2->X2_MODO    := cModo
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") // //
		EndIf	
	EndIf
Next i

If lSX2
	cTexto += "Incluidas novas perguntas no SX2."+cAlias+CRLF //
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³TamSXG ³ Autor ³ Alvaro Camillo Neto  	³ Data ³ 14/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função que retorna tamanho do campo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FATTamSXG(cGrupo,nTamPad)
Local nSize := 0

DbSelectArea("SXG")
DbSetOrder(1)

IF DbSeek(cGrupo)
	nSize := SXG->XG_SIZE
Else
	nSize := nTamPad
Endif

Return nSize

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
	
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

