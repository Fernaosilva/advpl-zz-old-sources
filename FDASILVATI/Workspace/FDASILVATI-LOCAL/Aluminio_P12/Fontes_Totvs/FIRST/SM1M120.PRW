#INCLUDE "SM1M120.ch"
#INCLUDE "protheus.CH"
#INCLUDE "SDIC.CH"
#define K_Incluir              3   //   Incluir
#define K_Alterar              4   //   Alterar
#define K_Excluir              5   //   Excluir

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM1M120   บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela Inicial do Bordero de Cobranca                        บฑฑ
ฑฑบ          ณ Icones --> Novo Bordero / Editar Bordero / Cancelar Borderoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM1M120()
Local oDlg, oBmp, oBold
Local nLin := 008
Local nCol := 045

DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD

DEFINE MSDIALOG oDlg FROM  015, 006 TO 299, 537 TITLE STR0001 PIXEL //"Bordero de Cobranca"

@ nLin, nCol TO nLin+105, nCol+50  LABEL STR0035 OF oDlg  PIXEL //'Novo'

oBmp:= TBitmap():New( nLin+2, nCol+5, 040, 100,;
  	   "NOTE", , .F., oDlg,;
    	 {||M120Manut(K_Incluir)},;
	     , ,;
    	 .t., , STR0002, ,; //"Novo Bordero"
	     , .T., , )


nCol += 70
@ nLin, nCol TO nLin+105, nCol+50  LABEL STR0036 OF oDlg  PIXEL //'Editar'

oBmp:= TBitmap():New( nLin+2, nCol+5, 040, 100,;
  	   "GERPROJ", , .F., oDlg,;
    	 {||M120Manut(K_Alterar)},;
	     , ,;
    	 .t., , STR0003, ,; //"Editar Bordero"
	     , .T., , )

nCol += 70
@ nLin, nCol TO nLin+105, nCol+50  LABEL STR0037 OF oDlg  PIXEL //'Excluir'

oBmp:= TBitmap():New( nLin+2, nCol+5, 040, 100,;
  	   "CANCEL", , .F., oDlg,;
    	 {||M120Manut(K_Excluir)},;
	     , ,;
    	 .t., , STR0004, ,; //"Excluir Bordero"
	     , .T., , )

@ 120, 085 SAY STR0005 FONT oBold OF oDlg COLOR CLR_HRED PIXEL  //"Clique no Icone Correspondente"

DEFINE SBUTTON FROM 125, 225 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM120Manut บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณManutencao do Bordero de Cobranca                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M120Manut(nOpc)
Local oDlg, nX
Local oWnd
Local nMode := VM_UPDATE
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aBtn
Local oFontAutor
Local oFont
Local lOk := .F.
Local lNumera := If(nOpc == K_Incluir, .T., .F.)
Local nY, cCampo, nPos
Local lRet := .T.
Local cSituAnt := "", cBcoAnt := "", cAgeAnt:= "", cCtaAnt := ""

Private oSayTot, oSay
Private bSay := {||STR0006+Alltrim(Transform(nTotal, "@E 999,999,999.99"))+" ***"} //" *** Total Bordero : "
Private nTotal := 0

Private oGetDados, aCols, aHeader
Private aRegSE1 := {}
Private aRegSEN := {}
Private aAntRegSE1 := {}
Private lVazio  := If(nOpc == K_Incluir, .T., .F.)

Private cNumBor := "", cBanco := "", cAgencia := "", cConta := "", cSituacao := "", cHistorico := ""
Private dCredito := dDataBase(), nTaxaDesc := 0, cNatureza := ""
Private nVlrCred := 0, lBaixaDup := .F., lGeraMovSE5 := .F.
Private lm120Exclui := (nOpc==K_Excluir)

dbSelectArea("SEN")

If nOpc == K_Alterar
	lRet := M120AltBord(aAntRegSE1, aRegSEN)
 	If ! lRet
 		Return
 	EndIf	
EndIf

If nOpc == K_Excluir
	lRet := M120ExcBord(aAntRegSE1, aRegSEN)
 	If ! lRet
 		Return
 	EndIf	
EndIf

aBtn := {}
If nOpc == K_Incluir .Or. nOpc == K_Alterar
	aAdd(aBtn, 	{"LBOK"   		,{||M1A120Incl(), nTotal:=M1A120ValTot(), M1A120Tot(oSayTot, bSay, nTotal)}		, STR0008, STR0007 }) //"Incluir"###"Inclui Titulo Individualmente"
	aAdd(aBtn, 	{"EXCLUIR" 		,{||M1A120Excl(), nTotal:=M1A120ValTot(), M1A120Tot(oSayTot, bSay, nTotal)}		, STR0010, STR0009 }) //"Excluir"###"Excluir Titulo do Bordero"
	aAdd(aBtn, 	{"SDURECALL" 	,{||M1A120Recall(), nTotal:=M1A120ValTot(), M1A120Tot(oSayTot, bSay, nTotal)}	, STR0012, STR0011 }) //"Recuperar"###"Recuperar Titulo do Bordero"
	aAdd(aBtn, 	{"RPMPERG"		,{||M1A120All(), nTotal:=M1A120ValTot(), M1A120Tot(oSayTot, bSay, nTotal)}		, STR0013, STR0016 }) //"Inclui Titulos Conforme Parametrizacao" //"Inc.Lote"
