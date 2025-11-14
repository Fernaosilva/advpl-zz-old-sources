#INCLUDE "CCTA004.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CCTA004  ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de importacao de orcamentos no AF1 atraves  arquivo ³±±
±±³          ³ texto.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTA004()

Local cMensg := STR0037+Chr(13)+;  //"Atencao - Os arquivos textos com campos numericos a serem "
					STR0038+Chr(13)+Chr(13)+;  //"importados deverao obedecer as seguintes regras:"
					STR0039+Chr(13)+;  //"- Nao colocar separador de milhar"
					STR0040+Chr(13)+Chr(13)+;  //"- Colocar como separador decimal o ponto (.)"
					STR0041 //"Os arquivos estao de acordo com as regras acima ??"

If Aviso(STR0042,cMensg,{STR0043,STR0044},3) == 1  //"Atencao ! "###"Sim"###"Nao"
	Processa({||A004Import()},STR0001) // //"Executando importacao de arquivo texto.Aguarde"
EndIf

Return

Static Function A004Import()
Local aTxt       := {}
Local aCpoImp 	 := {}
Local aCalend	 := {}
Local cOrcamento    := ""
Local cArqFile	 := ""
Local cSep   	 := ""
Local nI		 := 0
Local nX		 := 0
Local nCampo	 := 0
Local nTam		 := 0
Local lNewTrf 	 := .T.
Local lNewEDT 	 := .T.
Local nPos       := 0
Local xTxt		 := 0
Local nStart    := 1
Local nPosEdtPai
Local aRet	:= {}

Private cCadastro:= STR0002 //"Importacao de Arquivos Textos"
Private aRotina := MenuDef()
						
ChkTemplate("CCT") //Valida a habilitacao do Template - CCT = Constr. Civil e Terraplenagem

Inclui   := .T.
Altera   := .F.
lRefresh := .T.

