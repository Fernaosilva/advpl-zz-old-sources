
#INCLUDE "Protheus.ch"
#INCLUDE "UPDSMCTI.CH"

#define X3_USADO_EMUSO "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†"
#define X3_USADO_NAOUSADO "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ"
#define X3_USADO_NAOALTERA "ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞ "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UpdTelServ≥ Autor ≥Michel W. Mosca        ≥ Data ≥ 03/10/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualizacao das tabelas para utilizacao do TeleAtendimento.≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ MP8                                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UpdTelServ()


cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualizaÁ„o do Dicion·rio? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicion·rios e da Base de Dados antes da atualizaÁ„o para eventuais falhas de atualizaÁ„o !"###"AtenÁ„o"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"AtualizaÁ„o do Dicion·rio"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparaÁ„o dos arquivos"###"AtualizaÁ„o efetuada!"

Return     

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdDB        ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Executa as rotina de criacao no dicionario de dados na ordem∫±±
±±∫          |correta.                                                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdDB(lEnd)                      
Local cFile     :=""									//Nome do arq. de log
Local cMask     := STR0007 								//"Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) //"Verificando integridade dos dicion·rios...."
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
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "			

			ProcRegua(8)

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicionario de dados.≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			//Cria Indices                                     
			cTexto += "Criando indices nas tabelas no dicion·rio de dados"+CHR(13)+CHR(10)//"Criando indices nas tabelas no dicion·rio de dados"
			UpdSIX()			
			//Cria a tabela no dicion·rio de dados 
			cTexto += "Criando tabelas SKA, SKB, SKJ, SKW, SKY, ADW, ADE, ADF, SKK, SK5, SK6, SK7, SK8, SK9, SKX no dicion·rio de dados"+CHR(13)+CHR(10)//"Criando tabelas SKA, SKB, SKJ, SKW, SKY, ADW, ADE, ADF, SKK, SK5, SK6, SK7, SK8, SK9, SKX no dicion·rio de dados"
			UpdSX2()
			//Cria os campos do arquivo no dicion·rio
			cTexto += "Criando campos nas tabelas SKA, SKB, SKJ, SKW, SKY, ADW, ADE, ADF, SKK, SK5, SK6, SK7, SK8, SK9, SKX, SU0, SB1, SA1 no dicion·rio de dados"+CHR(13)+CHR(10)//"Criando campos nas tabelas SKA, SKB, SKJ, SKW, SKY, ADW, ADE, ADF, SKK, SK5, SK6, SK7, SK8, SK9, SKX, SU0, SB1, SA1 no dicion·rio de dados"
			UpdSX3() 
			UpdSX7()    
			//Cria folders
			cTexto += "Criando novo folder de Teleatendimento em SU0"+CHR(13)+CHR(10)//"Criando novo folder de Teleatendimento em SU0"
			UpdSxA()
			//Cria Consulta padrao      
			UpdSXB()
			cTexto += "Criando novas perguntas"+CHR(13)+CHR(10)//"Criando novos perguntes"			
			UpdSX1()
			cTexto += "Criando novo modelo de atendimento : Help Desk"+CHR(13)+CHR(10)
			UpdHelpDesk() 

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0014+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0015 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   
lEnd := .T.     



Return .T.  
                           
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.		//Indica se conseguiu fazer a abertura
Local nLoop := 0 		//Usada em lacos For...Next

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
	Aviso( STR0002, STR0016, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen ) 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSX2       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria a tabela no dicionario de dados.                       ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
//Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME", "X2_UNICO"}

Aadd(aSX2,{"SKA",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Modelos de Atendimento",;			//X2_NOME
	"Modelos de Atendimento",;			//X2_NOMESPA
	"Teleservicing Model",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SKB",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Tabelas associadas",;			//X2_NOME
	"Tabelas associadas",;			//X2_NOMESPA
	"Tabelas associadas",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SKJ",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Botoes do teleatendimento",;			//X2_NOME
	"Botoes do teleatendimento",;			//X2_NOMESPA
	"Botoes do teleatendimento",;			//X2_NOMEENG
	"C",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SKW",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Registros de Workflow (SSIM)",;		//X2_NOME
	"Registros de Workflow (SSIM)",;		//X2_NOMESPA
	"Registros de Workflow (SSIM)",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"SKY",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Modelo de Workflow",;		//X2_NOME
	"Modelo de Workflow",;		//X2_NOMESPA
	"Modelo de Workflow",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"ADW",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Processos CRM x AÁ„o",;		//X2_NOME
	"Processos CRM x AÁ„o",;		//X2_NOMESPA
	"Processos CRM x AÁ„o",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"ADE",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Chamados de Help Desk",;		//X2_NOME
	"Chamados de Help Desk",;		//X2_NOMESPA
	"Chamados de Help Desk",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	"ADE_FILIAL+ADE_CODIGO"})						//X2_UNICO
	
Aadd(aSX2,{"ADF",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Itens do chamado",;		//X2_NOME
	"Itens do chamado",;		//X2_NOMESPA
	"Itens do chamado",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"SKK",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Assuntos por Equipe",;		//X2_NOME
	"Assuntos por Equipe",;		//X2_NOMESPA
	"Assuntos por Equipe",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"SK5",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Registros de SLA correntes",;	//X2_NOME
	"Registros de SLA correntes",;	//X2_NOMESPA
	"Registros de SLA correntes",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SK6",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Contrato de SLA",;			//X2_NOME
	"Contrato de SLA",;			//X2_NOMESPA
	"Contrato de SLA",;			//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SK7",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Entidades associadas ao SLA",;		//X2_NOME
	"Entidades associadas ao SLA",;		//X2_NOMESPA
	"Entidades associadas ao SLA",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SK8",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Responsaveis pelo SLA",;	//X2_NOME
	"Responsaveis pelo SLA",;	//X2_NOMESPA
	"Responsaveis pelo SLA",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SK9",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Prazo de SLA por severidade",;		//X2_NOME
	"Prazo de SLA por severidade",;		//X2_NOMESPA
	"Prazo de SLA por severidade",;		//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SKX",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Entidades habilitadas para SLA",;	//X2_NOME
	"Entidades habilitadas para SLA",;	//X2_NOMESPA
	"Entidades habilitadas para SLA",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"SKQ",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Etapas QNC x Ocorrencias",;	//X2_NOME
	"Etapas QNC x Ocorrencias",;	//X2_NOMESPA
	"Etapas QNC x Ocorrencias",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SUI",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Cabecalho Servico SLA",;	//X2_NOME
	"Cabecalho Servico SLA",;	//X2_NOMESPA
	"Cabecalho Servico SLA",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO
	
Aadd(aSX2,{"SUJ",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Itens do Servico SLA",;	//X2_NOME
	"Itens do Servico SLA",;	//X2_NOMESPA
	"Itens do Servico SLA",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO

Aadd(aSX2,{"SUT",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Indicadores Gerenciais",;	//X2_NOME
	"Indicadores Gerenciais",;	//X2_NOMESPA
	"Indicadores Gerenciais",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO	   
	
Aadd(aSX2,{"SUU",;				//X2_CHAVE
	"",;						//X2_PATH
	"",;						//X2_ARQUIVO
	"Indicador x Oco x Acao",;	//X2_NOME
	"Indicador x Oco x Acao",;	//X2_NOMESPA
	"Indicador x Oco x Acao",;	//X2_NOMEENG
	"E",;						//X2_MODO
	"S",;						//X2_PYME
	""})						//X2_UNICO		
			
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc(STR0017)//"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSX3       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os campos das tabelas no dicionario de dados.          ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSX3()
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
//Local cTexto := ''
Local cAlias := '' 
Local nX        := 0	            //Contador para laco
Local cUsadoKey		 := ""				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_COD") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_FILIAL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"01",;						//Ordem
	"KA_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CODIGO                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"02",;						//Ordem
	"KA_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;					//Titulo
	"Codigo",;					//Titulo SPA
	"Code",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"999999",;						//Picture
	"",;						//VALID
	cUsadoKey,;		//USADO
	"IIF(INCLUI,GETSXENUM('SKA','KA_CODIGO'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservKey,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_NOME                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"03",;						//Ordem
	"KA_NOME",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome",;					//Titulo
	"Nombre",;					//Titulo SPA
	"Name",;		   			//Titulo ENG
	"Nome do modelo de atendimento",;			//Descricao
	"Nombre del modelo de atencion",;		//Descricao SPA
	"Teleservicing model name",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoObr,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr	,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_ALIMAST                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"04",;						//Ordem
	"KA_ALIMAST",;			   		//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Tabela cabecalho",;				//Titulo
	"Tabela cabecalho",;				//Titulo SPA
	"Tabela cabecalho",;				//Titulo ENG
	"Nome da tabela cabecalho",;			//Descricao
	"Nome da tabela cabecalho",;		//Descricao SPA
	"Nome da tabela cabecalho",;			//Descricao ENG
	"@X",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_ALIDET                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"05",;						//Ordem
	"KA_ALIDET",;				//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Tabela Itens",;			//Titulo
	"Tabela Itens",;			//Titulo SPA
	"Tabela Itens",;			//Titulo ENG
	"Nome da tabela com itens do atendimento",;			//Descricao
	"Nome da tabela com itens do atendimento",;			//Descricao SPA
	"Nome da tabela com itens do atendimento",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_ABRTELA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"06",;						//Ordem
	"KA_ABRTELA",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Abertura de Tela",;		   		//Titulo
	"Abertura de Tela",;		  		//Titulo SPA
	"Abertura de Tela",;		  		//Titulo ENG
	"Funcao chamada quando ocorre o evento de abertura da tela",;		//Descricao
	"Funcao chamada quando ocorre o evento de abertura da tela",;		//Descricao SPA
	"Funcao chamada quando ocorre o evento de abertura da tela",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_ABRTELA)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CONTSEL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"07",;						//Ordem
	"KA_CONTSEL",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Selecao do contato",;		   		//Titulo
	"Selecao do contato",;		  		//Titulo SPA
	"Selecao do contato",;		  		//Titulo ENG
	"Funcao chamada quando ocorre o evento de selecao do contato",;		//Descricao
	"Funcao chamada quando ocorre o evento de selecao do contato",;		//Descricao SPA
	"Funcao chamada quando ocorre o evento de selecao do contato",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_CONTSEL)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_ANTGRAV                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"08",;						//Ordem
	"KA_ANTGRAV",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Antes de Gravar",;		   		//Titulo
	"Antes de Gravar",;		  		//Titulo SPA
	"Antes de Gravar",;		  		//Titulo ENG
	"Funcao chamada antes de gravar",;		//Descricao
	"Funcao chamada antes de gravar",;		//Descricao SPA
	"Funcao chamada antes de gravar",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_ANTGRAV)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_APOGRAV                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"09",;						//Ordem
	"KA_APOGRAV",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Apos Gravar",;		   		//Titulo
	"Apos Gravar",;		  		//Titulo SPA
	"Apos Gravar",;		  		//Titulo ENG
	"Funcao chamada apos gravacao",;		//Descricao
	"Funcao chamada apos gravacao",;		//Descricao SPA
	"Funcao chamada apos gravacao",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_APOGRAV)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_ENCTELA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"10",;						//Ordem
	"KA_ENCTELA",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Fecha Tela",;		   		//Titulo
	"Fecha Tela",;		  		//Titulo SPA
	"Fecha Tela",;		  		//Titulo ENG
	"Funcao chamada quando ocorre o evento de encerramento da tela",;		//Descricao
	"Funcao chamada quando ocorre o evento de encerramento da tela",;		//Descricao SPA
	"Funcao chamada quando ocorre o evento de encerramento da tela",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_ENCTELA)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_PEBTNOK                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"11",;						//Ordem
	"KA_PEBTNOK",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"OK Pressionado",;		   		//Titulo
	"OK Pressionado",;		  		//Titulo SPA
	"OK Pressionado",;		  		//Titulo ENG
	"Funcao chamada quando o botao OK e pressionado",;		//Descricao
	"Funcao chamada quando o botao OK e pressionado",;		//Descricao SPA
	"Funcao chamada quando o botao OK e pressionado",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_PEBTNOK)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_PEHIST                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"12",;						//Ordem
	"KA_PEHIST",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Historico Pressionado",;		   		//Titulo
	"Historico Pressionado",;		  		//Titulo SPA
	"Historico Pressionado",;		  		//Titulo ENG
	"Funcao chamada quando o botao Historico e pressionado",;		//Descricao
	"Funcao chamada quando o botao Historico e pressionado",;		//Descricao SPA
	"Funcao chamada quando o botao Historico e pressionado",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_PEHIST)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_NMMAST                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"13",;						//Ordem
	"KA_NMMAST",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Cabecalho",;		   		//Titulo
	"Cabecalho",;		  		//Titulo SPA
	"Cabecalho",;		  		//Titulo ENG
	"Nome do cabecalho de atendimento",;		//Descricao
	"Nome do cabecalho de atendimento",;		//Descricao SPA
	"Nome do cabecalho de atendimento",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IF(!INCLUI,POSICIONE('SX2', 1, SKA->KA_ALIMAST, 'X2NOME()'),'')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"AllTrim(SKA->KA_ALIMAST)+'-'+Posicione('SX2', 1, SKA->KA_ALIMAST, 'X2NOME()')",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_NMDET                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"14",;						//Ordem
	"KA_NMDET",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Detalhes",;		   		//Titulo
	"Detalhes",;		  		//Titulo SPA
	"Detalhes",;		  		//Titulo ENG
	"Nome dos detalhes de atendimento",;		//Descricao
	"Nome dos detalhes de atendimento",;		//Descricao SPA
	"Nome dos detalhes de atendimento",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IF(!INCLUI,POSICIONE('SX2', 1, SKA->KA_ALIDET, 'X2NOME()'),'')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"AllTrim(SKA->KA_ALIDET)+'-'+Posicione('SX2', 1, SKA->KA_ALIDET, 'X2NOME()')",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER	 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CPCONT                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"15",;						//Ordem
	"KA_CPCONT",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo de contato",;		   		//Titulo
	"Campo de contato",;		  		//Titulo SPA
	"Campo de contato",;		  		//Titulo ENG
	"Nome do Campo de contato",;		//Descricao
	"Nome do Campo de contato",;		//Descricao SPA
	"Nome do Campo de contato",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CPNMENT                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"15",;						//Ordem
	"KA_CPNMENT",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo Entidade",;		   		//Titulo
	"Campo Entidade",;		  		//Titulo SPA
	"Campo Entidade",;		  		//Titulo ENG
	"Nome do Campo da entidade",;		//Descricao
	"Nome do Campo de entidade",;		//Descricao SPA
	"Nome do Campo de entidade",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CPCHAVE                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"15",;						//Ordem
	"KA_CPCHAVE",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo Chave",;		   		//Titulo
	"Campo Chave",;		  		//Titulo SPA
	"Campo Chave",;		  		//Titulo ENG
	"Nome do Campo da chave",;		//Descricao
	"Nome do Campo de chave",;		//Descricao SPA
	"Nome do Campo de chave",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CPIDXCH                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"15",;						//Ordem
	"KA_CPIDXCH",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo Indice",;		   		//Titulo
	"Campo Indice",;		  		//Titulo SPA
	"Campo Indice",;		  		//Titulo ENG
	"Nome do Campo do indice da entidade",;		//Descricao
	"Nome do Campo de indice da entidade",;		//Descricao SPA
	"Nome do Campo de indice da entidade",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CPGDINI                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"16",;						//Ordem
	"KA_CPGDINI",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo inicializado",;		   		//Titulo
	"Campo inicializado",;		  		//Titulo SPA
	"Campo inicializado",;		  		//Titulo ENG
	"Campo inicializado na GetDados",;		//Descricao
	"Campo inicializado na GetDados",;		//Descricao SPA
	"Campo inicializado na GetDados",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;		//INIBRW
	"",;						//SXG
	""})						//FOLDER		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_PEGDIT                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"12",;						//Ordem
	"KA_PEGDIT",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Altera Item",;		   		//Titulo
	"Altera Item",;		  		//Titulo SPA
	"Altera Item",;		  		//Titulo ENG
	"Funcao chamada quando um item altera na GetDados",;		//Descricao
	"Funcao chamada quando um item altera na GetDados",;		//Descricao SPA
	"Funcao chamada quando um item altera na GetDados",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KA_PEGDIT)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_CMPKEY                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"21",;						//Ordem
	"KA_CMPKEY",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Cod Campanha",;		   		//Titulo
	"Cod Campanha",;		  		//Titulo SPA
	"Cod Campanha",;		  		//Titulo ENG
	"Campo onde e armazenado o codigo da campanha",;		//Descricao
	"Campo onde e armazenado o codigo da campanha",;		//Descricao SPA
	"Campo onde e armazenado o codigo da campanha",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_OPCODI                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"22",;						//Ordem
	"KA_OPCODI",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Tip Atendime",;		   		//Titulo
	"Tip Atendime",;		  		//Titulo SPA
	"Tip Atendime",;		  		//Titulo ENG
	"Campo onde e armazenado o tipo de Atendimento",;		//Descricao
	"Campo onde e armazenado o tipo de Atendimento",;		//Descricao SPA
	"Campo onde e armazenado o tipo de Atendimento",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KA_REGCOD                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKA",;				//Arquivo
	"23",;						//Ordem
	"KA_REGCOD",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Cod Atendime",;		   		//Titulo
	"Cod Atendime",;		  		//Titulo SPA
	"Cod Atendime",;		  		//Titulo ENG
	"Campo onde e armazenado o codigo do Atendimento",;		//Descricao
	"Campo onde e armazenado o codigo do Atendimento",;		//Descricao SPA
	"Campo onde e armazenado o codigo do Atendimento",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KB_FILIAL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKB",;				//Arquivo
	"01",;						//Ordem
	"KB_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	                                    
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KB_CODIGO                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKB",;				//Arquivo
	"02",;						//Ordem
	"KB_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;					//Titulo
	"Codigo",;					//Titulo SPA
	"Code",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"999999",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(INCLUI,GETSXENUM('SKB','KB_CODIGO'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"¶+",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KB_CODTELE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKB",;				//Arquivo
	"03",;						//Ordem
	"KB_CODTELE",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Modelo de Atendimento",;		   		//Titulo
	"Modelo de Atendimento",;		  		//Titulo SPA
	"Modelo de Atendimento",;		  		//Titulo ENG
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao SPA
	"Modelo de atendimento ao qual pertence a relacao",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"SKA",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KB_CPOMAST                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKB",;				//Arquivo
	"04",;						//Ordem
	"KB_CPOMAST",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo da tabela master",;		   		//Titulo
	"Campo da tabela master",;		  		//Titulo SPA
	"Campo da tabela master",;		  		//Titulo ENG
	"Campo utilizado na relacao da tabela cabecalho",;		//Descricao
	"Campo utilizado na relacao da tabela cabecalho",;		//Descricao SPA
	"Campo utilizado na relacao da tabela cabecalho",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KB_CPODET                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKB",;				//Arquivo
	"05",;						//Ordem
	"KB_CPODET",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Campo da tabela itens",;		   		//Titulo
	"Campo da tabela itens",;		  		//Titulo SPA
	"Campo da tabela itens",;		  		//Titulo ENG
	"Campo utilizado na relacao da tabela itens",;		//Descricao
	"Campo utilizado na relacao da tabela itens",;		//Descricao SPA
	"Campo utilizado na relacao da tabela itens",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_FILIAL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"01",;						//Ordem
	"KJ_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Filial",;					//Titulo SPA
	"Filial",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Filial do Sistema",;		//Descricao SPA
	"Filial do Sistema",;		//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
                                     
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_CODIGO                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"02",;						//Ordem
	"KJ_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo do botao",;		   		//Titulo
	"Codigo do botao",;		  		//Titulo SPA
	"Codigo do botao",;		  		//Titulo ENG
	"Codigo do botao de toolbar",;		//Descricao
	"Codigo do botao de toolbar",;		//Descricao SPA
	"Codigo do botao de toolbar",;			//Descricao ENG
	"999999",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,GETSXENUM('SKJ','KJ_CODIGO'),'')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
                      
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_CODTELE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"03",;						//Ordem
	"KJ_CODTELE",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Modelo de Atendimento",;		   		//Titulo
	"Modelo de Atendimento",;		  		//Titulo SPA
	"Modelo de Atendimento",;		  		//Titulo ENG
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao SPA
	"Modelo de atendimento ao qual pertence a relacao",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"SKA",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_TIPO                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"04",;						//Ordem
	"KJ_TIPO",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Tipo do botao",;		   		//Titulo
	"Tipo do botao",;		  		//Titulo SPA
	"Tipo do botao",;		  		//Titulo ENG
	"Tipo do botao de toolbar",;		//Descricao
	"Tipo do botao de toolbar",;		//Descricao SPA
	"Tipo do botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,'1','')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Superior;2=Lateral",;				//CBOX
	"1=Superior;2=Lateral",;				//CBOX SPA
	"1=Superior;2=Lateral",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_NOME                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"05",;						//Ordem
	"KJ_NOME",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome do botao",;		   		//Titulo
	"Nome do botao",;		  		//Titulo SPA
	"Nome do botao",;		  		//Titulo ENG
	"Nome do botao de toolbar",;		//Descricao
	"Nome do botao de toolbar",;		//Descricao SPA
	"Nome do botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_POSICAO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"06",;						//Ordem
	"KJ_POSICAO",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Posicao do botao",;		   		//Titulo
	"Posicao do botao",;		  		//Titulo SPA
	"Posicao do botao",;		  		//Titulo ENG
	"Posicao do botao de toolbar",;		//Descricao
	"Posicao do botao de toolbar",;		//Descricao SPA
	"Posicao do botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_AJUDA                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"07",;						//Ordem
	"KJ_AJUDA",;				//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Texto de Ajuda",;		   		//Titulo
	"Texto de Ajuda",;		  		//Titulo SPA
	"Texto de Ajuda",;		  		//Titulo ENG
	"Texto de Ajuda exibido pelo botao de toolbar",;		//Descricao
	"Texto de Ajuda exibido pelo botao de toolbar",;		//Descricao SPA
	"Texto de Ajuda exibido pelo botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_IMAGEM                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"08",;						//Ordem
	"KJ_IMAGEM",;				//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Imagem do botao",;		   		//Titulo
	"Imagem do botao",;		  		//Titulo SPA
	"Imagem do botao",;		  		//Titulo ENG
	"Imagem exibida pelo botao de toolbar",;		//Descricao
	"Imagem exibida pelo botao de toolbar",;		//Descricao SPA
	"Imagem exibida pelo botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_CDBLOCK                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"09",;						//Ordem
	"KJ_CDBLOCK",;				//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Funcao",;		   		//Titulo
	"Funcao",;		  		//Titulo SPA
	"Funcao",;		  		//Titulo ENG
	"Funcao a ser executada pelo botao de toolbar",;		//Descricao
	"Funcao a ser executada pelo botao de toolbar",;		//Descricao SPA
	"Funcao a ser executada pelo botao de toolbar",;			//Descricao ENG
	"",;						//Picture
	"ExistBlock(M->KJ_CDBLOCK)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KJ_USRLEVL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKJ",;				//Arquivo
	"10",;						//Ordem
	"KJ_USRLEVL",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"NÌvel",;		   		//Titulo
	"Nivel",;		  		//Titulo SPA
	"Level",;		  		//Titulo ENG
	"NÌvel de usuario",;		//Descricao
	"NÌvel de usuario",;		//Descricao SPA
	"NÌvel de usuario",;			//Descricao ENG
	"9",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"0",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ U0_CODSKA                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SU0",;				//Arquivo
	"36",;						//Ordem
	"U0_CODSKA",;				//Campo
	"C",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Atendimento",;		   		//Titulo
	"Atendimento",;		  		//Titulo SPA
	"Atendimento",;		  		//Titulo ENG
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao
	"Modelo de atendimento ao qual pertence a relacao",;		//Descricao SPA
	"Modelo de atendimento ao qual pertence a relacao",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;		//RELACAO
	"SKA",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"8"})						//FOLDER  
	