EndIf

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-017 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 000,-014 BOLD
//monta aheader para montar getdados
dbSelectArea("SE1")
aHeader := {}
	
For nx :=1 TO Fcount()

	cCampo := FieldName(nX)
      
	AADD(aHeader,{ 	FieldDic(cCampo,SD_FTITLE,"SE1"),;
					FieldDic(cCampo,SD_FFIELD,"SE1"),;
                   	FieldDic(cCampo,SD_FPICTURE,"SE1"),;
					FieldDic(cCampo,SD_FSIZE,"SE1"),;
					FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
                    FieldFunction(FieldDic(cCampo,SD_FVALID,"SE1"),nMode),;
					"",;
					FieldDic(cCampo,SD_FTYPE,"SE1"),;
					FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
					"",;
			 	    FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
	      	  		FieldDic(cCampo,SD_FINITPAD,"SE1"),;
	        		.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
					.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
					FieldFunction(FieldDic(cCampo,SD_FWHEN,"SE1"),nMode),;
	        		AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
			} )

Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz o calculo automatico de dimensoes de objetos     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize := MsAdvSize(,.F.,400)
aObjects := {} 

AAdd( aObjects, { 500, 200 , .T., .T. } )
AAdd( aObjects, { 050, 010 , .T., .T. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )


DEFINE MSDIALOG oDlg TITLE STR0014 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Inclusao de Bordero de Cobranca"

	@ aPosObj[2,1]+6, aPosObj[2,2]+aPosObj[2,4]/2 SAY oSayTot PROMPT Eval(bSay) SIZE 180,010 OF oDlg PIXEL COLOR CLR_HBLUE FONT oFontAutor
	
	If nOpc == K_Alterar .Or. nOpc == K_Excluir
		@ aPosObj[2,1]-7, 	(aPosObj[2,2]+aPosObj[2,4]/2)+110 SAY oSay PROMPT STR0015+SEN->EN_NUMBOR SIZE 080,010 OF oDlg PIXEL COLOR CLR_HRED FONT oFont //"Bordero No. - "
		@ aPosObj[2,1]-7, 	010 SAY oSay PROMPT STR0017+cBanco+" - "+Alltrim(Posicione("SA6",1,cBanco,"A6_NOME")) SIZE 180,010 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Banco - "
		@ aPosObj[2,1]+2, 	010 SAY oSay PROMPT STR0018+cAgencia+" / "+cConta SIZE 160,010 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Agencia/Conta - "
		@ aPosObj[2,1]+11, 010 SAY oSay PROMPT STR0019+cSituacao+" - "+Alltrim(Posicione("SEO",1,cSituacao,"EO_DESCSIT")) SIZE 190,010 OF oDlg PIXEL COLOR CLR_BLUE FONT oFont //"Situacao Cobranca - "
    EndIf

	oGetDados	:= MsGetDados():New( aPosObj[1,1],aPosObj[1,2],aPosObj[1,3]+If(nOpc==K_Incluir,0,-5),aPosObj[1,4]+5,aHeader,4,,,"M1A120LOk","M1A120TdOK",,,,,,,,"M1M12ODEL",)
//	oGetDados:oBrowse:Align := CONTROL_ALIGN_LEFT
	If nOpc == K_Incluir .And. lVazio 
		M120Car_Acols(lVazio)
	ElseIf nOpc == K_Alterar .Or. nOpc == K_Excluir
		For nX := 1 TO Len(aAntRegSE1)
			dbSelectArea("SE1")
			dbGoto(aAntRegSE1[nX])
			M120IncLin()
		Next
		nTotal:=M1A120ValTot()
		M1A120Tot(oSayTot, bSay, nTotal)
	EndIf	

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk:=.T.,Iif(M1A120TdOk(nOpc),oDlg:End(),lOk := .F.)},{||oDlg:End()},,aBtn)

