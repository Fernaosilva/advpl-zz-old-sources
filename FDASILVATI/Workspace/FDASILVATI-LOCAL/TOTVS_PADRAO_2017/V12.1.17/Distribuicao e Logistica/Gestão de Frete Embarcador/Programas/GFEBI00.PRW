#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE CRLF CHR(13)+CHR(10) // FINAL DE LINHA
#DEFINE _TAB CHR(09)
#DEFINE _SEP ";"
#DEFINE _TXT_BEGIN 1
#DEFINE _TXT_END 2

// SonarQube - CA1003: Uso não permitido de chamada de API em LOOP
Static s_CADERP := SuperGetMv("MV_CADERP",.F.,"2")

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEBI00
Geração de arquivo para BI (Cadastros)
Generico.
   
@sample
GFEBI00()  

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEBI00()
	Private cDir := "", aParam := {}
	Private aArrFil := LoadFil() /*Empresa GFE, Filial GFE, Empresa DTS, Filial DTS*/
	Private cParamExp := ""

	If !Pergunte("GFEBI00",.T.)
		Return
	EndIf

	cParamExp := cValToCHar(MV_PAR02)
		
	//Analisa qual parametros foi escolhido para filtrar o periodo
	If MV_PAR01 = 1
		aParam := GFEBIXML(GetNewPar("MV_GFEBI00",""))
		If aParam == NIL
			Help( ,, 'HELP',, "O arquivo de parâmetros informado não foi encontrado.", 1, 0,)
			Return
		EndIf
		cDir := aParam[3]
	Else
		cDir := AllTrim(MV_PAR03)
	EndIf

	If ExistDir(cDir)

		ArqBrancos("broker.txt")
		ArqBrancos("tf-produto.txt")
		ArqBrancos("tipo-romaneio.txt")

		CadSituacaoRomaneio()

		Processa( {|| CadRomaneios()		}, "Aguarde...", "Exportando Tabela : Romaneios...",.F.)
		Processa( {|| CadClassFrete()		}, "Aguarde...", "Exportando Tabela : Classificação de Frete...",.F.)
		Processa( {|| CadTipoNf()  			}, "Aguarde...", "Exportando Tabela : Tipo Nota Fiscal..."	  ,.F.)
		Processa( {|| CadTipoFrete()  		}, "Aguarde...", "Exportando Tabela : Tipo Frete..."		  ,.F.)
		Processa( {|| CadTipoVeiculo()  	}, "Aguarde...", "Exportando Tabela : Tipo Veiculo..."		  ,.F.)
		Processa( {|| CadTipoOcorrencia()  	}, "Aguarde...", "Exportando Tabela : Tipo Ocorrencia..."	  ,.F.)
		Processa( {|| CadMotivoOcor()  		}, "Aguarde...", "Exportando Tabela : Motivo Ocorrencia..."   ,.F.)
		Processa( {|| CadOcorAprovada()  	}, "Aguarde...", "Exportando Tabela : Aprovação Ocorrencia...",.F.)
		Processa( {|| CadTipoCalculo()  	}, "Aguarde...", "Exportando Tabela : Tipo Cálculo...",.F.)

		If s_CADERP $ "2N"
			Processa( {|| CadEmitente()  }, "Aguarde...", "Exportando Tabela : Emitente...",.F.)
		EndIf

	Else

		MsgStop("Diretório não encontrado! Verifique o caminho informado.")

	EndIf

Return

/*-------------------------------------------------------*/
//[tipo_calculo.txt]
/*-------------------------------------------------------*/
Static Function CadTipoCalculo()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tipo_calculo.txt"

	cHead := "cd-company" 	+ _TAB
	cHead += "cd-site" 		+ _TAB
	cHead += "cd_tipo_calculo"		+ _TAB
	cHead += "tx_tipo_calculo" 		+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)
    
    aComboBox := StrTokArr(Posicione("SX3",2,"GWF_TPCALC","X3_CBOX"),';')
	ProcRegua(Len(aComboBox))

    If cParamExp == "1"
    
	    For nCont := 1 to Len(aComboBox)
	
		    IncProc()
		    cLinha := Iif(Empty(Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )), cEmpAnt, Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] ) )	+ _TAB
		    cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	
	    Next nCont
	
	    SaveLogBI()
	    
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil)
	 	
	 		If !Empty(aArrFil[nCont2][3])
	 		
	 			For nCont := 1 to Len(aComboBox)
		
				    IncProc()
				    cLinha := aArrFil[nCont2][3]		+ _TAB
				    cLinha += aArrFil[nCont2][4]		+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			
			    Next nCont
			    
			    SaveLogBI()
	 		
	 		EndIf
		    
		Next nCont2
		 
	 EndIf

