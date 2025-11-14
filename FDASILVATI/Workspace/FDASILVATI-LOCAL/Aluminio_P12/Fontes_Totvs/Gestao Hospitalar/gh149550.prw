#INCLUDE "protheus.ch"
#INCLUDE "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH149550  ³ Autor ³ MICROSIGA             ³ Data ³ 04/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GH149550()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}                                            
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.
		 	
Processa({|| ProcATU()},"Processando [GH149550]","Aguarde , processando preparação dos arquivos")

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
Local cTexto    	:= Time() + Chr(13) + Chr(10)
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
			                     
		If !Hs_AtuGAV(@cTexto)
   Return(.F.)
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

Function Hs_AtuGAV(cTexto)
 Local aRecnoSM0 := {}
 Local nI := 0
 Local lRet := .T. 
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
 
 
 lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO .And. x[3] == M0_CODFIL}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO, M0_CODFIL})
		EndIf			
		dbSkip()
	EndDo	

 For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F. 
			
			Begin Transaction
		 	cTexto := GeraSX1()
		 	IncProc("Analisando Paramêtros...")
 			cTexto += GeraSX6()
		 	End Transaction 
			
			
			If MsgYesNo("Executar ajuste na tabela GB1?"+ " Filial : " + SM0->M0_CODFIL + " - " + SM0->M0_FILIAL)
			
 
				
 			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
 			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+SM0->M0_FILIAL+CHR(13)+CHR(10)+CHR(13)+CHR(10)
 			cTexto += "Data/Hora de saída incompatíveis" + CHR(13) + CHR(10)

    Processa({|| lRet := Fs_AtuGAV(@cTexto)}) 
   
   EndIf
   
   If !lRet 
    RpcClearEnv()
    Return(lRet)
   End 
      
   RpcClearEnv()	
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
	Next nI
	 
Return(lRet)  