If lOk .And. nOpc == K_Incluir

	lNumera := .T.
	
	BEGIN TRANSACTION
	
	For nX := 1 TO Len(oGetDados:Acols)
	
		If ! oGetDados:aCols[nX][Len(aHeader)+1]
			If lNumera
		   		M->EN_NUMBOR := GETSX8Num("SEN","EN_NUMBOR")
   	  			SEN->(ConfirmSX8())
   	  			cNumBor := M->EN_NUMBOR
   	  		EndIf
   	  		
   	  		dbSelectArea("SEN")
   		    SEN->(RecLock("SEN",.T.)) 
   		    SEN->EN_NUMBOR := M->EN_NUMBOR
            
   	  		For nY := 1 TO FCount()
   	  		   cCampo  	:= FieldName(nY)
   	  		   
   	  		   If cCampo == "EN_NUMBOR"
   	  		   	   Loop
   	  		   Else
   	  				cCampo := STRTRAN(cCampo, "EN_", "E1_")
   	  		   EndIf   
   	  		      
			   nPos 	:= aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})
   
			   If nPos > 0
			   		FieldPut(nY, oGetDados:aCols[nX][nPos])
			   EndIf
			   
				Next
			//apos gravar todos os campos grava invertendo en_situant == en_situaca
			SEN->EN_FILIAL := xFilial("SEN")
			SEN->EN_SITUANT := SEN->EN_SITUACA
			cBcoAnt	:= SEN->EN_BANCO
			cAgeAnt	:= SEN->EN_AGENCIA
			cCtaAnt:= SEN->EN_CONTA
			SEN->EN_SITUACA := cSituacao
			SEN->EN_BANCO 	:= cBanco
			SEN->EN_AGENCIA	:= cAgencia
			SEN->EN_CONTA	:= cConta
			SEN->EN_BCOANT 	:= cBcoAnt
			SEN->EN_AGEANT	:= cAgeAnt
			SEN->EN_CTAANT	:= cCtaAnt
			SEN->EN_DATABOR := dDataBase()
            SEN->EN_CART    := "1"  //Contas a Receber

   		   	MsUnLock()
   		   				
			dbSelectArea("SE1")
			dbGoto(aRegSE1[nX])
			RecLock("SE1", .F.)
			SE1->E1_NUMBOR 	:= M->EN_NUMBOR
			SE1->E1_DATABOR	:= dDataBase()
			SE1->E1_SITUACA	:= cSituacao
			SE1->E1_BANCO	:= cBanco
			SE1->E1_AGENCIA	:= cAgencia
			SE1->E1_CONTA	:= cConta
			SE1->E1_MARCA	:= ""
			
			If lBaixaDup
				SE1->E1_SALDO	:= SE1->E1_SALDO - SE1->E1_VALOR
			EndIf

		    SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
			MsUnLock()
        			
			If lBaixaDup
				RecLock("SE5",.T.)
				SE5->E5_FILIAL		:= xFilial("SE5")
				SE5->E5_DATA   	:= dDataBase()
				SE5->E5_CODCAT		:= SE1->E1_CODCAT
				SE5->E5_BANCO		:= cBanco
				SE5->E5_AGENCIA	:= cAgencia
				SE5->E5_CONTA		:= cConta
				SE5->E5_RECPAG		:= "R"
				SE5->E5_NUM			:= SE1->E1_NUM
				SE5->E5_PARCELA 	:= SE1->E1_PARCELA
				SE5->E5_TIPO		:= SE1->E1_TIPO
				SE5->E5_PESSOA		:= SE1->E1_PESSOA
				SE5->E5_HISTORI 	:= STR0020+Alltrim(cHistorico)+")" //"Bordero ("
				SE5->E5_VALPAG		:= Round(xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase(),3),2)
				SE5->E5_DTDIGIT	:= dDataBase()
				SE5->E5_SERIE		:= SE1->E1_SERIE
				SE5->E5_MOVBCO		:= "2"
				SE5->E5_FILORIG	:= SE1->E1_FILORIG
				SE5->E5_FLUXO		:= "1" //"Sim"
				SE5->E5_DTCRED   	:= dDataBase()
				MsUnlock()
			EndIf
			
        Else
        
        	dbSelectArea("SE1")
			dbGoto(aRegSE1[nX])
			RecLock("SE1", .F.)
			SE1->E1_MARCA := ""
			MsUnLock()
        
        EndIf
        
	Next
	
	If lGeraMovSE5

		RecLock("SE5",.T.)
		SE5->E5_FILIAL 	:= xFilial("SE5")
		SE5->E5_BANCO		:= cBanco
		SE5->E5_AGENCIA	:= cAgencia
		SE5->E5_CONTA		:= cConta
		SE5->E5_NUM			:= cNumBor
		SE5->E5_PARCELA 	:= "BD"
		SE5->E5_DATA		:= dCredito
		SE5->E5_HISTORI	:= STR0020+Alltrim(cHistorico)+")" //"Bordero ("
		SE5->E5_RECPAG		:= "R"
		SE5->E5_VALPAG		:= Round(NoRound(xMoeda(nVlrCred,1/*nMOeda*/,1,dCredito,3),3),2)
		SE5->E5_DTDIGIT	:= dDataBase()
		SE5->E5_CODCAT		:= cNatureza
		SE5->E5_MOVBCO		:= "1"
		SE5->E5_FILORIG	:= cFilAnt
		SE5->E5_FLUXO		:= "1" //"Sim"
		SE5->E5_DTCRED  	:= dCredito
		MsUnlock()
		SmAtuSalBco(cBanco, cAgencia, cConta, dCredito, nVlrCred, "+")

	Endif

	END TRANSACTION
	
	Aviso(STR0021+cNumBor,STR0022 ,{"Ok"}) //"Atencao   ---   Bordero No. "###"** Confirmado a Inclusao do Bordero **"
	
