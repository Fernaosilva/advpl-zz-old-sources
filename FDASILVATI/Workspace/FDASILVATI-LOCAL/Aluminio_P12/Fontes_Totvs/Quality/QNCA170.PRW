#Include "PROTHEUS.CH"
#INCLUDE "QNCA170.CH"
#INCLUDE "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCA170  ³ Autor ³ Leandro 				³ Data ³ 27/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Permissoes Entre Etapas  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()

Local aRotina := {{STR0001, "AxPesqui"	, 0, 1,,.F.},;	//"Pesquisar"
				 {STR0002, "QNCA170ATU"	, 0, 2 },;	    //"Visualizar"
				 {STR0003, "QNCA170ATU"	, 0, 3 },;	    //"Incluir"
				 {STR0004, "QNCA170ATU"	, 0, 4, 82 },;	//"Alterar"
				 {STR0005, "QNCA170ATU"	, 0, 5, 3 }} 	//"Excluir"

Return aRotina

Function QNCA170()
PRIVATE cCadastro := STR0006//"Cadastro de Permissoes entre Etapas"
PRIVATE aRotina   := MenuDef()

If !QNCHECK()
	Return(NIL)
Endif	

DbSelectArea("QUS")
DbSetOrder(1)

mBrowse( 6, 1,22,75,"QUS")

DbSelectArea("QUS")
Set Filter To
DbSetOrder(1)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCA170ATU³ Autor ³ Leandro				³ Data ³27/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do cadastro de Tipos de Documentos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCA170ATU(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCA170ATU                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNCA170ATU(cAlias,nReg,nOpc)
Local oDlg
Local bCampo 	:= { |nCPO| Field(nCPO) }
Local nI     	:= 0
Local aTela  	:= {}
Local aGets  	:= {}
Local lOk    	:= .F.
Local cChv   	:= 0

AjustaSXB()
AjustaSX3()
AjustaSX7()

DbSelectArea("QUS")
DbSetOrder(1)

If nOpc == 3 
   For nI := 1 To FCount()
       cCampo := Eval( bCampo, nI )
       lInit  := .F.
        	
       If ExistIni( cCampo )
          lInit := .T.
          M->&( cCampo ) := InitPad( SX3->X3_RELACAO )
	      If ValType( M->&(cCampo) ) = "C"
             M->&( cCampo ) := PADR(M->&(cCampo),SX3->X3_TAMANHO )
          EndIf
          If M->&(cCampo) == Nil
             lInit := .F.
          EndIf
       EndIf
       If !lInit
          M->&( cCampo ) := FieldGet( nI )
          If ValType( M->&( cCampo ) ) = "C"
             M->&( cCampo ) := Space( Len( M->&(cCampo) ) )
          ElseIf ValType( M->&( cCampo ) ) = "N"
             M->&( cCampo ) := 0
          ElseIf ValType( M->&( cCampo ) ) = "D"
             M->&( cCampo ) := CtoD( "  /  /  " )
          ElseIf ValType( M->&( cCampo ) ) = "L"
             M->&( cCampo ) := .f.
          EndIf   

   	      If "QUS_ETPSEQ" $ (Eval(bCampo,nI))
		    cChv := GetSx8Num("QUS","QUS_ETPSEQ")
		    While MsSeek(xFilial("QUS")+cChv,.F.) .and. cChv < REPLICATE("z",Len(QUS->QUS_ETPSEQ))
			    cChv:= GetSx8Num("QUS","QUS_ETPSEQ")			    
		    EndDo
			M->&(cCampo) := cChv
		   Endif                                                                    
       EndIf
   Next nI
	M->QUS_FILIAL:= xFilial("QUS") 
Else
   For nI := 1 To FCount()
       M->&(Eval(bCampo,nI)) := FieldGet( nI )
   Next nI
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro)	FROM 030,000 TO 220,610 OF oMainWnd PIXEL
EnChoice("QUS",nReg,nOpc,,,,,{15,2,090,300},,)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk := If(Obrigatorio(aGets,aTela),oDlg:End(),.F.)},	{||lOk := .F.,oDlg:End()})CENTERED

If (!lOk) .Or. nOpc == 2
	If nOpc == 3
		RollBackSX8()
	EndIF
	Return NIL
Endif
	
If nOpc == 5
	RecLock("QUS", .F.)
	dbDelete()
	MsUnLock()
	dbSkip()
Else
	If nOpc == 3
		If QNC170Valid()
			RecLock( "QUS", .T. )
		Else
			Return NIL
		Endif	
	Else
		RecLock( "QUS", .F. )
	EndIf
	For nI := 1 TO FCount()
		FieldPut(nI,M->&(Eval(bCampo,nI)))
	Next nI
	MsUnlock()                  
	FKCOMMIT()
	ConfirmSX8()