Aadd(aSX3,{"SU0",;				//Arquivo
	"37",;						//Ordem
	"U0_DESCSKA",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome",;		   		//Titulo
	"Nombre",;		  		//Titulo SPA
	"Nome",;		  		//Titulo ENG
	"Nome do Modelo de atendimento ao qual pertence a relacao",;		//Descricao
	"Nome do Modelo de atendimento ao qual pertence a relacao",;		//Descricao SPA
	"Nome do Modelo de atendimento ao qual pertence a relacao",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IF(!INCLUI,POSICIONE('SKA',1,xFilial('SKA')+M->U0_CODSKA,'KA_NOME'),'')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;				//CBOX
	"",;				//CBOX SPA
	"",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"8"})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ U0_SERVSLA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SU0",;				//Arquivo
	"38",;						//Ordem
	"U0_SERVSLA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Servico SLA",;		   		//Titulo
	"Servico SLA",;		  		//Titulo SPA
	"Servico SLA",;		  		//Titulo ENG
	"Servico de SLA do grupo",;	//Descricao
	"Servico de SLA do grupo",;	//Descricao SPA
	"Servico de SLA do grupo",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SUI",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"8"})						//FOLDER  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ U0_VISUAL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SU0",;				//Arquivo
	"39",;						//Ordem
	"U0_PENDCHA",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Exibe Atend",;		   		//Titulo
	"Exibe Atend",;		  		//Titulo SPA
	"Exibe Atend",;		  		//Titulo ENG
	"Exibe quais chamados?   ",;	//Descricao
	"Exibe quais chamados?   ",;	//Descricao SPA
	"Exibe quais chamados?   ",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos",;						//CBOX
	"1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos",;						//CBOX SPA
	"1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"8"})						//FOLDER  	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"01",;						//Ordem
	"KW_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_CODIGO			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"02",;						//Ordem
	"KW_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod.Workflow",;		   	//Titulo
	"Cod.Workflow",;		  	//Titulo SPA
	"Cod.Workflow",;		  	//Titulo ENG
	"Codigo da Workflow",;		//Descricao
	"Codigo da Workflow",;		//Descricao SPA
	"Codigo da Workflow",;		//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,GETSXENUM('SKW','KW_CODIGO'),'')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_USER  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"03",;						//Ordem
	"KW_USER",;					//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Usr Protheus",;		   	//Titulo
	"Usr Protheus",;		  	//Titulo SPA
	"Usr Protheus",;		  	//Titulo ENG
	"Usuario Protheus",;		//Descricao
	"Usuario Protheus",;		//Descricao SPA
	"Usuario Protheus",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_EMAIL 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SKW",;				//Arquivo
	"04",;						//Ordem
	"KW_EMAIL",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"E-mail resp.",;		   	//Titulo
	"E-mail resp.",;		  	//Titulo SPA
	"E-mail resp.",;		  	//Titulo ENG
	"E-mail do responsavel",;	//Descricao
	"E-mail do responsavel",;	//Descricao SPA
	"E-mail do responsavel",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_SUBJECT			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"05",;						//Ordem
	"KW_SUBJECT",;				//Campo
	"C",;						//Tipo
	30,;						//Tamanho
	0,;							//Decimal
	"Assunto",;		   			//Titulo
	"Assunto",;				  	//Titulo SPA
	"Assunto",;				  	//Titulo ENG
	"Assunto do e-mail",;		//Descricao
	"Assunto do e-mail",;		//Descricao SPA
	"Assunto do e-mail",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_CODEBLK			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SKW",;				//Arquivo
	"06",;						//Ordem
	"KW_CODEBLK",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Bloco Codigo",;		   	//Titulo
	"Bloco Codigo",;			//Titulo SPA
	"Bloco Codigo",;			//Titulo ENG
	"Bloco de Codigo a executar quando o WF È respondido",;		//Descricao
	"Bloco de Codigo a executar quando o WF È respondido",;		//Descricao SPA
	"Bloco de Codigo a executar quando o WF È respondido",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_INTERID			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"07",;						//Ordem
	"KW_INTERID",;				//Campo
	"C",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Cod. Interno",;   			//Titulo
	"Cod. Interno",;		  	//Titulo SPA
	"Cod. Interno",;		  	//Titulo ENG
	"Codigo Interno do Workflow",;		//Descricao
	"Codigo Interno do Workflow",;		//Descricao SPA
	"Codigo Interno do Workflow",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_AUTORIZ			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SKW",;				//Arquivo
	"08",;						//Ordem
	"KW_AUTORIZ",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Autorizacao",;		   		//Titulo
	"Autorizacao",;				//Titulo SPA
	"Autorizacao",;				//Titulo ENG
	"Resposta do WF de Autorizacao",;		//Descricao
	"Resposta do WF de Autorizacao",;		//Descricao SPA
	"Resposta do WF de Autorizacao",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"0",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"0=Nao utiliza;1=Sim;2=Nao",;		//CBOX
	"0=Nao utiliza;1=Sim;2=Nao",;		//CBOX SPA
	"0=Nao utiliza;1=Sim;2=Nao",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KW_OBS    			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKW",;				//Arquivo
	"09",;						//Ordem
	"KW_OBS",;					//Campo
	"M",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Observacao",;		   		//Titulo
	"Observacao",;				//Titulo SPA
	"Observacao",;				//Titulo ENG
	"Observacao do aprovador",;	//Descricao
	"Observacao do aprovador",;	//Descricao SPA
	"Observacao do aprovador",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"01",;						//Ordem
	"KY_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_CODIGO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"02",;						//Ordem
	"KY_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   		//Titulo
	"Codigo",;				//Titulo SPA
	"Codigo",;				//Titulo ENG
	"Codigo",;	//Descricao
	"Codigo",;	//Descricao SPA
	"Codigo",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,  GETSXENUM('SKY',  'KY_CODIGO'),'')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_DESC 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"03",;						//Ordem
	"KY_DESC",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Descricao",;		   		//Titulo
	"Descricao",;				//Titulo SPA
	"Descricao",;				//Titulo ENG
	"Descricao",;	//Descricao
	"Descricao",;	//Descricao SPA
	"Descricao",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_DESC 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"04",;						//Ordem
	"KY_HTML",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Arq. Html",;		   		//Titulo
	"Arq. Html",;				//Titulo SPA
	"Arq. Html",;				//Titulo ENG
	"Arquivo Html",;	//Descricao
	"Arquivo Html",;	//Descricao SPA
	"Arquivo Html",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_SUBJECT			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"05",;						//Ordem
	"KY_SUBJECT",;					//Campo
	"M",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Assunto",;		   		//Titulo
	"Assunto",;				//Titulo SPA
	"Assunto",;				//Titulo ENG
	"Assunto",;	//Descricao
	"Assunto",;	//Descricao SPA
	"Assunto",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_body 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"06",;						//Ordem
	"KY_BODY",;					//Campo
	"M",;						//Tipo
	10,;							//Tamanho
	0,;							//Decimal
	"Corpo Email",;		   		//Titulo
	"Corpo Email",;				//Titulo SPA
	"Corpo Email",;				//Titulo ENG
	"Corpo Email",;	//Descricao
	"Corpo Email",;	//Descricao SPA
	"Corpo Email",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_TO    			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"07",;						//Ordem
	"KY_TO",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Destinatario",;		   		//Titulo
	"Destinatario",;				//Titulo SPA
	"Destinatario",;				//Titulo ENG
	"Destinatario do e-mail",;	//Descricao
	"Destinatario do e-mail",;	//Descricao SPA
	"Destinatario do e-mail",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor()         ",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_CC    			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"08",;						//Ordem
	"KY_CC",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Dest. Copiad",;		   		//Titulo
	"Dest. Copiad",;				//Titulo SPA
	"Dest. Copiad",;				//Titulo ENG
	"Destinatario copiado no e-mail",;	//Descricao
	"Destinatario copiado no e-mail",;	//Descricao SPA
	"Destinatario copiado no e-mail",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor()         ",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_CCO    			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"09",;						//Ordem
	"KY_CCO",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Dest.Oculto",;		   		//Titulo
	"Dest.Oculto",;				//Titulo SPA
	"Dest.Oculto",;				//Titulo ENG
	"Destinatario com copia oculta no e-mail",;	//Descricao
	"Destinatario com copia oculta no e-mail",;	//Descricao SPA
	"Destinatario com copia oculta no e-mail",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor()         ",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 				
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_TPWF    			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"10",;						//Ordem
	"KY_TPWF",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Tipo de WF",;		   		//Titulo
	"Tipo de WF",;				//Titulo SPA
	"Tipo de WF",;				//Titulo ENG
	"Tipo de WorkFlow",;	//Descricao
	"Tipo de WorkFlow",;	//Descricao SPA
	"Tipo de WorkFlow",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"Pertence('12')",;						//VLDUSER
	"1=Informativo;2=Autorizacao",;						//CBOX
	"1=Informativo;2=Autorizacao",;						//CBOX SPA
	"1=Informativo;2=Autorizacao",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KY_CBREPLY 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKY",;				//Arquivo
	"11",;						//Ordem
	"KY_CBREPLY",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"AcaoResposta",;		   		//Titulo
	"AcaoResposta",;				//Titulo SPA
	"AcaoResposta",;				//Titulo ENG
	"Acao executada na resposta de WF",;	//Descricao
	"Acao executada na resposta de WF",;	//Descricao SPA
	"Acao executada na resposta de WF",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor() ",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"M->KY_TPWF=='2'",;			//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADW_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADW",;				//Arquivo
	"01",;						//Ordem
	"ADW_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADW_CODIGO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADW",;				//Arquivo
	"02",;						//Ordem
	"ADW_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   		//Titulo
	"Codigo",;				//Titulo SPA
	"Codigo",;				//Titulo ENG
	"Codigo",;	//Descricao
	"Codigo",;	//Descricao SPA
	"Codigo",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,  GETSXENUM('ADW',  'ADW_CODIGO'),'')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADW_PROCES 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADW",;				//Arquivo
	"03",;						//Ordem
	"ADW_PROCES",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Processo",;		   		//Titulo
	"Processo",;				//Titulo SPA
	"Processo",;				//Titulo ENG
	"Processo",;	//Descricao
	"Processo",;	//Descricao SPA
	"Processo",;	//Descricao ENG
	"",;						//Picture
	"ExistCpo('SX5','I5'+M->ADW_PROCES)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"I5",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADW_DESCEV 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADW",;				//Arquivo
	"04",;						//Ordem
	"ADW_DESCEV",;					//Campo
	"C",;						//Tipo
	50,;							//Tamanho
	0,;							//Decimal
	"Nome",;		   		//Titulo
	"Nome",;				//Titulo SPA
	"Nome",;				//Titulo ENG
	"Nome",;	//Descricao
	"Nome",;	//Descricao SPA
	"Nome",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'I5'+ADW-> ADW_PROCES,'X5DESCRI()'), '')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SX5',1,xFilial('SX5')+'I5'+ADW-> ADW_PROCES,'X5DESCRI()')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADW_FORMUL 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADW",;				//Arquivo
	"05",;						//Ordem
	"ADW_FORMUL",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Formula",;		   		//Titulo
	"Formula",;				//Titulo SPA
	"Formula",;				//Titulo ENG
	"Formula",;	//Descricao
	"Formula",;	//Descricao SPA
	"Formula",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_FILIAL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"01",;						//Ordem
	"ADE_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODIGO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"02",;						//Ordem
	"ADE_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Chamado",;					//Titulo
	"Chamado",;					//Titulo SPA
	"Chamado",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoKey,;		//USADO
	"TKNUMERO('ADE','ADE_CODIGO')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservKey,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DATA                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"14",;						//Ordem
	"ADE_DATA",;					//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Dt Abertura",;					//Titulo
	"Dt Abertura",;					//Titulo SPA
	"Dt Abertura",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@D 99/99/99",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"DDATABASE",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_HORA                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"15",;						//Ordem
	"ADE_HORA",;					//Campo
	"C",;						//Tipo
	5,;							//Tamanho
	0,;							//Decimal
	"Hr Abertura",;					//Titulo
	"Hr Abertura",;					//Titulo SPA
	"Hr Abertura",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"99:99",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"TIME()",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODSB1                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"12",;						//Ordem
	"ADE_CODSB1",;					//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Produto",;					//Titulo
	"Produto",;					//Titulo SPA
	"Produto",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"ExistCpo('SB1')",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"SB1",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODSB1                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"13",;						//Ordem
	"ADE_NMPROD",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Produto",;					//Titulo
	"Nome Produto",;					//Titulo SPA
	"Nome Produto",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1') +M->ADE_CODSB1, 'B1_DESC'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SB1',1,XFILIAL('SB1') +ADE->ADE_CODSB1, 'B1_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_ASSUNT                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"28",;						//Ordem
	"ADE_ASSUNT",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Assunto",;					//Titulo
	"Assunto",;					//Titulo SPA
	"Assunto",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"TMK003",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DESCAS                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"29",;						//Ordem
	"ADE_DESCAS",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Desc Assunto",;					//Titulo
	"Desc Assunto",;					//Titulo SPA
	"Desc Assunto",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'T1'+ADE->ADE_ASSUNT,'X5DESCRI()'), '') ",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SX5',1,xFilial('SX5')+'T1'+ADE->ADE_ASSUNT,'X5DESCRI()')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODCON                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"03",;						//Ordem
	"ADE_CODCON",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Contato",;					//Titulo
	"Contato",;					//Titulo SPA
	"Contato",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"NaoVazio() .And. ExistCpo('SU5')",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"TMK002",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER			 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODCON                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"05",;						//Ordem
	"ADE_ENTIDA",;					//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Entidade",;					//Titulo
	"Entidade",;					//Titulo SPA
	"Entidade",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER					

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DESCIN                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"16",;						//Ordem
	"ADE_DESCIN",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Cod Entidade",;					//Titulo
	"Cod Entidade",;					//Titulo SPA
	"Cod Entidade",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
  
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CHAVE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"07",;						//Ordem
	"ADE_CHAVE",;					//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Cod Entidade",;					//Titulo
	"Cod Entidade",;					//Titulo SPA
	"Cod Entidade",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_MIDIA                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"21",;						//Ordem
	"ADE_MIDIA",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod Midia",;					//Titulo
	"Cod Midia",;					//Titulo SPA
	"Cod Midia",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"ExistCpo('SUH')",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"SUH",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_SEVCOD                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"19",;						//Ordem
	"ADE_SEVCOD",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Criticidade",;				//Titulo
	"Criticidade",;				//Titulo SPA
	"Criticidade",;		   		//Titulo ENG
	"Criticidade do Problema",;	//Descricao
	"Criticidade do Problema",;	//Descricao SPA
	"Criticidade do Problema",;	//Descricao ENG
	"",;						//Picture
	"Pertence('12345')",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"5=CrÌtica;4=Alta;3=MÈdia;2=Baixa;1=RequisiÁ„o de alteraÁ„o de especificaÁ„o",;						//CBOX
	"5=CrÌtica;4=Alta;3=MÈdia;2=Baixa;1=RequisiÁ„o de alteraÁ„o de especificaÁ„o",;						//CBOX SPA
	"5=CrÌtica;4=Alta;3=MÈdia;2=Baixa;1=RequisiÁ„o de alteraÁ„o de especificaÁ„o",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DDDRET                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"10",;						//Ordem
	"ADE_DDDRET",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"DDD",;					//Titulo
	"DDD",;					//Titulo SPA
	"DDD",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@R 99",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_TELRET                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"11",;						//Ordem
	"ADE_TELRET",;					//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Telefone",;					//Titulo
	"Telefone",;					//Titulo SPA
	"Telefone",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@R 9999-9999",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_TECNIC                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"17",;						//Ordem
	"ADE_TECNIC",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Tecnico",;					//Titulo
	"Tecnico",;					//Titulo SPA
	"Tecnico",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"AA1",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMTEC                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"18",;						//Ordem
	"ADE_NMTEC",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome tecnico",;					//Titulo
	"Nome tecnico",;					//Titulo SPA
	"Nome tecnico",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IF(!INCLUI,POSICIONE('AA1',1,XFILIAL('AA1') + M->ADE_TECNIC, 'AA1_NOMTEC'),IF(!EMPTY(M-> ADE_TECNIC),AA1-> AA1_NOMTEC,''))",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('AA1',1,XFILIAL('AA1') + ADE->ADE_TECNIC, 'AA1_NOMTEC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMCONT                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"04",;						//Ordem
	"ADE_NMCONT",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome contato",;					//Titulo
	"Nome contato",;					//Titulo SPA
	"Nome contato",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IF(!INCLUI,POSICIONE('SU5',1,XFILIAL('SU5') + ADE-> ADE_CODCONT, 'U5_CONTAT'),IF(!EMPTY(M-> ADE_CODCONT),SU5->U5_CONTAT,''))",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU5',1,XFILIAL('SU5') + ADE-> ADE_CODCONT, 'U5_CONTAT')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	
 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_OPERAD                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"23",;						//Ordem
	"ADE_OPERAD",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Analista",;					//Titulo
	"Analista",;					//Titulo SPA
	"Analista",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"TKOPERADOR() ",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	 	
 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMOPER                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"24",;						//Ordem
	"ADE_NMOPER",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Analist",;					//Titulo
	"Nome Analist",;					//Titulo SPA
	"Nome Analist",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IF(!INCLUI,POSICIONE('SU7',1,XFILIAL('SU7') + M-> ADE_OPERAD, 'U7_NOME'),IF(!EMPTY(M-> ADE_OPERAD),SU7->U7_NOME,''))",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU7',1,XFILIAL('SU7') + ADE-> ADE_OPERAD, 'U7_NOME')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMMIDI                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"22",;						//Ordem
	"ADE_NMMIDI",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Midia",;					//Titulo
	"Nome Midia",;					//Titulo SPA
	"Nome Midia",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IIF(!INCLUI,POSICIONE('SUH',1,XFILIAL('SUH') + M->ADE_MIDIA, 'UH_DESC'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SUH',1,XFILIAL('SUH') + ADE->ADE_MIDIA, 'UH_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMENT                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"06",;						//Ordem
	"ADE_NMENT",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Entidad",;					//Titulo
	"Nome Entidad",;					//Titulo SPA
	"Nome Entidad",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IIF(!INCLUI,POSICIONE('SX2',1,M-> ADE_ENTIDA,'X2NOME()'), '')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SX2',1,ADE->ADE_ENTIDA,'X2NOME()')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DESCCH                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"08",;						//Ordem
	"ADE_DESCCH",;					//Campo
	"C",;						//Tipo
	40,;							//Tamanho
	0,;							//Decimal
	"Nome",;					//Titulo
	"Nome",;					//Titulo SPA
	"Nome",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(!INCLUI,TKENTIDADE(M-> ADE_ENTIDA,ADE->ADE_CHAVE,1),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"TKENTIDADE(ADE->ADE_ENTIDA,ADE->ADE_CHAVE,1)",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 		            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_EMAIL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"09",;						//Ordem
	"ADE_EMAIL",;					//Campo
	"C",;						//Tipo
	40,;							//Tamanho
	0,;							//Decimal
	"E-mail",;					//Titulo
	"E-mail",;					//Titulo SPA
	"E-mail",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_GRUPO                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"25",;						//Ordem
	"ADE_GRUPO",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Equipe",;					//Titulo
	"Equipe",;					//Titulo SPA
	"Equipe",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"IIF(INCLUI, POSICIONE('SU7', 1, xFilial('SU7')+TKOPERADOR(),'U7_POSTO'),M->ADE_OPERAD)",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 
	   
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DESCGP                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"26",;						//Ordem
	"ADE_DESCGP",;					//Campo
	"C",;						//Tipo
	40,;							//Tamanho
	0,;							//Decimal
	"Nome Equipe",;					//Titulo
	"Nome Equipe",;					//Titulo SPA
	"Nome Equipe",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"POSICIONE('SU0',1,xFilial('SU0')+M->ADE_GRUPO,'U0_NOME')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU0',1,xFilial('SU0')+ADE->ADE_GRUPO,'U0_NOME')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 					
				
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CHANEX                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"30",;						//Ordem
	"ADE_CHANEX",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ch. Associad",;					//Titulo
	"Ch. Associad",;					//Titulo SPA
	"Ch. Associad",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 				

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_STATUS                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"31",;						//Ordem
	"ADE_STATUS",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Status",;					//Titulo
	"Status",;					//Titulo SPA
	"Status",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Pertence('123')  ",;						//VALID
	cUsadoObr,;		//USADO
	"IIF(INCLUI, '1','')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Em Aberto;2=Pendente;3=Encerrado",;						//CBOX
	"1=Em Aberto;2=Pendente;3=Encerrado",;						//CBOX SPA
	"1=Em Aberto;2=Pendente;3=Encerrado",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_OPERAC                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"31",;						//Ordem
	"ADE_OPERAC",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Atendimento ",;					//Titulo
	"Atendimento ",;					//Titulo SPA
	"Atendimento ",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Pertence('12')  ",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Receptivo;2=Ativo",;						//CBOX
	"1=Receptivo;2=Ativo",;						//CBOX SPA
	"1=Receptivo;2=Ativo",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_PLVCHV                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"32",;						//Ordem
	"ADE_PLVCHV",;					//Campo
	"C",;						//Tipo
	200,;							//Tamanho
	0,;							//Decimal
	"Palav. Chave",;					//Titulo
	"Palav. Chave",;					//Titulo SPA
	"Palav. Chave",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_REGSLA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"33",;						//Ordem
	"ADE_REGSLA",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Registro SLA",;					//Titulo
	"Registro SLA",;					//Titulo SPA
	"Registro SLA",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DTEXPI                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"34",;						//Ordem
	"ADE_DTEXPI",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data SLA",;				//Titulo
	"Data SLA",;				//Titulo SPA
	"Data SLA",;		   		//Titulo ENG
	"Data p/ expirar SLA",;		//Descricao
	"Data p/ expirar SLA",;		//Descricao SPA
	"Data p/ expirar SLA",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_INCIDE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"35",;						//Ordem
	"ADE_INCIDE",;					//Campo
	"M",;						//Tipo
	80,;							//Tamanho
	0,;							//Decimal
	"Incidente",;					//Titulo
	"Incidente",;					//Titulo SPA
	"Incidente",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER			
   
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODINC                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"36",;						//Ordem
	"ADE_CODINC",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod Incident",;					//Titulo
	"Cod Incident",;					//Titulo SPA
	"Cod Incident",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  			
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_SEVSLA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"37",;						//Ordem
	"ADE_SEVSLA",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Severid. SLA",;			//Titulo
	"Severid. SLA",;			//Titulo SPA
	"Severid. SLA",;		   	//Titulo ENG
	"Severidade do SLA",;		//Descricao
	"Severidade do SLA",;		//Descricao SPA
	"Severidade do SLA",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CRITIC                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"38",;						//Ordem
	"ADE_CRITIC",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Criticidade",;				//Titulo
	"Criticidade",;				//Titulo SPA
	"Criticidade",;		   		//Titulo ENG
	"Criticidade do Problema",;	//Descricao
	"Criticidade do Problema",;	//Descricao SPA
	"Criticidade do Problema",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_FNC                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"40",;						//Ordem
	"ADE_FNC",;					//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Codigo FNC",;					//Titulo
	"Codigo FNC",;				//Titulo SPA
	"FNC Code",;					//Titulo ENG
	"Codigo da ficha no QNC",;		//Descricao
	"Codigo da ficha no QNC",;				//Descricao SPA
	"Codigo da ficha no QNC",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_FNCFIL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"39",;						//Ordem
	"ADE_FNCFIL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial FNC",;					//Titulo
	"Sucursal FNC",;				//Titulo SPA
	"Branch FNC",;					//Titulo ENG
	"Filial da ficha no QNC",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_FNCREV                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"41",;						//Ordem
	"ADE_FNCREV",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Revisao FNC",;					//Titulo
	"Revision FNC",;				//Titulo SPA
	"FNC Revision",;					//Titulo ENG
	"Codigo da Revisao da FNC",;		//Descricao
	"Codigo da Revisao da FNC",;				//Descricao SPA
	"Codigo da Revisao da FNC",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODCAM                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"42",;						//Ordem
	"ADE_CODCAM",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Campanha",;				//Titulo
	"Campanha",;				//Titulo SPA
	"Campanha",;		   		//Titulo ENG
	"Codigo da Campanha",;	//Descricao
	"Codigo da Campanha",;	//Descricao SPA
	"Codigo da Campanha",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SUO",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_DSCCAMP                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"43",;						//Ordem
	"ADE_DSCCAMP",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IIF(!INCLUI,POSICIONE('SUO',1,XFILIAL('SUO') + ADE->ADE_CODCAM, 'UO_DESC'),'')  ",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SUO',1,XFILIAL('SUO') + ADE->ADE_CODCAM, 'UO_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	  
	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODORI                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"44",;						//Ordem
	"ADE_CODORI",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Origem",;				//Titulo
	"Cod. Origem",;				//Titulo SPA
	"Cod. Origem",;		   		//Titulo ENG
	"Codigo do tipo de Origem",;	//Descricao
	"Codigo do tipo de Origem",;	//Descricao SPA
	"Codigo do tipo de Origem",;	//Descricao ENG
	"",;						//Picture
	"FQNCNTAB('3',M->ADE_CODORI,.T.)",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"QIC",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NORIGE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"45",;						//Ordem
	"ADE_NORIGE",;					//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Origem",;					//Titulo
	"Origem",;					//Titulo SPA
	"Origem",;					//Titulo ENG
	"Origem da nao-conformid",;						//Descricao
	"Origem da nao-conformid",;						//Descricao SPA
	"Origem da nao-conformid",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"IF(!INCLUI,FQNCNTAB('3',M->ADE_CODORI),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODEFE                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"46",;						//Ordem
	"ADE_CODEFE",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Efeitos",;				//Titulo
	"Cod. Efeitos",;				//Titulo SPA
	"Cod. Efeitos",;		   		//Titulo ENG
	"Codigo dos Efeitos",;	//Descricao
	"Codigo dos Efeitos",;	//Descricao SPA
	"Codigo dos Efeitos",;	//Descricao ENG
	"",;						//Picture
	"FQNCNTAB('2',M->ADE_CODEFE,.T.)",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"QIB",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NEFEIT                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"47",;						//Ordem
	"ADE_NEFEIT",;					//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Efeitos",;					//Titulo
	"Efeitos",;					//Titulo SPA
	"Efeitos",;					//Titulo ENG
	"Efeitos Causados",;						//Descricao
	"Efeitos Causados",;						//Descricao SPA
	"Efeitos Causados",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"IF(!INCLUI,FQNCNTAB('2',M->ADE_CODEFE),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODCAT                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"48",;						//Ordem
	"ADE_CODCAT",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Categ.",;				//Titulo
	"Cod. Categ.",;				//Titulo SPA
	"Cod. Categ.",;		   		//Titulo ENG
	"Codigo da Categoria",;	//Descricao
	"Codigo da Categoria",;	//Descricao SPA
	"Codigo da Categoria",;	//Descricao ENG
	"",;						//Picture
	"FQNCNTAB('4',M->ADE_CODCAT,.T.)",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"QID",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NCATEG                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"49",;						//Ordem
	"ADE_NCATEG",;					//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Categoria",;					//Titulo
	"Categoria",;					//Titulo SPA
	"Categoria",;					//Titulo ENG
	"Tipo de Problema",;						//Descricao
	"Tipo de Problema",;						//Descricao SPA
	"Tipo de Problema",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"IF(!INCLUI,FQNCNTAB('4',M->ADE_CODCAT),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  							

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODCAU                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"50",;						//Ordem
	"ADE_CODCAU",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Cod. Causa",;				//Titulo
	"Cod. Causa",;				//Titulo SPA
	"Cod. Causa",;		   		//Titulo ENG
	"Codigo da Causa",;	//Descricao
	"Codigo da Causa",;	//Descricao SPA
	"Codigo da Causa",;	//Descricao ENG
	"",;						//Picture
	"FQNCNTAB('1',M->ADE_CODCAU,.T.)",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"QIA",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NCAUSA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"51",;						//Ordem
	"ADE_NCAUSA",;					//Campo
	"C",;						//Tipo
	25,;							//Tamanho
	0,;							//Decimal
	"Causa",;					//Titulo
	"Causa",;					//Titulo SPA
	"Causa",;					//Titulo ENG
	"Possiveis Causas",;						//Descricao
	"Possiveis Causas",;						//Descricao SPA
	"Possiveis Causas",;						//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"IF(!INCLUI,FQNCNTAB('1',M->ADE_CODCAU),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"‰«",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		
	                   
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_CODDEC                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"52",;						//Ordem
	"ADE_CODDEC",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ch Desc",;					//Titulo
	"Ch Desc",;				//Titulo SPA
	"Ch Desc",;					//Titulo ENG
	"Chamado Decresc.",;		//Descricao
	"Chamado Decresc.",;				//Descricao SPA
	"Chamado Decresc.",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_FILIAL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"01",;						//Ordem
	"ADF_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODIGO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"02",;						//Ordem
	"ADF_CODIGO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod Chamado",;					//Titulo
	"Cod Chamado",;					//Titulo SPA
	"Cod Chamado",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"M->ADE_CODIGO",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_ITEM                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"03",;						//Ordem
	"ADF_ITEM",;					//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Item",;					//Titulo
	"Item",;					//Titulo SPA
	"Item",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoKey,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservKey,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODSU9                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"04",;						//Ordem
	"ADF_CODSU9",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ocorrencia",;					//Titulo
	"Ocorrencia",;					//Titulo SPA
	"Ocorrencia",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"TK510OcoTmk()",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"OCO",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_NMSU9                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"05",;						//Ordem
	"ADF_NMSU9",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU9', 2, xFilial('SU9')+ADF->ADF_CODSU9,'U9_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		 					  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODSUQ                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"06",;						//Ordem
	"ADF_CODSUQ",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Acao",;					//Titulo
	"Acao",;					//Titulo SPA
	"Acao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"TK510AcaTmk()",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"SUR",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_NMSUQ                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"07",;						//Ordem
	"ADF_NMSUQ",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU9', 2, xFilial('SU9')+ADF->ADF_CODSU9,'U9_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODSU7                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"08",;						//Ordem
	"ADF_CODSU7",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Analista",;					//Titulo
	"Analista",;					//Titulo SPA
	"Analista",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"TKOPERADOR()",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER      
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_NMSU7                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"09",;						//Ordem
	"ADF_NMSU7",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Analist",;					//Titulo
	"Nome Analist",;					//Titulo SPA
	"Nome Analist",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"POSICIONE('SU7',1,XFILIAL('SU7') + TKOPERADOR(), 'U7_NOME') ",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU7',1,XFILIAL('SU7') + ADF->ADF_CODSU7, 'U7_NOME')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODSU0                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"10",;						//Ordem
	"ADF_CODSU0",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Equipe",;					//Titulo
	"Equipe",;					//Titulo SPA
	"Equipe",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"POSICIONE('SU7', 1, xFilial('SU7')+ TKOPERADOR(),'U7_POSTO')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_NMGRUP                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"11",;						//Ordem
	"ADF_NMGRUP",;					//Campo
	"C",;						//Tipo
	40,;							//Tamanho
	0,;							//Decimal
	"Nome Equipe",;					//Titulo
	"Nome Equipe",;					//Titulo SPA
	"Nome Equipe",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"POSICIONE('SU0',1,xFilial('SU0')+ POSICIONE('SU7', 1, xFilial('SU7')+ TKOPERADOR(),'U7_POSTO'),'U0_NOME') ",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_OBS                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"12",;						//Ordem
	"ADF_OBS",;					//Campo
	"M",;						//Tipo
	80,;							//Tamanho
	0,;							//Decimal
	"ObservaÁ„o",;					//Titulo
	"ObservaÁ„o",;					//Titulo SPA
	"ObservaÁ„o",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_CODOBS                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"13",;						//Ordem
	"ADF_CODOBS",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod Obs",;					//Titulo
	"Cod Obs",;					//Titulo SPA
	"Cod Obs",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 										 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_DATA                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"14",;						//Ordem
	"ADF_DATA",;					//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data",;					//Titulo
	"Data",;					//Titulo SPA
	"Data",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"@D 99/99/99",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"DDATABASE",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_HORA                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"15",;						//Ordem
	"ADF_HORA",;					//Campo
	"C",;						//Tipo
	5,;							//Tamanho
	0,;							//Decimal
	"Hora",;					//Titulo
	"Hora",;					//Titulo SPA
	"Hora",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"99:99",;						//Picture
	"",;						//VALID
	X3_USADO_NAOALTERA,;		//USADO
	"TIME()",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	    
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_FNC                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"16",;						//Ordem
	"ADF_FNC",;					//Campo
	"C",;						//Tipo
	15,;							//Tamanho
	0,;							//Decimal
	"Codigo FNC",;					//Titulo
	"Codigo FNC",;				//Titulo SPA
	"FNC Code",;					//Titulo ENG
	"Codigo da ficha no QNC",;		//Descricao
	"Codigo da ficha no QNC",;				//Descricao SPA
	"Codigo da ficha no QNC",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADF_FNCREV                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADF",;				//Arquivo
	"17",;						//Ordem
	"ADF_FNCREV",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Revisao FNC",;					//Titulo
	"Revision FNC",;				//Titulo SPA
	"FNC Revision",;					//Titulo ENG
	"Codigo da Revisao da FNC",;		//Descricao
	"Codigo da Revisao da FNC",;				//Descricao SPA
	"Codigo da Revisao da FNC",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  			

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ A1_PERFIL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SA1",;				//Arquivo
	"XX",;						//Ordem
	"A1_PERFIL",;				//Campo
	"N",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Nota Perfil",;				//Titulo
	"Nota Perfil",;				//Titulo SPA
	"Nota Perfil",;		   		//Titulo ENG
	"Nota Perfil do cliente",;	//Descricao
	"Nota Perfil do cliente",;	//Descricao SPA
	"Nota Perfil do cliente",;	//Descricao ENG
	"99",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ B1_PERFIL                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SB1",;				//Arquivo
	"I3",;						//Ordem
	"B1_PERFIL",;				//Campo
	"N",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Nota/Peso",;				//Titulo
	"Nota/Peso",;				//Titulo SPA
	"Nota/Peso",;		   		//Titulo ENG
	"Nota/Peso do Produto",;	//Descricao
	"Nota/Peso do Produto",;	//Descricao SPA
	"Nota/Peso do Produto",;	//Descricao ENG
	"99",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ B1_CODQAD                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SB1",;				//Arquivo
	"I4",;						//Ordem
	"B1_CODQAD",;				//Campo
	"C",;						//Tipo
	13,;						//Tamanho
	0,;							//Decimal
	"Dep Correcao",;				//Titulo
	"Dep Correcao",;				//Titulo SPA
	"Dep Correcao",;		   		//Titulo ENG
	"Depto responsavel pela manutenÁ„o do produto no QNC.",;	//Descricao
	"Depto responsavel pela manutenÁ„o do produto no QNC.",;	//Descricao SPA
	"Depto responsavel pela manutenÁ„o do produto no QNC.",;	//Descricao ENG
	"",;						//Picture
	"FQNCCHKCC(cFilAnt,M->B1_CODQAD)",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"QAD",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UQ_WFTEMPL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUQ",;				//Arquivo
	"10",;						//Ordem
	"UQ_WFTEMPL",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Modelo WF",;				//Titulo
	"Modelo WF",;				//Titulo SPA
	"Modelo WF",;		   		//Titulo ENG
	"Modelo de Workflow enviado pelo aÁ„o",;	//Descricao
	"Modelo de Workflow enviado pelo aÁ„o",;	//Descricao SPA
	"Modelo de Workflow enviado pelo aÁ„o",;	//Descricao ENG
	"",;						//Picture
	"VAZIO() .OR. ExistCpo('SKY')",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SKY",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UQ_REPLICA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUQ",;				//Arquivo
	"11",;						//Ordem
	"UQ_REPLICA",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Replica ?",;				//Titulo
	"Replica ?",;				//Titulo SPA
	"Replica ?",;		   		//Titulo ENG
	"Replica dados do chamado",;	//Descricao
	"Replica dados do chamado",;	//Descricao SPA
	"Replica dados do chamado",;	//Descricao ENG
	"",;						//Picture
	"Pertence('12 ')       ",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI,'2',UQ_REPLICA)  ",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Nao",;						//CBOX
	"1=Sim;2=Nao",;						//CBOX SPA
	"1=Sim;2=Nao",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KK_FILIAL                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKK",;				//Arquivo
	"01",;						//Ordem
	"KK_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"R",;						//VISUAL
	"A",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KK_CODSU0                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKK",;				//Arquivo
	"02",;						//Ordem
	"KK_CODSU0",;				//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Grupo",;				//Titulo
	"Grupo",;				//Titulo SPA
	"Grupo",;		   		//Titulo ENG
	"Grupo/Equipe de Atendimento",;	//Descricao
	"Grupo/Equipe de Atendimento",;	//Descricao SPA
	"Grupo/Equipe de Atendimento",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"SU0",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KK_CODSKQ                       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKK",;				//Arquivo
	"03",;						//Ordem
	"KK_CODSKQ",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Assunto",;				//Titulo
	"Assunto",;				//Titulo SPA
	"Assunto",;		   		//Titulo ENG
	"Assunto que pode ser usado no atendimento",;	//Descricao
	"Assunto que pode ser usado no atendimento",;	//Descricao SPA
	"Assunto que pode ser usado no atendimento",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"T1",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER		

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KK_NMSKQ                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKK",;				//Arquivo
	"05",;						//Ordem
	"KK_NMSKQ",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Desc Assunto",;				//Titulo
	"Desc Assunto",;				//Titulo SPA
	"Desc Assunto",;		   		//Titulo ENG
	"Assunto que pode ser usado no atendimento",;	//Descricao
	"Assunto que pode ser usado no atendimento",;	//Descricao SPA
	"Assunto que pode ser usado no atendimento",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO	,;			//USADO
	"IIF(!INCLUI,POSICIONE('SX5',1,xFilial('SX5')+'T1'+SKK-> KK_CODSKQ,'X5DESCRI()'), '')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SX5',1,xFilial('SX5')+'T1'+SKK-> KK_CODSKQ,'X5DESCRI()')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KK_NMSU0                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKK",;				//Arquivo
	"04",;						//Ordem
	"KK_NMSU0",;				//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Nome Equipe",;				//Titulo
	"Nome Equipe",;				//Titulo SPA
	"Nome Equipe",;		   		//Titulo ENG
	"",;	//Descricao
	"",;	//Descricao SPA
	"",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"IIF(!INCLUI,POSICIONE('SU0',1,SKK-> KK_CODSU0,'U0_NOME'), '')",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU0',1,SKK-> KK_CODSU0,'U0_NOME')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"01",;						//Ordem
	"K5_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CODIGO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"02",;						//Ordem
	"K5_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Registro SLA",;		   	//Titulo
	"Registro SLA",;			//Titulo SPA
	"Registro SLA",;			//Titulo ENG
	"Registro SLA",;			//Descricao
	"Registro SLA",;			//Descricao SPA
	"Registro SLA",;			//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI, GETSXENUM('SK5','K5_CODIGO'),'')",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_ITEM   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"03",;						//Ordem
	"K5_ITEM",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Item Reg SLA",;		   	//Titulo
	"Item Reg SLA",;			//Titulo SPA
	"Item Reg SLA",;			//Titulo ENG
	"Item do Registro SLA",;	//Descricao
	"Item do Registro SLA",;	//Descricao SPA
	"Item do Registro SLA",;	//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CHAVE  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"04",;						//Ordem
	"K5_CHAVE",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"ID do SLA",;		 	  	//Titulo
	"ID do SLA",;				//Titulo SPA
	"ID do SLA",;				//Titulo ENG
	"ID do SLA",;				//Descricao
	"ID do SLA",;				//Descricao SPA
	"ID do SLA",;				//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_OBS   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"05",;						//Ordem
	"K5_OBS",;					//Campo
	"M",;						//Tipo
	10,;						//Tamanho
	0,;							//Decimal
	"Observ.",;		 	  		//Titulo
	"Observ.",;					//Titulo SPA
	"Observ.",;					//Titulo ENG
	"Observacoes",;				//Descricao
	"Observacoes",;				//Descricao SPA
	"Observacoes",;				//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_DATA   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"06",;						//Ordem
	"K5_DATA",;					//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data Criacao",;	   		//Titulo
	"Data Criacao",;			//Titulo SPA
	"Data Criacao",;			//Titulo ENG
	"Data de Criacao",;			//Descricao
	"Data de Criacao",;			//Descricao SPA
	"Data de Criacao",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_HORA   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"07",;						//Ordem
	"K5_HORA",;					//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Criacao",;	   		//Titulo
	"Hora Criacao",;			//Titulo SPA
	"Hora Criacao",;			//Titulo ENG
	"Hora de Criacao do SLA",;	//Descricao
	"Hora de Criacao do SLA",;	//Descricao SPA
	"Hora de Criacao do SLA",;	//Descricao ENG
	"99:99:99",;				//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_DTEXPIR 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"08",;						//Ordem
	"K5_DTEXPIR",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data Expir.",;	   			//Titulo
	"Data Expir.",;				//Titulo SPA
	"Data Expir.",;				//Titulo ENG
	"Data p/ expir. SLA",;		//Descricao
	"Data p/ expir. SLA",;		//Descricao SPA
	"Data p/ expir. SLA",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_HREXPIR			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"09",;						//Ordem
	"K5_HREXPIR",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Expir.",;		   		//Titulo
	"Hora Expir.",;				//Titulo SPA
	"Hora Expir.",;				//Titulo ENG
	"Hora p/ expir. SLA",;		//Descricao
	"Hora p/ expir. SLA",;		//Descricao SPA
	"Hora p/ expir. SLA",;		//Descricao ENG
	"99:99:99",;				//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_DTENCER 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"10",;						//Ordem
	"K5_DTENCER",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data Encerr.",;	   			//Titulo
	"Data Encerr.",;				//Titulo SPA
	"Data Encerr.",;				//Titulo ENG
	"Data Encerramento do SLA",;	//Descricao
	"Data Encerramento do SLA",;	//Descricao SPA
	"Data Encerramento do SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_HRENCER			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"11",;						//Ordem
	"K5_HRENCER",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Encerr.",;		   		//Titulo
	"Hora Encerr.",;				//Titulo SPA
	"Hora Encerr.",;				//Titulo ENG
	"Hora Encerramento SLA",;		//Descricao
	"Hora Encerramento SLA",;		//Descricao SPA
	"Hora Encerramento SLA",;		//Descricao ENG
	"99:99:99",;				//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_DTATUA  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"12",;						//Ordem
	"K5_DTATUA",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Data Atualiz",;	   		//Titulo
	"Data Atualiz",;			//Titulo SPA
	"Data Atualiz",;			//Titulo ENG
	"Data Atualiz. do SLA",;	//Descricao
	"Data Atualiz. do SLA",;	//Descricao SPA
	"Data Atualiz. do SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_HRATUA			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"13",;						//Ordem
	"K5_HRATUA",;				//Campo
	"C",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Hora Atualiz",;		   		//Titulo
	"Hora Atualiz",;				//Titulo SPA
	"Hora Atualiz",;				//Titulo ENG
	"Hora de Atualiz. SLA",;		//Descricao
	"Hora de Atualiz. SLA",;		//Descricao SPA
	"Hora de Atualiz. SLA",;		//Descricao ENG
	"99:99:99",;				//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_SEVERID			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"14",;						//Ordem
	"K5_SEVERID",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Nivel Sever.",;		   	//Titulo
	"Nivel Sever.",;			//Titulo SPA
	"Nivel Sever.",;			//Titulo ENG
	"Nivel Severidade SLA",;	//Descricao
	"Nivel Severidade SLA",;	//Descricao SPA
	"Nivel Severidade SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CODSLA 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"15",;						//Ordem
	"K5_CODSLA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. SLA",;		   		//Titulo
	"Cod. SLA",;				//Titulo SPA
	"Cod. SLA",;				//Titulo ENG
	"Cod. contrato de SLA",;	//Descricao
	"Cod. contrato de SLA",;	//Descricao SPA
	"Cod. contrato de SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CODRESP			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"16",;						//Ordem
	"K5_CODRESP",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. Respons.",;	   		//Titulo
	"Cod. Respons.",;			//Titulo SPA
	"Cod. Respons.",;			//Titulo ENG
	"Cod. Responsavel SLA",;	//Descricao
	"Cod. Responsavel SLA",;	//Descricao SPA
	"Cod. Responsavel SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CODANT 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"17",;						//Ordem
	"K5_CODANT",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Reg. Origem",;	   			//Titulo
	"Reg. Origem",;				//Titulo SPA
	"Reg. Origem",;				//Titulo ENG
	"Registro Origem do SLA",;	//Descricao
	"Registro Origem do SLA",;	//Descricao SPA
	"Registro Origem do SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_STATUS 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"18",;						//Ordem
	"K5_STATUS",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Status",;	 	  			//Titulo
	"Status",;					//Titulo SPA
	"Status",;					//Titulo ENG
	"Status do registro de SLA",;	//Descricao
	"Status do registro de SLA",;	//Descricao SPA
	"Status do registro de SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"0",; 						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"0=Nao notificado;1=Notificado;2=Encerrado",;		//CBOX
	"0=Nao notificado;1=Notificado;2=Encerrado",;		//CBOX SPA
	"0=Nao notificado;1=Notificado;2=Encerrado",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K5_CODBLK 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK5",;				//Arquivo
	"19",;						//Ordem
	"K5_CODBLK",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Acao p/ SLA",;	 	  		//Titulo
	"Acao p/ SLA",;				//Titulo SPA
	"Acao p/ SLA",;				//Titulo ENG
	"Acao p/ SLA atrasado",;	//Descricao
	"Acao p/ SLA atrasado",;	//Descricao SPA
	"Acao p/ SLA atrasado",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",; 						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"01",;						//Ordem
	"K6_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_CODSLA 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"02",;						//Ordem
	"K6_CODSLA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. do SLA",;		   		//Titulo
	"Cod. do SLA",;				//Titulo SPA
	"Cod. do SLA",;				//Titulo ENG
	"Codigo do contrato de SLA",;			//Descricao
	"Codigo do contrato de SLA",;			//Descricao SPA
	"Codigo do contrato de SLA",;			//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI, GETSXENUM('SK6','K6_CODSLA'),'')",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_NOME   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"03",;						//Ordem
	"K6_NOME",;					//Campo
	"C",;						//Tipo
	30,;						//Tamanho
	0,;							//Decimal
	"Nome do SLA",;		 	  	//Titulo
	"Nome do SLA",;				//Titulo SPA
	"Nome do SLA",;				//Titulo ENG
	"Nome do SLA",;				//Descricao
	"Nome do SLA",;				//Descricao SPA
	"Nome do SLA",;				//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_DESCRI  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"04",;						//Ordem
	"K6_DESCRI",;					//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Descr. SLA",;		 	  	//Titulo
	"Descr. SLA",;				//Titulo SPA
	"Descr. SLA",;				//Titulo ENG
	"Descricao do SLA",;		//Descricao
	"Descricao do SLA",;		//Descricao SPA
	"Descricao do SLA",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_PRIORID 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"05",;						//Ordem
 	"K6_PRIORID",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Prioridade",;		 	  	//Titulo
	"Prioridade",;				//Titulo SPA
	"Prioridade",;				//Titulo ENG
	"Prioridade SLA",;	   		//Descricao
	"Prioridade SLA",;			//Descricao SPA
	"Prioridade SLA",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_CODRESP			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"06",;						//Ordem
	"K6_CODRESP",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. Respons.",;	   		//Titulo
	"Cod. Respons.",;			//Titulo SPA
	"Cod. Respons.",;			//Titulo ENG
	"Codigo do Responsavel",;	//Descricao
	"Codigo do Responsavel",;	//Descricao SPA
	"Codigo do Responsavel",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SK8",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_MODWF  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"07",;						//Ordem
	"K6_MODWF",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Modelo de WF",;	   		//Titulo
	"Modelo de WF",;			//Titulo SPA
	"Modelo de WF",;			//Titulo ENG
	"Modelo de WF",;			//Descricao
	"Modelo de WF",;			//Descricao SPA
	"Modelo de WF",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SKY",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_INIVIG 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"08",;						//Ordem
	"K6_INIVIG",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Ini Vigencia",;	   		//Titulo
	"Ini Vigencia",;			//Titulo SPA
	"Ini Vigencia",;			//Titulo ENG
	"Inicio da Vigencia",;		//Descricao
	"Inicio da Vigencia",;		//Descricao SPA
	"Inicio da Vigencia",;		//Descricao ENG
	"",;						//Picture
	"IIF( !Empty(M->K6_FIMVIG), (M->K6_FIMVIG > M->K6_INIVIG), .T.)",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_FIMVIG 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK6",;				//Arquivo
	"09",;						//Ordem
	"K6_FIMVIG",;				//Campo
	"D",;						//Tipo
	8,;							//Tamanho
	0,;							//Decimal
	"Fim Vigencia",;	   		//Titulo
	"Fim Vigencia",;			//Titulo SPA
	"Fim Vigencia",;			//Titulo ENG
	"Fim da Vigencia",;			//Descricao
	"Fim da Vigencia",;			//Descricao SPA
	"Fim da Vigencia",;			//Descricao ENG
	"",;						//Picture
	"M->K6_FIMVIG > M->K6_INIVIG",;		//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_STATUS 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SK6",;				//Arquivo
	"10",;						//Ordem
	"K6_STATUS",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Status",;					//Titulo
	"Status",;					//Titulo SPA
	"Status",;	 	  			//Titulo ENG
	"Status Contrato de SLA",;	//Descricao
	"Status Contrato de SLA",;	//Descricao SPA
	"Status Contrato de SLA",;	//Descricao ENG
	"",;						//Picture
	"Pertence('12')        ",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"'1'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Ativo;2=Inativo",;		//CBOX
	"1=Ativo;2=Inativo",;		//CBOX SPA
	"1=Ativo;2=Inativo",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K6_DSUTEIS			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SK6",;				//Arquivo
	"11",;						//Ordem
	"K6_DSUTEIS",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Dias Uteis",;				//Titulo
	"Dias Uteis",;				//Titulo SPA
	"Dias Uteis",;	   			//Titulo ENG
	"Vcto apenas em dias uteis",;//Descricao
	"Vcto apenas em dias uteis",;//Descricao SPA
	"Vcto apenas em dias uteis",;//Descricao ENG
	"",;						//Picture
	"Pertence('12 ')       ",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"'2'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Nao",;				//CBOX
	"1=Sim;2=Nao",;				//CBOX SPA
	"1=Sim;2=Nao",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
		
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K7_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK7",;				//Arquivo
	"01",;						//Ordem
	"K7_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K7_NOMEENT 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK7",;				//Arquivo
	"02",;						//Ordem
	"K7_NOMEENT",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Nome Entidad",;	   		//Titulo
	"Nome Entidad",;			//Titulo SPA
	"Nome Entidad",;			//Titulo ENG
	"Nome da Entidade",;		//Descricao
	"Nome da Entidade",;		//Descricao SPA
	"Nome da Entidade",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SKX",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K7_CODENT 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK7",;				//Arquivo
	"03",;						//Ordem
	"K7_CODENT",;				//Campo
	"C",;						//Tipo
	25,;						//Tamanho
	0,;							//Decimal
	"Cod Entidade",;	   		//Titulo
	"Cod Entidade",;			//Titulo SPA
	"Cod Entidade",;			//Titulo ENG
	"Codigo da Entidade",;		//Descricao
	"Codigo da Entidade",;		//Descricao SPA
	"Codigo da Entidade",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K7_CODSLA 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK7",;				//Arquivo
	"04",;						//Ordem
	"K7_CODSLA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. SLA",;		   		//Titulo
	"Cod. SLA",;				//Titulo SPA
	"Cod. SLA",;				//Titulo ENG
	"Cod. contrato de SLA",;	//Descricao
	"Cod. contrato de SLA",;	//Descricao SPA
	"Cod. contrato de SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K7_PESO   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK7",;				//Arquivo
	"05",;						//Ordem
	"K7_PESO",;					//Campo
	"N",;						//Tipo
	5,;							//Tamanho
	0,;							//Decimal
	"Peso da Ent.",;	   		//Titulo
	"Peso da Ent.",;			//Titulo SPA
	"Peso da Ent.",;			//Titulo ENG
	"Peso da Entidade",;		//Descricao
	"Peso da Entidade",;		//Descricao SPA
	"Peso da Entidade",;		//Descricao ENG
	"@E 99999",;				//Picture
	"Positivo()",;				//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"01",;						//Ordem
	"K8_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER																					

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_CODRESP 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"02",;						//Ordem
	"K8_CODRESP",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod Respons.",;		   		//Titulo
	"Cod Respons.",;				//Titulo SPA
	"Cod Respons.",;				//Titulo ENG
	"Codigo do responsavel",;		//Descricao
	"Codigo do responsavel",;		//Descricao SPA
	"Codigo do responsavel",;		//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI, GETSXENUM('SK8','K8_CODRESP'),'')",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_NOME   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"03",;						//Ordem
	"K8_NOME",;					//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Nome Respons",;		 	  	//Titulo
	"Nome Respons",;				//Titulo SPA
	"Nome Respons",;				//Titulo ENG
	"Nome Responsavel",;			//Descricao
	"Nome Responsavel",;			//Descricao SPA
	"Nome Responsavel",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_EMAIL   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"04",;						//Ordem
	"K8_EMAIL",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"E-mail Respons",;		 	  	//Titulo
	"E-mail Respons",;				//Titulo SPA
	"E-mail Respons",;				//Titulo ENG
	"E-mail Responsavel",;			//Descricao
	"E-mail Responsavel",;			//Descricao SPA
	"E-mail Responsavel",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_CODUSU  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"05",;						//Ordem
	"K8_CODUSU",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. Usuario",;		 	  	//Titulo
	"Cod. Usuario",;				//Titulo SPA
	"Cod. Usuario",;				//Titulo ENG
	"Cod. Usuario Protheus",;			//Descricao
	"Cod. Usuario Protheus",;			//Descricao SPA
	"Cod. Usuario Protheus",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"USR",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K8_SUPERIO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK8",;				//Arquivo
	"06",;						//Ordem
	"K8_SUPERIO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Superior",;		 	  	//Titulo
	"Superior",;				//Titulo SPA
	"Superior",;				//Titulo ENG
	"Superior",;		   		//Descricao
	"Superior",;				//Descricao SPA
	"Superior",;				//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SK8",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"01",;						//Ordem
	"K9_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER																					

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_SEVERID			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"02",;						//Ordem
	"K9_SEVERID",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Nivel Sever.",;		   	//Titulo
	"Nivel Sever.",;			//Titulo SPA
	"Nivel Sever.",;			//Titulo ENG
	"Nivel Severidade do SLA",;	//Descricao
	"Nivel Severidade do SLA",;	//Descricao SPA
	"Nivel Severidade do SLA",;	//Descricao ENG
	"@E 999",;					//Picture
	"Positivo()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_NOME   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"03",;						//Ordem
	"K9_NOME",;					//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Nome Severid",;		 	  	//Titulo
	"Nome Severid",;				//Titulo SPA
	"Nome Severid",;				//Titulo ENG
	"Nome da Severidade",;			//Descricao
	"Nome da Severidade",;			//Descricao SPA
	"Nome da Severidade",;			//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_HREXPIR 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"04",;						//Ordem
	"K9_HREXPIR",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Hrs p/ Expir",;		 	  	//Titulo
	"Hrs p/ Expir",;				//Titulo SPA
	"Hrs p/ Expir",;				//Titulo ENG
	"Horas p/ Expirar",;			//Descricao
	"Horas p/ Expirar",;			//Descricao SPA
	"Horas p/ Expirar",;			//Descricao ENG
	"@E 999",;						//Picture
	"Positivo()",;					//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_HRPSEXP 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"05",;						//Ordem
	"K9_HRPSEXP",;				//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Hrs p/ notif",;		 	  	//Titulo
	"Hrs p/ notif",;				//Titulo SPA
	"Hrs p/ notif",;				//Titulo ENG
	"Hrs p/ notificar superior",;	//Descricao
	"Hrs p/ notificar superior",;	//Descricao SPA
	"Hrs p/ notificar superior",;	//Descricao ENG
	"@E 999",;						//Picture
	"Positivo()",;					//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ K9_CODSLA 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SK9",;				//Arquivo
	"06",;						//Ordem
	"K9_CODSLA",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. SLA",;		   		//Titulo
	"Cod. SLA",;				//Titulo SPA
	"Cod. SLA",;				//Titulo ENG
	"Cod. contrato de SLA",;	//Descricao
	"Cod. contrato de SLA",;	//Descricao SPA
	"Cod. contrato de SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KX_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKX",;				//Arquivo
	"01",;						//Ordem
	"KX_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KX_NOMEENT 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKX",;				//Arquivo
	"02",;						//Ordem
	"KX_NOMEENT",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Nome Entidad",;	   		//Titulo
	"Nome Entidad",;			//Titulo SPA
	"Nome Entidad",;			//Titulo ENG
	"Nome da Entidade",;		//Descricao
	"Nome da Entidade",;		//Descricao SPA
	"Nome da Entidade",;		//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KX_PESO   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKX",;				//Arquivo
	"03",;						//Ordem
	"KX_PESO",;					//Campo
	"N",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Peso Entid.",;	   			//Titulo
	"Peso Entid.",;				//Titulo SPA
	"Peso Entid.",;				//Titulo ENG
	"Peso da Entidade",;		//Descricao
	"Peso da Entidade",;		//Descricao SPA
	"Peso da Entidade",;		//Descricao ENG
	"@E 999",;					//Picture
	"Positivo()",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ U9_ACAOSLA  		 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SU9",;				//Arquivo
	"10",;						//Ordem
	"U9_ACAOSLA",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Acao SLA",;	   			//Titulo
	"Acao SLA",;				//Titulo SPA
	"Acao SLA",;				//Titulo ENG
	"Acao SLA",;	   			//Descricao
	"Acao SLA",;				//Descricao SPA
	"Acao SLA",;				//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar",;		//CBOX
	"0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar",;		//CBOX SPA
	"0=Nenhuma;1=Iniciar;2=Finalizar;3=Atualizar",;		//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"01",;						//Ordem
	"KQ_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_CODQID                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"02",;						//Ordem
	"KQ_CODQID",;					//Campo
	"C",;						//Tipo
	2,;							//Tamanho
	0,;							//Decimal
	"Etapa QNC",;					//Titulo
	"Etapa QNC",;					//Titulo SPA
	"Etapa QNC",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Naovazio() .And. ExistCpo('QID',M-> KQ_CODQID)  .AND. FreeForUse('SKQ',M-> KQ_CODQID) .AND. ExistChav('SKQ')",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"QIK",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	   

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_NMQID                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"03",;						//Ordem
	"KQ_NMQID",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Desc. Etapa",;					//Titulo
	"Desc. Etapa",;					//Titulo SPA
	"Desc. Etapa",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IF(!INCLUI,POSICIONE('QID', 1, xFilial('QID')+M->KQ_CODQID,'QID_DESCTP'),'')",;//RELACAO	
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('QID', 1, xFilial('QID')+SKQ->KQ_CODQID,'QID_DESCTP')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_CODOCO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"04",;						//Ordem
	"KQ_CODOCO",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Ocorrencia",;					//Titulo
	"Ocorrencia",;					//Titulo SPA
	"Ocorrencia",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Naovazio() .And. ExistCpo('SU9',M-> KQ_CODOCO,2)",;						//VALID
	cUsadoObr,;		//USADO
	"",;//RELACAO
	"SU9",;						//F3
	0,;							//NIVEL
	cReservObr,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_NMOCO                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"05",;						//Ordem
	"KQ_NMOCO",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Desc. Ocorr",;					//Titulo
	"Desc. Ocorr",;					//Titulo SPA
	"Desc. Ocorr",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+M->KQ_CODOCO,'U9_DESC'),'')",;//RELACAO	
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU9', 2, xFilial('SU9')+SKQ->KQ_CODOCO,'U9_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_CODSUQ                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"06",;						//Ordem
	"KQ_CODSUQ",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"AÁ„o",;					//Titulo
	"AÁ„o",;					//Titulo SPA
	"AÁ„o",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Naovazio() .And. ExistCpo('SUQ',M-> KQ_CODSUQ,1)  ",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"SUQ",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_NMSUQ                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"07",;						//Ordem
	"KQ_NMSUQ",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Desc. AÁ„o",;					//Titulo
	"Desc. AÁ„o",;					//Titulo SPA
	"Desc. AÁ„o",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+M->KQ_CODSUQ,'UQ_DESC'),'')",;//RELACAO	
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SUQ', 1, xFilial('SUQ')+SKQ->KQ_CODSUQ,'UQ_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ KQ_ACAO                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SKQ",;				//Arquivo
	"08",;						//Ordem
	"KQ_ACAO",;					//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"AÁ„o Especifica",;					//Titulo
	"AÁ„o Especifica",;					//Titulo SPA
	"AÁ„o Especifica",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Finaliza Chamado;2=Retorna Pendencia",;						//CBOX
	"1=Finaliza Chamado;2=Retorna Pendencia",;						//CBOX SPA
	"1=Finaliza Chamado;2=Retorna Pendencia",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UI_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUI",;				//Arquivo
	"01",;						//Ordem
	"UI_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UI_CODIGO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUI",;				//Arquivo
	"02",;						//Ordem
	"UI_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;				   	//Titulo
	"Codigo",;					//Titulo SPA
	"Codigo",;					//Titulo ENG
	"Codigo do Servico de SLA",;//Descricao
	"Codigo do Servico de SLA",;//Descricao SPA
	"Codigo do Servico de SLA",;//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI, GETSXENUM('SUI','UI_CODIGO'),'')",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UI_NOME   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUI",;				//Arquivo
	"03",;						//Ordem
	"UI_NOME",;					//Campo
	"C",;						//Tipo
	60,;						//Tamanho
	0,;							//Decimal
	"Nome",;			 	  	//Titulo
	"Nome",;					//Titulo SPA
	"Nome",;					//Titulo ENG
	"Nome do Servico de SLA",;	//Descricao
	"Nome do Servico de SLA",;	//Descricao SPA
	"Nome do Servico de SLA",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UI_SEVERI 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUI",;				//Arquivo
	"04",;						//Ordem
	"UI_SEVERI",;				//Campo
	"C",;						//Tipo
	200,;						//Tamanho
	0,;							//Decimal
	"Severidade",;				//Titulo
	"Severidade",;				//Titulo SPA
	"Severidade",;				//Titulo ENG
	"Severidade do Servico",;	//Descricao
	"Severidade do Servico",;	//Descricao SPA
	"Severidade do Servico",;	//Descricao ENG
	"",;						//Picture
	"A370VerFor()",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UI_CONFIR 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SUI",;				//Arquivo
	"05",;						//Ordem
	"UI_CONFIR",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Exibe Conf.?",;			//Titulo
	"Exibe Conf.?",;			//Titulo SPA
	"Exibe Conf.?",;	   		//Titulo ENG
	"Exibe Confirmacao da Sev",;//Descricao
	"Exibe Confirmacao da Sev",;//Descricao SPA
	"Exibe Confirmacao da Sev",;//Descricao ENG
	"",;						//Picture
	"Pertence('12 ')       ",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Nao",;				//CBOX
	"1=Sim;2=Nao",;				//CBOX SPA
	"1=Sim;2=Nao",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UJ_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUJ",;				//Arquivo
	"01",;						//Ordem
	"UJ_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UJ_ENTIDA  			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUJ",;				//Arquivo
	"02",;						//Ordem
	"UJ_ENTIDA",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Entidade",;		   		//Titulo
	"Entidade",;				//Titulo SPA
	"Entidade",;				//Titulo ENG
	"Entidade",;				//Descricao
	"Entidade",;				//Descricao SPA
	"Entidade",;				//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"SKX",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UJ_DESCRI			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUJ",;				//Arquivo
	"03",;						//Ordem
	"UJ_DESCRI",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Descricao",;		   		//Titulo
	"Descricao",;				//Titulo SPA
	"Descricao",;				//Titulo ENG
	"Descricao da Entidade",;	//Descricao
	"Descricao da Entidade",;	//Descricao SPA
	"Descricao da Entidade",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(!INCLUI, POSICIONE('SX2',1,SUJ->UJ_ENTIDA,'X2NOME()'), '')",;		//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UJ_VALOR 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUJ",;				//Arquivo
	"04",;						//Ordem
	"UJ_VALOR",;				//Campo
	"C",;						//Tipo
	50,;						//Tamanho
	0,;							//Decimal
	"Valor",;		   			//Titulo
	"Valor",;					//Titulo SPA
	"Valor",;					//Titulo ENG
	"Valor da Entidade",;		//Descricao
	"Valor da Entidade",;		//Descricao SPA
	"Valor da Entidade",;		//Descricao ENG
	"",;						//Picture
	"A370VerFor()",;			//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UJ_CODIGO			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUJ",;				//Arquivo
	"05",;						//Ordem
	"UJ_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   			//Titulo
	"Codigo",;					//Titulo SPA
	"Codigo",;					//Titulo ENG
	"Codigo do Servico de SLA",;//Descricao
	"Codigo do Servico de SLA",;//Descricao SPA
	"Codigo do Servico de SLA",;//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER     
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_TIPO                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"21",;						//Ordem
	"ADE_TIPO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Comunicacao",;					//Titulo
	"Comunicacion",;					//Titulo SPA
	"Communicat.",;					//Titulo ENG
	"Tipo de Comunicacao",;						//Descricao
	"Tipo de Comunicacion",;						//Descricao SPA
	"Communication Type",;						//Descricao ENG
	"",;						//Picture
	"IIF(INCLUI .AND. !Empty(M->ADE_TIPO),ExistCpo('SUL',M->ADE_TIPO,1),.T.)                                                           ",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"SUL",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_NMTIPO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"22",;						//Ordem
	"ADE_NMTIPO",;					//Campo
	"C",;						//Tipo
	30,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"Descricao da Comunicacao ",;						//Descricao
	"Descripc. de Comunicacion",;						//Descricao SPA
	"Communic.Description",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"IIF(!INCLUI,POSICIONE('SUL',1,XFILIAL('SUL') + ADE->ADE_TIPO, 'UL_DESC'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SUL',1,XFILIAL('SUL') + ADE->ADE_TIPO, 'UL_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  			
	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UT_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUT",;				//Arquivo
	"01",;						//Ordem
	"UT_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UT_CODIGO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUT",;				//Arquivo
	"02",;						//Ordem
	"UT_CODIGO",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Codigo",;		   		//Titulo
	"Codigo",;				//Titulo SPA
	"Codigo",;				//Titulo ENG
	"Codigo do indicador",;			//Descricao
	"Codigo do indicador",;			//Descricao SPA
	"Codigo do indicador",;			//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"IIF(INCLUI, GETSXENUM('SUT','UT_CODIGO'),'')",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER      
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UT_NOME   			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUT",;				//Arquivo
	"03",;						//Ordem
	"UT_NOME",;					//Campo
	"C",;						//Tipo
	60,;						//Tamanho
	0,;							//Decimal
	"Nome",;			 	  	//Titulo
	"Nome",;					//Titulo SPA
	"Nome",;					//Titulo ENG
	"Nome do Indicador",;	//Descricao
	"Nome do Indicador",;	//Descricao SPA
	"Nome do Indicador",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER 	             
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UT_ATIVO 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
Aadd(aSX3,{"SUT",;				//Arquivo
	"04",;						//Ordem
	"UT_ATIVO",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Ativo?",;			//Titulo
	"Ativo?",;			//Titulo SPA
	"Ativo?",;	   		//Titulo ENG
	"Indicador esta ativo?",;//Descricao
	"Indicador esta ativo?",;//Descricao SPA
	"Indicador esta ativo?",;//Descricao ENG
	"",;						//Picture
	"Pertence('12 ')       ",;	//VALID
	X3_USADO_EMUSO,;			//USADO
	"'1'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=Nao",;				//CBOX
	"1=Sim;2=Nao",;				//CBOX SPA
	"1=Sim;2=Nao",;				//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_FILIAL			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"01",;						//Ordem
	"UU_FILIAL",;				//Campo
	"C",;						//Tipo
	FWGETTAMFILIAL ,;				//Tamanho
	0,;							//Decimal
	"Filial",;					//Titulo
	"Sucursal",;				//Titulo SPA
	"Branch",;					//Titulo ENG
	"Filial do Sistema",;		//Descricao
	"Sucursal",;				//Descricao SPA
	"Branch of the System",;	//Descricao ENG
	"@!",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;						//RELACAO
	"",;						//F3
	1,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"",;						//PROPRI
	"N",;						//BROWSE
	"",;						//VISUAL
	"",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_CODSUT 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"02",;						//Ordem
	"UU_CODSUT",;				//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Cod. SUT",;		   		//Titulo
	"Cod. SUT",;				//Titulo SPA
	"Cod. SUT",;				//Titulo ENG
	"Codigo do indicador",;			//Descricao
	"Codigo do indicador",;			//Descricao SPA
	"Codigo do indicador",;			//Descricao ENG
	"999999",;					//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_ITEM 			 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"03",;						//Ordem
	"UU_ITEM",;				//Campo
	"C",;						//Tipo
	3,;							//Tamanho
	0,;							//Decimal
	"Item",;		   		//Titulo
	"Item",;				//Titulo SPA
	"Item",;				//Titulo ENG
	"Item do indicador",;			//Descricao
	"Item do indicador",;			//Descricao SPA
	"Item do indicador",;			//Descricao ENG
	"@!",;					//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;			//USADO
	"",;	//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"«",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_CODSU9                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"04",;						//Ordem
	"UU_CODSU9",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Ocorrencia",;					//Titulo
	"Ocorrencia",;					//Titulo SPA
	"Ocorrencia",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Vazio() .OR. ExistCpo('SU9',M->UU_CODSU9,2)",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"SU9",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_NMSU9                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"05",;						//Ordem
	"UU_NMSU9",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+SUU->UU_CODSU9,'U9_DESC'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SU9', 2, xFilial('SU9')+SUU->UU_CODSU9,'U9_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		 					  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_CODSUQ                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"06",;						//Ordem
	"UU_CODSUQ",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Acao",;					//Titulo
	"Acao",;					//Titulo SPA
	"Acao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"Vazio() .OR. ExistCpo('SUQ',M->UU_CODSUQ,1)",;						//VALID
	X3_USADO_EMUSO,;		//USADO
	"",;//RELACAO
	"SUQ",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ UU_NMSUQ                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SUU",;				//Arquivo
	"07",;						//Ordem
	"UU_NMSUQ",;					//Campo
	"C",;						//Tipo
	20,;							//Tamanho
	0,;							//Decimal
	"Descricao",;					//Titulo
	"Descricao",;					//Titulo SPA
	"Descricao",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	cUsadoOpc,;		//USADO
	"IIF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+SUU->UU_CODSUQ,'UQ_DESC'),'')",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	cReservOpc,;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"S",;						//BROWSE
	"V",;						//VISUAL
	"V",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"POSICIONE('SUQ', 1, xFilial('SUQ')+SUU->UU_CODSUQ,'UQ_DESC')",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  		 		    
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_OPEUSO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"52",;						//Ordem
	"ADE_OPEUSO",;					//Campo
	"C",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"Analist em uso",;					//Titulo
	"Analist em uso",;					//Titulo SPA
	"Analist em uso",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER  	 		
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ ADE_SECUSO                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"ADE",;				//Arquivo
	"53",;						//Ordem
	"ADE_SECUSO",;					//Campo
	"N",;						//Tipo
	6,;							//Tamanho
	0,;							//Decimal
	"",;					//Titulo
	"Hora em uso",;					//Titulo SPA
	"Hora em uso",;					//Titulo ENG
	"",;						//Descricao
	"",;						//Descricao SPA
	"",;						//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_NAOUSADO,;		//USADO
	"",;//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"S",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"V",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"",;						//CBOX
	"",;						//CBOX SPA
	"",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	""})						//FOLDER   
	
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ U7_PENDCHA                      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Aadd(aSX3,{"SU7",;				//Arquivo
	"29",;						//Ordem
	"U7_PENDCHA",;				//Campo
	"C",;						//Tipo
	1,;							//Tamanho
	0,;							//Decimal
	"Assume Ch.",;		   		//Titulo
	"Assume Ch.",;		  		//Titulo SPA
	"Assume Ch.",;		  		//Titulo ENG
	"Assumir pendÍncia do chamado?",;	//Descricao
	"Assumir pendÍncia do chamado?",;	//Descricao SPA
	"Assumir pendÍncia do chamado?",;	//Descricao ENG
	"",;						//Picture
	"",;						//VALID
	X3_USADO_EMUSO,;			//USADO
	"'2'",;						//RELACAO
	"",;						//F3
	0,;							//NIVEL
	"",;						//RESERV
	"",;						//CHECK
	"",;						//TRIGGER
	"S",;						//PROPRI
	"N",;						//BROWSE
	"A",;						//VISUAL
	"R",;						//CONTEXT
	"",;						//OBRIGAT
	"",;						//VLDUSER
	"1=Sim;2=N„o;3=Pergunte",;						//CBOX
	"1=Sim;2=N„o;3=Pergunte",;						//CBOX SPA
	"1=Sim;2=N„o;3=Pergunte",;						//CBOX ENG
	"",;						//PICTVAR
	"",;						//WHEN
	"",;						//INIBRW
	"",;						//SXG
	"2"})						//FOLDER  		 			
																														
ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				if aScan(aArqUpd, aSX3[i,1] ) == 0
					aAdd(aArqUpd,aSX3[i,1])
				endif				
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0018)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Atualiza a estrutura do banco de dados, conforme o dicion·rio≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0019+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0020+ aArqUpd[nx] + STR0021,{STR0022},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX
  