ElseIf lOk .And. nOpc == K_Alterar
	//bloco para gravacao da edicao do bordero
	BEGIN TRANSACTION
	
	For nX := 1 TO Len(oGetDados:Acols)
	
		If ! oGetDados:aCols[nX][Len(aHeader)+1]
	   	  	dbSelectArea("SEN")
	   	  	If nX <= Len(aRegSEN)
	   	  		dbGoto(aRegSEN[nX])
		   		SEN->(RecLock("SEN",.F.)) 
		   	Else
		   		SEN->(RecLock("SEN",.F.)) 
            EndIf
            
	   		SEN->EN_NUMBOR := cNumBor
	            
	   	  	For nY := 1 TO FCount()
	   	  		   cCampo  	:= FieldName(nY)
	   	  		   
	   	  		   If cCampo == "EN_NUMBOR"
	   	  		   	   Loop
	   	  		   Else
	   	  				cCampo := STRTRAN(cCampo, "EN_", "E1_")
	   	  		   EndIf   
	   	  		      
			   nPos 	:= aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})
	   
			   If nPos > 0
			   		FieldPut(nY, oGetDados:aCols[nX][nPos])
			   EndIf
			   
			Next
			
			//apos gravar todos os campos grava invertendo en_situant == en_situaca
			SEN->EN_SITUANT := SEN->EN_SITUACA
			SEN->EN_SITUACA := cSituacao
			SEN->EN_DATABOR := dDataBase()
	        SEN->EN_CART    := "1"  //Contas a Receber
	   		MsUnLock()
	   		   				
			dbSelectArea("SE1")
			dbGoto(aRegSE1[nX])
			RecLock("SE1", .F.)
			SE1->E1_NUMBOR 	:= M->EN_NUMBOR
			SE1->E1_DATABOR	:= dDataBase()
			SE1->E1_SITUACA	:= cSituacao
			SE1->E1_BANCO	:= cBanco
			SE1->E1_AGENCIA	:= cAgencia
			SE1->E1_CONTA	:= cConta
			SE1->E1_MARCA	:= ""
	   		MsUnLock()
	   		
	  Else
	        //quando acols for deletado
			dbSelectArea("SEN")
	   	    If nX <= Len(aRegSEN)
	   	  		dbGoto(aRegSEN[nX])
		   		SEN->(RecLock("SEN",.F.)) 
		   		cSituAnt:= SEN->EN_SITUANT
				cBcoAnt	:= SEN->EN_BCOANT
				cAgeAnt	:= SEN->EN_AGEANT
				cCtaAnt:= SEN->EN_CTAANT
		   		SEN->(dbDelete())
		   		
		   		dbSelectArea("SE1")
				dbGoto(aRegSE1[nX])
				RecLock("SE1", .F.)
				SE1->E1_NUMBOR 	:= ""
				SE1->E1_DATABOR	:= Ctod("  /  /  ")
				SE1->E1_SITUACA	:= cSituAnt
				SE1->E1_BANCO	:= cBcoAnt
				SE1->E1_AGENCIA	:= cAgeAnt
				SE1->E1_CONTA	:= cCtaAnt
				SE1->E1_MARCA	:= ""
		   		MsUnLock()
	        
	        Else
	            //somente limpar a marca para ficar disponivel para outro bordero
	        	dbSelectArea("SE1")
				dbGoto(aRegSE1[nX])
				RecLock("SE1", .F.)
				SE1->E1_MARCA	:= ""
		   		MsUnLock()
		   		
            EndIf
   		
	  EndIf
	   		   	
	Next		
	END TRANSACTION
	
