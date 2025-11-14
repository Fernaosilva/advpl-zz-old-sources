#Include "Protheus.ch"
#Include "UPDSGACH.ch"

#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSGA06  ³ Autor ³ Jackson Machado		³ Data ³11/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Alteração do tamanho dos campos de Responsável(QAA)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGASGA                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDSGA06()
	Local cModulo := "SGA" 
	Local bPrepar := {|| UPDSGA06INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {||}

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDSGA06INI³Autor ³ Jackson Machado		³ Data ³11/07/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDSGA06                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDSGA06INI()
	
	nTAMQAA      := If((TAMSX3("QAA_MAT")[1]) < 1,16,(TAMSX3("QAA_MAT")[1]))
	lUpd 		 := .F.
	aSX2 		 := {}
	aSx3Alter    := {}
	aHelp 		 := {}
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TDC")
		lUpd := .T.
	Endif
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 

	aAdd(aSX2, {"TA0",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TAA",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TAF",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TAM",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TAK",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TAR",Nil,Nil,Nil,Nil,Nil,Nil})		
	aAdd(aSX2, {"TAZ",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBB",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBH",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TBP",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBQ",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBR",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBV",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBX",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TC5",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TC9",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TCG",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TCK",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TCM",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TCO",Nil,Nil,Nil,Nil,Nil,Nil})	
	aAdd(aSX2, {"TBS",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TBK",Nil,Nil,Nil,Nil,Nil,Nil})
	
	If lUpd
		aAdd(aSX2, {"TDC",Nil,Nil,Nil,Nil,Nil,Nil})
   		aAdd(aSX2, {"TDF",Nil,Nil,Nil,Nil,Nil,Nil})
  	Endif
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 	
	aAdd(aSx3Alter,{"TA0","TA0_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAA","TAA_MAT"   ,"X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAF","TAF_MAT"   ,"X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAK","TAK_MAT"   ,"X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAM","TAM_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAR","TAR_CODFUN","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TAZ","TAZ_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBB","TBB_ELABOR","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBB","TBB_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBH","TBH_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBP","TBP_CODPAR","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBQ","TBQ_USUARI","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBR","TBR_USUARI","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBV","TBV_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBX","TBX_MAT"   ,"X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TC5","TC5_CODMAT","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TC9","TC9_CODRES","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TCG","TCG_CODRES","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TCK","TCK_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TCM","TCM_RESPON","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TCO","TCO_CODRES","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBS","TBS_CODRES","X3_TAMANHO",nTAMQAA})
	aAdd(aSx3Alter,{"TBK","TBK_RESPON","X3_TAMANHO",nTAMQAA})
	 
	If lUpd
	   	aAdd(aSx3Alter,{"TDC","TDC_RESPON","X3_TAMANHO",25})
		aAdd(aSx3Alter,{"TDF","TDF_RESPON","X3_TAMANHO",25})
		aAdd(aSx3Alter,{"TDF","TDF_USUALT","X3_TAMANHO",25})	
    Endif
    //ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aHelp,{"TA0_RESPON",STR0427})//"Informe o código do responsável"
	aAdd(aHelp,{"TAM_RESPON",STR0428})//"Informe o responsável"
	aAdd(aHelp,{"TAR_CODFUN",STR0428})
	aAdd(aHelp,{"TCK_RESPON",STR0428})
	aAdd(aHelp,{"TCO_CODRES",STR0428})
	aAdd(aHelp,{"TCM_RESPON",STR0427})//"Informe o código do responsável."
Return