Return

/*-------------------------------------------------------*/
//[tipo-nf.txt]
/*-------------------------------------------------------*/
Static Function CadTipoNf()
	Local cHead, nExistArq, aFiles := {}, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tipo-nf.txt"

	cHead := "cd-company" 	+ _TAB
	cHead += "cd-site" 		+ _TAB
	cHead += "cod-tipo"		+ _TAB
	cHead += "ds-tipo" 		+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    If cParamExp == "1" 
   
	    dbSelectArea("GV5")
	    dbSetorder(1)
	    dbgotop()
	    ProcRegua(RecCount())
	    While !Eof()
	
	        IncProc()
	        cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
	    	cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
	    	cLinha += AllTrim(Str(GV5->( RecNo() ))) 	+ _TAB
	    	cLinha += GV5->GV5_DSTPDC   + CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	    	dbSkip()
	
	    EndDo
	
	    SaveLogBI()
	    
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil) 
	 
		 	If !Empty(aArrFil[nCont2][3])
		 	
			 	dbSelectArea("GV5")
			    dbSetorder(1)
			    dbgotop()
			    ProcRegua(RecCount())
			    While !Eof()
			
			        IncProc()
			        cLinha := aArrFil[nCont2][3]			+ _TAB
			    	cLinha += aArrFil[nCont2][4]			+ _TAB
			    	cLinha += AllTrim(Str(GV5->( RecNo() ))) 	+ _TAB
			    	cLinha += GV5->GV5_DSTPDC   + CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			    	dbSkip()
			
			    EndDo
			
			    SaveLogBI()
			 EndIf
			    
		 Next nCont2
	 
	 EndIf

Return

/*-------------------------------------------------------*/
//[mot-ocor.txt]
/*-------------------------------------------------------*/
Static Function CadMotivoOcor()
	Local cHead, nExistArq, aFiles := {}, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/mot-ocor.txt"

	cHead := "cd-company" 	+ _TAB
	cHead += "cd-site" 		+ _TAB
	cHead += "cd-motivo"	+ _TAB
	cHead += "ds-motivo" 	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    If cParamExp == "1" 

	    dbSelectArea("GU6")
	    dbSetorder(1)
	    dbgotop()
	    ProcRegua(RecCount())
	    While !Eof()
	
	        IncProc()
	        cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
	    	cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
	    	cLinha += AllTrim(GU6->GU6_CDMOT) 	+ _TAB
	    	cLinha += AllTrim(GU6->GU6_DESC)     + CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	    	dbSkip()
	
	    EndDo
	
	    SaveLogBI()
	    
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil)
	 	
	 		If !Empty(aArrFil[nCont2][3])
	 	
		 		dbSelectArea("GU6")
			    dbSetorder(1)
			    dbgotop()
			    ProcRegua(RecCount())
			    While !Eof()
			
			        IncProc()
			        cLinha := aArrFil[nCont2][3]		+ _TAB
			    	cLinha += aArrFil[nCont2][4] 		+ _TAB
			    	cLinha += AllTrim(GU6->GU6_CDMOT) 	+ _TAB
			    	cLinha += AllTrim(GU6->GU6_DESC)    + CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			    	dbSkip()
			
			    EndDo
			
			    SaveLogBI()
			 EndIf
	 	Next nCont2
	 
	 EndIf
	    
Return

