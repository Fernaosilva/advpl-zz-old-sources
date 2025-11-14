#INCLUDE "CCTA002.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CCTA002  ³ Autor ³ Edson Maricate        ³ Data ³ 01-10-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de importacao de produtos a partir de um arquivo    ³±±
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
Template Function CCTA002()

Local cMensg := STR0030+Chr(13)+;//"Atencao - Os arquivos textos com campos numericos a serem "
					STR0031+Chr(13)+Chr(13)+;//"importados deverao obedecer as seguintes regras:"
					STR0032+Chr(13)+;//"- Nao colocar separador de milhar"
					STR0033+Chr(13)+Chr(13)+;//"- Colocar como separador decimal o ponto (.)"
					STR0034//"Os arquivos estao de acordo com as regras acima ??"

If Aviso(STR0035,cMensg,{STR0036,STR0037},3) == 1 //"Atencao ! "//"Sim"//"Nao"
	Processa({||A002Import()},STR0038)  //"Executando importacao do arquivo ..."
EndIf

Return


Static Function A002Import()
Local aTxt       := {}
Local aCpoImp 	 := {}
Local aCalend	 := {}
Local cArqFile	 := ""
Local cSep   	 := ""
Local nI		 := 0
Local nX		 := 0
Local nCampo	 := 0
Local nTam		 := 0
Local lNewTrf 	 := .T.
Local lNewEDT 	 := .T.
Local nPos      := 0
Local nY        := 0
Local xTxt		 := 0
Local aCpoDspSB1:={}
Local nStart := 1

Private cCadastro:= STR0039 //"Importacao de Arquivos Textos"
						
ChkTemplate("CCT") //Valida a habilitacao do Template - CCT = Constr. Civil e Terraplenagem

Inclui   := .T.
Altera   := .F.
lRefresh := .T.

dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e abre o arquivo com as configuracoes das colunas do arquivo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If A002ArqCfg(@aCpoImp,@cArqFile,@cSep, @aCpoDspSB1)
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foi confirmado realiza a importacao dos dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os produtos           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nStart := If(mv_par03 == "1", 2, 1) // se possuir linha cabec inicia linha 2
		For nX := nStart to Len(aTxt)
			PmsIncProc(.T.)

			dbSelectArea("SB1")
			dbSetOrder(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta sendo importado o codigo do produto³
			//³Em caso negativo nao importa                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nPos:= aScan(aCpoImp,{|x| AllTrim(x[1]) == "B1_COD"})
			If (nPos > 0)
				lNewTrf := ! dbSeek(xFilial("SB1")+aTxt[nx,nPos])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inicia a gravacao da produto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("SB1",lNewTrf)
				SB1->B1_FILIAL	:= xFilial("SB1")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Importa os dados para os campos corretos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI:= 1 To Len(aCpoImp)
				   If AllTrim(aCpoImp[nI,1]) == "____"
				      Loop
				   EndIf   
					Do Case
						Case AllTrim(aCpoImp[nI,3]) == "C"
							xTxt:= aTxt[nX,nI]
	                  
	                  If AllTrim(aCpoImp[nI,1]) == "B1_DESC"
	                     xTxt := ConvCarEsp(xTxt, .T.)
	                  EndIf
	                     
						Case AllTrim(aCpoImp[nI,3]) == "N"
							xTxt:= Val(AllTrim(aTxt[nX,nI]))
	
						Case AllTrim(aCpoImp[nI,3]) == "D"
							xTxt:= Ctod(AllTrim(aTxt[nX,nI]))
					                                          
						Case AllTrim(aCpoImp[nI,3]) == "L"
							xTxt:= &(AllTrim(aTxt[nX,nI]))
						
					EndCase

					If FieldPos(aCpoImp[nI,1]) > 0
						&(AllTrim(aCpoImp[nI,1])):= xTxt
               EndIf
               
				Next nI                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se alguns campos obrigatorios foram importados tambem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//If Empty(AF9->AF9_CALEND)
				//		AF9->AF9_CALEND	:= AF8->AF8_CALEND
				//EndIf
			   For nY := 1 TO LEN(aCpoDspSB1)
				  If ASCAN(aCpoImp, {|aVal| aVal[1] = Alltrim(Upper(aCpoDspSB1[nY][1])) } ) = 0
			         If FieldPos(aCpoDspSB1[nY,1]) > 0
			         	xTxt := CriaVar(aCpoDspSB1[nY][1])
							&(AllTrim(aCpoDspSB1[nY,1])):= xTxt
      		  		EndIf
				  EndIf
		      Next

				MsUnlock() 
			Else
				MsgStop(STR0040)  //"Campo codigo do produto e obrigatorio na configuracao do layout a ser importado"
			EndIf
		Next

	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A002ArqCfg ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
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

Static Function A002ArqCfg(aCpoImp,cArqFile,cSep, aCpoDspSB1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRet   := {}
Local cArqCFG:= ""
Local cWrite := ""
Local cLinha := ""
Local nCampo := 0
Local nI     := 0
Local lRet   := .F.
Local cSepCab:= ";"
Local cMensg := ""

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
	cMensg := 	STR0041+Chr(13)+Chr(13)+; //"Atencao - Arquivo de configuracao nao existente !"
					STR0042 //" Confirma a criacao do arquivo de configuracao : "
	
	
	If !File(cArqCFG) .And. Aviso(STR0035,cMensg+cArqCFG+" ?? ",{STR0036,STR0037},3) == 2  //"Atencao ! " //"Sim" //"Nao"
	   Return(lRet)
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir o arquivo carrega os campos que estão armazenados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If File(cArqCFG)
			If (FT_FUSE(cArqCFG) == -1)
				MsgInfo(STR0006) //"Erro na abertura do arquivo de configuracao !"
				Return(lRet)
			EndIf
	    
			FT_FGOTOP()
			While !FT_FEOF()
				nCampo := 1
				cLinha := FT_FREADLN()
				
	         If Len(cLinha) > 0
	            //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
					aAdd(aCpoImp,Array(3))
				EndIf	
	
			   If (At(cSepCab,cLinha) > 0)
					While (At(cSepCab,cLinha) > 0)	
						aCpoImp[Len(aCpoImp),nCampo]:=If(nCampo == 2, Val(SubStr(cLinha,1,At(cSepCab,cLinha)-1)), SubStr(cLinha,1,At(cSepCab,cLinha)-1) )
	
						nCampo ++                                    
						cLinha := StrTran(Substr(cLinha,At(cSepCab,cLinha)+1,Len(cLinha)-At(cSepCab,cLinha)),'"','')
					End 
						
					If Len(cLinha) > 0
						aCpoImp[Len(aCpoImp),nCampo]:= StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
					EndIf	
	
		      Else
		         
		         //array com 3 elementos - 1 = nome campo 2 = tamanho 3 = tipo do campo
		      	If Len(cLinha) > 0
						aCpoImp[Len(aCpoImp),1] := StrTran(Substr(cLinha,1,Len(cLinha)),'"','')
						aCpoImp[Len(aCpoImp),2] := Posicione("SX3",2,aCpoImp[Len(aCpoImp),1],"X3_TAMANHO")
						aCpoImp[Len(aCpoImp),3] := Posicione("SX3",2,aCpoImp[Len(aCpoImp),1],"X3_TIPO")
					EndIf	
					
				EndIf
	
				FT_FSKIP()
			End
	      FT_FUSE()
			
			A002CfgCol(aCpoImp, cSepCab, aCpoDspSB1, .T.)

		EndIf
		
   EndIf

	If ParamBox({	{6, STR0007, Space(50), "", "FILE(mv_par01)", "",  55 , .T., STR0008},; //"Arquivo"###"Arquivos .CSV (*.csv) |*.csv|"
				    	{2, STR0009,"1", {STR0043,STR0044}, 100, "", .T.} ,; //"Tipo de Arquivo" ###"1=Arquivos .CSV"###"2=Arquivos .TXT"
				    	{2, STR0046,"2", {STR0047,STR0048}, 100, "", .T.} },; //"Linha de Cabecalho" ###"1=Existente"###"2=Nao Existente"
				   	STR0011,@aRet,,{{5,{||A002CfgCol(@aCpoImp, If( Mv_Par02=="1", cSepCab, ""))}}, {13,{||A002GrvCfg(aCpoImp,cArqCFG)}}})//"Atualizar Projeto"###"Importar Arquivo Texto"
					 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o arquivo da planilha.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqFile:= Mv_Par01
		cSep    := If( Mv_Par02=="1", cSepCab, "")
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
±±³Fun‡…o    ³A002CfgCol ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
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

Static Function A002CfgCol(aCpoImp,cSep, aCpoDspAlias, lCarga)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaSX3   := SX3->(GetArea())
Local aCpoDisp   := {}, aAuxDisp, nX
lCarga := If(lCarga==NIL, .F., lCarga)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do array de campos disponiveis                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
If (dbSeek("SB1"))
	While SX3->X3_ARQUIVO == "SB1"
		If SX3->X3_CAMPO != "B1_FILIAL" .And. cNivel >= SX3->X3_NIVEL .And.;
			SX3->X3_CONTEXT <> "V"
			aAdd(aCpoDisp,{SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_TIPO,SX3->X3_DESCRIC,"N"})
		Endif

		dbSkip()
	End

	aSort(aCpoDisp,,, {|x,y| x[4] < y[4]})
EndIf

If ! lCarga
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica qual o tipo de tela sera executado para a configuracao³
	//³dos campos.                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cSep)
		A002DlgA(@aCpoImp,@aCpoDisp)
	Else
	   aAuxDisp := ACLONE(aCpoDisp)
		A002DlgA(@aCpoImp,@aCpoDisp)
		aCpoDisp := aAuxDisp
		A002DlgB(@aCpoImp,@aCpoDisp)
	EndIf
Else 

   nX := 1
	While nX <= Len(aCpoDisp)
	  	If ASCAN(aCpoImp, {|aVal| aVal[1] = Alltrim(Upper(aCpoDisp[nX][1]))} ) > 0
	   	ADEL(aCpoDisp, nX)
	   	ASIZE(aCpoDisp, Len(aCpoDisp)-1 )
	  	EndIf
	  nX++
	End
	aCpoDspAlias := aCpoDisp
	
EndIf	

RestArea(aAreaSX3)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A002DlgA   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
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

Static Function A002DlgA(aCpoImp,aCpoDisp)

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
AAdd( aButtons, { "VCDOWN"  , { || A002UF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCUP", { || A002DWF(@aCpoSel,@aCpoSelAux,@aTitSel,nCpoSel,oCpoSel,.F.)  }, STR0014 } ) //"Mover campo para baixo"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o array de campos esta preenchido.      ³
//³Caso esteja ajusta os array de campos disponiveis e ³
//³capos selecionados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aCpoImp) > 0)
	For nI:= 1 To Len(aCpoImp)
		If aCpoImp[nI,1] == "____"
			aAdd(aCpoSel,{aCpoImp[nI,1],aCpoImp[nI,2],aCpoImp[nI,3],STR0045})			//"<< BRANCO >>"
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
				
	@20,05  LISTBOX oCpoDisp VAR nCpoDisp ITEMS aTitDisp SIZE 100,128 ON DBLCLICK A002AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoDisp:SetArray(aTitDisp)
	oCpoDisp:bGotFocus := {|| lCpoDisp:= .T., lCpoSel:= .F.}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o listbox dos campos selecionados para a configuracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitSel := {}
	aEval(aCpoSel ,{|x| aAdd(aTitSel ,x[4])})
	@20,155 LISTBOX oCpoSel VAR nCpoSel ITEMS aTitSel SIZE 100,128 ON DBLCLICK A002DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel) PIXEL OF oDlg1
	oCpoSel:SetArray(aTitSel)
	oCpoSel:bGotFocus := {|| lCpoDisp:= .F., lCpoSel:= .T.}
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os botoes para a navegacao dos campos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@16 ,110 BUTTON aBtn[1] PROMPT STR0018 SIZE 42,11 PIXEL ACTION A002AAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"Add.&Todos >>"
	@28 ,110 BUTTON aBtn[2] PROMPT STR0019 SIZE 42,11 PIXEL ACTION A002AF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoDisp,oCpoDisp,oCpoSel)  WHEN lCpoDisp //"&Adicionar >>"
	@40 ,110 BUTTON aBtn[3] PROMPT STR0020 SIZE 42,11 PIXEL ACTION A002DF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,nCpoSel,oCpoDisp,oCpoSel)  WHEN lCpoSel //"<< &Remover"
	@52 ,110 BUTTON aBtn[4] PROMPT STR0021 SIZE 42,11 PIXEL ACTION A002DAF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"<< Re&m.Todos"
	@64 ,110 BUTTON aBtn[1] PROMPT "BRANCO  >>" SIZE 42,11 PIXEL ACTION A002AAB(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) 
	@115,110 BUTTON aBtn[5] PROMPT STR0022 SIZE 42,11 PIXEL ACTION A002RF(@aCpoDisp,@aCpoSel,@aCpoDispAux,@aCpoSelAux,@aTitDisp,@aTitSel,oCpoDisp,oCpoSel) //"&Restaurar"
		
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
±±³Fun‡…o    ³a002DlgB   ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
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

Static Function a002DlgB(aCpoImp,aCpoDisp)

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
AAdd( aButtons, { "VCDOWN"  , { || (aCpoSel:= aClone(aTitSel),a002UF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.)) }, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "VCUP", { || (aCpoSel:= aClone(aTitSel),a002DWF(@aCpoSel,@aCpoSelAux,@aTitSel,oCpoSel:nAT,oCpoSel,.T.))}, STR0013 } ) //"Mover campo para cima"
AAdd( aButtons, { "EDIT"  , { || a002Tamanho(@oCpoSel,@aTitSel) }, STR0023 } ) //"Altera tamanho do campo"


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
			aTitSel[Len(aTitSel),4]:= STR0045 //"<< BRANCO >>"
			aTitSel[Len(aTitSel),5]:= "S"
		Else
			nPos:= aScan(aCpoDisp,{|x| Alltrim(Upper(x[1])) == Alltrim(Upper(aCpoImp[nI,1]))})
			If (nPos > 0)
				aAdd(aTitSel,aCpoDisp[nPos])
				aTitSel[Len(aTitSel),2]:= aCpoImp[nI,2]
				aTitSel[Len(aTitSel),3]:= aCpoImp[nI,3]
				aTitSel[Len(aTitSel),5]:= "S"
			EndIf
		EndIf
	Next nI

	For nI:= 1 To Len(aCpoDisp)
		nPos:= aScan(aTitSel,{|x| Alltrim(Upper(x[1])) == Alltrim(Upper(aCpoDisp[nI,1]))})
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
±±³Fun‡…o    ³a002Tamanho³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002Tamanho(oCpoSel,aTitSel)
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
±±³Fun‡…o    ³a002AAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002AAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a002AAB    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos disponiveis para      ³±±
±±³          ³array de campos selecionados.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002AAB(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
Local nI:= 0

aAdd(aCpoSel,{"____",1,"C",STR0045,"N"})  //"<< BRANCO >>"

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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a002AF      ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo disponivel para array de campos selecionados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002AF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoDisp,oCpoDisp,oCpoSel)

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
±±³Fun‡…o    ³a002DF       ³ Autor ³ Fabio Rogerio Pereira³ Data ³03-10-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move campo selecionados para array de campos disponiveis      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002DF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,nCpoSel,oCpoDisp,oCpoSel)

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
±±³Fun‡…o    ³a002DAF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move todos os campos do array de campos selecionados para     ³±±
±±³          ³array de campos disponiveis.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002DAF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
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
±±³Fun‡…o    ³a002UF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao acima dentro do array           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002UF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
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
±±³Fun‡…o    ³a002DWF    ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Move o campo para uma posicao abaixo dentro do array          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002DWF(aCpoSel,aCpoSelAux,aTitSel,nCpoSel,oCpoSel,lAddTam)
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
±±³Fun‡…o    ³a002RF     ³ Autor ³ Fabio Rogerio Pereira³ Data ³ 03-10-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Restaura arrays originais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function a002RF(aCpoDisp,aCpoSel,aCpoDispAux,aCpoSelAux,aTitDisp,aTitSel,oCpoDisp,oCpoSel)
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
	If (dbSeek("SB1"))
		While SX3->X3_ARQUIVO == "SB1"
			If SX3->X3_CAMPO != "B1_FILIAL" .And. cNivel >= SX3->X3_NIVEL .And.;
				SX3->X3_CONTEXT <> "V"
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

Static Function A002GrvCfg(aCpoImp,cArqCFG)
Local cWrite  := "", nI
Local cSepCab := ";"
For nI:= 1 To Len(aCpoImp)	
	cWrite += aCpoImp[nI,1]+If(aCpoImp[nI,2]==NIL,"",cSepCab+Alltrim(Str(aCpoImp[nI,2],3)))+If(aCpoImp[nI,3]==NIL,"",cSepCab+AllTrim(aCpoImp[nI,3]))+CHR(13)+CHR(10)
Next nI       

MemoWrit(cArqCFG,cWrite)

Return .T.
