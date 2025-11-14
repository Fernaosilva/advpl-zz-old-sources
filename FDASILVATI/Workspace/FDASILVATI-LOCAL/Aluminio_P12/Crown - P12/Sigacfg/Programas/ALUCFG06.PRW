#include "rwmake.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#include "colors.ch"
#include "font.ch"
#include "ap5mail.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCFG06 ³ Autor ³ Alex Borges MRC       ³ Data ³ 19.03.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que exporta csv, os arquivos XNU Chamado 292799   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUCFG06()

 	@ 000,000 To 160,350 Dialog _WndMain TITLE "Exportar Menus(.xnu)"
	@ 005,005 To 040,165
	@ 015,010 Say OemToAnsi("Este programa ira gerar  arquivo .CSV dos menus. ")
	@ 055,080 Bmpbutton Type 1 Action ProcMenus()
	@ 055,110 Bmpbutton Type 2 Action Close(_WndMain)
	Activate Dialog _WndMain Centered
	
Return

Static Function ProcMenus()
      
	Close(_WndMain)
	Processa({|| RunReport()},"Processando ..." )
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RunReport ºAutor  ³Alex Borges      º Data ³  19/03/14      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao auxiliar para processamento do relatorio             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport()
	Local cNomeRel	:= "c:\temp\MENUS.CSV"	
   	Local aMenuAll	:= {}
 	Local aPatch    := {}
 	Local aArqs     := {}
 	Local aPerfis   := {}
 	Local aCampos	:= {{"COD","C",6,0},{"MENU","C",50,0},{"GRUPO","C",35,0},{"DESCRI","C",35,0},{"MODO","C",1,0},{"TIPO","C",15,0},{"FUNCAO","C",12,0},{"ACS","C",10,0},{"MODULO","C",40,0},{"ARQS","C",255,0},;
   						{"PESQ","C",1,0},{"VISU","C",1,0},{"INCLUIR","C",1,0},{"ALTERAR","C",1,0},{"EXCLUIR","C",1,0},{"A6","C",1,0},{"A7","C",1,0},{"A8","C",1,0},{"A9","C",1,0},{"A0","C",1,0},;
  						{"LOGIN","C",20,0},{"NOME","C",35,0},{"DEPTO","C",30,0},{"CARGO","C",30,0},{"EMAIL","C",35,0}}
	Local cRelTrb	:= CriaTrab(aCampos,.T.)
	Local aAcessos := {}                   
	
	AADD(aPatch  ,   "\menus\"      )  
	AADD(aPatch  ,   "\system\"     ) 
	AADD(aArqs  ,   "*.xnu"        )  
	
	
	For _nA := 1 To Len(aPatch)
		For _nB := 1 To Len(aArqs)
			cPatchTXT := aPatch[_nA]
			cFileTXT  := aArqs[_nB]
			cMascara := cPatchTXT+cFileTXT
			aLer := directory(cMascara)
			//Verifica quantos arquivos TXT irá processar 
			For _nC := 1 To Len(aLer)
				_cBody := ""
				cArquivo := cPatchTXT+aLer[_nC,1]
				AADD(aPerfis  ,   cArquivo      )  			
	        Next
		Next
	Next
	
	If SELECT("TRB") <> 0
   		TRB->(dbCloseArea())
	EndIf
                                                                                                                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre arquivo de trabalho para gravar os dados do relatorio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	DbUseArea(.T.,"DBFCDX",cRelTrb,"TRB",.T.,.F.)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o relatorio ja existe gerado em disco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If File(cNomeRel)
		Delete File &(cNomeRel)
	Endif


	
	For x := 1 to Len(aPerfis)
			aAdd( aMenuAll,{ UPPER(AllTrim(aPerfis[x])) ,"Menu","Menu","Configurador","","",'' } )
	Next	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A funcao XNULoad ira retornar para o      ³
	//³ vetor aEstrutura 4 elementos referente a: ³
	//³ aEstrutura[1] = Atualizacoes              ³
	//³ aEstrutura[2] = Consultas                 ³
	//³ aEstrutura[3] = Relatorios                ³
	//³ aEstrutura[4] = Miscelaneas               ³		
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	ProcRegua(Len(aMenuAll))
    For z := 1 To Len(aMenuAll)
    
		IncProc( "Lendo " + Lower(AllTrim(aMenuAll[z,1])) )
		aEstrutura := XNULoad(aMenuAll[z,1])
	    CNewGrupo := "" 
	    cNewTipo  := ""
		For a := 1 To Len(aEstrutura)
	        
			If a == 1
				cTipo := "Atualizacoes"
			Elseif a == 2
				cTipo := "Consultas"
			Elseif a == 3
				cTipo := "Relatorios"
			Elseif a == 4
				cTipo := "Miscelaneas"
			Endif
		
			aParte    := aEstrutura[a]
			aGrupos   := aParte[3]
			
			For b := 1 To Len(aGrupos)
					
				If ValType(aGrupos[b][3]) == "A"
			
					aFuncoes  := aGrupos[b][3]
					cGrupo    := aGrupos[b][1][1]
			
					If ValType(aFuncoes) == "A"	
						For c := 1 To Len(aFuncoes)
							IF Len(aFuncoes[c]) >= 7
								aAlias		:= aFuncoes[c][4]
								cArquivo	:= ""
								      
								aEval( aAlias,{ |h| cArquivo += h + " " },,)
								
								nModulo := aScan(aModulos,{|x| AllTrim(x[1]) == RTrim(aFuncoes[c][6])})
								If nModulo > 0
									cModulo := aModulos[nModulo,2]+' - '+aModulos[nModulo,3]
								Else                                                                 
									cModulo := RTrim(aFuncoes[c][6])
								Endif									
						
								If aFuncoes[c][2] = 'E' // Imprime apenas os programas ativos
									DbSelectArea("TRB")
									If cTipo = cNewTipo
										cTipo	:= ""
									Else
									    	RecLock("TRB",.T.)
											TRB->MENU	:= aMenuAll[z,1]
									   		TRB->TIPO := cTipo 
									   		cTipo := ""
									   		MsUnLock()
									   	
									EndIf
									If cGrupo = cNewGrupo
										cGrupo	:= ""
									Else
										RecLock("TRB",.T.) 
										TRB->MENU	:= aMenuAll[z,1]
										TRB->GRUPO := RTrim(cGrupo)
										cGrupo := ""
										MsUnLock()
									EndIf
									RecLock("TRB",.T.)
										TRB->MENU	:= aMenuAll[z,1]
										TRB->DESCRI	:= RTrim(aFuncoes[c][1][1])
										TRB->MODO	:= aFuncoes[c][2]
										TRB->FUNCAO	:= Upper(RTrim(aFuncoes[c][3]))
								   		TRB->TIPO := cTipo
										TRB->GRUPO	:= RTrim(cGrupo)
										TRB->PESQ	:= Substr(Upper(aFuncoes[c][5]) ,1,1)
										TRB->VISU	:= Substr(Upper(aFuncoes[c][5]) ,2,1)				
										TRB->INCLUIR:= Substr(Upper(aFuncoes[c][5]) ,3,1)					
										TRB->ALTERAR:= Substr(Upper(aFuncoes[c][5]) ,4,1)
										TRB->EXCLUIR:= Substr(Upper(aFuncoes[c][5]) ,5,1)
									MsUnLock()	 
									cNewTipo  := cTipo							
									cNewGrupo  := RTrim(cGrupo)
								EndIf
							Endif
						Next
				    Endif
				Else
			    
					nModulo := aScan(aModulos,{|x| AllTrim(x[1]) == RTrim(aGrupos[b][6])})
					If nModulo > 0
						cModulo := aModulos[nModulo,2]+' - '+aModulos[nModulo,3]
					Else                                                                 
						cModulo := RTrim(aGrupos[b][6])
					Endif									
					
					If aGrupos[b][2] = 'E' // Imprime apenas os programas ativos
						DbSelectArea("TRB")
						If cTipo = cNewTipo
							cTipo	:= ""
						Else
							RecLock("TRB",.T.)
							TRB->MENU	:= aMenuAll[z,1]
							TRB->TIPO := cTipo
							cTipo := ""
							MsUnLock()
						EndIf
						If cGrupo = cNewGrupo
							cGrupo	:= ""
						Else
							RecLock("TRB",.T.) 
							TRB->MENU	:= aMenuAll[z,1]
							TRB->GRUPO := RTrim(cGrupo)
							cGrupo := ""
					   		MsUnLock()
						EndIf
						RecLock("TRB",.T.)
							TRB->MENU	:= aMenuAll[z,1]
							TRB->DESCRI	:= RTrim(aGrupos[b][1][1])
							TRB->MODO	:= RTrim(aGrupos[b][2])
							TRB->TIPO := cTipo
							TRB->GRUPO	:= RTrim(cGrupo)
							TRB->PESQ	:= Substr(Upper(aGrupos[b][5]) ,1,1)
							TRB->VISU	:= Substr(Upper(aGrupos[b][5]) ,2,1) 					
							TRB->INCLUIR:= Substr(Upper(aGrupos[b][5]) ,3,1) 					
							TRB->ALTERAR:= Substr(Upper(aGrupos[b][5]) ,4,1)
							TRB->EXCLUIR:= Substr(Upper(aGrupos[b][5]) ,5,1) 
	 					MsUnLock()
	 					cNewTipo  := cTipo
	 					cNewGrupo  := RTrim(cGrupo)
	 				EndIF	
				Endif    
		
			Next	
	
		Next
	
	Next

	nHdl    := fCreate(cNomeRel)
	
	cCabec := "MENU;TIPO;GRUPO;DESCRI;FUNCAO;PESQ;VISU;INCLUIR;ALTERAR;EXCLUIR;"+CHR(13)+CHR(10)
			
	If fWrite(nHdl,cCabec,Len(cCabec)) != Len(cCabec)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			Return
		Endif
	Endif
	
	DbSelectArea("TRB")
	DbGoTop()
	While !EOF()
		IncProc( "Gerando arquivo" )
		cString := TRB->MENU+";"+TRB->TIPO+";"+TRB->GRUPO+";"+TRB->DESCRI+";"+TRB->FUNCAO+";"
		cString += TRB->PESQ+";"+TRB->VISU+";"+TRB->INCLUIR+";"+TRB->ALTERAR+";"+TRB->EXCLUIR+";"+CHR(13)+CHR(10)
		
		If fWrite(nHdl,cString,Len(cString)) != Len(cString)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
				Exit
			Endif
   		Endif
   		TRB->(dbSkip())
	EndDo	                
	fClose(nHdl)
	TRB->(dbCloseArea())
Return