/*-------------------------------------------------------*/
//[tipo-ocorrencia.txt]
/*-------------------------------------------------------*/
Static Function CadTipoOcorrencia()
	Local cHead, nExistArq, aFiles := {}, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tipo-ocorrencia.txt"

	cHead := "cd-company" 	+ _TAB
	cHead += "cd-site" 		+ _TAB
	cHead += "cod-tipo"		+ _TAB
	cHead += "ds-tp-ocor" 	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    If cParamExp == "1" 
     
	    dbSelectArea("GU5")
	    dbSetorder(1)
	    dbGotop()
	    ProcRegua(RecCount())
	    While !Eof()
	        IncProc()
	        cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
	    	cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
	    	cLinha += GU5->GU5_CDTIPO 	+ _TAB
	    	cLinha += AllTrim(GU5->GU5_DESC)     + CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	    	dbSkip()
	
	    EndDo
	
	    SaveLogBI()
	    
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil)
	 		If !Empty(aArrFil[nCont2][3])
	 	
		 		dbSelectArea("GU5")
			    dbSetorder(1)
			    dbGotop()
			    ProcRegua(RecCount())
			    While !Eof()
			        IncProc()
			        cLinha := aArrFil[nCont2][3]			+ _TAB
			    	cLinha += aArrFil[nCont2][4] 			+ _TAB
			    	cLinha += GU5->GU5_CDTIPO 	+ _TAB
			    	cLinha += AllTrim(GU5->GU5_DESC)     + CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			    	dbSkip()
			
			    EndDo
			
			    SaveLogBI()
			EndIf
	 	Next nCont2
	 
	 EndIf

Return
/*-------------------------------------------------------*/
//[tipo-veiculo.txt]
/*-------------------------------------------------------*/
Static Function CadTipoVeiculo()
	Local cHead, nExistArq, aFiles := {}, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tipo-veiculo.txt"

	cHead := "cd-company" 		+ _TAB
	cHead += "cd-site" 			+ _TAB
	cHead += "cd-tipo-veiculo"	+ _TAB
	cHead += "ds-longa" 		+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf


    AddToTxtBI(cHead,_TXT_BEGIN)

    If cParamExp == "1" 
    
	    dbSelectArea("GV3")
	    dbSetorder(1)
	    dbGotop()
	    ProcRegua(RecCount())
	    While !Eof()
	        IncProc()
	        cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
	    	cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] ) 	+ _TAB
	    	cLinha += AllTrim(Str(GV3->( RecNo() ))) 	+ _TAB
	    	cLinha += AllTrim(GV3->GV3_DSTPVC)   + CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	    	dbSkip()
	
	    EndDo
	
	    SaveLogBI()
	    
	 Else 
	 
	 	For nCont2 := 1 to Len(aArrFil)
	 	
	 		If !Empty(aArrFil[nCont2][3])
	 	
		 		dbSelectArea("GV3")
			    dbSetorder(1)
			    dbGotop()
			    ProcRegua(RecCount())
			    While !Eof()
			        IncProc()
			        cLinha := aArrFil[nCont2][3]			+ _TAB
			    	cLinha += aArrFil[nCont2][4] 			+ _TAB
			    	cLinha += AllTrim(Str(GV3->( RecNo() ))) 	+ _TAB
			    	cLinha += AllTrim(GV3->GV3_DSTPVC)   + CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			    	dbSkip()
			
			    EndDo
			
			    SaveLogBI()
			EndIf
	 	
	 	Next nCont2
	 
	 EndIf

Return
/*-------------------------------------------------------*/
//[tipo_frete.txt]
/*-------------------------------------------------------*/
Static Function CadTipoFrete()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tipo_frete.txt"

	cHead := "cd-company" 		+ _TAB
	cHead += "cd-site" 			+ _TAB
	cHead += "cd_tipo_frete"	+ _TAB
	cHead += "tx_tipo_frete" 	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    aComboBox := StrTokArr(Posicione("SX3",2,"GW1_TPFRET","X3_CBOX"),';')
	ProcRegua(Len(aComboBox))
	
	If cParamExp == "1" 

	    For nCont := 1 to Len(aComboBox)
	
		    IncProc()
		    cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
		    cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	
	    Next nCont
	
	    SaveLogBI()
	 
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil) 
	 	
	 		If !Empty(aArrFil[nCont2][3])
	 	
			 	For nCont := 1 to Len(aComboBox)
			
				    IncProc()
				    cLinha := aArrFil[nCont2][3]			+ _TAB
				    cLinha += aArrFil[nCont2][4]			+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			
			    Next nCont
			
			    SaveLogBI()
			 EndIf
	 	
	 	Next nCont2
	 
	 EndIf

Return