Static Function Fs_AtuGav(cTexto)
 Local cSql   := ""
 Local nRecNoOld  := 0, dDataSAte := CTOD("  /  /  "), dHoraSAte := ""
 Local lExc := .F.
 Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"

 
 DbSelectArea("GB1")
  
 //Seleciona todos os registros que estçao com problema
 //Data de saída em branco
 cSql := "SELECT GCY.GCY_REGATE "
 cSql += "FROM   " + RetSqlName("GB1") + " GB1 "
 cSql += "  JOIN " + RetSqlName("GCY") + " GCY ON GCY.GCY_REGATE = GB1.GB1_REGATE AND GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*' "
 cSql += "WHERE GB1.GB1_FILIAL = '" + xFilial("GB1") + "' AND GB1.D_E_L_E_T_ <> '*' AND GB1.GB1_DATAS = '" + SPACE(Len(DTOS(GB1->GB1_DATAS))) + "' AND "
 cSql += "  GB1.GB1_REGATE NOT IN (SELECT GAV_REGATE "
 cSql += "                  					   FROM " + RetSqlName("GAV") + " GAV1 "
 cSql += "			                  		   WHERE GAV1.GAV_CODLOC = GB1.GB1_CODLOC AND GAV1.GAV_QUARTO = GB1.GB1_QUARTO AND GAV1.GAV_LEITO = GB1.GB1_LEITO "
 cSql += "                            AND GAV1.GAV_FILIAL = '" + xFilial("GAV") + "' AND GAV1.D_E_L_E_T_ <> '*' ) "
 cSql += "GROUP BY GCY.GCY_REGATE "
 cSql += "ORDER BY GCY.GCY_REGATE "

 cSQL := ChangeQuery(cSQL)

 TCQUERY cSQL NEW ALIAS "QRYATU"
 DbSelectArea("QRYATU")
 
 While !QRYATU->(Eof())

  //Seleciona todas as movimentações de leito para cada registro (atendimento) acima
  cSql := "SELECT GB1.GB1_FILIAL, GB1.GB1_REGATE, GB1.GB1_CODLOC, GB1.GB1_QUARTO, GB1.GB1_LEITO, GB1.R_E_C_N_O_ GB1REC, GCY.GCY_DATATE, GB1.GB1_DATAE, "
  cSql += "       GB1.GB1_HORAE, GB1.GB1_DATAS, GB1.GB1_HORAS, GCY.GCY_DATSAI, GCY.GCY_HORSAI, GB1.GB1_LOGSAI, GB1.GB1_LOGENT "
  cSql += "FROM   " + RetSqlName("GB1") + " GB1 "
  cSql += "  JOIN " + RetSqlName("GCY") + " GCY ON GCY.D_E_L_E_T_ <> '*' AND GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND "
  cSql += "   GCY.GCY_REGATE = GB1.GB1_REGATE "
  cSql += "  JOIN " + RetSqlName("GAV") + " GAV ON GAV.GAV_FILIAL = '" + xFilial("GAV") + "' AND GAV.D_E_L_E_T_ <> '*' AND "
  cSql += "   GAV.GAV_TIPO <> '2' AND GAV.GAV_QUARTO = GB1.GB1_QUARTO AND GAV.GAV_LEITO = GB1.GB1_LEITO "
  cSql += "WHERE GB1.GB1_REGATE = '" + QRYATU->GCY_REGATE + "' AND GB1.D_E_L_E_T_  <> '*' AND GB1.GB1_FILIAL = '" + xFilial("GB1") + "' "
  If "MSSQL" $ TcGetDb()
  	cSql += "ORDER BY GB1.GB1_DATAE, RIGHT(GB1_LOGENT,9)"
	 Else
	 	cSql += "ORDER BY GB1.GB1_DATAE, SUBSTR(GB1_LOGENT,32,9)" 
  EndIf
  
  cSQL := ChangeQuery(cSQL)

  TCQUERY cSQL NEW ALIAS "TMPGB1"
  DbSelectArea("TMPGB1")
  
  If !TMPGB1->(EOF())
  
   nRecNoOld  := TMPGB1->GB1REC

   DBSkip()
  
   While !TMPGB1->(EOF())
    
    DbSelectArea("GB1")   
    DBGoTo(nRecNoOld)
    
    Begin Transaction
     
     RecLock("GB1", .F.)
      GB1->GB1_DATAS := STOD(TMPGB1->GB1_DATAE)
      GB1->GB1_HORAS := TMPGB1->GB1_HORAE
     MsUnLock()
    
    End Transaction
    
    nRecNoOld := TMPGB1->GB1REC
    dDataSAte := STOD(TMPGB1->GCY_DATSAI) // será usado apenas pro último
    dHoraSAte := TMPGB1->GCY_HORSAI       // será usado apenas pro último 
    
    TMPGB1->(DBSkip())
   
   End
  
   //Último registro do movimentação tem tratamento diferenciado
   //Se Já tiver dado saída será gravada a data e hora de saída do atendimento
   DbSelectArea("GB1")   
   DBGoTo(nRecNoOld)
   
   If dDataSAte < GB1->GB1_DATAS .Or. (dDataSAte == GB1->GB1_DATAS .And. GB1->GB1_HORAS < dHoraSAte)
  
    cTexto += "Atendimento " + GB1->GB1_REGATE + CHR(13) + CHR(10)

   Else
    
    Begin Transaction
     RecLock("GB1", .F.)
      GB1->GB1_DATAS := dDataSAte
      GB1->GB1_HORAS := dHoraSAte
     MsUnLock()
    End Transaction
    
    dDataSAte := CTOD("  /  /  ")
    dHoraSAte := ""
    
   EndIf
   
   //Exclusão dos registros
   DbSelectArea("TMPGB1")
   DbGotop()
   
   nRecPri  := TMPGB1->GB1REC
   
   While !TMPGB1->(EOF())
   
    lExc := .F.
    
    DbSelectArea("GB1")
    DbGoto(nRecPri)//Posiciona na primeira movimentação de leito da sequência de repetições
    
    TMPGB1->(DBSkip())   
    
    While  !TMPGB1->(EOF()) .And. TMPGB1->GB1_CODLOC == GB1->GB1_CODLOC .And. TMPGB1->GB1_QUARTO == GB1->GB1_QUARTO .And.;
            TMPGB1->GB1_LEITO == GB1->GB1_LEITO
     
     lExc := .T. //Excluiu algum registro
     Begin Transaction
      
      DbSelectArea("GB1")
      RecLock("GB1", .F.) //Grava data e hora do atual no primeiro
       GB1->GB1_DATAS := STOD(TMPGB1->GB1_DATAS)
       GB1->GB1_HORAS := TMPGB1->GB1_HORAS
      MsUnlock()
      
      DbGoto(TMPGB1->GB1REC) // Posiciona no atual e exclui
      RecLock("GB1", .F.)
       DbDelete()
      MsUnlock()
     
     End Transaction
     
     DbSelectArea("GB1")
     DbGoto(nRecPri)//Re-Posiciona na primeira movimentação de leito da sequência de repetições
     
     TMPGB1->(DbSkip())
         
    End
    
    nRecPri  := TMPGB1->GB1REC
    
   End
  
  EndIf
  
  TMPGB1->(DbCloseArea())
  
  QRYATU->(DBSkip())
 End

 QRYATU->(DbCloseArea())
 DbSelectArea("SX3") 
 
 
  cTexto    	+= Time() + Chr(13) + Chr(10)

 	cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 8,10
		DEFINE MSDIALOG oDlg TITLE "Atualizador [GH149550] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	 
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas HSPR58
cPerg:= PADR("HSPR58", Len(SX1->X1_GRUPO))