dbSelectArea("AF1")
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e abre o arquivo com as configuracoes das colunas do arquivo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If A004ArqCfg(@aCpoImp,@cArqFile,@cSep,@cOrcamento,@aRet)
	If (FT_FUSE(AllTrim(cArqFile)) == -1)
		Help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
    
	FT_FGOTOP()
	While !FT_FEOF()
		PmsIncProc(.T.)

		nCampo := 1
		cLinha := FT_FREADLN()
		aAdd(aTxt,Array(Len(aCpoImp))) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o usuario informou o delimitador ou se sera³
		//³utilizado os tamanhos dos campos.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cSep)
			While (At(cSep,cLinha) > 0)
				aTxt[Len(aTxt),nCampo]:= SubStr(cLinha,1,At(cSep,cLinha)-1)
				nCampo ++                                    
				
				cLinha := StrTran(Substr(cLinha,At(cSep,cLinha)+1,Len(cLinha)-At(cSep,cLinha)),'"','')
			End 
			
			If Len(cLinha) > 0
				aTxt[Len(aTxt),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
			EndIf	
		Else
			nTam  := 1
			For nI:= 1 To Len(aCpoImp)
				aTxt[Len(aTxt),nCampo]:= SubStr(cLinha,nTam,aCpoImp[nI,2])
				nTam+= aCpoImp[nI,2]  
				nCampo++
			Next nI
		EndIf
		
		FT_FSKIP()
	End
	FT_FUSE()

	If Empty(cOrcamento)
		nConfirma := AxInclui("AF1",1,3,,,,"PMS100OK()",,)
	Else
		nConfirma := AxVisual("AF1",Recno(),1)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foi confirmado o orcamento realiza  a importacao dos dados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nConfirma == 1
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava/Atualiza a primeira EDT do orcamto.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("AF5")
		dbSetOrder(1)
		lNewEdt := If(dbSeek(xFilial("AF5")+AF1->AF1_ORCAME+AF1->AF1_ORCAME),.F.,.T.)
		RecLock("AF5",lNewEdt)
		AF5->AF5_FILIAL := xFilial("AF5")
		AF5->AF5_ORCAME := AF1->AF1_ORCAME
		AF5->AF5_EDT    := AF1->AF1_ORCAME
		AF5->AF5_NIVEL  := "001"
		AF5->AF5_DESCRI := AF1->AF1_DESCRI
		AF5->AF5_UM     := "UN"
		AF5->AF5_QUANT  := 1
		MsUnlock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava as tarefas do orcamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nStart := If(mv_par04=="1", 2, 1) // se linha cabecalho existente inicia linha 2


		For nX := 1 to Len(aTxt)
			PmsIncProc(.T.)
			If !Empty(aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_TAREFA"})])

				nPosEdtPai := aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_EDTPAI"})
				nPos:= aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_QUANT"})
		         
            If Empty(aTxt[nx,nPos]) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava/Atualiza a primeira EDT do orcamento.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AF5")
				dbSetOrder(1)
				lNewEdt := If(dbSeek(xFilial("AF5")+AF1->AF1_ORCAME+aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_TAREFA"})]),.F.,.T.)
				RecLock("AF5",lNewEdt)
				AF5->AF5_FILIAL 	:= xFilial("AF5")
				AF5->AF5_ORCAME 	:= AF1->AF1_ORCAME
				AF5->AF5_NIVEL  	:= StrZero(Val(aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_NIVEL"})])+1,3)
				AF5->AF5_DESCRI 	:= aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_DESCRI"})]
				AF5->AF5_UM     	:= "UN"
				AF5->AF5_QUANT  	:= 1
				If nPosEdtPai <= 0 
					AF5->AF5_EDTPAI	:= AF1->AF1_ORCAME
				Else
					If Empty(aTxt[nx][nPosEDtPai])
						AF5->AF5_EDTPAI := AF1->AF1_ORCAME
      			Else
						AF5->AF5_EDTPAI := AllTrim(aTxt[nx][nPosEDtPai])
					EndIf
				EndIf
				AF5->AF5_EDT		:= AllTrim(aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_TAREFA"})])
				MsUnlock()

			Else
            
			dbSelectArea("AF2")
			dbSetOrder(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta sendo importado o codigo da tarefa.³
			//³Caso nao esteja gera um codigo automatico.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nPos:= aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_TAREFA"})
			If (nPos > 0)
				lNewTrf := If(dbSeek(xFilial("AF2")+AF1->AF1_ORCAME+aTxt[nx,nPos]),.F.,.T.)
			Else
				lNewTrf:= .T.
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicia a gravacao da tarefa.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("AF2",lNewTrf)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Importa os dados para os campos corretos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI:= 1 To Len(aCpoImp)
				Do Case
					Case AllTrim(aCpoImp[nI,3]) == "C"
						xTxt:= aTxt[nX,nI]
						
						If AllTrim(aCpoImp[nI,1]) == "AF2_DESCRI"
						   xTxt := ConvCarEsp(xTxt, .T.)
                  EndIf

					Case AllTrim(aCpoImp[nI,3]) == "N"
						xTxt:= Val(AllTrim(aTxt[nX,nI]))

					Case AllTrim(aCpoImp[nI,3]) == "D"
						xTxt:= Ctod(AllTrim(aTxt[nX,nI]))
				                                          
					Case AllTrim(aCpoImp[nI,3]) == "L"
						xTxt:= &(AllTrim(aTxt[nX,nI]))
					
				EndCase
				
				
				&(AllTrim(aCpoImp[nI,1])):= xTxt
			Next nI                                    
			
			AF2->AF2_FILIAL	:= xFilial("AF2")
			AF2->AF2_ORCAME	:= AF1->AF1_ORCAME
			AF2->AF2_NIVEL  	:= StrZero(Val(aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_NIVEL"})])+1,3)
			If nPosEdtPai <= 0 
				AF2->AF2_EDTPAI	:= AF1->AF1_ORCAME
			Else
				If Empty(aTxt[nx][nPosEDtPai])
					AF2->AF2_EDTPAI := AF1->AF1_ORCAME
     			Else
					AF2->AF2_EDTPAI := AllTrim(aTxt[nx][nPosEDtPai])
				EndIf
			EndIf
			AF2->AF2_TAREFA 	:= AllTrim(aTxt[nx,aScan(aCpoImp,{|x| AllTrim(x[1]) == "AF2_TAREFA"})])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se alguns campos obrigatorios foram importados tambem.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (AF2->AF2_QUANT == 0)
				AF2->AF2_QUANT := 1
			EndIf

			If Empty(AF2->AF2_UM)
				AF2->AF2_UM := "UN"
			EndIf

			MsUnlock() 
			
			If aRet[5]
				If !Empty(AF2->AF2_COMPOS)
					dbSelectArea("AE1")
					dbSetOrder(1)
					If dbSeek(xFilial()+AF2->AF2_COMPOS)
						If GetMv("MV_PMSCUST") == "2"
							PMS101IMPOR(AF1->(RecNo()),,AE1->AE1_COMPOS,1,,,.T.,,,AF2->(RecNo()),AF2->AF2_QUANT)
						Else
							PMS101IMPOR(AF1->(RecNo()),,AE1->AE1_COMPOS,AF2->AF2_QUANT,,,.T.,,,AF2->(RecNo()),AF2->AF2_QUANT)
						EndIf
					EndIf
				EndIf
			EndIf
				
	
			EndIf			

			EndIf
			
		Next

	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004ArqCfg ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004ArqCfg(aCpoImp,cArqFile,cSep,cOrcamento,aRet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cArqCFG:= ""
Local cWrite := ""
Local cLinha := ""
Local nCampo := 0
Local nI     := 0
Local lRet   := .F.
Local cMensg := ""
Local cSepCab := ";"

If ParamBox({{6,STR0003,Space(50),"","","", 55 ,.T.,STR0004}},STR0005,@aRet) //"Arquivo Configuracao"###"Arquivos .CFG (*.cfg) |*.cfg|"###"Configuracao da Planilha"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o arquivo de configuracao. ³
	//³Se existir carrega os campos configurados.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqCFG:= aRet[1]
	If !(".CFG"$UPPER(cArqCFG))
		cArqCFG := AllTrim(cArqCFG)+".CFG"
	EndIf           

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir o arquivo carrega os campos que estão armazenados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensg := 	STR0045+Chr(13)+Chr(13)+; //"Atencao - Arquivo de configuracao nao existente !"
					STR0046 //" Confirma a criacao do arquivo de configuracao : "
	
	
	If !File(cArqCFG) .And. Aviso(STR0042,cMensg+cArqCFG+" ?? ",{STR0043,STR0044},3) == 2  //"Atencao ! " //"Sim" //"Nao"
	   Return(lRet)
	Else
		If File(cArqCFG)
			If (FT_FUSE(cArqCFG) == -1)
				MsgInfo(STR0006) //"Erro na abertura do arquivo de configuracao !"
				Return(lRet)
			EndIf
	    
			FT_FGOTOP()
			While !FT_FEOF()
				nCampo := 1
				cLinha := FT_FREADLN()
	
				aAdd(aCpoImp,Array(3)) 
			
				While (At(";",cLinha) > 0)
					aCpoImp[Len(aCpoImp),nCampo]:= If(nCampo==2, Val(SubStr(cLinha,1,At(";",cLinha)-1)), SubStr(cLinha,1,At(";",cLinha)-1) )
					nCampo ++                                    
					cLinha := StrTran(Substr(cLinha,At(";",cLinha)+1,Len(cLinha)-At(";",cLinha)),'"','')
				End 
					
				If Len(cLinha) > 0
					aCpoImp[Len(aCpoImp),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
				EndIf	
		
				FT_FSKIP()
			End
	        FT_FUSE()
			        
		EndIf
   EndIf

	aRet := {}
	If ParamBox(	{	{6,STR0007,Space(50),"","FILE(mv_par01)","", 55 ,.T.,STR0008},; //"Arquivo"###"Arquivos .CSV (*.csv) |*.csv|"
					    	{2,STR0009,"1",{STR0030,STR0031},100,"",.T.},; //"Tipo de Arquivo"###"1=Arquivos .CSV"###"2=Arquivos .TXT"
					    	{1,STR0010,Space(10),"","Empty(mv_par03) .Or. dbSeek(xFilial('AF1')+AllTrim(mv_par03))","AF1","", 45 ,.F.},;
					    	{2,STR0032,"2",{STR0033,STR0034},100,"",.T.}, ;//"Linha de Cabecalho"###"1=Existente"###"2=Nao Existente"
							{5,"Associar composições do cadastro automaticamente",.T.,140,,.F.};
						},;
					    	STR0011,@aRet,,; 
					    	{	{5, {||A004CfgCol(@aCpoImp,If( Mv_Par02	== "1", ";", ""))}} ,;
								{13,{||A004GrvCfg(@aCpoImp, cArqCFG)}} ;
							};
				  ) //"Atualizar Orcamento"###"Importar Arquivo Texto"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o arquivo da planilha.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqFile:= Mv_Par01
		cSep    := If( Mv_Par02	== "1", ";", "")
		cOrcamento := Mv_Par03
		cWrite  := ""
		For nI:= 1 To Len(aCpoImp)	
			cWrite += aCpoImp[nI,1]+If(aCpoImp[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImp[nI,2],3)))+If(aCpoImp[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImp[nI,3]))+CHR(13)+CHR(10)
		Next nI       
		
		MemoWrit(cArqCFG,cWrite)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foi configurado os campos a serem importados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (Len(aCpoImp) > 0)
			lRet:= .T.
		Else
			MsgInfo(STR0012) //"Configuracao de planilha invalida. Por favor configure os dados a serem importados !"
		EndIf
	EndIf	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004CfgCol ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004CfgCol(aCpoImp,cSep)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaSX3   := SX3->(GetArea())
Local aCpoDisp   := {}, aAuxDisp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do array de campos disponiveis                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
If (dbSeek("AF2"))
	While SX3->X3_ARQUIVO == "AF2"
		If cNivel >= SX3->X3_NIVEL .And.;
			SX3->X3_CONTEXT <> "V" .And. !(AllTrim(SX3->X3_CAMPO) $ "AF2_ORCAME/AF2_FILIAL") 			
			aAdd(aCpoDisp,{SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_TIPO,SX3->X3_DESCRIC,"N"})
		Endif

		dbSkip()
	End

	aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual o tipo de tela sera executado para a configuracao³
//³dos campos.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cSep)
	A004DlgA(@aCpoImp,@aCpoDisp)
Else
	   aAuxDisp := ACLONE(aCpoDisp)
		A004DlgA(@aCpoImp,@aCpoDisp)
		aCpoDisp := aAuxDisp
		A004DlgB(@aCpoImp,@aCpoDisp)
EndIf

RestArea(aAreaSX3)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004DlgA   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004DlgA(aCpoImp,aCpoDisp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCpoDisp   := .F.
Local lCpoSel    := .F.
Local nI         := 0
Local nOpc       := 0
Local nPos       := 0
Local nCpoDisp   := 0
Local nCpoSel    := 0
Local aButtons   := {}
Local aCpoSel    := {}
Local aTitDisp   := {}
Local aTitSel    := {}
Local aCpoDispAux:= {}
Local aCpoSelAux := {}
Local aBtn       := Array(5)
Local oCpoDisp
Local oCpoSel

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona botoes na barra.             ³
//³Botao 1 -> Desloca o campo para cima  ³
//³Botao 2 -> Desloca o campo para baixo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aButtons, { "VCDOWN"  , { || A004UF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCUP", { || A004DWF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.)  }, STR0014 } ) //"Mover campo para baixo"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array de campos esta preenchido.      ³
//³Caso esteja ajusta os array de campos disponiveis e ³
//³capos selecionados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCpoImp) > 0)
	For nI:= 1 To Len(aCpoImp)
	
		If aCpoImp[nI,1] == "____"
			aAdd(aCpoSel,{aCpoImp[nI,1],aCpoImp[nI,2],aCpoImp[nI,3],STR0035})			//"<< BRANCO >>"
		Else
			aAdd(aCpoSel,{aCpoImp[nI,1],aCpoImp[nI,2],aCpoImp[nI,3],Posicione("SX3",2,aCpoImp[nI,1],"X3DESCRIC()","N")})
		EndIf

		nPos:= aScan(aCpoDisp,{|x| x[1] == aCpoImp[nI,1]})
		If (nPos > 0)
			aDel(aCpoDisp,nPos)
			aSize(aCpoDisp,Len(aCpoDisp)-1)
		EndIf
			
	Next nI
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela para a selecao dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 FROM 00,00 TO 300,520 TITLE STR0015 PIXEL //"Selecione os campos"
	
	@15,02  TO 150,108 LABEL STR0016  PIXEL OF oDlg1 //"Campos Disponiveis"
	@15,153 TO 150,257 LABEL STR0017 PIXEL OF oDlg1  //"Campos Selecionados"
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos disponiveis para a configuracao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitDisp:= {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
				
	@20,05  LISTBOX oCpoDisp VAR nCpoDisp ITEMS aTitDisp SIZE 100,128 ON DBLCLICK A004AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:bGotFocus := {|| lCpoDisp:= .T., lCpoSel:= .F.}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos selecionados para a configuracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitSel := {}
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
	@20,155 LISTBOX oCpoSel VAR nCpoSel ITEMS aTitSel SIZE 100,128 ON DBLCLICK A004DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoSel:SetArray(aTitSel)
	oCpoSel:bGotFocus := {|| lCpoDisp:= .F., lCpoSel:= .T.}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os botoes para a navegacao dos campos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@16 ,110 BUTTON aBtn[1] PROMPT STR0018 SIZE 42,11 PIXEL ACTION A004AAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"Add.&Todos >>"
	@28 ,110 BUTTON aBtn[2] PROMPT STR0019 SIZE 42,11 PIXEL ACTION A004AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel)  WHEN lCpoDisp //"&Adicionar >>"
	@40 ,110 BUTTON aBtn[3] PROMPT STR0020 SIZE 42,11 PIXEL ACTION A004DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel)  WHEN lCpoSel //"<< &Remover"
	@52 ,110 BUTTON aBtn[4] PROMPT STR0021 SIZE 42,11 PIXEL ACTION A004DAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"<< Re&m.Todos"
	@64 ,110 BUTTON aBtn[1] PROMPT STR0036 SIZE 42,11 PIXEL ACTION A004AAB(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"BRANCO  >>"
	@115,110 BUTTON aBtn[5] PROMPT STR0022 SIZE 42,11 PIXEL ACTION A004RF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"&Restaurar"
		
ACTIVATE DIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||(nOpc:= 1,oDlg1:End())},{|| oDlg1:End()},,aButtons) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no array com os campos configurados o nome do campo³
//³e seu respectivo tamanho.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 1)
	aCpoImp:= {}
	For nI:= 1 To Len(aCpoSel)
		aAdd(aCpoImp,{aCpoSel[nI,1],aCpoSel[nI,2],aCpoSel[nI,3]})
	Next nI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004DlgB   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao das colunas do arquivo texto a serem importadas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com os campos padroes                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004DlgB(aCpoImp,aCpoDisp)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI         := 0
Local nOpc       := 0
Local nPos       := 0
Local aButtons   := {}
Local aCpoSel    := {}
Local aTitSel    := {}
Local aCpoDispAux:= {}
Local aCpoSelAux := {}
Local oCpoSel
Local oOk        := Loadbitmap(GetResources(),"LBOK")	
Local oNo        := Loadbitmap(GetResources(),"LBNO")	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona botoes na barra.             ³
//³Botao 1 -> Desloca o campo para cima  ³
//³Botao 2 -> Desloca o campo para baixo.³
//³Botao 3 -> Altera o tamanho do campo. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aButtons, { "VCUP"  , { || (aCpoSel:= aClone(aTitSel),A004UF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.)) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCDOWN", { || (aCpoSel:= aClone(aTitSel),A004DWF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.))}, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "EDIT"  , { || A004Tamanho(@oCpoSel,@aTitSel) }, STR0023 } ) //"Altera tamanho do campo"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array de campos esta preenchido.      ³
//³Caso esteja ajusta os array de campos disponiveis e ³
//³capos selecionados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCpoImp) > 0)
	For nI:= 1 To Len(aCpoImp)
		   If AllTrim(aCpoImp[nI,1]) == "____"
   		aAdd(aTitSel,Array(5))
			aTitSel[Len(aTitSel),1]:= "____"
			aTitSel[Len(aTitSel),2]:= aCpoImp[nI,2]
			aTitSel[Len(aTitSel),3]:= aCpoImp[nI,3]
			aTitSel[Len(aTitSel),4]:= STR0035  //"<< BRANCO >>"
			aTitSel[Len(aTitSel),5]:= "S"
		Else
			nPos:= aScan(aCpoDisp,{|x| x[1] == aCpoImp[nI,1]})
			If (nPos > 0)
				aAdd(aTitSel,aCpoDisp[nPos])
				aTitSel[Len(aTitSel),2]:= aCpoImp[nI,2]
				aTitSel[Len(aTitSel),3]:= aCpoImp[nI,3]
				aTitSel[Len(aTitSel),5]:= "S"
			EndIf
		EndIf

	Next nI

	For nI:= 1 To Len(aCpoDisp)
		nPos:= aScan(aTitSel,{|x| x[1] == aCpoDisp[nI,1]})
		If (nPos == 0)
			aAdd(aTitSel,aCpoDisp[nI])
		EndIf
	Next nI

Else
	aTitSel := aClone(aCpoDisp)
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela para a selecao dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 FROM 00,00 TO 300,520 TITLE STR0015 PIXEL //"Selecione os campos"

	@10,02 TO 150,260 LABEL "" PIXEL OF oDlg1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos selecionados para a configuracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@15,04 LISTBOX oCpoSel FIELDS HEADER "",STR0024,STR0025 MESSAGE STR0026 ;  //"Campo"###"Tamanho"###"Duplo click para selecionar e alterar o tamanho do campo."
 			ON DBLCLICK (aTitSel[oCpoSel:nAt,5]:= IIf(aTitSel[oCpoSel:nAt,5]=="N","S","N"),oCpoSel:Refresh()) SIZE 253,132 OF oDlg1 PIXEL NOSCROLL 
	oCpoSel:SetArray(aTitSel)
	oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
						aTitSel[oCpoSel:nAt,4],;		
					 	aTitSel[oCpoSel:nAt,2]}}              		
	oCpoSel:Refresh()

ACTIVATE DIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{||(nOpc:= 1,oDlg1:End())},{|| oDlg1:End()},,aButtons) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona no array com os campos configurados o nome do campo³
//³e seu respectivo tamanho.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 1)
	aCpoImp:= {}
	For nI:= 1 To Len(aTitSel)
		If (aTitSel[nI,5] == "S")
			aAdd(aCpoImp,{aTitSel[nI,1],aTitSel[nI,2],aTitSel[nI,3]})
		EndIf
	Next nI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004Tamanho³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004Tamanho(oCpoSel,aTitSel)
Local oDlg1
Local oGet                        
Local nTam:= aTitSel[oCpoSel:nAT,2]

DEFINE MSDIALOG oDlg1 TITLE STR0027 FROM 001,001 TO 150, 250 OF oMainWnd PIXEL //"Configuracao de Tamanho"
    @002,002 TO 50,125 LABEL "" OF oDlg1 PIXEL

	@010,005 SAY aTitSel[oCpoSel:nAT,4] PIXEL SIZE 50,8 OF oDlg1

	@020,005 SAY STR0028 PIXEL SIZE 50,8 OF oDlg1 //"Tamanho Atual"
	@020,055 MSGET aTitSel[oCpoSel:nAT,2] PIXEL SIZE 60,8 OF oDlg1 WHEN .F.

	@035,005 SAY STR0029  PIXEL SIZE 50,8 OF oDlg1 //"Tamanho Novo"
	@035,055 MSGET oGet VAR nTam PIXEL SIZE 60,8 OF oDlg1 PICTURE "@E 9999"

	DEFINE SBUTTON FROM 55, 60   TYPE 1 ENABLE OF oDlg1 ACTION (aTitSel[oCpoSel:nAT,2]:= nTam,oDlg1:End())
	DEFINE SBUTTON FROM 55, 90   TYPE 2 ENABLE OF oDlg1 ACTION (oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED

oCpoSel:Refresh()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004AAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004AAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

If (Len(aCpoDisp) > 0)
	For nI := 1 to Len(aCpoDisp)
		aAdd(aCpoSel,aCpoDisp[nI])
	Next

	aCpoDisp:= {}

	aTitDisp:= {}
	aTitSel := {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:Refresh()

	oCpoSel:SetArray(aTitSel)
	oCpoSel:Refresh()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004AF      ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo disponivel para array de campos selecionados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004AF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoDisp,oCpoDisp,oCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona o campo no array de selecionados e exclui do³
//³array de disponiveis.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCpoSel,aCpoDisp[nCpoDisp])

aDel(aCpoDisp,nCpoDisp)
aSize(aCpoDisp,Len(aCpoDisp)-1)
aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004DF       ³ Autor ³ Fabio Rogerio Pereira³ Data ³03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo selecionados para array de campos disponiveis      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004DF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoSel,oCpoDisp,oCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona o campo no array de disponiveis e exclui do ³
//³array de selecionados.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCpoDisp,aCpoSel[nCpoSel])

aDel(aCpoSel,nCpoSel)
aSize(aCpoSel,Len(aCpoSel)-1)

aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004DAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos selecionados para     ³±±
±±³          ³array de campos disponiveis.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004DAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoDisp)
aCpoSelAux := aClone(aCpoSel)

If (Len(aCpoSel) > 0)
	For nI := 1 to Len(aCpoSel)
		aAdd(aCpoDisp,aCpoSel[nI])
	Next
	aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})
	
	aCpoSel := {}
	aTitDisp:= {}
	aTitSel := {}
	aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:Refresh()

	oCpoSel:SetArray(aTitSel)
	oCpoSel:Refresh()
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004UF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao acima dentro do array           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004UF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
Local aCampoAux:= {}
Local nI       := 0
Local oOk
Local oNo

DEFAULT lAddTam:= .F.

If (Len(aCpoSel) == 0)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoSelAux := aClone(aCpoSel)

If (nCpoSel > 1)
	aCampoAux         := aCpoSel[nCpoSel-1]
	aCpoSel[nCpoSel-1]:= aCpoSel[nCpoSel]
	aCpoSel[nCpoSel]  := aCampoAux

	aTitSel := {}
	If lAddTam
		oOk:= Loadbitmap(GetResources(),"LBOK")	
		oNo:= Loadbitmap(GetResources(),"LBNO")	

		aTitSel:= aClone(aCpoSel)
		oCpoSel:SetArray(aTitSel)
		oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
							aTitSel[oCpoSel:nAt,4],;		
						 	aTitSel[oCpoSel:nAt,2]}}              		
	Else
		aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
		oCpoSel:SetArray(aTitSel)
	EndIf

	oCpoSel:nAT:= nCpoSel-1
	oCpoSel:Refresh()
EndIf 

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004DWF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao abaixo dentro do array          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004DWF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
Local aCampoAux:= {}
Local nI       := 0
Local oOk
Local oNo

DEFAULT lAddTam:= .F.

If (Len(aCpoSel) == 0)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoSelAux := aClone(aCpoSel)

If (nCpoSel < Len(aCpoSel))
	aCampoAux         := aCpoSel[nCpoSel+1]
	aCpoSel[nCpoSel+1]:= aCpoSel[nCpoSel]
	aCpoSel[nCpoSel]  := aCampoAux

	aTitSel := {}
	If lAddTam
		oOk:= LoaDbitmap(GetResources(),"LBOK")	
		oNo:= LoaDbitmap(GetResources(),"LBNO")	

		aTitSel:= aClone(aCpoSel)
		oCpoSel:SetArray(aTitSel)
		oCpoSel:bLine:={||{	IIf(aTitSel[oCpoSel:nAt,5] == "S",oOk,oNo),;		
							aTitSel[oCpoSel:nAt,4],;		
						 	aTitSel[oCpoSel:nAt,2]}}              		
	Else
		aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
		oCpoSel:SetArray(aTitSel)
    EndIf
    
	oCpoSel:nAT:= nCpoSel+1
	oCpoSel:Refresh()
EndIf 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004RF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Restaura arrays originais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004RF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local aCpoAux1:= {}
Local aCpoAux2:= {}
Local nI      := 0
Local aAreaSX3:= SX3->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoAux1:= aClone(aCpoDisp)
aCpoAux1:= aClone(aCpoSel)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restura a configuracao anterior dos campos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDisp:= aClone(aCpoDispAux)
aCpoSel := aClone(aCpoSelAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva  a configuracao atual como anterior.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpoDispAux:= aClone(aCpoAux1)
aCpoSelAux := aClone(aCpoAux2)

If (Len(aCpoDisp) == 0) .And. (Len(aCpoSel) == 0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do array de campos disponiveis                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	If (dbSeek("AF2"))
		While SX3->X3_ARQUIVO == "AF2"
			If cNivel >= SX3->X3_NIVEL .And.;
				SX3->X3_CONTEXT <> "V" .And. !(AllTrim(SX3->X3_CAMPO) $ "AF2_ORCAME/AF2_FILIAL") 			
				aAdd(aCpoDisp,{SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_TIPO,SX3->X3_DESCRIC})
			Endif
	
			dbSkip()
		End
	EndIf
EndIf

aSort(aCpoDisp,,,{|x,y| x[4] < y[4]})

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()

RestArea(aAreaSX3)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A004AAB    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A004AAB(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

aAdd(aCpoSel,{"____",1,"C",STR0035,"N"})  //"<< BRANCO >>"

aTitDisp:= {}
aTitSel := {}
aEval(aCpoDisp,{|x| aAdd(aTitDisp,x[4])})
aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})

oCpoDisp:SetArray(aTitDisp)
oCpoDisp:Refresh()

oCpoSel:SetArray(aTitSel)
oCpoSel:Refresh()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A004GrvCfgºAutor  ³Paulo Carnelossi    º Data ³  08/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravar arquivo de configuracao                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A004GrvCfg(aCpoImp, cArqCFG)
Local cWrite  := "", nI
Local cSepCab := ";"
For nI:= 1 To Len(aCpoImp)	
	cWrite += aCpoImp[nI,1]+If(aCpoImp[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImp[nI,2],3)))+If(aCpoImp[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImp[nI,3]))+CHR(13)+CHR(10)
Next nI       

MemoWrit(cArqCFG,cWrite)

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³07/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina  := {	{ "","AxPesqui", 0 , 1},;
						{ "","AxVisual", 0 , 2},;
						{ "","AxInclui", 0 , 3},;
						{ "","AxAltera", 0 , 4},;
						{ "","AxExclui", 0 , 5}}
Return(aRotina)