/*-------------------------------------------------------*/
//[situacao-romaneio.txt]
/*-------------------------------------------------------*/
Static Function CadSituacaoRomaneio()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/situacao-romaneio.txt"

	cHead := "cd-situacao-romaneio" + _TAB
	cHead += "tx-situacao-romaneio"	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    aComboBox := StrTokArr(Posicione("SX3",2,"GWN_SIT","X3_CBOX"),';')

    For nCont := 1 to Len(aComboBox)

	    cLinha := SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
	    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)

    	AddToTxtBI(cLinha)

    Next nCont

    SaveLogBI()

Return


/*-------------------------------------------------------*/
//[tf-produto.txt]
/*-------------------------------------------------------*/
Static Function CadClassFrete()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/tf-produto.txt"

	cHead := "CD_Company" 	+ _TAB
	cHead += "CD_Site" 		+ _TAB
	cHead += "cd-produto"	+ _TAB
	cHead += "ds-produto"	+ _TAB
	cHead += "ds-abreviada" + CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

	If cParamExp == "1" 
	    
	    dbSelectArea("GUB")
	    dbSetorder(1)
	    dbgotop()
	    ProcRegua(RecCount())
	    While !GUB->( Eof() )
		    cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
		    cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
		    cLinha += AllTrim(GUB->GUB_CDCLFR)	+ _TAB
		    cLinha += AllTrim(GUB->GUB_DSCLFR)	+ _TAB
		    cLinha += AllTrim(SubStr(GUB->GUB_DSCLFR, 11))	+ CHR(13) + CHR(10)
	    	AddToTxtBI(cLinha)
	    	GUB->( dbSkip() )
	    EndDo
	
	    SaveLogBI()
	    
	 Else
	 
	 	For nCont2 := 1 to Len(aArrFil)
	 	
	 		If !Empty(aArrFil[nCont2][3])
	 	
			 	dbSelectArea("GUB")
			    dbSetorder(1)
			    dbgotop()
			    ProcRegua(RecCount())
			    While !GUB->( Eof() )
				    cLinha := aArrFil[nCont2][3]			+ _TAB
				    cLinha += aArrFil[nCont2][4]			+ _TAB
				    cLinha += AllTrim(GUB->GUB_CDCLFR)	+ _TAB
				    cLinha += AllTrim(GUB->GUB_DSCLFR)	+ _TAB
				    cLinha += AllTrim(SubStr(GUB->GUB_DSCLFR, 11))	+ CHR(13) + CHR(10)
			    	AddToTxtBI(cLinha)
			    	GUB->( dbSkip() )
			    EndDo
		
			    SaveLogBI()
			    
			EndIf
			    
		 Next nCont2
	 
	 EndIf
Return


/*-------------------------------------------------------*/
//[ocorrencia_aprovada.txt]
/*-------------------------------------------------------*/
Static Function CadOcorAprovada()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/ocorrencia_aprovada.txt"

	cHead := "cd-company" 		+ _TAB
	cHead += "cd-site" 			+ _TAB
	cHead += "cd_ocorrencia"	+ _TAB
	cHead += "tx_ocorrencia" 	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)

    aComboBox := StrTokArr(Posicione("SX3",2,"GWD_SIT","X3_CBOX"),';')
	ProcRegua(Len(aComboBox))

    If cParamExp == "1" 
	    For nCont := 1 to Len(aComboBox)
	
		    IncProc()
		    cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )	+ _TAB
		    cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] )	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
		    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	
	    Next nCont
	
	    SaveLogBI()
	Else
	
		For nCont2 := 1 to Len(aArrFil)
			
			If !Empty(aArrFil[nCont2][3])
			
				For nCont := 1 to Len(aComboBox)
			
				    IncProc()
				    cLinha := aArrFil[nCont2][3]		+ _TAB
				    cLinha += aArrFil[nCont2][4]		+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 1, 1 ) 	+ _TAB
				    cLinha += SUBSTR(aComboBox[nCont], 3, 20)	+ CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			
			    Next nCont
			
			    SaveLogBI()
			    
			 EndIf
			    
		Next nCont2
	
	EndIf

Return