Endif	

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNC170Valid ³ Autor ³ Leandro              ³ Data ³27/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia da etapa ja cadastradas.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A170Valid                                            	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNC170Valid()
Local lRetorno  := .T.
Local aArea 	:= GetArea()

dbSelectArea("QUS")
dbSetOrder(1)
dbSeek( xFilial("QUS")+M->QUS_ETPSEQ+M->QUS_ETPATU)

If Empty(M->QUS_ETPSEQ)
	MSGAlert(STR0007)//"Sequencia nao foi preenchida."
	lRetorno := .F.
Else	
	If Empty(M->QUS_ETPATU) 
		MSGAlert(STR0008)//"Campo Etapa Atual nao foi preenchido."
		lRetorno := .F.
	Else
		If M->QUS_REJPL == "2"                              
			If Empty(M->QUS_ETPPRX)
				MSGAlert(STR0010)//"Campo Etapa Back nao foi preenchido."
				lRetorno := .F.    	
            Endif
        Else
        	If Found() 
				MSGAlert(STR0009)//"Tipo de Acao ja cadastrado."
				lRetorno := .F.
			EndIf
		Endif
	Endif	
Endif

RestaRea(aArea)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AjustaSX3 ³ Autor ³ Leandro               ³Data  ³ 18/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta campos da QUS									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QNCA170													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()
Local aArea	:= GetArea()

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_FILIAL")       
	If SX3->X3_USADO <> "€€€€€€€€€€€€€€€"
		Reclock("SX3",.F.)
		SX3->X3_USADO:= "€€€€€€€€€€€€€€€"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_DESETA")       
	If SX3->X3_RELACAO <> "IF(!INCLUI,Posicione('QID',1,xFilial('QUS')+QUS->QUS_ETPATU,'QID_DESCTP'),'')"
		Reclock("SX3",.F.)
		SX3->X3_RELACAO := "IF(!INCLUI,Posicione('QID',1,xFilial('QUS')+QUS->QUS_ETPATU,'QID_DESCTP'),'')"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_DESPRX")
	If SX3->X3_RELACAO <> "IF(!INCLUI,Posicione('QID',1,xFilial('QUS')+QUS->QUS_ETPPRX,'QID_DESCTP'),'')"
		Reclock("SX3",.F.)
 		SX3->X3_RELACAO := "IF(!INCLUI,Posicione('QID',1,xFilial('QUS')+QUS->QUS_ETPPRX,'QID_DESCTP'),'')"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_DESETA")
	If SX3->X3_TITULO <> "Desc. Etapa"
		Reclock("SX3",.F.)	
		SX3->X3_TITULO := "Desc. Etapa"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_ETPPRX")
	If SX3->X3_TITULO <> "Voltar Etp."
		Reclock("SX3",.F.)	
		SX3->X3_TITULO := "Voltar Etp."
		MsUnLock()	
	Endif			
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_DESPRX")
	If SX3->X3_TITULO <> "Desc. etapa"
		Reclock("SX3",.F.)	
		SX3->X3_TITULO := "Desc. etapa"
		MsUnLock()	
	Endif			
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_ETPSEQ")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_WHEN := "INCLUI"
		MsUnLock()	
	Endif
	If SX3->X3_VALID <> 'ExistChav("QUS",M->QUS_ETPSEQ)'
		Reclock("SX3",.F.)	
		SX3->X3_VALID   :=  'ExistChav("QUS",M->QUS_ETPSEQ)'
		SX3->X3_VLDUSER :=  'NaoVazio()'
		MsUnLock()	
	Endif
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_ETPATU")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_F3 := "INCLUI" 
		MsUnLock()	
	Endif			

	If SX3->X3_F3 <> "QXF1"
		Reclock("SX3",.F.)	
		SX3->X3_F3 := "QXF1" 
		MsUnLock()	
	Endif			
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_ETPPRX")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_WHEN := "INCLUI"
		MsUnLock()	
	Endif			

	If SX3->X3_F3 <> "QXF1"
		Reclock("SX3",.F.)	
		SX3->X3_F3 := "QXF1" 
		MsUnLock()	
	Endif				
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_REJPL")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_WHEN := "INCLUI"
		MsUnLock()	
	Endif			
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUS_GRAGR")
	If SX3->X3_F3 <> "QUO3"
		Reclock("SX3",.F.)	
		SX3->X3_F3 := "QUO3"
		MsUnLock()	
	Endif			
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QUS_ETPATU")
	RecLock("SX3",.F.)            
	SX3->X3_TRIGGER := 'S' 
	MsUnlock()                                      
EndIF   	    	

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QUS_ETPPRX")
	RecLock("SX3",.F.)            
	SX3->X3_TRIGGER := 'S' 
	MsUnlock()                                      
EndIF   	    	