ElseIf lOk .And. nOpc == K_Excluir
//bloco para gravacao exclusao do bordero
	BEGIN TRANSACTION
	
	For nX := 1 TO Len(oGetDados:Acols)
	
		If ! oGetDados:aCols[nX][Len(aHeader)+1]
			dbSelectArea("SEN")
   	  	dbGoto(aRegSEN[nX])
	   	SEN->(RecLock("SEN",.F.)) 
	   	cSituAnt:= SEN->EN_SITUANT
			cBcoAnt	:= SEN->EN_BCOANT
			cAgeAnt	:= SEN->EN_AGEANT
			cCtaAnt:= SEN->EN_CTAANT
	   	SEN->(dbDelete())
	   		
	   	dbSelectArea("SE1")
			dbGoto(aRegSE1[nX])
			RecLock("SE1", .F.)
			SE1->E1_NUMBOR 	:= ""
			SE1->E1_DATABOR	:= Ctod("  /  /  ")
			SE1->E1_SITUACA	:= cSituAnt
			SE1->E1_BANCO	:= cBcoAnt
			SE1->E1_AGENCIA	:= cAgeAnt
			SE1->E1_CONTA	:= cCtaAnt
			SE1->E1_MARCA	:= ""
	   	MsUnLock()
	  EndIf
	   		   	
	Next		
	

	If lGeraMovSE5
	
	   	dbSelectArea("SE5")
	   	dbSetOrder(2)
        If dbSeek(xFilial("SE5")+cBanco+cAgencia+cConta+cNumBor+"BD")
            //atualiza saldo bancario e excluir a baixa em se5
			SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "-")
			RecLock("SE5",.F.,.T.)
			dbDelete()
			MsUnlock()
        
        EndIf
        
	
	EndIf
	
	END TRANSACTION

Else  //Qdo abandonar tirar a marca do SE1

	For nX := 1 To Len(aRegSE1)
		dbSelectArea("SE1")
		dbGoto(aRegSE1[nX])
		RecLock("SE1", .F.)
		SE1->E1_MARCA := ""
		MsUnLock()
	Next	
        
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120LOk บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ 															  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M1A120LOk
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120TdOKบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina disparada na confirmacao do bordero - Cria Pergunte  บฑฑ
ฑฑบ          ณe valida banco/agencia/conta/situacao de cobranca           บฑฑ
ฑฑบ          ณObservacao: Quando bordero desconto-cria segundo pergunte   บฑฑ
ฑฑบ          ณ            solicitando data cred/taxa/nat./valor/se baixa  บฑฑ
ฑฑบ          ณ            duplicata                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1A120TdOK(nOpc)
Local lRet := .F.
Local cAlias := Alias()
Local cPerg  := "M120BD"
Local cPerg1 := "M120DS"
Local nAltExc := 0

dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(cPerg)
	M1M120Bord()
EndIf

If !dbSeek(cPerg1)
	M1M120Desc()
EndIf

If nOpc == K_Incluir
	
	While ! lRet
	  
		lRet := Pergunte(cPerg, .T.) 
		
		If ! lRet
			Exit
		Else   //validar banco/agencia/conta/situacao
			cBanco := mv_par01
			cAgencia := mv_par02
			cConta  := mv_par03
			cSituacao := mv_par04
			SA6->(dbSetOrder(1))
			lRet := SA6->(dbSeek(xFilial("SA6")+mv_par01+mv_par02+mv_par03))
			If !lRet
				MsgStop(STR0023) //"Banco Invalido"
			Else
				SEO->(dbSetOrder(1))
				lRet := SEO->(dbSeek(xFilial("SEO")+mv_par04) .And. EO_TPBORD=="1") 
				
			    If !lRet
			    	MsgStop(STR0024) //"Situacao Invalida"
			    Else
			    	cHistorico := SEO->EO_DESCSIT
			    	lGeraMovSE5 := (SEO->EO_DESCONT == "1")
			    EndIf
			EndIF
		EndIf	
	End
	
	If lRet .And. lGeraMovSE5   // Se for bordero descontado
	
		lRet := .F.
		dbSelectArea("SX1")
		If dbSeek(cPerg1+"04")
		    RecLock("SX1", .F.)
			sx1->x1_cnt01 := "0"	
			MsUnLock()
		EndIf
	
		While ! lRet
		  
			lRet := Pergunte(cPerg1, .T.)   // segundo pergunte

			If ! lRet
				Exit
			Else   //validar data de credito/natureza/vlr.credito
				dCredito 	:= mv_par01
				nTaxaDesc 	:= mv_par02
				cNatureza 	:= mv_par03
				nVlrCred	:= mv_par04
				lBaixaDup 	:= (mv_par05 == 1)
				SED->(dbSetOrder(1))
				lRet := SED->(dbSeek(xFilial("SED")+mv_par03))
				If !lRet
					MsgStop(STR0025) //"Natureza Invalida"
				Else
					lRet := (mv_par01 >= dDataBase())
				    If !lRet
				    	MsgStop(STR0026) //"Data de credito inferior a data base do sistema"
				    Else
						lRet := (mv_par04 > 0)
						If !lRet
				    		MsgStop(STR0027) //"Valor do credito deve ser positivo"
				    	EndIf
				    EndIf
				EndIF
			EndIf	
		End
	EndIf