/* 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U0_TIPOCTI     ≥
//≥ Considerando que este campo     |
//| ja existe desde a vers„o 6.09   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U0_TIPOCTI")
	RecLock("SX3",.F.)      
	Replace SX3->X3_VALID 		With "Vazio() .OR. Pertence('1234')"
	Replace SX3->X3_CBOX  		With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"
	Replace SX3->X3_CBOXSPA 	With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"
	Replace SX3->X3_CBOXENG 	With "1=MODEM;2=CTI;3=MANUAL;4=SMARTCTI"  
	dbCommit()
	MsUnLock()	
EndIf
*/
  
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U4_TELE        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U4_TELE")
	RecLock("SX3",.F.)      
	Replace SX3->X3_VALID 		With 'Iif(FunName()="TMKA061",Pertence("125"),Pertence("3"))'
	Replace SX3->X3_CBOX  		With "1=Telemarketing;2=Televendas;3=TelecobranÁa;4=Todos;5=Teleatendimento"
	Replace SX3->X3_CBOXSPA 	With "1=Telemarketing;2=Televendas;3=TelecobranÁa;4=Todos;5=Teleatendimento"
	Replace SX3->X3_CBOXENG 	With "1=Telemarketing;2=Televendas;3=TelecobranÁa;4=Todos;5=Teleatendimento"  
	dbCommit()
	MsUnLock()	
