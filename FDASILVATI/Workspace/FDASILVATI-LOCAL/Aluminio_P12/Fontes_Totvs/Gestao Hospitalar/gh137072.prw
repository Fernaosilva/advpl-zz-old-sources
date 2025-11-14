#INCLUDE "protheus.ch"
#include "TopConn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH137072  ³ Autor ³ MICROSIGA             ³ Data ³ 10/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH137072()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP
Private lAtuGA9 := .F.
Private lAtuGCZ := .F.

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH137072]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F. 


ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()

			End Transaction
	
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
				dbSelectArea(aArqUpd[nx])
			Next nX		

			// Atualiza a Tabela GA9
 		If lAtuGA9
			 cSql := " UPDATE " + RetSqlName("GA9")
			 cSql += " SET GA9_ICIDCO = '1', GA9_ICIDSP='1', GA9_ICIDRI ='1', GA9_TISSRD ='0' "
			 cSql += " WHERE D_E_L_E_T_ <> '*' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GA9")
			  Return(nil)
			 EndIf
				lAtuGA9 := .F.
			Endif 

			// Atualiza a Tabela GCZ
 		If lAtuGCZ
			 cSql := " UPDATE " + RetSqlName("GCZ")
			 If "ORACLE" $ Upper(TCGETDB())
			  cSql += " SET GCZ_DATSOL = GCZ_DATATE, GCZ_HORSOL = NVL((SELECT GCY_HORATE FROM " + RetSqlName("GCY")
    Else
			  cSql += " SET GCZ_DATSOL = GCZ_DATATE, GCZ_HORSOL = COALESCE((SELECT GCY_HORATE FROM " + RetSqlName("GCY")    
			 EndIf		 
			 cSql += " WHERE GCY_FILIAL = '"+ xFilial("GCZ") +"' AND GCY_REGATE = GCZ_REGATE AND D_E_L_E_T_ <> '*' ),' ') "
			 cSql += " WHERE D_E_L_E_T_ <> '*' "
			 If TcSqlExec(cSql)  < 0
			  Hs_MsgInf(TcSqlError(),"Atenção","Erro ao atualizar registros da GCZ")
			  Return(nil)
			 EndIf
				lAtuGCZ := .F.
			        
    cSql:= "SELECT COUNT(*) AS TOTREG FROM " + RetSqlName("GCZ")+ " WHERE GCZ_HORSOL =''" 
    cSql:= ChangeQuery(cSql)  
   
    TcQuery cSql NEW ALIAS "TMPQRY"
 
    DbSelectArea("TMPQRY")
    DbGotop()  
    If TMPQRY->TOTREG > 0 
   			cTexto += Replicate("*",128)+CHR(13)+CHR(10)
      cTexto += "OBS: Na tentativa de atualizar o campo HORSOL, o sistema não encontrou informações do atendimento para preenchê-lo. Portanto, este campo permanecerá em branco em " + TRANSFORM(TMPQRY->TOTREG, "@E 999,999") +" registros!" +CHR(13)+CHR(10)
   			cTexto += Replicate("*",128)+CHR(13)+CHR(10)      
    EndIf
   	dBCloseArea() 
	  Endif    
   	
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH137072] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX3()
Local aArea 		 	:= GetArea()
Local aRegs  	 	:= {}
Local cTexto 	 	:= ''

//---- GA9
aRegs  := {}