Else

    nAltExc := Aviso(STR0028,STR0029+If(nOpc==K_Excluir,STR0030,STR0031)+STR0032+cNumBor+" ?" ,{STR0033,STR0034}) //"Atencao"###"Confirma a "###"Exclusao"###"Alteracao"###" do Bordero "###"Confirma"###"Abandona"
    If nAltExc == 1
    	lRet := .T.
    EndIf	

EndIf
		
dbSelectArea(cAlias)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1M12ODEL บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณQuando exclui via tecla <DEL> calcula e exibe total         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M1M12ODEL
nTotal:=M1A120ValTot()
M1A120Tot(oSayTot, bSay, nTotal)
Return(If(lm120Exclui,.F.,.T.))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120InclบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta Padrao para inclusao de apenas um titulo no borderoบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function M1A120Incl()
Local lRet := .F.

If ConPad1(,,,"SE1")
    If SE1->(!Eof())
        dbSelectArea("SE1")
        If RecLock("SE1", .F.)
			SE1->E1_MARCA := GetMark(,"SE1","E1_MARCA")
			MsUnLock()
			M120IncLin()
		EndIf	
	EndIf
EndIf	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM120IncLinบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui registro na grade do bordero                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M120IncLin()

dbSelectArea("SE1")

If lVazio
	lVazio := .F.
Else
	aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
EndIf

M120Car_Acols(lVazio)

aAdd(aRegSE1, SE1->(RECNO()) )
oGetDados:nMax := Len(aRegSE1)
oGetDados:refresh()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120ExclบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExcluir registro da grade do bordero                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1A120Excl()

If Len(oGetDados:aCols) > 0
	oGetDados:aCols[oGetDados:nAt][Len(aHeader)+1] := .T.
	oGetDados:refresh()
EndIf

Return                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120RecallบAutor  ณPaulo Carnelossi   บ Data ณ  16/04/04  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณRecupera registros deletados da grade do bordero            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function M1A120Recall()

If Len(oGetDados:aCols) > 0
	oGetDados:aCols[oGetDados:nAt][Len(aHeader)+1] := .F.
	oGetDados:refresh()
EndIf