/*-------------------------------------------------------*/
//[emitente.txt]
/*-------------------------------------------------------*/
Static Function CadEmitente()
	Local cHead, nExistArq, aFiles := {}, nCont2
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/emitente.txt"

	cHead := "cd-company" 	+ _TAB
	cHead += "cd-site" 		+ _TAB
	cHead += "pais" 		+ _TAB
	cHead += "cod-emitente" + _TAB
	cHead += "nome-emit" 	+ _TAB
	cHead += "atividade" 	+ _TAB // VERIFICAR
	cHead += "cod-gr-cli" 	+ _TAB
	cHead += "identific" 	+ _TAB
	cHead += "cidade" 		+ _TAB
	cHead += "estado" 		+ _TAB
	cHead += "cep" 			+ _TAB
	cHead += "nome-mic-reg" + _TAB  // VERIFICAR
	cHead += "nome-matriz" 	+ _TAB  // VERIFICAR
	cHead += "cod-transp" 	+ _TAB  // VERIFICAR
	cHead += "nr-tabpre" 	+ _TAB  // VERIFICAR
	cHead += "cod-rep" 		+ _TAB
	cHead += "cod-canal-vend" 	+ _TAB
	cHead += "cod-gr-forn" 	+ _TAB
	cHead += "endereco" 	+ _TAB   //GU3_ENDER
	cHead += "bairro" 		+ _TAB   //GU3_BAIRRO
	cHead += "cod-matriz"   + CHR(13) + CHR(10)


	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)
    
    If cParamExp == "1" 

	    dbSelectArea("GU3")
	    dbSetorder(1)
	    dbgotop()
	    ProcRegua(RecCount())
	    While !Eof()
	
	        IncProc()
	        cLinha := Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cEmpAnt, RetEmpFil(cEmpAnt, cFilAnt)[1] )			+ _TAB
	    	cLinha += Iif(Empty(RetEmpFil(cEmpAnt, cFilAnt)), cFilAnt, RetEmpFil(cEmpAnt, cFilAnt)[2] ) 			+ _TAB
	    	cLinha += POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDPAIS")	+ _TAB
	    	cLinha += AllTrim(GU3->GU3_CDEMIT) + _TAB
	    	cLinha += If(!Empty(GU3->GU3_NMEMIT), AllTrim(GU3->GU3_NMEMIT),PADC("",80,"_")) + _TAB + _TAB //Atividade
	    	cLinha += If(!Empty(GU3->GU3_CDGREM), AllTrim(GU3->GU3_CDGREM),"0")  + _TAB
	
		    If GU3->GU3_CLIEN == '1' .And. GU3->GU3_FORN == '1'   //identific
				cLinha += "Cliente/Forn" + _TAB
			ElseIf GU3->GU3_CLIEN == '1' .And. GU3->GU3_FORN == '2'
				cLinha += "Cliente" + _TAB
			ElseIf GU3->GU3_CLIEN == '2' .And. GU3->GU3_FORN == '1'
				cLinha += "Fornecedor" + _TAB
			ElseIf GU3->GU3_CLIEN == '2' .And. GU3->GU3_FORN == '2'
				cLinha += "" + _TAB
			EndIf
	
	    	cLinha += If(!Empty(GU3->GU3_NRCID) , GU3->GU3_NRCID, PADC("",25,"_"))  + _TAB
	    	cLinha += If(!Empty(GU3->GU3_NRCID) , POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDUF"),PADC("",2,"_") )  + _TAB
	    	cLinha += If(!Empty(GU3->GU3_CEP)   , AllTrim(GU3->GU3_CEP),PADC("",12,"_")) + _TAB + _TAB + _TAB + _TAB + _TAB + _TAB + _TAB
	    	cLinha += If(!Empty(GU3->GU3_ENDER) , AllTrim(GU3->GU3_ENDER),PADC("",40,"_")) + _TAB
	    	cLinha += If(!Empty(GU3->GU3_BAIRRO), AllTrim(GU3->GU3_BAIRRO),PADC("",30,"_")) + _TAB + CHR(13) + CHR(10)
	
	    	AddToTxtBI(cLinha)
	    	dbSkip()
	
	    EndDo
	
	    SaveLogBI()
	    
	Else
	
		For nCont2 := 1 to Len(aArrFil)
		
			If !Empty(aArrFil[nCont2][3])
		
				dbSelectArea("GU3")
			    dbSetorder(1)
			    dbgotop()
			    ProcRegua(RecCount())
			    While !Eof()
			
			        IncProc()
			        cLinha := aArrFil[nCont2][3]				+ _TAB
			    	cLinha += aArrFil[nCont2][4]				+ _TAB
			    	cLinha += POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDPAIS")	+ _TAB
			    	cLinha += AllTrim(GU3->GU3_CDEMIT) + _TAB
			    	cLinha += If(!Empty(GU3->GU3_NMEMIT), AllTrim(GU3->GU3_NMEMIT),PADC("",80,"_")) + _TAB + _TAB //Atividade
			    	cLinha += If(!Empty(GU3->GU3_CDGREM), AllTrim(GU3->GU3_CDGREM),"0")  + _TAB
			
				    If GU3->GU3_CLIEN == '1' .And. GU3->GU3_FORN == '1'   //identific
						cLinha += "Cliente/Forn" + _TAB
					ElseIf GU3->GU3_CLIEN == '1' .And. GU3->GU3_FORN == '2'
						cLinha += "Cliente" + _TAB
					ElseIf GU3->GU3_CLIEN == '2' .And. GU3->GU3_FORN == '1'
						cLinha += "Fornecedor" + _TAB
					ElseIf GU3->GU3_CLIEN == '2' .And. GU3->GU3_FORN == '2'
						cLinha += "" + _TAB
					EndIf
			
			    	cLinha += If(!Empty(GU3->GU3_NRCID) , GU3->GU3_NRCID, PADC("",25,"_"))  + _TAB
			    	cLinha += If(!Empty(GU3->GU3_NRCID) , POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDUF"),PADC("",2,"_") )  + _TAB
			    	cLinha += If(!Empty(GU3->GU3_CEP)   , AllTrim(GU3->GU3_CEP),PADC("",12,"_")) + _TAB + _TAB + _TAB + _TAB + _TAB + _TAB + _TAB
			    	cLinha += If(!Empty(GU3->GU3_ENDER) , AllTrim(GU3->GU3_ENDER),PADC("",40,"_")) + _TAB
			    	cLinha += If(!Empty(GU3->GU3_BAIRRO), AllTrim(GU3->GU3_BAIRRO),PADC("",30,"_")) + _TAB + CHR(13) + CHR(10)
			
			    	AddToTxtBI(cLinha)
			    	dbSkip()
			
			    EndDo
			
			    SaveLogBI()
			    
			EndIf

		Next nCont2
	
	EndIf

Return


/*-------------------------------------------------------*/
//romaneio.txt]
/*-------------------------------------------------------*/
Static Function CadRomaneios()
	Local cHead, nExistArq, aFiles := {}, aComboBox := {}, nCont
	Private cTxt , cArqLog , cTxtArq, cInfoLine

	cArqLog := cDir + "/romaneio.txt"

	// cod-estabel	nr-romaneio	tp-romaneio	id-situacao

	cHead := "cod-estabel" 	+ _TAB
	cHead += "nr-romaneio" 	+ _TAB
	cHead += "tp-romaneio"	+ _TAB
	cHead += "id-situacao"	+ CHR(13) + CHR(10)

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

    AddToTxtBI(cHead,_TXT_BEGIN)
    If cParamExp == "1"
    	
    	dbSelectArea("GWN")
	    dbSetorder(1)
	    dbSeek(xFilial("GWN"))
	    ProcRegua(RecCount())
	    While !GWN->( Eof() ) .And. GWN->GWN_FILIAL == xFilial("GWN")
		    cLinha := RetEmpFil(cEmpAnt, xFilial("GWN"))[2]	+ _TAB
		    cLinha += AllTrim(GWN->GWN_NRROM)	+ _TAB
		    cLinha += "0" 						+ _TAB		// Tipo de Operação - Descontinuado
		    cLinha += AllTrim(GWN->GWN_SIT)		+ CHR(13) + CHR(10)
	    	AddToTxtBI(cLinha)
	    	GWN->( dbSkip() )
	    EndDo

    Else
	    
	    dbSelectArea("GWN")
	    dbSetorder(1)
	    dbgotop()
	    ProcRegua(RecCount())
	    While !GWN->( Eof() )
		    cLinha := RetEmpFil(cEmpAnt, GWN->GWN_FILIAL)[2]	+ _TAB
		    cLinha += AllTrim(GWN->GWN_NRROM)	+ _TAB
		    cLinha += "0" 						+ _TAB		// Tipo de Operação - Descontinuado
		    cLinha += AllTrim(GWN->GWN_SIT)		+ CHR(13) + CHR(10)
	    	AddToTxtBI(cLinha)
	    	GWN->( dbSkip() )
	    EndDo
	    
	EndIf

    SaveLogBI()
Return

/*Carrega o De/Para de empresa e filial de acordo com os parâmetros MV_EMPBI e MV_FILBI*/
Function LoadFil()

	Local aAllFil := FWLoadSM0()
	Local nCont, cEmpBI, cFilBI
	Local aArrFil := {}
	
	For nCont := 1 to Len(aAllFil)
		
		cEmpBI := "" //Caso não encontre a empresa correspondente.
		cFilBI := "" //Caso não encontre a filial correspondente.
	
		dbSelectArea("SX6")
		dbSetOrder(01)
		If dbSeek(aAllFil[nCont][2]+"MV_EMPBI")
			cEmpBI := Alltrim(SX6->X6_CONTEUD)
		EndIf
		
		If dbSeek(aAllFil[nCont][2]+"MV_FILBI")
			cFilBI := Alltrim(SX6->X6_CONTEUD)
		EndIf
		
		If !Empty(cEmpBI) .And. !Empty(cFilBI)
			Aadd(aArrFil, {Alltrim(aAllFil[nCont][1]), Alltrim(aAllFil[nCont][2]), Alltrim(cEmpBI), Alltrim(cFilBI)})
		EndIf
		
	Next nCont
	
	If Empty(aArrFil)
		
		dbSelectArea("SX6")
		dbSetOrder(01)
		If dbSeek(Space(Len(cFilAnt))+"MV_EMPBI")
			cEmpBI := Alltrim(SX6->X6_CONTEUD)
		EndIf
		
		If dbSeek(Space(Len(cFilAnt))+"MV_FILBI")
			cFilBI := Alltrim(SX6->X6_CONTEUD)
		EndIf
		
		If !Empty(cEmpBI) .And. !Empty(cFilBI)
			Aadd(aArrFil, {Alltrim(aAllFil[1][1]), Alltrim(aAllFil[1][2]), Alltrim(cEmpBI), Alltrim(cFilBI)})
		EndIf
		
	EndIf
	
	If Empty(aArrFil)
		
		For nCont := 1 to Len(aAllFil)
			
			Aadd(aArrFil, {Alltrim(aAllFil[nCont][1]), Alltrim(aAllFil[nCont][2]), Alltrim(aAllFil[nCont][1]), Alltrim(aAllFil[nCont][2])})
			
		Next nCont
	
	EndIf

Return aArrFil

/*Retorna a empresa e filial correspondente do DTS.*/
Function RetEmpFil(cEmpGFE, cFilGFE)

	Local aEmpFil := {cEmpGFE, cFilGFE}
	Local nPos
	
	nPos := aScan(aArrFil, { |x| x[1] == Alltrim(cEmpGFE) .AND. x[2] == Alltrim(cFilGFE)}) 

	If nPos > 0
		aEmpFil[1] := aArrFil[nPos][3]
		aEmpFil[2] := aArrFil[nPos][4]
	Else
		dbSelectArea("SX6")
		dbSetOrder(01)
		If dbSeek(Space(Len(FwCodFil()))+"MV_EMPBI")
			aEmpFil[1] := Alltrim(SX6->X6_CONTEUD)
		EndIf
		If dbSeek(Space(Len(FwCodFil()))+"MV_FILBI")
			aEmpFil[2] := Alltrim(SX6->X6_CONTEUD)
		EndIf
	EndIf

Return aEmpFil

/*-------------------------------------------------------*/
// Arquivos em Branco
/*-------------------------------------------------------*/
Static Function ArqBrancos(cFile)
	Local aFiles := {}
	Local nHandle := 0
	Local cBody := ""
	Local cArqLog := cDir + "/" + cFile

   	If ADIR(cArqLog, aFiles) != 0
		FERASE ( cArqLog )
    EndIf
	nHandle := FCreate(cArqLog, FC_NORMAL)
	FWrite(nHandle, cBody, len(cBody)) // Grava o conteudo da variavel no arquivo de log
	FClose(nHandle) // Fecha o arquivo de log
Return