DbSelectArea("SX1")
DbSetOrder(1)         	
DbSeek(cPerg)

While !SX1->(Eof()) .And. SX1->X1_GRUPO == alltrim(cPerg)
 Reclock("SX1", .F.)
  DbDelete()
 MsUnlock()
 
 SX1->(DbSkip()) 
End

aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do setor ?                    ","Do setor ?                    ","Do setor ?                    ","MV_CH0","C",02,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","N  ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Até o setor ?                 ","Até o setor ?                 ","Até o setor ?                 ","MV_CH1","C",02,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","ZZ                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   "," ","N  ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Referência (MM/AAAA) ?        ","Referência (MM/AAAA) ?        ","Referência (MM/AAAA) ?        ","MV_CH4","C",07,00,00,"G","HS_VldR58()                                                 ","MV_PAR05       ","               ","               ","               ","06/2008                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","99/9999                                 ","      "})
AADD(aRegs,{cPerg,"04","Meses Retroativo?             ","                              ","                              ","MV_CH5","N",02,00,00,"G","HS_VldR58()                                                 ","MV_PAR06       ","               ","               ","               "," 2                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Salta página ?                ","Salta página ?                ","Salta página ?                ","MV_CH6","N",01,00,02,"C","HS_ValidaImp()                                              ","MV_PAR07       ","Nao            ","               ","               ","                                                            ","               ","Sim            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Tipo do Relatorio ?           ","Tipo do Relatorio ?           ","Tipo do Relatorio ?           ","MV_CH7","C",01,00,01,"C","                                                            ","MV_PAR08       ","Anal¡tico      ","               ","               ","                                                            ","               ","Sint‚tico      ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      "," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Impressora ?                  ","¿Impresora ?                  ","Printer ?                     ","MV_CH8","C",06,00,00,"G","                                                            ","MV_PAR09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001"," ","   ","              ","@!                                      ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o código inicial do intervalo  ")
    AADD(aHelpPor,"de setores a ser considerado na geração")
    AADD(aHelpPor,"do relatório.                          ")
    AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
    AADD(aHelpPor,"Cadastro de Setores.                   ")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o código final do intervalo de ")
    AADD(aHelpPor,"setores a ser considerado na geração do")
    AADD(aHelpPor,"relatório.                             ")
    AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
    AADD(aHelpPor,"Cadastro de Setores.                   ")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o mês e o ano de referência a  ")
    AADD(aHelpPor,"serem considerados na geração do       ")     
    AADD(aHelpPor,"relatório.                             ")     
  ELSEIF i==4
    AADD(aHelpPor,"Informe o número de mesesretroativos a ")
    AADD(aHelpPor,"serem considerados na geração do       ")     
    AADD(aHelpPor,"relatório.                             ")     
  ELSEIF i==5
    AADD(aHelpPor,"Selecione 'Sim' para que as informações")
    AADD(aHelpPor,"sejam apresentadas em uma nova página  ")
    AADD(aHelpPor,"quando houver mudança de setor, ou     ")
    AADD(aHelpPor,"'Não' caso contrário.                  ")
  ELSEIF i==6
    AADD(aHelpPor,"Selecione 'Analítico' para que as      ")
    AADD(aHelpPor,"informações sejam apresetadas de forma ")
    AADD(aHelpPor,"detalhada, e 'Sintético' para a forma  ")
    AADD(aHelpPor,"resumida.                              ")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a impressora que fará a emissão")
    AADD(aHelpPor,"do relatório.                          ")
    AADD(aHelpPor,"Esta informação é utilizada somente    ")
    AADD(aHelpPor,"para a verificação da quantidade de    ")
    AADD(aHelpPor,"linhas e a escolha da impressora       ")
    AADD(aHelpPor,"mais adequada.                         ")     
    AADD(aHelpPor,"As configurações de impressão serão    ")
    AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.   ")
    AADD(aHelpPor,"Tecla <F3>disponível para consulta ao  ")
    AADD(aHelpPor,"Cadastro de Impressoras.               ")
  ENDIF
  PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)
  
 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")


Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))    


Static Function GeraSX6()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"  ","MV_NLEITOS","C","HSP-Numero de Leito Fisico que o hospital Possue      ","                                                  ","                                                  ","Numero de Leito fisico que o Hospital Possue      ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","S","N"})


dbSelectArea("SX6")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX6", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))