Return                            
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1M120LoteบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria Pergunte para inclusao de varios titulos no bordero   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1M120Lote()
Local aPerg := {}
Local cPerg := "M120LT"
//                       PORTUGUES      ESPANHOL        INGLES                                                
Aadd(aPerg, {cPerg,"01","Venc.Real de"	,"Venc.Real de"	,"Venc.Real de"	,"mv_ch1","D",8,0,1,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"02","Venc.Real Ate"	,"Venc.Real Ate","Venc.Real Ate","mv_ch2","D",8,0,1,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Moeda"			,"Moeda"		,"Moeda"		,"mv_ch3","N",1,0,1,"C"," ","mv_par03","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
Aadd(aPerg, {cPerg,"04","Emissao de"	,"Emissao de"	,"Emissao de"	,"mv_ch4","D",8,0,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"05","Emissao Ate"	,"Emissao Ate"	,"Emissao Ate"	,"mv_ch5","D",8,0,1,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"06","Cliente de"	,"Cliente de"	,"Cliente de"	,"mv_ch6","C",6,0,1,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg, {cPerg,"07","Cliente Ate"	,"Cliente Ate"	,"Cliente Ate"	,"mv_ch7","C",6,0,1,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg, {cPerg,"08","Serie de"		,"Serie de"		,"Serie de"		,"mv_ch8","C",3,0,1,"G"," ","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"09","Serie Ate"		,"Serie Ate"	,"Serie Ate"	,"mv_ch9","C",3,0,1,"G"," ","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"10","Titulo de"		,"Titulo de"	,"Titulo de"	,"mv_cha","C",6,0,1,"G"," ","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"11","Titulo Ate"	,"Titulo Ate"	,"Titulo Ate"	,"mv_chb","C",6,0,1,"G"," ","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",""})
CreateSX1(aPerg)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120All บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPergunte para selecionar diversos titulos do contas a       บฑฑ
ฑฑบ          ณreceber e processo para inclusao no bordero                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function M1A120All()
Local cAlias := Alias()
Local cPerg  := "M120LT"
dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(cPerg)
	M1M120Lote()
EndIf

If Pergunte(cPerg, .T.) 
	dbSelectArea("SE1")
    dbSetOrder(5)
    
    dbSeek(xFilial("SE1")+DTOS(mv_par04), .T.)
    
    While ! Eof() .And. DTOS(E1_EMISSAO) <= DTOS(mv_par05) .And. SE1->E1_FILIAL == xFilial("SE1")
    
		If Empty(E1_NUMBOR) .And. E1_SITUACA $ " 0"  .And. ;
		    Empty(E1_MARCA) .And. ;
		    E1_VENCREA >= mv_par01 .And. E1_VENCREA <= mv_par02 .And. ;
		    Val(E1_MOEDA) == mv_par03 .And. ;
		    E1_PESSOA >= mv_par06 .And. E1_PESSOA <= mv_par07 .And. ;
		    E1_SERIE >= mv_par08 .And. E1_SERIE <= mv_par09 .And. ;
		    E1_NUM >= mv_par10 .And. E1_NUM <= mv_par11 .And. ;
		    E1_VALOR == E1_SALDO
		    
		    dbSelectArea("SE1")
	        If RecLock("SE1", .F.)
				SE1->E1_MARCA := GetMark(,"SE1","E1_MARCA")
				MsUnLock()
				M120IncLin()
			EndIf	
			
   		EndIf
	
		dbSkip()

	End	
    
	dbSelectArea("SE1")
	dbSetOrder(1)
	
EndIf

dbSelectArea(cAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120Tot บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibir total do bordero                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function M1A120Tot(oSayTot, bSay, nTotal)
 	oSayTot:cCaption := Eval(bSay)
 	oSayTot:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1A120ValTotบAutor ณPaulo Carnelossi   บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula total do Bordero                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1A120ValTot()
Local nY, nPos
Local nTotal := 0
nPos 	:= aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="E1_VALOR"})

For nY := 1 TO LEN(oGetDados:Acols)
	If ! oGetDados:aCols[nY][Len(aHeader)+1]
		nTotal += oGetDados:aCols[nY][nPos] 
    EndIf
Next

Return nTotal


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1M120BordบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria Pergunte com parametros banco agencia conta           บฑฑ
ฑฑบ          ณ e situacao na Confirmacao do Bordero						  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1M120Bord()
Local aPerg := {}
Local cPerg := "M120BD"
//                       PORTUGUES      	ESPANHOL        	INGLES                                                
Aadd(aPerg, {cPerg,"01","Banco"				,"Banco"			,"Banco"			,"mv_ch1","C",3,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"})
Aadd(aPerg, {cPerg,"02","Agencia"			,"Agencia"			,"Agencia"			,"mv_ch2","C",5,0,1,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Conta"				,"Conta"			,"Conta"			,"mv_ch3","C",10,0,1,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"04","Situacao"			,"Situacao"			,"Situacao"			,"mv_ch4","C",1,0,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SIT"})

CreateSX1(aPerg)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณM120Car_AcolsบAutor  ณPaulo Carnelossi  บ Data ณ  16/04/04  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega Acols para o SE1 posicionado ou vazio qdo novo     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M120Car_Acols(lVazio)
Local cAlias := ALIAS()
Local nRecno := SE1->(Recno())
Local nY, cCampo, nPos

dbSelectArea("SE1")

If lVazio
	aAdd(oGetDados:aCols,Array(Len(aHeader)+1))
	dbGoBottom()
	dbSkip() //para posicionar em Eof()
EndIf	

For nY := 1 TO Fcount()

   cCampo  	:= FieldName(nY)
   nPos 	:= aScan(oGetDados:aHeader,{|x|Alltrim(x[2])==cCampo})

   If nPos > 0
	   oGetDados:aCols[Len(oGetDados:aCols)][nPos] := FieldGet(nY)
   EndIf
   
Next	

oGetDados:aCols[Len(oGetDados:aCols)][Len(aHeader)+1] := .F.

If lVazio
	oGetDados:nMax := 1
	oGetDados:refresh()
EndIf

dbSelectArea("SE1")
dbGoto(nRecno)

dbSelectArea(cAlias)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1M120DescบAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria Pergunte Qdo Situacao do Bordero = Desconto (2/7)     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1M120Desc()
Local aPerg := {}
Local cPerg := "M120DS"
//                       PORTUGUES      	ESPANHOL        	INGLES                                                
Aadd(aPerg, {cPerg,"01","Data Credito"		,"Data Credito"		,"Data Credito"		,"mv_ch1","D",8,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"02","Taxa Desconto"		,"Taxa Desconto"	,"Taxa Desconto"	,"mv_ch2","N",5,2,1,"G","(mv_par04:=nTotal*(1-(mv_par02/100)),.T.)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Natureza"			,"Natureza"			,"Natureza"			,"mv_ch3","C",10,0,1,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SED"})
Aadd(aPerg, {cPerg,"04","Valor Credito"		,"Valor Credito"	,"Valor Credito"	,"mv_ch4","N",17,2,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"05","Baixar Tit.Desc."	,"Baixar Tit.Desc."	,"Baixar Tit.Desc."	,"mv_ch5","N",1,0,1,"C"," ","mv_par05","0=Nao","0=No","0=No","","","1=Sim","1=Si","1=Yes","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)

Return

Static Function M120AltBord(aAntRegSE1, aRegSEN)
Local lRet := .F.
Local cAlias := Alias()
Local nRegSEN := 0
Local cPerg := "M120NB"

dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(cPerg)
	M1M120Num()
EndIf


While ! lRet
  
	lRet := Pergunte(cPerg, .T.) 
	
	If ! lRet
		Exit
	Else
		SEN->(dbSetOrder(3))
		lRet := SEN->(dbSeek(xFilial("SEN")+mv_par01))
		If !lRet
			MsgStop(STR0038) //"Bordero nao Encontrado"
		Else
			nRegSEN 	:= SEN->(Recno())
			cNumBor     := SEN->EN_NUMBOR
			cBanco 		:= SEN->EN_BANCO
			cAgencia 	:= SEN->EN_AGENCIA
			cConta  	:= SEN->EN_CONTA
			cSituacao	:= SEN->EN_SITUACA
			
			SEO->(dbSetOrder(1))
			lRet := SEO->(dbSeek(xFilial("SEO")+SEN->EN_SITUACA) .And. EO_DESCONT != "1") 
			
		    If !lRet
	 			MsgStop(STR0039) //"Bordero descontado nao pode ser editado"
		    EndIf
		    
		EndIF
	EndIf	
End

If lRet
	M120CargaSE1(aAntRegSE1, @lRet, aRegSEN)
EndIf

SEN->(dbSetOrder(1))
SEN->(dbGoto(nRegSEN))
 
dbSelectArea(cAlias)

Return lRet


Static Function M120ExcBord(aAntRegSE1, aRegSEN)
Local lRet := .F.
Local cAlias := Alias()
Local nRegSEN := 0
Local cPerg := "M120NB"

dbSelectArea("SX1")
dbSetOrder(1)
If !dbSeek(cPerg)
	M1M120Num()
EndIf


While ! lRet
  
	lRet := Pergunte(cPerg, .T.) 
	
	If ! lRet
		Exit
	Else
		SEN->(dbSetOrder(3))
		lRet := SEN->(dbSeek(xFilial("SEN")+mv_par01))
		If !lRet
			MsgStop(STR0038) //"Bordero nao Encontrado"
		Else
			nRegSEN 	:= SEN->(Recno())
			cNumBor     := SEN->EN_NUMBOR
			cBanco 		:= SEN->EN_BANCO
			cAgencia 	:= SEN->EN_AGENCIA
			cConta  	:= SEN->EN_CONTA
			cSituacao	:= SEN->EN_SITUACA
		
			SEO->(dbSetOrder(1))
			lRet := SEO->(dbSeek(xFilial("SEO")+SEN->EN_SITUACA))
		
			If lRet
				cHistorico := SEO->EO_DESCSIT
			    lGeraMovSE5 := (SEO->EO_DESCONT == "1")
            EndIf
            
		EndIF
	EndIf	
End

If lRet
	M120CargaSE1(aAntRegSE1, @lRet, aRegSEN)
EndIf

SEN->(dbSetOrder(1))
SEN->(dbGoto(nRegSEN))

dbSelectArea(cAlias)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณM120CargaSE1 บAutor  ณPaulo Carnelossi  บ Data ณ 16/04/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega array aAntRegSE1 (alteracao / exclusao)            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M120CargaSE1(aAntRegSE1, lRet, aRegSEN)
dbSelectArea("SEN")

While SEN->(! Eof() .And. EN_NUMBOR == mv_par01)  .And. SEN->EN_FILIAL == xFilial("SEN")

	If SEN->(EN_TRANSF == "1")
		MsgStop(STR0040+SEN->(EN_NUM)+STR0041) //"Bordero com o titulo "###" ja enviado para banco"
		lRet := .F.
		Exit
	EndIf
	
	dbSelectArea("SE1")
    dbSetOrder(1)
    If SE1->(dbSeek(SEN->(xFilial("SE1")+EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE)))
        	If ! Empty(SE1->E1_IDCNAB)
        		MsgStop(STR0040+SEN->(EN_NUM)+STR0041) //"Bordero com o titulo "###" ja enviado para banco"
				lRet := .F.
				Exit
			Else
				aAdd(aAntRegSE1, SE1->(Recno()))
				aAdd(aRegSEN, SEN->(Recno()))
			EndIf
    EndIf
    
	dbSelectArea("SEN")
	SEN->(dbSkip())
	
End   

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1M120Num บAutor  ณPaulo Carnelossi    บ Data ณ  16/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria Pergunte Numero do Bordero ? (Alteracao/Exclusao)     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1M120Num()
Local aPerg := {}
Local cPerg := "M120NB"
//                       PORTUGUES      	ESPANHOL        	INGLES                                                
Aadd(aPerg, {cPerg,"01","Numero Bordero"	,"Numero Bordero"	,"Numero Bordero"		,"mv_ch1","C",6,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SEN"})

CreateSX1(aPerg)

Return