EndIf                

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U4_TIPO        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U4_TIPO")
	RecLock("SX3",.F.)      
	Replace SX3->X3_CBOX  		With "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"
	Replace SX3->X3_CBOXSPA 	With "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"
	Replace SX3->X3_CBOXENG 	With "1=Marketing;2=Cobranca;3=Vendas;4-TeleAtendimento"  
	dbCommit()
	MsUnLock()	
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U7_TIPOATE     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U7_TIPOATE")
	RecLock("SX3",.F.)      
	Replace SX3->X3_VALID 		With 'Pertence("123456")'
	Replace SX3->X3_CBOX  		With "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento                                               "
	Replace SX3->X3_CBOXSPA 	With "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento                                               "
	Replace SX3->X3_CBOXENG 	With "1=TeleMarketing;2=TeleVendas;3=Telecobranca;4=Todos;5=Tmk e Tlv;6=TeleAtendimento                                               "  
	dbCommit()
	MsUnLock()	
EndIf              

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza a consulta padrao FU7  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SXB")
DbSetOrder(1)
If DbSeek("FU7   601")
	RecLock("SXB", .F.)
	Replace XB_CONTEM  With '(SU7->U7_VALIDO == "1") .AND. ((SU7->U7_TIPOATE == M->U4_TELE) .OR. (SU7->U7_TIPOATE $ "45") .OR. ((SU7->U7_TIPOATE == "6") .AND. (M->U4_TELE == "5")))'	
	DbCommit()
	MsUnlock()