RestArea(aArea)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCATUSXB ³ Autor ³ Leandro S Sabino      ³ Data ³19/11/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criacao de pergunta especifica					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aSXB   := {}
Local aEstrut:= {}
Local aArea	 := GetArea()
Local i      := 0
Local j      := 0

aEstrut:= { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"} 

dbSelectArea("SXB")
dbSetOrder(1)
IF dbSeek("QXF   502")
	RecLock("SXB",.F.)
	SXB->XB_CONTEM	:= "QID->QID_DESCTP"
	MsUnlock()
EndIf

aSXB := {}

aadd(aSXB,{"QUO3  ",;   //Alias
	"1",;	    		//Tipo
	"01",;		   		//Sequencia
	"DB",;				//Coluna
	"Grupo de etapas",;	//Descricao portugues
	"",;       			//Descricao espanhol
	"",;       			//Descricao ingles
	"QUO",; 			//Contem 
	""})                //WContem

aadd(aSXB,{"QUO3  ",;  	//Alias
	"2",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Filial+Grupo",;    //Descricao portugues
	"Filial+Grupo",; 	//Descricao espanhol
	"Filial+Grupo",;    //Descricao ingles
	"RBG->RBG_DESC",;   //Contem 
	""})                //WContem

aadd(aSXB,{"QUO3  ",;  	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Grupo Etapa",;     //Descricao portugues
	"Grupo Etapa",; 	//Descricao espanhol
	"Grupo Etapa",;     //Descricao ingles
	"QUO_GRUPO",;       //Contem 
	""})                //WContem

aadd(aSXB,{"QUO3  ",;  	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"02",;				//Coluna
	"Desc.Grupo",;      //Descricao portugues
	"Desc.Grupo",;   	//Descricao espanhol
	"Desc.Grupo",;      //Descricao ingles
	"QUO_DESCGP",;      //Contem 
	""})                //WContem

aadd(aSXB,{"QUO3  ",;  	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"03",;				//Coluna
	"Departamento",;     //Descricao portugues
	"Departamento",;   	//Descricao espanhol
	"Departamento",;    //Descricao ingles
	"QUO_DEPTO",;     	//Contem 
	""})                //WContem

aadd(aSXB,{"QUO3  ",;  	//Alias
	"5",;	    		//Tipo
	"01",;		   		//Sequencia
	"",;				//Coluna
	"",;     			//Descricao portugues
	"",;   				//Descricao espanhol
	"",;     			//Descricao ingles
	"QUO->QUO_GRUPO",;  //Contem 
	""})                //WContem

/*aadd(aSXB,{"QUO2  ",;  	//Alias
	"8",;	    		//Tipo
	"01",;		   		//Sequencia
	"",;				//Coluna
	"",;     			//Descricao portugues
	"",;   				//Descricao espanhol
	"",;     			//Descricao ingles
	"QUO",;  			//Contem 
	""})                //WContem
*/

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][2])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.T.)
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

aSXB := {{"QXF1  ",     "1",      "01",      "DB",       "Tipo de Acao",             "QID"},;
			   {"QXF1  ",     "2",      "01",      "01","Filial + Tp de Acao",               " "},;
			   {"QXF1  ",     "4",      "01",      "01",             "Código",      "QID_TPACAO"},;
			   {"QXF1  ",     "4",      "01",      "02",          "Descrição",      "QID_DESCTP"},;
			   {"QXF1  ",     "5",      "01",      "  ",                  " ", "QID->QID_TPACAO"}}

SXB->(dbSetOrder(1))             
If SXB->(!DBSeek( "QXF1  ")) 
	For i := 1 To Len(aSXB)
		RecLock('SXB',.T.)
		SXB->XB_ALIAS   := aSXB[i][1]
		SXB->XB_TIPO    := aSXB[i][2]
		SXB->XB_SEQ     := aSXB[i][3]
		SXB->XB_COLUNA  := aSXB[i][4]
		SXB->XB_DESCRI  := aSXB[i][5]
		SXB->XB_CONTEM  := aSXB[i][6]
		MsUnLock()
	Next
Endif	          

RestArea( aArea )

Return Nil    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX7 ³ Autor ³Leandro                ³ Data ³ 05/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento para criação de SX7                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO", "X7_SEEK","X7_ALIAS", "X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}
	
aadd(aSX7,{"QUS_ETPATU"	,"001",		"QID->QID_DESCTP","QUS_DESETA"	,"P"   ,"S" 	 ,"QID"		,1			,'xFilial("QID")+M->QUS_ETPATU'	,""	,"S"	})
aadd(aSX7,{"QUS_ETPPRX"	,"001",		"QID->QID_DESCTP","QUS_DESPRX"	,"P"   ,"S" 	 ,"QID"		,1			,'xFilial("QID")+M->QUS_ETPPRX'	,""	,"S"	})

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][2])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return 