// alterar folder                              
AADD(aRegs,{"GA9","58","GA9_CDOPER","C",14,00,"Cd. Con. Ope","Cd. Con. Ope","Cd. Con. Ope","Cd. Con. Ope             ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",00,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","59","GA9_CNPJOP","C",01,00,"CNPJ/Cd. Ope","CNPJ/Cd. Ope","CNPJ/Cd. Ope","CNPJ/Cd. Ope             ","                         ","                         ","                                             ","Pertence('01')                                                                                                                  ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",00,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=CNPJ;1=Cd. Operadora                                                                                                          ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","61","GA9_TBTISS","C",02,00,"Tabela TISS ","            ","            ","Tab.TISS para diferenciad","                         ","                         ","@!                                           ","HS_VldA18()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","G24001",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","62","GA9_DTBTIS","C",30,00,"Descricao   ","            ","            ","Descricao da tabela TISS ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadR('G24', 1, GA9->GA9_TBTISS, 'G24_DESCRI')                                                                             ","      ",01,"þÀ"," "," ","S","N","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","48","GA9_CODOPE","C",06,00,"Cod Conv ANS","Cod Conv ANS","ANS HC code ","Inscricao do Conv na ANS ","Inscripc. del Conv en ANS","Reg of healthcare at ANS ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","2","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","53","GA9_CONECT","C",05,00,"Cod Operad. ","            ","            ","Codigo da Operadora      ","                         ","                         ","99999                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","64","GA9_LOGOTP","C",50,00,"Logotipo    ","            ","            ","Logotipo Convenio        ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GH3   ",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

 DbSelectArea("SX3")
 DbSetOrder(2)
 If DbSeek("GA9_CONECT") .and. SX3->X3_FOLDER <> "3"
  GeraSXA()
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_FOLDER"})
  lAtuGA9 := .T.
	EndIf

// altera combo
aRegs  := {}
AADD(aRegs,{"GA9","59","GA9_CNPJOP","C",01,00,"CNPJ/Cd. Ope","CNPJ/Cd. Ope","CNPJ/Cd. Ope","CNPJ/Cd. Ope             ","                         ","                         ","                                             ","Pertence('01')                                                                                                                  ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",00,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=CNPJ/CPF;1=Cd. Operadora                                                                                                      ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_CBOX"})

aRegs  := {}
AADD(aRegs,{"GA9","64","GA9_LOGOTP","C",50,00,"Logotipo    ","            ","            ","Logotipo Convenio        ","                         ","                         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GH3   ",01,"þÀ"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_TITULO"})

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("GA9_CNPJOP") .and. Trim(SX3->X3_CBOX) <> "0=CNPJ/CPF;1=Cd. Operadora"
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_CBOX"})   
 lAtuGA9 := .T.
EndIf

//campos novos  
If !DbSeek("GA9_ICIDCO")
 lAtuGA9 := .T.
EndIf


aCReord := {{"GA9_ICIDCO", "GA9_LOGOTP"},;
            {"GA9_ICIDSP", "GA9_ICIDCO"},;
            {"GA9_ICIDRI", "GA9_ICIDSP"},;
            {"GA9_TISSRD", "GA9_ICIDRI"}}

aRegs  := {}
AADD(aRegs,{"GA9","65","GA9_ICIDCO","C",01,00,"Imp CID Cons","            ","            ","Imp CID guia TISS Cons   ","                         ","                         ","@!                                           ","Vazio() .or. Pertence('01')                                                                                                     ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=Sim;1=Nao                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","66","GA9_ICIDSP","C",01,00,"Imp CID SADT","Imp CID SADT","Imp CID SADT","Imp CID Guia TISS SADT   ","Imp CID Guia TISS SADT   ","Imp CID Guia TISS SADT   ","@!                                           ","Vazio() .or. Pertence('01')                                                                                                     ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=Sim;1=Nao                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","67","GA9_ICIDRI","C",01,00,"Imp CID RI  ","Imp CID RI  ","Imp CID RI  ","Imp CID Guia TISS Res Int","Imp CID Guia TISS Res Int","Imp CID Guia TISS Res Int","@!                                           ","Vazio() .or. Pertence('01')                                                                                                     ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=Sim;1=Nao                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA9","68","GA9_TISSRD","C",01,00,"Rep DIr TISS","Rep DIr TISS","Rep DIr TISS","Emite Repasse Direto TISS","Emite Repasse Direto TISS","Emite Repasse Direto TISS","9                                            ","Vazio() .or. Pertence('012')                                                                                                    ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","1=Sim (Valor Zerado);2=Sim (Valor Real);0=Não                                                                                   ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

DbSelectArea("SX3")
DbSetOrder(2)

 HS_Reorden("GA9", aCReord,, @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)    


//---- GCY
aRegs  := {}
AADD(aRegs,{"GCY","83","GCY_OBIMUL","C",01,00,"Obto Gestant","Obto Gestant","Obto Gestant","Periodo de Obito Gestante","Periodo de Obito Gestante","Periodo de Obito Gestante","9                                            ","Vazio() .Or. Pertence('123')                                                                                                    ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","1=Gravida;2=ate 42 dias apos termino gestacao;3=de 43 dias a 12 meses apos termino gestacao                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto)

//--- GCZ 
If !DbSeek("GCZ_TEDVLR")
 lAtuGCZ := .T.
EndIf

DbSelectArea("SX3")
DbSetOrder(2)            
aRegs  := {}
 AADD(aRegs,{"GCZ","9E","GCZ_CODPRT","C",10,00,"Cod. Proprio","            ","            ","Codigo proprio do conven.","                         ","                         ","9999999999                                   ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ","9N","GCZ_INDCLI","C",500,00,"Ind. Clinica","            ","            ","Indicacao Clinica        ","                         ","                         ","@S100                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 HS_Ajusta(aRegs, @aArqUpd, @cTexto,,{"X3_TAMANHO","X3_PICTURE"})

 
 aRegs  := {} 
 AADD(aRegs,{"GCZ",10,"GCZ_TEDVLR","N",02,00,"Evol Doenca ","Evol Doenca ","Evol Doenca ","Tempo Evolucao da Doenca ","Tempo Evolucao da Doenca ","Tempo Evolucao da Doenca ","99                                           ","HS_VLDTISS()                                                                                                                    ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_TEDUND","C",01,00,"Un Evol Doen","Un Evol Doen","Un Evol Doen","Unidade Evolucao Doenca  ","Unidade Evolucao Doenca  ","Unidade Evolucao Doenca  ","9                                            ","HS_VLDTISS()                                                                                                                    ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","A=Ano(s);M=Mes(es);D=Dia(s)                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_IATISS","C",01,00,"Ind Acidente","Ind Acidente","Ind Acidente","Indicacao de Acidente    ","Indicacao de Acidente    ","Indicacao de Acidente    ","9                                            ","Vazio() .or. Pertence('012')                                                                                                    ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","0=Acidente ou doenca relacionada ao transito;1=Transito;2=Outros                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_OBSTIS","C",240,00,"Observacao  ","Observacao  ","Observacao  ","Observacao TISS          ","Observacao TISS         ","Observacao TISS           ","@S100                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_GUIAPR","C",20,00,"Guia Princip","Guia Princip","Guia Princip","Guia Principal           ","Guia Principal           ","Guia Principal           ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_DATSOL","D",08,00,"Data Solicit","Data Solicit","Data Solicit","Data Solicitacao         ","Data Solicitacao         ","Data Solicitacao         ","                                             ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_HORSOL","C",05,00,"Hora Solicit","Hora Solicit","Hora Solicit","Hora Solicitacao         ","Hora Solicitacao         ","Hora Solicitacao         ","99:99                                        ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_CIDSOL","C",08,00,"CID Solicita","CID Solicita","CID Solicita","CID Solicitacao          ","CID Solicitacao          ","CID Solicitacao          ","@!                                           ","HS_SeekRet('GAS','M->GCZ_CIDSOL',1)                                                                                             ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GAS   ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_RNVPRE","N",02,00,"RN Prematuro","RN Prematuro","RN Prematuro","Qtd nasc vivos prematuros","Qtd nasc vivos prematuros","Qtd nasc vivos prematuros","99                                           ","Positivo()                                                                                                                      ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_OBNEOP","N",02,00,"Obt Neo Prec","Obt Neo Prec","Obt Neo Prec","Obito neonatal precoce   ","Obito neonatal precoce   ","Obito neonatal precoce   ","99                                           ","Positivo()                                                                                                                      ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_OBNEOT","N",02,00,"Obt Neo Tard","Obt Neo Tard","Obt Neo Tard","Obito neonatal tardio    ","Obito neonatal tardio    ","Obito neonatal tardio    ","99                                           ","Positivo()                                                                                                                      ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_TPALTA","C",02,00,"Tipo da Alta","Tipo de Alta","Tipo da Alta","Codigo do Tipo da Alta   ","Codigo del Tipo de Alta  ","Codigo do Tipo da Alta   ","@!                                           ","HS_SeekRet('GF4','M->GCZ_TPALTA',1,.f.,'GCZ_DESALT','GF4_DSTPAL')                                                               ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GF4   ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 AADD(aRegs,{"GCZ",10,"GCZ_DESALT","C",30,00,"Desc Tp Alta","Desc Tp Alta","Disch.Tp.Des","Descricao do Tipo da Alta","Descripc.del Tipo de Alta","Discharge type descript. ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GF4', 1, GCZ->GCZ_TPALTA, 'GF4_DSTPAL')                                                                             ","      ",01,"þÀ"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GF4', 1, GCZ->GCZ_TPALTA, 'GF4_DSTPAL')                             ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

 aCReord := {{"GCZ_GUIAPR", "GCZ_NOMMED"},;
             {"GCZ_DATAUT", "GCZ_GUIAPR"},;
             {"GCZ_VALSEN", "GCZ_DATAUT"},;
             {"GCZ_DTGUIA", "GCZ_VALSEN"},;
             {"GCZ_DATSOL", "GCZ_DTGUIA"},;
             {"GCZ_HORSOL", "GCZ_DATSOL"},;
             {"GCZ_CIDSOL", "GCZ_HORSOL"},;
             {"GCZ_INDCLI", "GCZ_CIDSOL"}}
             
 HS_Reorden("GCZ", aCReord,, @aRegs)             
 HS_Ajusta(aRegs, @aArqUpd, @cTexto,{"X3_ORDEM"}) 
         

aRegs  := {}
If !DbSeek("GD7_TECUTI")
 AADD(aRegs,{"GD7","79","GD7_TECUTI","C",01,00,"Tec utilizad","Tec utilizad","Tec utilizad","Tecnica utilizada        ","Tecnica utilizada        ","Tecnica utilizada        ","@!                                           ","Vazio() .or. Pertence('CV')                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","C=Convencional;V=Videolaparoscopia                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
EndIf
If !DbSeek("GE7_TECUTI")
 AADD(aRegs,{"GE7","87","GE7_TECUTI","C",01,00,"Tec utilizad","Tec utilizad","Tec utilizad","Tecnica utilizada        ","Tecnica utilizada        ","Tecnica utilizada        ","@!                                           ","Vazio() .or. Pertence('CV')                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","C=Convencional;V=Videolaparoscopia                                                                                              ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
EndIf
HS_Ajusta(aRegs, @aArqUpd, @cTexto)


RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
                                                  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSXA  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXA()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F. 

aRegs  := {}
AADD(aRegs,{"GA9","3","TISS                    ","                              ","                              ","S"})

dbSelectArea("SXA")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXA", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)

Return('SXA : ' + cTexto  + CHR(13) + CHR(10))