EndIf           

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo KQ_ACAO        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("KQ_ACAO")
	RecLock("SX3",.F.)      
	Replace SX3->X3_CBOX  		With "1=Finaliza Chamado;2=Retorna Pendencia"
	Replace SX3->X3_CBOXSPA 	With "1=Finaliza Chamado;2=Retorna Pendencia"
	Replace SX3->X3_CBOXENG 	With "1=Finaliza Chamado;2=Retorna Pendencia"
	dbCommit()
	MsUnLock()	
EndIf           

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODIGO     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODIGO")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_RELACAO		WITH "TKNUMERO('ADE','ADE_CODIGO')"
	dbCommit()
	MsUnLock()	
EndIf     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U9_CODIGO      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U9_CODIGO")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_PICTURE		WITH "!@"
	dbCommit()
	MsUnLock()	
EndIf    

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_MIDIA      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_MIDIA")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_USADO		WITH X3_USADO_NAOUSADO
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_MIDIA      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_NMMIDI")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_USADO		WITH X3_USADO_NAOUSADO
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_MIDIA      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADF_DATA")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_TIPO		WITH "D"
	REPLACE SX3->X3_RELACAO		WITH "DDATABASE"
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo KQ_NMQID       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("KQ_NMQID")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_RELACAO		WITH "IF(!INCLUI,POSICIONE('QID', 1, xFilial('QID')+SKQ->KQ_CODQID,'QID_DESCTP'),'')"
	dbCommit()
	MsUnLock()	
EndIf            
                 
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo KQ_NMOCO       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("KQ_NMOCO")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_RELACAO		WITH "IF(!INCLUI,POSICIONE('SU9', 2, xFilial('SU9')+SKQ->KQ_CODOCO,'U9_DESC'),'')"
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo KQ_NMSUQ       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("KQ_NMSUQ")
	RecLock("SX3",.F.)      
	REPLACE SX3->X3_RELACAO		WITH "IF(!INCLUI,POSICIONE('SUQ', 1, xFilial('SUQ')+SKQ->KQ_CODSUQ,'UQ_DESC'),'')"
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U9_CODIGO      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U9_CODIGO")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_PICTURE		WITH "@x"
	REPLACE SX3->X3_VALID		WITH "Naovazio() .And. ExistChav('SU9',M->U9_ASSUNTO+M->U9_CODIGO, 1)"	
	dbCommit()
	MsUnLock()	
EndIf            

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U9_ASSUNTO     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U9_ASSUNTO")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_PICTURE		WITH "@x"
	REPLACE SX3->X3_VALID		WITH "Naovazio() .And. ExistChav('SU9',M->U9_ASSUNTO+M->U9_CODIGO, 1)"	
	dbCommit()
	MsUnLock()	
EndIf     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U9_ASSUNTO     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODSB1")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_VALID		WITH "ExistCpo('SB1')"	
	dbCommit()
	MsUnLock()	
EndIf     

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODCAM     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODCAM")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_TRIGGER		WITH "S"	
	dbCommit()
	MsUnLock()	
EndIf  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo U0_PENDCHA     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("U0_PENDCHA")
	RecLock("SX3",.F.)      
	Replace SX3->X3_CBOX  		With "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"
	Replace SX3->X3_CBOXSPA 	With "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"
	Replace SX3->X3_CBOXENG 	With "1=Analista;2=Equipe/Analista;3=Pergunte;4=Todos"
	dbCommit()
	MsUnLock()	
EndIf   
        
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODORI     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODORI")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_VALID		WITH "FQNCNTAB('3',M->ADE_CODORI,.T.)"	
	dbCommit()
	MsUnLock()	
EndIf  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODEFE     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODEFE")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_VALID		WITH "FQNCNTAB('2',M->ADE_CODEFE,.T.)"	
	dbCommit()
	MsUnLock()	
EndIf  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODCAT     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODCAT")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_VALID		WITH "FQNCNTAB('4',M->ADE_CODCAT,.T.)"	
	dbCommit()
	MsUnLock()	
EndIf                                                           

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualiza o campo ADE_CODCAU     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SX3")
dbSetOrder(2)      
If dbSeek("ADE_CODCAU")
	RecLock("SX3",.F.)       
	REPLACE SX3->X3_VALID		WITH "FQNCNTAB('1',M->ADE_CODCAU,.T.)"	
	dbCommit()
	MsUnLock()	
EndIf  

Return Nil   

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSXA       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os folders no dicionario de dados.                     ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSXA()
Local aSXA 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XA_ALIAS",		"XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA",; 	//Estrutura do SXA
					"XA_DESCENG", 	"XA_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA

AAdd(aSXA,{	"SU0",; 		//XA_ALIAS
			"8",;			//XA_ORDEM
			"Teleatendimento",;	//XA_DESCRIC
			"Teleatendimento",;	//XA_DESCSPA
			"Teleatendimento",;	//XA_DESCENG
			"S"})			//XA_PROPRI


                    
dbSelectArea("SXA")
dbSetOrder(1)
nItens := Len(aSXA)
For nCount := 1 To nItens  
	If !dbSeek(aSXA[nCount][1] + aSXA[nCount][2])
		RecLock("SXA",.T.)
		For nCols:=1 To Len(aSXA[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSXI       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os indices no dicionario de dados.                     ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSIX()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",; 	//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

AAdd(aSXI,{	"SKA",; 			//INDICE
			"1",;				//ORDEM 
			"KA_FILIAL+KA_CODIGO",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ

AAdd(aSXI,{	"SKB",; 			//INDICE
			"1",;				//ORDEM 
			"KB_FILIAL+KB_CODTELE",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			
			
AAdd(aSXI,{	"SKB",; 			//INDICE
			"2",;				//ORDEM 
			"KB_FILIAL+KB_CODTELE+KB_CODIGO",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						

AAdd(aSXI,{	"SKJ",; 			//INDICE
			"1",;				//ORDEM 
			"KJ_FILIAL+KJ_CODIGO",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			
			
AAdd(aSXI,{	"SKJ",; 			//INDICE
			"2",;				//ORDEM 
			"KJ_FILIAL+KJ_CODTELE",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						

AAdd(aSXI,{	"SKJ",; 			//INDICE
			"3",;				//ORDEM 
			"KJ_FILIAL+KJ_CODTELE+KJ_CODIGO",;//CHAVE
			"CODIGO",;			//DESCRICAO
			"CODIGO",;			//DESCSPA
			"CODE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ
			
AAdd(aSXI,{	"SKJ",; 			//INDICE
			"4",;				//ORDEM 
			"KJ_FILIAL+KJ_CODTELE+KJ_TIPO",;//CHAVE
			"CODIGO+TIPO",;			//DESCRICAO
			"CODIGO+TIPO",;			//DESCSPA
			"CODE+TYPE",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ			

AAdd(aSXI,{	"SKW",; 			//INDICE
			"1",;				//ORDEM 
			"KW_FILIAL+KW_CODIGO",;//CHAVE
			"Cod.Workflow",;			//DESCRICAO
			"Cod.Workflow",;			//DESCSPA
			"Cod.Workflow",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			

AAdd(aSXI,{	"SKW",; 			//INDICE
			"2",;				//ORDEM 
			"KW_FILIAL+KW_INTERID",;//CHAVE
			"Cod.Interno",;			//DESCRICAO
			"Cod.Interno",;			//DESCSPA
			"Cod.Interno",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	
			
AAdd(aSXI,{	"SKY",; 			//INDICE
			"1",;				//ORDEM 
			"KY_FILIAL+KY_CODIGO",;//CHAVE
			"Codigo",;			//DESCRICAO
			"Codigo",;			//DESCSPA
			"Codigo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			
			
AAdd(aSXI,{	"ADW",; 			//INDICE
			"1",;				//ORDEM 
			"ADW_FILIAL+ADW_CODIGO+ADW_PROCES",;//CHAVE
			"Codigo+Processo CRM",;			//DESCRICAO
			"Codigo+Processo CRM",;			//DESCSPA
			"Codigo+Processo CRM",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						

AAdd(aSXI,{	"ADW",; 			//INDICE
			"2",;				//ORDEM 
			"ADW_FILIAL+ADW_PROCES",;//CHAVE
			"Processo CRM",;			//DESCRICAO
			"Processo CRM",;			//DESCSPA
			"Processo CRM",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"1",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO",;//CHAVE
			"Chamado",;			//DESCRICAO
			"Chamado",;			//DESCSPA
			"Chamado",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	 

AAdd(aSXI,{	"ADE",; 			//INDICE
			"2",;				//ORDEM 
			"ADE_FILIAL+ADE_OPERAD+ADE_GRUPO",;//CHAVE
			"Analista+Equipe",;			//DESCRICAO
			"Analista+Equipe",;			//DESCSPA
			"Analista+Equipe",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ							

AAdd(aSXI,{	"ADE",; 			//INDICE
			"3",;				//ORDEM 
			"ADE_FILIAL+ ADE_GRUPO+ADE_OPERAD",;//CHAVE
			"Equipe+Analista",;			//DESCRICAO
			"Equipe+Analista",;			//DESCSPA
			"Equipe+Analista",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ							
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"4",;				//ORDEM 
			"ADE_FILIAL+ ADE_CHANEX",;//CHAVE
			"Ch. Associad",;			//DESCRICAO
			"Ch. Associad",;			//DESCSPA
			"Ch. Associad",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"5",;				//ORDEM 
			"ADE_FILIAL+ADE_DTEXPI",;//CHAVE
			"Data SLA",;			//DESCRICAO
			"Data SLA",;			//DESCSPA
			"Data SLA",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ													
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"6",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS",;//CHAVE
			"Chamado+Equipe+Dt Abertura+Status",;			//DESCRICAO
			"Chamado+Equipe+Dt Abertura+Status",;			//DESCSPA
			"Chamado+Equipe+Dt Abertura+Status",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 			
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"7",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS+ADE_CHAVE+ADE_ENTIDA",;//CHAVE
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade",;			//DESCRICAO
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade",;			//DESCSPA
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 			
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"8",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS+ADE_OPERAD",;//CHAVE
			"Chamado+Equipe+Dt Abertura+Status+Analista",;			//DESCRICAO
			"Chamado+Equipe+Dt Abertura+Status+Analista",;			//DESCSPA
			"Chamado+Equipe+Dt Abertura+Status+Analista",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 									

/*AAdd(aSXI,{	"ADE",; 			//INDICE
			"9",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_GRUPO+ADE_DATA+ADE_STATUS+ADE_CHAVE+ADE_ENTIDA+ADE_OPERAD",;//CHAVE
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade+Analista",;			//DESCRICAO
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade+Analista",;			//DESCSPA
			"Chamado+Equipe+Dt Abertura+Status+Cod Entidade+Entidade+Analista",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 

AAdd(aSXI,{	"ADE",; 			//INDICE
			"10",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_CODSB1+ADE_DATA",;//CHAVE
			"Chamado+Produto+Dt Abertura",;			//DESCRICAO
			"Chamado+Produto+Dt Abertura",;			//DESCSPA
			"Chamado+Produto+Dt Abertura",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	   */
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"9",;				//ORDEM 
			"ADE_FILIAL+ADE_STATUS",;//CHAVE
			"Status",;			//DESCRICAO
			"Status",;			//DESCSPA
			"Status",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	 			
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"A",;				//ORDEM 
			"ADE_FILIAL+ADE_GRUPO+ADE_CODIGO+ADE_DATA+ADE_STATUS",;//CHAVE
			"Equipe+Chamado+Dt Abertura+Status",;			//DESCRICAO
			"Equipe+Chamado+Dt Abertura+Status",;			//DESCSPA
			"Equipe+Chamado+Dt Abertura+Status",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ			
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"B",;				//ORDEM 
			"ADE_FILIAL+ADE_DATA+ADE_CODIGO+ADE_CHAVE+ADE_ENTIDA+ADE_STATUS",;//CHAVE
			"Dt Abertura+Chamado+Chave+Entidade+Status",;			//DESCRICAO
			"Dt Abertura+Chamado+Chave+Entidade+Status",;			//DESCSPA
			"Dt Abertura+Chamado+Chave+Entidade+Status",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ 
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"C",;				//ORDEM 
			"ADE_FILIAL+ADE_GRUPO+ADE_DATA+ADE_OPERAD+ADE_STATUS+ADE_CODIGO ",;//CHAVE
			"Equipe+Dt Abertura+Operador+Status+Chamado",;			//DESCRICAO
			"Equipe+Dt Abertura+Operador+Status+Chamado",;			//DESCSPA
			"Equipe+Dt Abertura+Operador+Status+Chamado",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 

AAdd(aSXI,{	"ADE",; 			//INDICE
			"D",;				//ORDEM 
			"ADE_FILIAL+ADE_CODIGO+ADE_CODSB1+ADE_ENTIDA+ADE_OPERAD+ADE_DATA+ADE_CHAVE+ADE_GRUPO",;//CHAVE
			"Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe",;			//DESCRICAO
			"Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe",;			//DESCSPA
			"Chamado+Produto+Entidade+Operador+Dt Abertura+Chave+Equipe",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ												
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"E",;				//ORDEM 
			"ADE_FILIAL+ADE_CODCON+ADE_DATA+ADE_CODIGO+ADE_OPERAD+ADE_DTEXPI+ADE_STATUS+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA+ADE_CODSB1",;//CHAVE
			"Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto",;			//DESCRICAO
			"Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto",;			//DESCSPA
			"Contato+Dt Abertura+Chamado+Operador+Dt SLA+Status+Cod Incidente+Criticidade+Chave+Entidade+Produto",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ		 
			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"F",;				//ORDEM 
			"ADE_FILIAL+ADE_CODSB1+ADE_STATUS+ADE_DATA+ADE_CODIGO+ADE_OPERAD+ADE_DTEXPI+ADE_PLVCHV+ADE_CODINC+ADE_SEVCOD+ADE_CHAVE+ADE_ENTIDA",;//CHAVE
			"Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade",;			//DESCRICAO
			"Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade",;			//DESCSPA
			"Produto+Status+Dt Abertura+Chamado+Operador+Dt SLA+Resumo+Cod. Incidente+Criticidade+Chave+Entidade",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ						

//Relatorio Atendimentos por analista e equipe			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"G",;				//ORDEM 
			"ADE_FILIAL+ADE_GRUPO+ADE_TIPO+ADE_STATUS+ADE_DATA+ADE_OPERAD",;//CHAVE
			"Equipe+Tipo+Status+Dt Abertura+Operador",;			//DESCRICAO
			"Equipe+Tipo+Status+Dt Abertura+Operador",;			//DESCSPA
			"Equipe+Tipo+Status+Dt Abertura+Operador",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	   
 
//RelatÛrio Extrato de SLA
AAdd(aSXI,{	"ADE",; 			//INDICE
			"I",;				//ORDEM 
			"ADE_FILIAL+ADE_STATUS+ADE_REGSLA+ADE_DATA+ADE_GRUPO+ADE_CODSB1+ADE_OPERAD+ADE_DTEXPI+ADE_CODIGO",;//CHAVE
			"Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado",;			//DESCRICAO
			"Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado",;			//DESCSPA
			"Status+Reg SLA+Dt Abertura+Equipe+Cod Produto+Operador+Dt SLA+Chamado",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ										

//Relatorio ConsolidaÁ„o de chamados			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"J",;				//ORDEM 
			"ADE_FILIAL+ADE_ENTIDA+ADE_GRUPO+ADE_DATA+ADE_CHAVE+ADE_CODSB1+ADE_DTEXPI+ADE_FNC+ADE_ASSUNT+ADE_STATUS+ ADE_OPERAD+ADE_CODIGO+ADE_TIPO",;//CHAVE
			"Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo",;			//DESCRICAO
			"Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo",;			//DESCSPA
			"Entidade+Equipe+Dt Abertura+Chave+Produto+Dt SLA+Cod FNC+Assunto+Status+Operador+Chamado+Tipo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ																
			
//Relatorio BackLog de Atendimento			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"K",;				//ORDEM 
			"ADE_FILIAL+ADE_STATUS+ADE_DATA+ADE_GRUPO+ADE_CODSB1+ADE_OPERAD",;//CHAVE
			"Status+Dt Abertura+Equipe+Produto+Operador",;			//DESCRICAO
			"Status+Dt Abertura+Equipe+Produto+Operador",;			//DESCSPA
			"Status+Dt Abertura+Equipe+Produto+Operador",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ																			
			
//Indice Invertido			
AAdd(aSXI,{	"ADE",; 			//INDICE
			"L",;				//ORDEM 
			"ADE_FILIAL+ADE_CODDEC",;//CHAVE
			"Cod. Chamado Decrescente",;			//DESCRICAO
			"Cod. Chamado Decrescente",;			//DESCSPA
			"Cod. Chamado Decrescente",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ				
			
AAdd(aSXI,{	"ADF",; 			//INDICE
			"1",;				//ORDEM 
			"ADF_FILIAL+ADF_CODIGO+ADF_ITEM",;//CHAVE
			"Chamado+Item",;			//DESCRICAO
			"Chamado",;			//DESCSPA
			"Chamado",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	 

AAdd(aSXI,{	"ADF",; 			//INDICE
			"2",;				//ORDEM 
			"ADF_FILIAL+ADF_CODIGO+ADF_CODSU0+ADF_CODSU7+ADF_CODSU9+ADF_CODSUQ",;//CHAVE
			"Chamado+Equipe+Analista+Ocorrencia+Acao",;			//DESCRICAO
			"Chamado+Equipe+Analista+Ocorrencia+Acao",;			//DESCSPA
			"Chamado+Equipe+Analista+Ocorrencia+Acao",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	 
			
//Relatorio Atendimentos por analista e equipe						
AAdd(aSXI,{	"ADF",; 			//INDICE
			"3",;				//ORDEM 
			"ADF_FILIAL+ADF_DATA+ADF_CODSU7+ADF_CODSU0",;//CHAVE
			"Dt Abertura+Operador+Equipe",;			//DESCRICAO
			"Dt Abertura+Operador+Equipe",;			//DESCSPA
			"Dt Abertura+Operador+Equipe",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ				
			
AAdd(aSXI,{	"SK5",; 			//INDICE
			"1",;				//ORDEM 
			"K5_FILIAL+K5_CODIGO+K5_ITEM",;	//CHAVE
			"Registro SLA+Item Reg SLA",;	//DESCRICAO
			"Registro SLA+Item Reg SLA",;	//DESCSPA
			"Registro SLA+Item Reg SLA",;	//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ
			
AAdd(aSXI,{	"SK5",; 			//INDICE
			"2",;				//ORDEM 
			"K5_FILIAL+K5_CODIGO+K5_STATUS",;	//CHAVE
			"Registro SLA+Status",;	//DESCRICAO
			"Registro SLA+Status",;	//DESCSPA
			"Registro SLA+Status",;	//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	   
			
//RelatÛrio Extrato de SLA
AAdd(aSXI,{	"SK5",; 			//INDICE
			"3",;				//ORDEM 
			"K5_FILIAL+K5_CODIGO+K5_CHAVE+K5_HREXPIR+K5_DTEXPIR+K5_STATUS",;//CHAVE
			"Codigo+Chave+Hr Exp+Dt Expir+Status",;			//DESCRICAO
			"Codigo+Chave+Hr Exp+Dt Expir+Status",;			//DESCSPA
			"Codigo+Chave+Hr Exp+Dt Expir+Status",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ					
			
AAdd(aSXI,{	"SK6",; 			//INDICE
			"1",;				//ORDEM 
			"K6_FILIAL+K6_CODSLA",;	//CHAVE
			"Cod. do SLA",;		//DESCRICAO
			"Cod. do SLA",;		//DESCSPA
			"Cod. do SLA",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			

AAdd(aSXI,{	"SK7",; 			//INDICE
			"1",;				//ORDEM 
			"K7_FILIAL+K7_NOMEENT+K7_CODENT+K7_CODSLA",;//CHAVE
			"Nome Entidad+Cod Entidade+Cod. SLA",;		//DESCRICAO
			"Nome Entidad+Cod Entidade+Cod. SLA",;		//DESCSPA
			"Nome Entidad+Cod Entidade+Cod. SLA",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			
			
AAdd(aSXI,{	"SK7",; 			//INDICE
			"2",;				//ORDEM 
			"K7_FILIAL+K7_CODSLA",;	//CHAVE
			"Cod. SLA",;		//DESCRICAO
			"Cod. SLA",;		//DESCSPA
			"Cod. SLA",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ	
			
AAdd(aSXI,{	"SK8",; 			//INDICE
			"1",;				//ORDEM 
			"K8_FILIAL+K8_CODRESP",;	//CHAVE
			"Cod. Respons.",;	//DESCRICAO
			"Cod. Respons.",;	//DESCSPA
			"Cod. Respons.",;	//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ

AAdd(aSXI,{	"SK8",; 			//INDICE
			"2",;				//ORDEM 
			"K8_FILIAL+K8_CODUSU",;		//CHAVE
			"Cod. Usuario",;	//DESCRICAO
			"Cod. Usuario",;	//DESCSPA
			"Cod. Usuario",;	//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ
						
AAdd(aSXI,{	"SK9",; 			//INDICE
			"1",;				//ORDEM 
			"K9_FILIAL+K9_SEVERID+K9_CODSLA",;	//CHAVE
			"Nivel Sever.+Cod. SLA",;			//DESCRICAO
			"Nivel Sever.+Cod. SLA",;			//DESCSPA
			"Nivel Sever.+Cod. SLA",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ
			
AAdd(aSXI,{	"SK9",; 			//INDICE
			"2",;				//ORDEM 
			"K9_FILIAL+K9_CODSLA",;	//CHAVE
			"Cod. SLA",;			//DESCRICAO
			"Cod. SLA",;			//DESCSPA
			"Cod. SLA",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"N"})				//SHOWPESQ

AAdd(aSXI,{	"SKX",; 			//INDICE
			"1",;				//ORDEM 
			"KX_FILIAL+KX_NOMEENT",;	//CHAVE
			"Nome Entid.",;		//DESCRICAO
			"Nome Entid.",;		//DESCSPA
			"Nome Entid.",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						
			
AAdd(aSXI,{	"SKK",; 			//INDICE
			"1",;				//ORDEM 
			"KK_FILIAL+KK_CODSU0",;	//CHAVE
			"Grupo de Ate",;		//DESCRICAO
			"Grupo de Ate",;		//DESCSPA
			"Grupo de Ate",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	 
			
AAdd(aSXI,{	"SKK",; 			//INDICE
			"2",;				//ORDEM 
			"KK_FILIAL+KK_CODSKQ",;	//CHAVE
			"Assunto",;		//DESCRICAO
			"Assunto",;		//DESCSPA
			"Assunto",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						
			
AAdd(aSXI,{	"SKQ",; 			//INDICE
			"1",;				//ORDEM 
			"KQ_FILIAL+KQ_CODQID",;	//CHAVE
			"Codigo",;		//DESCRICAO
			"Codigo",;		//DESCSPA
			"Codigo",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ	 
			
AAdd(aSXI,{	"SKQ",; 			//INDICE
			"2",;				//ORDEM 
			"KQ_FILIAL+KQ_CODQID+KQ_CODOCO",;	//CHAVE
			"Etapa QNC+Ocorrencia",;		//DESCRICAO
			"Etapa QNC+Ocorrencia",;		//DESCSPA
			"Etapa QNC+Ocorrencia",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ												
			
AAdd(aSXI,{	"SKQ",; 			//INDICE
			"3",;				//ORDEM 
			"KQ_FILIAL+KQ_CODOCO",;	//CHAVE
			"Ocorrencia",;		//DESCRICAO
			"Ocorrencia",;		//DESCSPA
			"Ocorrencia",;		//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ				

AAdd(aSXI,{	"SUI",; 			//INDICE
			"1",;				//ORDEM 
			"UI_FILIAL+UI_CODIGO",;	//CHAVE
			"Codigo",;			//DESCRICAO
			"Codigo",;			//DESCSPA
			"Codigo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			

AAdd(aSXI,{	"SUJ",; 			//INDICE
			"1",;				//ORDEM 
			"UJ_FILIAL+UJ_CODIGO+UJ_ENTIDA",;	//CHAVE
			"Codigo+Entidade",;	//DESCRICAO
			"Codigo+Entidade",;	//DESCSPA
			"Codigo+Entidade",;	//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ			
			
AAdd(aSXI,{	"SUT",; 			//INDICE
			"1",;				//ORDEM 
			"UT_FILIAL+UT_CODIGO",;	//CHAVE
			"Codigo",;			//DESCRICAO
			"Codigo",;			//DESCSPA
			"Codigo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ						
			
AAdd(aSXI,{	"SUU",; 			//INDICE
			"1",;				//ORDEM 
			"UU_FILIAL+UU_CODSUT",;	//CHAVE
			"Codigo",;			//DESCRICAO
			"Codigo",;			//DESCSPA
			"Codigo",;			//DESCENG
			"S",;  				//PROPRI
			"",;				//F3
			"",;				//NICKNAME
			"S"})				//SHOWPESQ									
					                    

dbSelectArea("SIX")
dbSetOrder(1)
If DbSeek("ADE9")
	RecLock("SIX",.F.)       
	dbDelete()
	dbCommit()
	MsUnLock()	
EndIf

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil    

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSX7       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  27/12/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os Gatilhos da base de dados.                          ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSx7()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"X7_CAMPO",	"X7_SEQUENC", 	"X7_REGRA", 	"X7_CDOMIN",; 	//Estrutura do SXA
					"X7_TIPO",	"X7_SEEK",	"X7_ALIAS",	"X7_ORDEM",;
					"X7_CHAVE", "X7_CONDIC", "X7_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

/*		
AAdd(aSXI,{	"",;	//"X7_CAMPO"	
			"",; 	//"X7_SEQUENC" 	
			"",; 	//"X7_REGRA" 	
			"",; 	//"X7_CDOMIN"
			"",; 	//"X7_TIPO"	
			"",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"
*/			             

AAdd(aSXI,{	"ADW_PROCES",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX5',1,xFilial('SX5')+'I5'+M->ADW_PROCES,'X5DESCRI()')",; 	//"X7_REGRA" 	
			"ADW_DESCEV",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"
			
AAdd(aSXI,{	"ADE_CODCON",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU5',1,XFILIAL('SU5')+M->ADE_CODCONT, 'U5_CONTAT')",; 	//"X7_REGRA" 	
			"ADE_NMCONT",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADE_CODCON",;	//"X7_CAMPO"	
			"002",; 	//"X7_SEQUENC" 	
			"TMK510FILL()",; 	//"X7_REGRA" 	
			"ADE_EMAIL",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADE_TECNIC",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('AA1',1,XFILIAL('AA1')+M->ADE_TECNIC,'AA1_NOMTEC')",; 	//"X7_REGRA" 	
			"ADE_NMTEC",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI" 
			
AAdd(aSXI,{	"ADE_OPERAD",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU7',1,XFILIAL('SU7')+M->ADE_OPERAD, 'U7_NOME')",; 	//"X7_REGRA" 	
			"ADE_NMOPER",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"		 
			
AAdd(aSXI,{	"ADE_MIDIA",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SUH',1,XFILIAL('SUH')+M->ADE_MIDIA, 'UH_DESC')",; 	//"X7_REGRA" 	
			"ADE_NMMIDI",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"							

AAdd(aSXI,{	"ADE_CODSB1",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SB1',1,XFILIAL('SB1') +M->ADE_CODSB1, 'B1_DESC')",; 	//"X7_REGRA" 	
			"ADE_NMPROD",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"
			
AAdd(aSXI,{	"ADE_ENTIDAD",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX2',1,M->ADE_ENTIDAD,'X2NOME()')",; 	//"X7_REGRA" 	
			"ADE_NMENT",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADE_CODCAM",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SUO',1,XFILIAL('SUO') + M->ADE_CODCAM, 'UO_DESC')",; 	//"X7_REGRA" 	
			"ADE_DSCCAM",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"						
			
AAdd(aSXI,{	"KK_CODSKQ",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX5',1,xFilial('SX5')+'T1'+M->KK_CODSKQ,'X5DESCRI()')",; 	//"X7_REGRA" 	
			"KK_NMSKQ",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"
			
AAdd(aSXI,{	"ADE_ASSUNT",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX5',1,xFilial('SX5')+'T1'+ M->ADE_ASSUNT,'X5DESCRI()')",; 	//"X7_REGRA" 	
			"ADE_DESCAS",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADE_CHAVE",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"TKENTIDADE(M->ADE_ENTIDA,M->ADE_CHAVE,1)",; 	//"X7_REGRA" 	
			"ADE_DESCCH",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	
			
AAdd(aSXI,{	"ADE_CODCAU",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"M->ADE_NCAUSA := QI0->QI0_DESC",; 	//"X7_REGRA" 	
			"ADE_NCAUSA",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"S",; 	//"X7_SEEK"	
			"QI0",; 	//"X7_ALIAS"	
			1,; 	//"X7_ORDEM"
			"xFilial('QI0') + '1'+ M->ADE_CODCAU",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI" 
			
AAdd(aSXI,{	"ADE_CODEFE",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"M->ADE_NEFEIT := QI0->QI0_DESC",; 	//"X7_REGRA" 	
			"ADE_NEFEIT",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"S",; 	//"X7_SEEK"	
			"QI0",; 	//"X7_ALIAS"	
			1,; 	//"X7_ORDEM"
			"xFilial('QI0') + '2'+ M->ADE_CODEFE",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"  
			
AAdd(aSXI,{	"ADE_CODORI",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"M->ADE_NORIGE := QI0->QI0_DESC",; 	//"X7_REGRA" 	
			"ADE_NORIGE",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"S",; 	//"X7_SEEK"	
			"QI0",; 	//"X7_ALIAS"	
			1,; 	//"X7_ORDEM"
			"xFilial('QI0') + '3'+ M->ADE_CODORI",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	 
			
AAdd(aSXI,{	"ADE_CODCAT",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"M->ADE_NCATEG := QI0->QI0_DESC",; 	//"X7_REGRA" 	
			"ADE_NCATEG",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"S",; 	//"X7_SEEK"	
			"QI0",; 	//"X7_ALIAS"	
			1,; 	//"X7_ORDEM"
			"xFilial('QI0') + '4'+ M->ADE_CODCAT",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"																	
						
AAdd(aSXI,{	"ADW_PROCES",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SX5',1,xFilial('SX5')+'I5'+M->ADW_PROCES,'X5DESCRI()')",; 	//"X7_REGRA" 	
			"ADW_DESCEV",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"
			
AAdd(aSXI,{	"ADF_CODSU9",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU9', 2, xFilial('SU9')+M->ADF_CODSU9,'U9_DESC')",; 	//"X7_REGRA" 	
			"ADF_NMSU9",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADF_CODSUQ",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SUQ', 1, xFilial('SUQ')+M->ADF_CODSUQ,'UQ_DESC')",; 	//"X7_REGRA" 	
			"ADF_NMSUQ",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"			
			
AAdd(aSXI,{	"ADF_CODSU7",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU7',1,XFILIAL('SU7')+M->ADF_CODSU7, 'U7_NOME')",; 	//"X7_REGRA" 	
			"ADF_NMSU7",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"  
			
AAdd(aSXI,{	"ADF_CODSU0",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SU0',1,xFilial('SU0')+M->ADF_CODSU0,'U0_NOME')",; 	//"X7_REGRA" 	
			"ADF_NMGRUP",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"						
			
AAdd(aSXI,{	"U0_CODSKA",;	//"X7_CAMPO"	
			"001",; 	//"X7_SEQUENC" 	
			"POSICIONE('SKA',1,xFilial('SKA')+M->U0_CODSKA,'KA_NOME')",; 	//"X7_REGRA" 	
			"U0_DESCSKA",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"									

AAdd(aSXI,{	"UJ_ENTIDA",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SX2',1,M->UJ_ENTIDA,'X2_NOME')",; 	//"X7_REGRA" 	
			"UJ_DESCRI",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"						

AAdd(aSXI,{	"K7_NOMEENT",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SKX',1,XFILIAL('SKX')+M->K7_NOMEENT,'KX_PESO')",; 	//"X7_REGRA" 	
			"K7_PESO",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	
			
AAdd(aSXI,{	"ADE_TIPO",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SUL',1,XFILIAL('SUL') + M->ADE_TIPO, 'UL_DESC')",; 	//"X7_REGRA" 	
			"ADE_NMTIPO",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"				
			
AAdd(aSXI,{	"UU_CODSU9",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SU9', 2, xFilial('SU9')+M->UU_CODSU9,'U9_DESC')",; 	//"X7_REGRA" 	
			"UU_NMSU9",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"							

AAdd(aSXI,{	"UU_CODSUQ",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SUQ', 1, xFilial('SUQ')+M->UU_CODSUQ,'UQ_DESC')",; 	//"X7_REGRA" 	
			"UU_NMSUQ",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI" 
			
AAdd(aSXI,{	"KQ_CODQID",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('QID', 1, xFilial('QID')+M->KQ_CODQID,'QID_DESCTP')",; 	//"X7_REGRA" 	
			"KQ_NMQID",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"													

AAdd(aSXI,{	"KQ_CODOCO",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SU9', 2, xFilial('SU9')+M->KQ_CODOCO,'U9_DESC')",; 	//"X7_REGRA" 	
			"KQ_NMOCO",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	

AAdd(aSXI,{	"KQ_CODSUQ",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SUQ', 1, xFilial('SUQ')+M->KQ_CODSUQ,'UQ_DESC')",; 	//"X7_REGRA" 	
			"KQ_NMSUQ",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	

AAdd(aSXI,{	"ADE_GRUPO",;	//"X7_CAMPO"	
			"001",; 		//"X7_SEQUENC" 	
			"POSICIONE('SU0',1,xFilial('SU0')+M->ADE_GRUPO,'U0_NOME')",; 	//"X7_REGRA" 	
			"ADE_DESCGP",; 	//"X7_CDOMIN"
			"P",; 	//"X7_TIPO"	
			"N",; 	//"X7_SEEK"	
			"",; 	//"X7_ALIAS"	
			0,; 	//"X7_ORDEM"
			"",; 	//"X7_CHAVE" 
			"",; 	//"X7_CONDIC" 
			"S"}) 	//"X7_PROPRI"	
					                    
dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + Space(10-Len(aSXI[nCount][1])) + aSXI[nCount][2])
		RecLock("SX7",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount 

dbSelectArea("SX7")
dbSetOrder(1)
If DbSeek("UJ_ENTIDA 001") 	
	RecLock("SX7",.F.)
	REPLACE X7_REGRA WITH "POSICIONE('SX2',1,M->UJ_ENTIDA,'X2_NOME')"
	dbCommit()
	MsUnLock()	
EndIf

dbSelectArea("SX7")
dbSetOrder(1)
If DbSeek("U7_CODRD0 001") 	
	RecLock("SX7",.F.)
	REPLACE X7_REGRA WITH "Posicione('RD0',1,xFilial('RD0')+M->U7_CODRD0,'RD0_NOME')             "
	dbCommit()
	MsUnLock()	
EndIf 

dbSelectArea("SX7")
dbSetOrder(1)
If DbSeek("ADE_CODCAM001") 	
	RecLock("SX7",.F.)
	REPLACE X7_REGRA WITH "POSICIONE('SUO',1,XFILIAL('SUO') + M->ADE_CODCAM, 'UO_DESC')"
	dbCommit()
	MsUnLock()	
EndIf 

Return Nil


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSXB       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  14/02/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria as consultas padroes.                                  ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSXB()
Local aSXB 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"XB_ALIAS",		"XB_TIPO", "XB_SEQ", "XB_COLUNA",; 	//Estrutura do SXA
					"XB_DESCRI", 	"XB_DESCSPA", 	"XB_DESCENG", 	"XB_CONTEM"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA

/*
aAdd(aSXB,{ "",;//"XB_ALIAS"
			"",;//"XB_TIPO"
			"",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			""})//"XB_CONTEM"  
*/	      
aAdd(aSXB,{ "TMK002",;//"XB_ALIAS"
			"1",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"RE",;//"XB_COLUNA"
			"Selecao de Entidades",;//"XB_DESCRI"
			"Selecao de Entidades",;//"XB_DESCSPA"
			"Selecao de Entidades",;//"XB_DESCENG"
			"SX5"})//"XB_CONTEM"  

aAdd(aSXB,{ "TMK002",;//"XB_ALIAS"
			"2",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"TkSelEnt(.T.)"})//"XB_CONTEM"  			

aAdd(aSXB,{ "TMK002",;//"XB_ALIAS"
			"5",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"SU5->U5_CODCONT"})//"XB_CONTEM"  			

aAdd(aSXB,{ "TMK003",;//"XB_ALIAS"
			"1",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"RE",;//"XB_COLUNA"
			"Assuntos",;//"XB_DESCRI"
			"Assuntos",;//"XB_DESCSPA"
			"Assuntos",;//"XB_DESCENG"
			"SX5"})//"XB_CONTEM"    
                
aAdd(aSXB,{ "TMK003",;//"XB_ALIAS"
			"2",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"TMK510SUBJ()"})//"XB_CONTEM"                  
			
aAdd(aSXB,{ "TMK003",;//"XB_ALIAS"
			"4",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"02",;//"XB_COLUNA"
			"Nome",;//"XB_DESCRI"
			"Nome",;//"XB_DESCSPA"
			"Nome",;//"XB_DESCENG"
			"KQ_NOME"})//"XB_CONTEM"  			
			
aAdd(aSXB,{ "TMK003",;//"XB_ALIAS"
			"5",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"SX5->X5_CHAVE"})//"XB_CONTEM"  			
			
aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"1",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"DB",;//"XB_COLUNA"
			"Modelo de Workflow",;//"XB_DESCRI"
			"Modelo de Workflow",;//"XB_DESCSPA"
			"Modelo de Workflow",;//"XB_DESCENG"
			"SKY"})//"XB_CONTEM"  			
			
aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"2",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"Codigo",;//"XB_DESCRI"
			"Codigo",;//"XB_DESCSPA"
			"Codigo",;//"XB_DESCENG"
			""})//"XB_CONTEM"  			
			
aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"3",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"Cadastra Novo",;//"XB_DESCRI"
			"Incluye Nuevo",;//"XB_DESCSPA"
			"Add New",;//"XB_DESCENG"
			"01"})//"XB_CONTEM"  			

aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"4",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"01",;//"XB_COLUNA"
			"Codigo",;//"XB_DESCRI"
			"Codigo",;//"XB_DESCSPA"
			"Codigo",;//"XB_DESCENG"
			"KY_CODIGO"})//"XB_CONTEM"                      
			
aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"4",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"02",;//"XB_COLUNA"
			"Descricao",;//"XB_DESCRI"
			"Descricao",;//"XB_DESCSPA"
			"Descricao",;//"XB_DESCENG"
			"KY_DESC"})//"XB_CONTEM"  			
			
aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"4",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"03",;//"XB_COLUNA"
			"Tipo de WF",;//"XB_DESCRI"
			"Tipo de WF",;//"XB_DESCSPA"
			"Tipo de WF",;//"XB_DESCENG"
			"KY_TPWF"})//"XB_CONTEM"  			

aAdd(aSXB,{ "SKY",;//"XB_ALIAS"
			"5",;//"XB_TIPO"
			"01",;//"XB_SEQ"
			"",;//"XB_COLUNA"
			"",;//"XB_DESCRI"
			"",;//"XB_DESCSPA"
			"",;//"XB_DESCENG"
			"SKY->KY_CODIGO"})//"XB_CONTEM"  			

Aadd(aSXB,{"SKA","1","01","DB","TeleAtendimento","TeleAtendimento","TeleAtendimento","SKA"})
Aadd(aSXB,{"SKA","2","01","01","Codigo","Codigo","Code",""})
Aadd(aSXB,{"SKA","4","01","01","Codigo","Codigo","Code","KA_CODIGO"})
Aadd(aSXB,{"SKA","4","01","02","Nome","Nombre","Name","KA_NOME"})
Aadd(aSXB,{"SKA","5","01","","","","","SKA->KA_CODIGO"})
			
Aadd(aSXB,{"SKX","1","01","DB","Entidades Hab. SLA","Entidades Hab. SLA","Entidades Hab. SLA","SKX"})
Aadd(aSXB,{"SKX","2","01","01","Nome Entid.","Nome Entid.","Nome Entid.",""})
Aadd(aSXB,{"SKX","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"SKX","4","01","01","Nome Entid.","Nome Entid.","Nome Entid.","KX_NOMEENT"})
Aadd(aSXB,{"SKX","5","01","","","","","SKX->KX_NOMEENT"})

Aadd(aSXB,{"SK8","1","01","DB","Responsaveis SLA","Responsaveis SLA","Responsaveis SLA","SK8"})
Aadd(aSXB,{"SK8","2","01","01","Cod Respons.","Cod Respons.","Cod Respons.",""})
Aadd(aSXB,{"SK8","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"SK8","4","01","01","Cod Respons.","Cod Respons.","Cod Respons.","K8_CODRESP"})
Aadd(aSXB,{"SK8","4","01","02","Nome Respons.","Nome Respons.","Nome Respons.","K8_NOME"})
Aadd(aSXB,{"SK8","5","01","","","","","SK8->K8_CODRESP"})

Aadd(aSXB,{"SUI","1","01","DB","Servicos de SLA","Servicos de SLA","Servicos de SLA","SUI"})
Aadd(aSXB,{"SUI","2","01","01","Codigo","Codigo","Codigo",""})
Aadd(aSXB,{"SUI","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01"})
Aadd(aSXB,{"SUI","4","01","01","Codigo","Codigo","Codigo","UI_CODIGO"})
Aadd(aSXB,{"SUI","4","01","02","Nome","Nome","Nome","UI_NOME"})
Aadd(aSXB,{"SUI","5","01","","","","","SUI->UI_CODIGO"}) 

Aadd(aSXB,{"SUT","1","01","DB","Ind. Gerenciais   ","Ind. Gerenciais   ","Ind. Gerenciais   ","SUT"})
Aadd(aSXB,{"SUT","2","01","01","Codigo     ","Codigo     ","Codigo     ",""})
Aadd(aSXB,{"SUT","4","01","01","Codigo     ","Codigo     ","Codigo     ","UT_CODIGO"})
Aadd(aSXB,{"SUT","4","01","02","Nome       ","Nome       ","Nome       ","UT_NOME"})
Aadd(aSXB,{"SUT","5","01","","","","","SUT->UT_CODIGO"})
Aadd(aSXB,{"SUT","6","01","","","","","SUT->UT_ATIVO=='1'"})
			
dbSelectArea("SXB")
dbSetOrder(1)     //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
nItens := Len(aSXB)
For nCount := 1 To nItens  
	If !dbSeek(aSXB[nCount][1]+ Space(6-Len(aSXB[nCount][1])) + aSXB[nCount][2] + aSXB[nCount][3] + aSXB[nCount][4])
		RecLock("SXB",.T.)
		For nCols:=1 To Len(aSXB[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdHelpDesk  ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  15/02/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria o modelo de atendimento Help Desk                      ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdHelpDesk()

//Modelos de Atendimento
Local aSKA 		:= {}															//Registros a serem inseridos
Local aEstrutSKA:= {"KA_FILIAL",	"KA_CODIGO", 	"KA_NOME", 		"KA_ALIMAST",; 	//Estrutura do Ska
					"KA_ALIDET", 	"KA_ABRTELA",	"KA_CONTSEL",	"KA_ANTGRAV",;
					"KA_APOGRAV",	"KA_ENCTELA", 	"KA_PEBTNOK",	"KA_PEHIST",;
					"KA_CPCONT",	"KA_CPNMENT",	"KA_CPCHAVE",	"KA_CPIDXCH",;
					"KA_CPGDINI",	"KA_PEGDIT",	"KA_CMPKEY",	"KA_OPCODI",;
					"KA_REGCOD"}

//Relacionamento de Tabelas					
Local aSKB 		:= {}															//Registros a serem inseridos
Local aEstrutSKB:= {"KB_FILIAL",	"KB_CODIGO",	"KB_CODTELE", 	"KB_CPOMAST",; 	//Estrutura do SKA
					"KB_CPODET"}

//Botoes na tela de atendimento					
Local aSKJ 		:= {}															//Registros a serem inseridos
Local aEstrutSKJ:= {"KJ_FILIAL",	"KJ_CODIGO",	"KJ_CODTELE", 	"KJ_TIPO",; 	//Estrutura do SKJ
					"KJ_NOME",		"KJ_POSICAO",	"KJ_AJUDA",		"KJ_IMAGEM",;
					"KJ_CDBLOCK",	"KJ_USERLVL"}

//Cria o ServiÁo do SLA
Local aSUI 		:= {}															//Registros a serem inseridos
Local aEstrutSUI:= {"UI_FILIAL",	"UI_CODIGO", 	"UI_NOME", 		"UI_SEVERI",; 
					"UI_CONFIR"}
					
//Cria o ServiÁo do SLA
Local aSUJ 		:= {}															//Registros a serem inseridos
Local aEstrutSUJ:= {"UJ_FILIAL",	"UJ_ENTIDA",	"UJ_DESCRI",	"UJ_VALOR",;
					"UJ_CODIGO"}					
										
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens do SXA
Local nCols																		//Colunas do SXA
Local nKACodigo := ""
Local nUICodigo := ""
                                               
nKACodigo := TKNUMERO('SKA','KA_CODIGO')      
ConfirmSX8()
nUICodigo := TKNUMERO('SUI','UI_CODIGO')                             
ConfirmSX8()

//SKA
//AAdd(aSKA,{xFilial("SKA"),"KA_CODIGO","KA_NOME","KA_ALIMAST","KA_ALIDET","KA_ABRTELA","KA_CONTSEL","KA_ANTGRAV","KA_APOGRAV","KA_ENCTELA","KA_PEBTNOK","KA_PEHIST","KA_CPCONT","KA_CPNMENT","KA_CPCHAVE","KA_CPIDXCH","KA_CPGDINI","KA_PEGDIT"})
AAdd(aSKA,{xFilial("SKA"),nKACodigo,"Help Desk","ADE","ADF","TK510CRGIT","","TK510BGRVIT","TK510GRVIT","TK510Fecha","","TMKA510H","ADE_CODCON","ADE_ENTIDA","ADE_CHAVE","ADE_CODIGO","ADF_ITEM","", "ADE_CODCAM", "ADE_OPERAC", "ADE_CODIGO"})
ConfirmSX8()

//SKB
//AAdd(aSKB,{"KB_FILIAL",	"KB_CODIGO",	"KB_CODTELE", 	"KB_CPOMAST",	"KB_CPODET"})    
AAdd(aSKB,{xFilial("SKB"),	TKNUMERO('SKB','KB_CODIGO'),	nKACodigo, 	"ADE_FILIAL",	"ADF_FILIAL"})
ConfirmSX8()
AAdd(aSKB,{xFilial("SKB"),	TKNUMERO('SKB','KB_CODIGO'),	nKACodigo, 	"ADE_CODIGO",	"ADF_CODIGO"})
ConfirmSX8()

//SKJ
//AAdd(aSKJ,{"KJ_FILIAL","KJ_CODIGO","KJ_CODTELE","KJ_TIPO","KJ_NOME","KJ_POSICAO",	"KJ_AJUDA","KJ_IMAGEM","KJ_CDBLOCK"})
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Transfe","1","Transferir um chamado para outra equipe de atendimento","COMIMG16","TK510TRANSFAT","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Associa","2",	"Procura e associa chamados semelhantes","GACIMG32","TK510FNDCAL","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Banco"  ,"3",	"Banco de Conhecimento","EDITWEB","Tk510KBase","0"})
ConfirmSX8()
AAdd(aSKJ,{xFilial("SKJ"),TKNUMERO('SKJ','KJ_CODIGO'),nKACodigo,"1","Imprime","4",	"Imprime o chamado atual","IMPRESSAO","TK510Imprime","0"})
ConfirmSX8()

//Aadd(aSUI,{"UI_FILIAL","UI_CODIGO","UI_NOME","UI_SEVERI","UI_CONFIR"})
Aadd(aSUI,{xFilial("SUI"),nUICodigo,"Help Desk","TK510CRITIC()","1"})

//AAdd(aSUJ,{"UJ_FILIAL","UJ_ENTIDA","UJ_DESCRI","UJ_VALOR","UJ_CODIGO"})
AAdd(aSUJ,{xFilial("SUJ"),"SA1","Clientes","ADE->ADE_CHAVE"		,nUICodigo})
AAdd(aSUJ,{xFilial("SUJ"),"SB1","DescriÁ„o GenÈrica de Produto","ADE->ADE_CODSB1" 	,nUICodigo})
AAdd(aSUJ,{xFilial("SUJ"),"SU0","Grupo de Atendimento","ADE->ADE_GRUPO" 	,nUICodigo})

                    
dbSelectArea("SKA")
dbSetOrder(1)     //KA_FILIAL+KA_CODIGO
nItens := Len(aSKA)
For nCount := 1 To nItens  
	If !dbSeek(aSKA[nCount][1] + aSKA[nCount][2])
		RecLock("SKA",.T.)
		For nCols:=1 To Len(aSKA[nCount])
			If FieldPos(aEstrutSKA[nCols])>0
				FieldPut(FieldPos(aEstrutSKA[nCols]),aSKA[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount      

dbSelectArea("SKB")
dbSetOrder(2)     //KB_FILIAL+KB_CODTELE+KB_CODIGO
nItens := Len(aSKB)
For nCount := 1 To nItens  
	If !dbSeek(aSKB[nCount][1] + aSKB[nCount][3] + aSKB[nCount][2])
		RecLock("SKB",.T.)
		For nCols:=1 To Len(aSKB[nCount])
			If FieldPos(aEstrutSKB[nCols])>0
				FieldPut(FieldPos(aEstrutSKB[nCols]),aSKB[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

dbSelectArea("SKJ")
dbSetOrder(3)     //KJ_FILIAL+KJ_CODTELE+KJ_CODIGO
nItens := Len(aSKJ)
For nCount := 1 To nItens  
	If !dbSeek(aSKJ[nCount][1] + aSKJ[nCount][3] + aSKJ[nCount][2])
		RecLock("SKJ",.T.)
		For nCols:=1 To Len(aSKJ[nCount])
			If FieldPos(aEstrutSKJ[nCols])>0
				FieldPut(FieldPos(aEstrutSKJ[nCols]),aSKJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount     

dbSelectArea("SUI")
dbSetOrder(1)     //UI_FILIAL+UI_CODIGO
nItens := Len(aSUI)
For nCount := 1 To nItens  
	If !dbSeek(aSUI[nCount][1] + aSUI[nCount][2])
		RecLock("SUI",.T.)
		For nCols:=1 To Len(aSUI[nCount])
			If FieldPos(aEstrutSUI[nCols])>0
				FieldPut(FieldPos(aEstrutSUI[nCols]),aSUI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount   

dbSelectArea("SUJ")
dbSetOrder(1)     //UJ_FILIAL+UJ_CODIGO+UJ_ENTIDA
nItens := Len(aSUJ)
For nCount := 1 To nItens  
	If !dbSeek(aSUJ[nCount][1] + aSUJ[nCount][5] + aSUJ[nCount][2])
		RecLock("SUJ",.T.)
		For nCols:=1 To Len(aSUJ[nCount])
			If FieldPos(aEstrutSUJ[nCols])>0
				FieldPut(FieldPos(aEstrutSUJ[nCols]),aSUJ[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

//ajustes 	
/*dbSelectArea("SKA")
dbSetOrder(1)     //KA_FILIAL+KA_CODIGO
If DbSeek(xFilial("SKA")+"000001")
	RecLock("SKA",.F.)
	If Empty(SKA->KA_CMPKEY)
		REPLACE SKA->KA_CMPKEY WITH "ADE_CODCAM"
	EndIf
	If Empty(SKA->KA_OPCODI)
		REPLACE SKA->KA_OPCODI WITH "ADE_OPERAC"
	EndIf	
	If Empty(SKA->KA_REGCOD)
		REPLACE SKA->KA_REGCOD WITH "ADE_CODIGO"
	EndIf		
	If Empty(SKA->KA_PEHIST)
		REPLACE SKA->KA_PEHIST WITH "TMKA510H"
	EndIf	
	If Empty(SKA->KA_ENCTELA)
		REPLACE SKA->KA_ENCTELA WITH "TK510Fecha"
	EndIf			
	dbCommit()
	MsUnLock()	
EndIf

dbSelectArea("SKJ")
dbSetOrder(3)     //KJ_FILIAL+KJ_CODTELE+KJ_CODIGO
If DbSeek(xFilial("SKJ")+"000001000004")
	If AllTrim(Upper(SKJ->KJ_CDBLOCK)) == "TK510SCRIPT"
		RecLock("SKJ",.F.)
		DbDelete()		
		dbCommit()
		MsUnLock()		
	EndIf
EndIf
*/

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("ADE")
	If Empty(SX2->X2_UNICO)
		RecLock("SX2",.F.)
		REPLACE SX2->X2_UNICO WITH "ADE_FILIAL+ADE_CODIGO"
		dbCommit()
		MsUnLock()				
	EndIf
EndIf

Return Nil
          
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥UpdSX1       ∫Autor  ≥Michel W. Mosca  ∫ Data ≥  15/02/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria os perguntes do programa.                              ∫±±
±±∫          |                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ MP8                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function UpdSX1()

dbSelectArea("SX1")
dbSetOrder(1)     //X1_GRUPO+X1_ORDEM
If DbSeek("TMK510A")
	While AllTrim(Upper(SX1->X1_GRUPO)) == "TMK510A" .AND. !EOF()
		RecLock("SX1",.F.)
		DbDelete()		
		dbCommit()
		MsUnLock()		
		dbSelectArea("SX1")
		DbSkip()
	End
EndIf

PutSx1("TMK510A","01","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")
	
PutSx1("TMK510A","02","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")	

/*PutSx1("TMK510A","03","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"CLI", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	

PutSx1("TMK510A","04","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"CLI", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	*/

PutSx1("TMK510A","03","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMK510A","04","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMK510A","05","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR05","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMK510A","06","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")			

PutSx1("TMK510A","07","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR07","","","","'01/01/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")	
	
PutSx1("TMK510A","08","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR08","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510A","09","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	"Informe o analista a ser pesquisado. OpÁ„o disponÌvel apenas para Usu·rios com Perfil Supervisor.")		
	
PutSx1("TMK510A","10","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR10","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	{"Informe o analista a ser pesquisado.", " OpÁ„o disponÌvel apenas para Usu·rios", " com Perfil Supervisor."},;
	"Informe o analista a ser pesquisado. OpÁ„o disponÌvel apenas para Usu·rios com Perfil Supervisor.")			
	
PutSx1("TMK510A","11","Qtd chamados p/ pagina ?","Qtd chamados p/ pagina ?","Qtd chamados p/ pagina ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","10","10","10","",;
	"20","20","20",;
	"40","40","40",;
	"","","",;
	"","","",;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	{"Informe a quantidade de chamados que sera visualizado por pagina."},;
	"Informe a quantidade de chamados que sera visualizado por pagina.") 
	
PutSx1("TMK510A","12","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR12","Aberto/Pendente","Aberto/Pendente","Aberto/Pendente","",;
	"Em Aberto","Em Aberto","Em Aberto",;	
	"Pendente","Pendente","Pendente",;
	"","","",;
	"","","",;
	{"Informe qual status de chamado ser„o visualizados."},;
	{"Informe qual status de chamado ser„o visualizados."},;
	{"Informe qual status de chamado ser„o visualizados."},;
	"Informe qual status de chamado ser„o visualizados.")								


PutHelp("PTKUSUQNC",{"N„o foi possivel criar a Ficha de n„o ","conformidade. ","Pariticipante n„o È Usu·rio do MÛdulo ","de Controle de N„o Conformidades."},;
	{"N„o foi possivel criar a Ficha de n„o ","conformidade. ","Pariticipante n„o È Usu·rio do MÛdulo ","de Controle de N„o Conformidades."},;
	{"N„o foi possivel criar a Ficha de n„o ","conformidade. ","Pariticipante n„o È Usu·rio do MÛdulo ","de Controle de N„o Conformidades."},.F.)
                   

PutHelp("STKUSUQNC",{"Por favor, cadastrar o Participante   ", "como Usu·rio do MÛdulo de Controle de ", "N„o Conformidades e tente novamente.  "},;
	{"Por favor, cadastrar o Participante   ", "como Usu·rio do MÛdulo de Controle de ", "N„o Conformidades e tente novamente.  "},;
	{"Por favor, cadastrar o Participante   ", "como Usu·rio do MÛdulo de Controle de ", "N„o Conformidades e tente novamente.  "},.F.)	
	

PutHelp("PTKNUSUQNC",{"Foi criada a Ficha de N„o-Conformidade, ","porÈm o Responsavel pela Abertura ","da Ficha n„o pode ser informado."},;	 
	{"Foi criada a Ficha de N„o-Conformidade, ","porÈm o Responsavel pela Abertura ","da Ficha n„o pode ser informado."},;	 
	{"Foi criada a Ficha de N„o-Conformidade, ","porÈm o Responsavel pela Abertura ","da Ficha n„o pode ser informado."},.F.)
	
PutHelp("STKNUSUQNC",{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usu·rio do MÛdulo de Controle de ","N„o Conformidades."},;
	{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usu·rio do MÛdulo de Controle de ","N„o Conformidades."},;
	{"Por favor, cadastrar o Participante   ","associado ao Operador de Call Center ","como Usu·rio do MÛdulo de Controle de ","N„o Conformidades."},.F.)		

PutHelp("PEXISTCONT",{"Este cÛdigo j· foi informado em outro ", "contato"},;	 
	{"Este cÛdigo j· foi informado em outro ", "contato"},;	 
	{"Este cÛdigo j· foi informado em outro ", "contato"},.F.)
	
PutHelp("SEXISTCONT",{"Informe outro cÛdigo para este contato."},;
	{"Informe outro cÛdigo para este contato."},;
	{"Informe outro cÛdigo para este contato."},.F.)  
	
PutSx1("TMKR501","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR501","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	
PutSx1("TMKR501","03","Indicador para interaÁıes ?","Indicador para interaÁıes ?","Indicador para interaÁıes ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")				
	
PutSx1("TMKR501","04","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR501","05","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			
	
PutSx1("TMKR501","06","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR501","07","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				
	
PutSx1("TMKR501","08","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR08","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					
	
PutSx1("TMKR501","09","Agrupar por ?","Agrupar por ?","Agrupar por ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Chamado","Chamado","Chamado","",;
	"Analista","Analista","Analista",;
	"Equipe","Equipe","Equipe",;
	"Equipe/Analista","Equipe/Analista","Equipe/Analista",;
	"","","",;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico.")						
	
PutSx1("TMKR501","10","N˙mero mÌnimo de interaÁıes ?","N˙mero mÌnimo de interaÁıes ?","N˙mero mÌnimo de interaÁıes ?","MV_CH0",;
	"N" ,3,0,0,"G","",;
	"", "","",;
	"MV_PAR10","","","","5",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o n˙mero m·ximo de interaÁıes para considerar um chamado solucionado no primeiro contato."},;
	{"Informe o n˙mero m·ximo de interaÁıes para considerar um chamado solucionado no primeiro contato."},;
	{"Informe o n˙mero m·ximo de interaÁıes para considerar um chamado solucionado no primeiro contato."},;
	"Informe o n˙mero m·ximo de interaÁıes para considerar um chamado solucionado no primeiro contato.")					
	
PutSx1("TMKR502","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR502","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	
PutSx1("TMKR502","03","Indicador 1 ?","Indicador 1 ?","Indicador 1 ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")				
	
PutSx1("TMKR502","04","Indicador 2 ?","Indicador 2 ?","Indicador 2 ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR04","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as interacoes durante o   ", "chamado.               ")					
	
PutSx1("TMKR502","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR502","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			
	
PutSx1("TMKR502","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR502","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				
	
PutSx1("TMKR502","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					
	
PutSx1("TMKR502","10","Agrupar por ?","Agrupar por ?","Agrupar por ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR10","Chamado","Chamado","Chamado","",;
	"Analista","Analista","Analista",;
	"Equipe","Equipe","Equipe",;
	"Equipe/Analista","Equipe/Analista","Equipe/Analista",;
	"","","",;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	{"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico."},;
	"Informe o tipo de agrupamento a ser exibido. Disponivel apenas ao tipo Analitico.")						
	
PutSx1("TMKR502","11","Exibir os chamados ?","Exibir os chamados ?","Exibir os chamados ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Indicador 1","Indicador 1","Indicador 1","",;
	"Indicador 2","Indicador 2","Indicador 2",;
	"Ambos","Ambos","Ambos",;
	"","","",;
	"","","",;
	{"Informe de qual indicador dever„o ser exibidos no tipo de relatorio Analitico."},;
	{"Informe de qual indicador dever„o ser exibidos no tipo de relatorio Analitico."},;
	{"Informe de qual indicador dever„o ser exibidos no tipo de relatorio Analitico."},;
	"Informe de qual indicador dever„o ser exibidos no tipo de relatorio Analitico.")	 
	
PutSx1("TMKR502","12","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR12","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")								

PutHelp("PENCERRAHD",{"O chamado est· encerrado.             "},;	 
	{"O chamado est· encerrado.             "},;	 
	{"O chamado est· encerrado.             "},.F.)
	
PutHelp("SENCERRAHD",{"Inclua uma novo chamado para registrar ", "o atendimento."},;
	{"Inclua uma novo chamado para registrar ", "o atendimento."},;
	{"Inclua uma novo chamado para registrar ", "o atendimento."},.F.)  	

PutSx1("TMKR503","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR503","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR503","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR503","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR503","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR503","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR503","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR503","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR503","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					

PutSx1("TMKR503","10","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR10","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")								


PutSx1("TMKR503","11","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR503","12","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR12","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMKR503","13","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR13","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR503","14","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")			
	
PutSx1("TMKR504","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR504","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR504","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR504","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR504","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR504","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR504","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR504","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR504","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR504","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR504","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMKR504","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR504","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")				

PutSx1("TMKR504","14","Indicador para Transferencias ?","Indicador para Transferencias ?","Indicador para Transferencias ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               ")				


PutSx1("TMK510H","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510H","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510H","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")
	
PutSx1("TMK510H","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")	


PutSx1("TMK510H","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")								

PutSx1("TMK510H","06","Exibir histÛrico de ?","Exibir histÛrico de ?","Exibir histÛrico de ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR06","Contato","Contato","Contato","",;
	"Entidade","Entidade","Entidade",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe qual histÛrico ser· exibido pela consulta."},;
	{"Informe qual histÛrico ser· exibido pela consulta."},;
	{"Informe qual histÛrico ser· exibido pela consulta."},;
	"Informe qual histÛrico ser· exibido pela consulta.")

PutSx1("TMK510C","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510C","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510C","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")
	
PutSx1("TMK510C","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")	

/*PutSx1("TMK510C","05","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR05","","","","M->ADE_CODSB1",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMK510C","06","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","M->ADE_CODSB1",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			*/

/*PutSx1("TMK510C","07","Palavras Chave","Palavras Chave","Palavras Chave","MV_CH0",;
	"C" ,99,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	{"Informe palavras chave para auxiliar na procura de chamados semelhantes.", " ", " "},;
	"Informe palavras chave para auxiliar na procura de chamados semelhantes.")	*/

PutSx1("TMK510C","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")								

PutSx1("TMKR505","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR505","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR505","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR505","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR505","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR505","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR505","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR505","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR505","09","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR505","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR505","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMKR505","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR505","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")				

PutSx1("TMKR505","14","Indicador para Transferencias ?","Indicador para Transferencias ?","Indicador para Transferencias ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR14","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	{"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               "},;
	"Informe o indicador utilizado para  ", "identificar as transferencias durante o   ", "chamado.               ")				

PutSx1(	"TMKR507"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50701."},;
		{".TMKR50701."},;
		{".TMKR50701."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"TMKR507"	, "02"		, "Ate ?"	, "Ate ?"			,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8					,;
		0			, 0			, "G"		, ""				,;
		""			, ""		, ""		, "MV_PAR02"		,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		""			, ""		, ""		, ""				,;
		{".TMKR50702."},;
		{".TMKR50702."},;
		{".TMKR50702."},;
		"Informe a data a ser pesquisada.")		
		
PutSx1(	"TMKR507"		, "03"		, "Da equipe ?"	, "Da equipe ?"		,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 2					,;
		0				, 0			, "G"			, ""				,;
		"SU0"			, ""		, ""			, "MV_PAR03"		,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		""				, ""		, ""			, ""				,;
		{".TMKR50703."},;           	
		{".TMKR50703."},;
		{".TMKR50703."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"TMKR507"			, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?"	, "MV_CH0"	, "C"				, 2					,;
		0					, 0			, "G"				, ""				,;
		"SU0"				, ""		, ""				, "MV_PAR04"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50704."},;
		{".TMKR50704."},;
		{".TMKR50704."},;
		"Informe a equipe a ser pesquisada.")						
		
PutSx1(	"TMKR507"		, "05"		, "Do cliente ?"	, "Do cliente ?"	,;
		"Do cliente ?"	, "MV_CH0"	, "C"		  		, 6					,;
		0				, 0			, "G"				, ""				,;
		"SA1"			, ""		, ""				, "MV_PAR05"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50705."},;
		{".TMKR50705."},;
		{".TMKR50705."},;
		"Informe o cliente a ser pesquisado.")								
		
PutSx1(	"TMKR507"		, "06"		, "Da loja ?"		, "Da loja ?"		,;
		"Da loja ?"		, "MV_CH0"	, "C"				, 2					,;
		0				, 0			, "G"				, ""				,;
		""				, ""		, ""				, "MV_PAR06"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50706."},;
		{".TMKR50706."},;
		{".TMKR50706."},;
		"Informe a loja a ser pesquisado.")
		
PutSx1(	"TMKR507"			, "07"		, "Ate o cliente ?"	, "Ate o cliente ?"	,;
		"Ate o cliente ?"	, "MV_CH0"	, "C"				, 6					,;
		0					, 0			, "G"				, ""				,;
		"SA1"				, ""		, ""				, "MV_PAR07"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50707."},;
		{".TMKR50707."},;
		{".TMKR50707."},;
		"Informe o cliente a ser pesquisado.")		
		
PutSx1(	"TMKR507"		, "08"		, "Ate a loja ?"	, "Ate a loja ?"	,;
		"Ate a loja ?"	, "MV_CH0"	, "C"		  		, 2					,;
		0				, 0			, "G"		  		, ""				,;
		""		   		, ""		, ""		  		, "MV_PAR08"		,;
		""				, ""		, ""		  		, ""				,;	
		""				, ""		, ""		  		, ""				,;	
		""				, ""		, ""		  		, ""				,;
		""				, ""		, ""		  		, ""				,;
		{".TMKR50708."},;
		{".TMKR50708."},;
		{".TMKR50708."},;
		"Informe a loja a ser pesquisada.")

PutSx1(	"TMKR507"		, "09"		, "Do produto ?"	, "Do produto ?"	,;
		"Do produto ?"	, "MV_CH0"	, "C"		   		, 15		   		,;
		0				, 0			, "G"				, ""		   		,;
		"SB1"			, ""		, ""				, "MV_PAR09"  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		""				, ""		, ""				, ""		  		,;
		{".TMKR50709."},;
		{".TMKR50709."},;
		{".TMKR50709."},;
		"Informe o produto a ser pesquisado.")						
		
PutSx1(	"TMKR507"			, "10"		, "Ate o produto ?"	, "Ate o produto ?"	,;
		"Ate o produto ?"	, "MV_CH0"	, "C"				, 15				,;
		0					, 0			, "G"				, ""				,;
		"SB1"				, ""		, ""				, "MV_PAR10"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".TMKR50710."},;
		{".TMKR50710."},;
		{".TMKR50710."},;
		"Informe o produto a ser pesquisado.")	
		
/*PutSx1(	"TMKR507"			, "11"					, "Quebra ?"		, "Quebra ?"	,;
		"Quebra ?" 			, "MV_CH0"				, "N"				, 15			,;
		0					, 1						, "C"				, ""			,;
		""					, ""					, ""				, "MV_PAR11"	,;
		"Cliente/Area"		, "Cliente/Area"		, "Cliente/Area"	, ""			,;
		"Area/Cliente"		, "Area/Cliente"		, "Area/Cliente"	,; //""			,;
		"Cliente/Produto"	, "Cliente/Produto"		, "Cliente/Produto"	,;// ""			,;
		""					, ""					, ""				,;// ""			,;
		{".TMKR50711."},;
		{".TMKR50711."},;
		{".TMKR50711."},;
		"Quebra utilizada para dividir o relatÛrio.")*/
		
PutSx1("TMKR507","11","Quebra ?","Quebra ?","Quebra ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR11","Cliente/Area","Cliente/Area","Cliente/Area","",;
	"Area/Cliente","Area/Cliente","Area/Cliente",;
	"Cliente/Produto","Cliente/Produto","Cliente/Produto",;
	"","","",;
	"","","",;
	{".TMKR50711."},;
	{".TMKR50711."},;
	{".TMKR50711."},;
	"Quebra utilizada para dividir o relatÛrio.")		
		
PutSx1(	"TMKR507"				, "12"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR12"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".TMKR50712."},;
		{".TMKR50712."},;
		{".TMKR50712."},;
		"Informe o tipo de relatÛrio.")					

/*----------------------------------------------------------------------------------------------------*/
	
PutSx1(	"TMKR508"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50801."},;
		{".TMKR50801."},;
		{".TMKR50801."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"TMKR508"	, "02"		, "Ate ?"	, "Ate ?"		,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR02"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".TMKR50802."},;
		{".TMKR50802."},;
		{".TMKR50802."},;
		"Informe a data a ser pesquisada.")		
		
PutSx1(	"TMKR508"		, "03"		, "Da equipe ?"	, "Da equipe ?"	,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 2				,;
		0				, 0			, "G"			, ""			,;
		"SU0"			, ""		, ""			, "MV_PAR03"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".TMKR50803."},;
		{".TMKR50803."},;
		{".TMKR50803."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"TMKR508"		, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?", "MV_CH0"	, "C"				, 2					,;
		0				, 0			, "G"				, ""				,;
		"SU0"			, ""		, ""				, "MV_PAR04"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50804."},;
		{".TMKR50804."},;
		{".TMKR50804."},;
		"Informe a equipe a ser pesquisada.")						
		
PutSx1(	"TMKR508"		, "05"		, "Do analista ?"	, "Do analista ?"	,;
		"Do analista ?"	, "MV_CH0"	, "C"				, 6					,;
		0				, 0			, "G"				, ""				,;
		"SU7"			, ""		, ""				, "MV_PAR05"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".TMKR50805."},;
		{".TMKR50805."},;
		{".TMKR50805."},;
		"Informe o analista a ser pesquisado.")								
		
PutSx1(	"TMKR508"	   		, "06"		, "Ate o analista ?"	, "Ate o analista ?"	,;
		"Ate o analista ?"	, "MV_CH0"	, "C"					, 6						,;
		0					, 0			, "G"					, ""					,;
		"SU7"				, ""		, ""					, "MV_PAR06"			,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		""					, ""		, ""					, ""					,;
		{".TMKR50806."},;
		{".TMKR50806."},;
		{".TMKR50806."},;
		"Informe o analista a ser pesquisado.")
		
PutSx1(	"TMKR508"		, "07"		, "Indicador ?"	, "Indicador ?"	,;
		"Indicador ?"	, "MV_CH0"	, "C"			, 6				,;
		0				, 0			, "G"			, ""			,;
		"SUT"			, ""		, ""			, "MV_PAR07"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".TMKR50807."},;
		{".TMKR50807."},;
		{".TMKR50807."},;
		"Informe o indicador usado na comparaÁ„o com o total.")		
		
PutSx1(	"TMKR508"				, "08"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR08"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".TMKR50808."},;
		{".TMKR50808."},;
		{".TMKR50808."},;
		 "Informe o tipo de relatÛrio.")  
		 
/*----------------------------------------------------------------------------------------------------*/
	
PutSx1(	"PMSR400"	, "01"		, "De ?"	, "De ?"		,;
		"De ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR01"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".PMSR40001."},;
		{".PMSR40001."},;
		{".PMSR40001."},;
		"Informe a data a ser pesquisada.")

PutSx1(	"PMSR400"	, "02"		, "Ate ?"	, "Ate ?"		,;
		"Ate ?"		, "MV_CH0"	, "D"		, 8				,;
		0			, 0			, "G"		, ""			,;
		""			, ""		, ""		, "MV_PAR02"	,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		""			, ""		, ""		, ""			,;
		{".PMSR40002."},;
		{".PMSR40002."},;
		{".PMSR40002."},;
		"Informe a data a ser pesquisada.")		 
		
PutSx1(	"PMSR400"		, "03"		, "Da equipe ?"	, "Da equipe ?"	,;
		"Da equipe ?"	, "MV_CH0"	, "C"			, 10			,;
		0				, 0			, "G"			, ""			,;
		"AED"			, ""		, ""			, "MV_PAR03"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".PMSR40003."},;
		{".PMSR40003."},;
		{".PMSR40003."},;
		"Informe a equipe a ser pesquisada.")				

PutSx1(	"PMSR400"		, "04"		, "Ate a equipe ?"	, "Ate a equipe ?"	,;
		"Ate a equipe ?", "MV_CH0"	, "C"				, 10				,;
		0				, 0			, "G"				, ""				,;
		"AED"			, ""		, ""				, "MV_PAR04"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40004."},;
		{".PMSR40004."},;
		{".PMSR40004."},;
		"Informe a equipe a ser pesquisada.") 
		
PutSx1(	"PMSR400"		, "05"		, "Do pais ?"	, "Do pais ?"	,;
		"Do pais ?"		, "MV_CH0"	, "C"			, 3				,;
		0				, 0			, "G"			, ""			,;
		"SYA"			, ""		, ""			, "MV_PAR05"	,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		""				, ""		, ""			, ""			,;
		{".PMSR40005."},;
		{".PMSR40005."},;
		{".PMSR40005."},;
		"Informe o pais a ser pesquisado.")				

PutSx1(	"PMSR400"		, "06"		, "Ate o pais ?"	, "Ate o pais ?"	,;
		"Ate o pais ?"	, "MV_CH0"	, "C"				, 3					,;
		0				, 0			, "G"				, ""				,;
		"SU0"			, ""		, ""				, "MV_PAR06"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40006."},;
		{".PMSR40006."},;
		{".PMSR40006."},;
		"Informe o pais a ser pesquisado.")
		
PutSx1(	"PMSR400"			, "07"		, "Da ocorrencia ?"	, "Da ocorrencia ?"	,;
		"Da ocorrencia ?"	, "MV_CH0"	, "C"			, 8				,;
		0					, 0			, "G"			, ""			,;
		"QID"				, ""		, ""			, "MV_PAR07"	,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		""					, ""		, ""			, ""			,;
		{".PMSR40007."},;
		{".PMSR40007."},;
		{".PMSR40007."},;
		"Informe a ocorrencia a ser pesquisada.")				

PutSx1(	"PMSR400"			, "08"		, "Ate a ocorrencia ?"	, "Ate a ocorrencia ?"	,;
		"Ate a ocorrencia ?", "MV_CH0"	, "C"					, 8					,;
		0					, 0			, "G"				, ""				,;
		"QID"				, ""		, ""				, "MV_PAR08"		,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		""					, ""		, ""				, ""				,;
		{".PMSR40008."},;
		{".PMSR40008."},;
		{".PMSR40008."},;
		"Informe a ocorrencia a ser pesquisada.")	 


PutSx1(	"PMSR400"		, "09"		, "Pais nacional ?"	, "Pais nacional ?"	,;
		"Pais nacional ?", "MV_CH0"	, "C"				, 3					,;
		0				, 0			, "G"				, ""				,;
		"SYA"			, ""		, ""				, "MV_PAR09"		,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		""				, ""		, ""				, ""				,;
		{".PMSR40009."},;
		{".PMSR40009."},;
		{".PMSR40009."},;
		"Informe o pais nacional a ser contabilizado.") 
		
PutSx1(	"PMSR400"				, "10"			, "Tipo de Relatorio ?"	, "Tipo de Relatorio ?"	,;
		"Tipo de Relatorio ?"	, "MV_CH0"		, "N"					, 1 					,;
		0						, 1				, "C" 					, ""					,;
		""						, ""			, ""					, "MV_PAR10"			,;
		"Sintetico"				, "Sintetico"	, "Sintetico"			, ""					,;
		"Analitico"				, "Analitico"	, "Analitico"			, ""					,;
		""						, ""			, ""					, ""					,;
		""						, ""			, ""					, ""					,;
		{".PMSR40010."},;
		{".PMSR40010."},;
		{".PMSR40010."},;
		 "Informe o tipo de relatÛrio.") 
		 
PutSx1("TMKR506","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR506","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR506","03","Do Produto ?","Do Produto?","Do Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produtoa ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")		
	
PutSx1("TMKR506","04","Ate o Produto?","Ate o Produto?","Ate o Produto?","MV_CH0",;
	"C" ,15,0,0,"G","",;
	"SB1", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	{"Informe o Produto a ser pesquisado.", " ", " "},;
	"Informe o Produto a ser pesquisado. ")			

PutSx1("TMKR506","05","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR506","06","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")			


PutSx1("TMKR506","07","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR506","08","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")				

PutSx1("TMKR506","09","Tipo de Data ?","Tipo de Data ?","Tipo de Data ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR09","Abertura","Abertura","Openning","",;
	"Data do SLA","Data do SLA","Data do SLA",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de data. Data de Abertura ser„o analisados os chamados a partir da Data de Abertura ou Data do SLA se„o analisados o chamados a partir da Data de vencimento do SLA ."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")					


PutSx1("TMKR506","10","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR506","11","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMKR506","12","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR12","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMKR506","13","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")	  
	
PutSx1("TMKR506","14","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR14","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")
	
PutSx1("TMKR506","15","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR15","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")
	
PutSx1("TMKR506","16","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR16","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")		
	
PutSx1("TMK510HI","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMK510HI","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		


PutSx1("TMK510HI","03","Do Chamado ?","Do Chamado ?","Do Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")
	
PutSx1("TMK510HI","04","Ate o Chamado ?","Ate o Chamado ?","Ate o Chamado ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	{"Informe o cÛdigo do chamado a ser pesquisado."},;
	"Informe o cÛdigo do chamado a ser pesquisado.")	


PutSx1("TMK510HI","05","Status do Chamado ?","Status do Chamado ?","Status do Chamado ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR05","Em Aberto","Em Aberto","Em Aberto","",;
	"Pendente","Pendente","Pendente",;
	"Encerrado","Encerrado","Encerrado",;
	"Todos","Todos","Todos",;
	"","","",;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	{"Informe qual status do chamado ser· exibido no relatÛrio."},;
	"Informe qual status do chamado ser· exibido no relatÛrio.")	



PutSx1("TMK510HI","06","Do Cliente ?","Do Cliente ?","Do Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR06","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMK510HI","07","Da Loja ?","Da Loja ?","Da Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR07","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")		

PutSx1("TMK510HI","08","Ate o Cliente ?","Ate o Cliente ?","Ate o Cliente ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"VSC", "","",;
	"MV_PAR08","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	{"Informe o cÛdigo do Cliente a ser pesquisado."},;
	"Informe o cÛdigo do Cliente a ser pesquisado.")	
	
PutSx1("TMK510HI","09","Ate a Loja ?","Ate a Loja ?","Ate a Loja ?","MV_CH0",;
	"C" ,2,0,0,"G","",;
	"", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	{"Informe o cÛdigo da Loja ser pesquisado."},;
	"Informe o cÛdigo da Loja ser pesquisado.")	 
	
PutSx1("TMKR509","01","De ?","De ?","De ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR01","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		

PutSx1("TMKR509","02","Ate ?","Ate ?","Ate ?","MV_CH0",;
	"D" ,8,0,0,"G","",;
	"", "","",;
	"MV_PAR02","","","","'31/12/04'",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe a data a ser pesquisada."},; 
	{"Informe a data a ser pesquisada."},;
	{"Informe a data a ser pesquisada."},;
	"Informe a data a ser pesquisada.")		
	

PutSx1("TMKR509","03","Do Grupo ?","Do Grupo ?","Do Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR03","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado." )		

PutSx1("TMKR509","04","Ate Grupo ?","Ate Grupo ?","Ate Grupo ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU0", "","",;
	"MV_PAR04","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	{"Informe o grupo a ser pesquisado."},;
	"Informe o grupo a ser pesquisado. ")

PutSx1("TMKR509","05","Do Analista ?","Do Analista ?","Do Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR05","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	{"Informe o analista a ser pesquisado." },;
	"Informe o analista a ser pesquisado. ")		
	
PutSx1("TMKR509","06","Ate o Analista ?","Ate o Analista ?","Ate o Analista ?","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SU7", "","",;
	"MV_PAR06","","","","ZZZZZZ",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	{"Informe o analista a ser pesquisado."},;
	"Informe o analista a ser pesquisado. ")

PutSx1("TMKR509","07","Tipo de relatorio ?","Tipo de relatorio ?","Tipo de relatorio ?","MV_CH0",;
	"N" ,1,0,1,"C","",;
	"", "","",;
	"MV_PAR07","Analitico","Analitico","Detailed","",;
	"Sintetico","Sintetico","Summarized",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	{"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados."},;
	"Informe o tipo de relatÛrio. Analitico exibe um relatorio detalhado e SintÈtico exibe um relatorio apenas com os totais apurados.")

PutSx1("TMKR509","08","Indicador (Ch. Solucionado)","Indicador (Ch. Solucionado)","Indicador (Ch. Solucionado)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR08","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento."},;
	"Informe o indicador utilizado para identificar os chamados solucionados durante o atendimento.")				

PutSx1("TMKR509","09","Indicador (Iter. Produtivas)","Indicador ((Iter. Produtivas)","Indicador ((Iter. Produtivas)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR09","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar as interaÁıes produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interaÁıes produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interaÁıes produtivas no atendimento."},;
	"Informe o indicador utilizado para identificar as interaÁıes produtivas no atendimento.")				

PutSx1("TMKR509","10","Indicador (Iter. N„o Produtivas)","Indicador (Iter. N„o Produtivas)","Indicador (Iter. N„o Produtivas)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR10","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar as interaÁıes n„o produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interaÁıes n„o produtivas no atendimento."},;
	{"Informe o indicador utilizado para identificar as interaÁıes n„o produtivas no atendimento."},;
	"Informe o indicador utilizado para identificar as interaÁıes n„o produtivas no atendimento.")				

PutSx1("TMKR509","11","Indicador (Reabertura Ch.)","Indicador (Reabertura Ch.)","Indicador (Reabertura Ch.)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR11","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	{"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento."},;
	"Informe o indicador utilizado para identificar a reabertura de chamados durante o atendimento.")				
	
PutSx1("TMKR509","12","Indicador (RejeiÁ„o FNC)","Indicador (RejeiÁ„o FNC)","Indicador (RejeiÁ„o FNC)","MV_CH0",;
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR12","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a rejeiÁ„o de uma fnc."},;
	{"Informe o indicador utilizado para identificar a rejeiÁ„o de uma fnc."},;
	{"Informe o indicador utilizado para identificar a rejeiÁ„o de uma fnc."},;
	"Informe o indicador utilizado para identificar a rejeiÁ„o de uma fnc.")					
	
PutSx1("TMKR509","13","Indicador (Abertura de Ch.)","Indicador (Abertura de Ch.)","Indicador (Abertura de Ch.)","MV_CH0",; 
	"C" ,6,0,0,"G","",;
	"SUT", "","",;
	"MV_PAR13","","","","",;
	"","","",;
	"","","",;
	"","","",;
	"","","",;
	{"Informe o indicador utilizado para identificar a abertura de chamados."},; 
	{"Informe o indicador utilizado para identificar a abertura de chamados."},;
	{"Informe o indicador utilizado para identificar a abertura de chamados."},;
	"Informe o indicador utilizado para identificar a abertura de chamados.")	
	

DbSelectArea("SX1")	
DbSetOrder(1)
If DbSeek("TMKR501   10")
	RecLock("SX1",.F.)
	REPLACE X1_PERGUNT 	WITH "N˙mero mÌnimo de interaÁıes ?"
	REPLACE X1_PERSPA 	WITH "N˙mero mÌnimo de interaÁıes ?"
	REPLACE X1_PERENG 	WITH "N˙mero mÌnimo de interaÁıes ?"
	dbCommit()
	MsUnLock()				
EndIf

DbSelectArea("SX1")	
DbSetOrder(1)
If DbSeek("TMKR507   11")
	RecLock("SX1",.F.)
	REPLACE X1_DEF03 	WITH "Cliente/Produto"
	REPLACE X1_DEFSPA3	WITH "Cliente/Produto"
	REPLACE X1_DEFENG3 	WITH "Cliente/Produto"
	dbCommit()
	MsUnLock()				
EndIf

Return Nil                       
