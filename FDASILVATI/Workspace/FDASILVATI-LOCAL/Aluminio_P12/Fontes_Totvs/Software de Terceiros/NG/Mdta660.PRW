#INCLUDE "Mdta660.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 12 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA660  ³ Autor ³ Thiago Olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Cadastro de Componentes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA660()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Local cFiltroTNQ:= ""
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

PRIVATE cCadastro
PRIVATE lMdtMin := If( SuperGetMv("MV_MDTMIN",.F.,"N") == "S", .t. , .f. )
PRIVATE cAliasCC := "CTT"
PRIVATE cFilCC   := "CTT->CTT_FILIAL"
PRIVATE cCodCC   := "CTT->CTT_CUSTO" 
PRIVATE cDesCC   := "CTT->CTT_DESC01"
Private aTROCAF3 := {}
Private lCpoTNQ  := .f.
If Alltrim(GETMV("MV_MCONTAB")) != "CTB"
	cAliasCC := "SI3"
	cFilCC   := "SI3->I3_FILIAL"
	cCodCC   := "SI3->I3_CUSTO"
	cDesCC   := "SI3->I3_DESC"   
Endif

PRIVATE aRotina := MenuDef()

If lSigaMdtps
   
	cCadastro := OemtoAnsi(STR0009)  //"Clientes"
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	mBrowse( 6, 1,22,75,"SA1")   

Else

	If TNS->(FieldPos("TNS_PRESEN")) > 0
		aADD(aRotina,{STR0010,"MDTA660Leg", 0 , 6})  //"Legenda"
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	cCadastro := OemtoAnsi(STR0006) //"Componentes"
	PRIVATE aCHKDEL := {}, bNGGRAVA
	lCpoTNQ := If(TNQ->(FieldPos("TNQ_FILMAT")) > 0,.t.,.f.)
	PRIVATE lCpoTNO := If(TNO->(FieldPos("TNO_FILMAT")) > 0,.t.,.f.)
	PRIVATE nIndTNQ := NGRETORDEM("TNQ","TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)",.t.)
	nIndTNQ := If(nIndTNQ > 0,nIndTNQ,RetIndex("TNQ"))
	PRIVATE nIndTNO := NGRETORDEM("TNO","TNO_FILIAL+TNO_MANDAT+TNO_FILMAT+TNO_MAT+DTOS(TNO_DTCAND)",.t.)
	nIndTNO := If(nIndTNO > 0,nIndTNO,RetIndex("TNO"))
	
	If lCpoTNQ
		AjustDic()
	Endif  
	Ajust2Dic()   
	
	//-------------------------------------------------------
	//- Aplica filtro quando for aberto apartir da GPEA010  -
	//-------------------------------------------------------
	If IsInCallStack( "MDT660DEMI" ) 
		cFiltroTNQ:= "TNQ_FILIAL ='" + xFilial("TLM") + "'"
		cFiltroTNQ+= " AND TNQ_MAT ='"+ SRA->RA_MAT + "'" 
		cFiltroTNQ+= " AND TNQ_DTSAID =''"      
	Endif         
	//-------------------------------------------------------
	//- Endereca a funcao de BROWSE                         -
	//-------------------------------------------------------
	DbSelectArea("TNQ")         
	DbSetorder(If(lCpoTNQ,nIndTNQ,1))      
	If TNS->(FieldPos("TNS_PRESEN")) > 0
		mBrowse( 6, 1,22,75,"TNQ",,,,,,MDTA660Cor(),,,,,,,,cFiltroTNQ)
	Else
		mBrowse( 6, 1,22,75,"TNQ",,,,,,,,,,,,,,cFiltroTNQ)  
	Endif

	DbSelectArea("TNQ")      
	DbSetorder(1)  
	DbSelectArea("TNO")   
	DbSetorder(1)

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHK660MAN ³ Autor ³ Thiago olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se ja existe registro relacionado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CHK660MAN(lPasMDT,nTipCad)
Local aArea := GetArea()
If lSigaMdtps

	If !EXISTCHAV("TNQ",cCliMdtps+M->TNQ_MANDAT+M->TNQ_FILMAT+M->TNQ_MAT,6)
		Return .f.
	EndIf
		
	If lPasMDT
		If !ExCpoMDT("SRA",M->TNQ_MAT,,.f.)
			MsgStop(STR0011,STR0012)  //"Matrícula de funcionário não existe."  //"ATENÇÃO"
			Return .f.
		EndIf
		If SubStr(SRA->RA_CC,1,nSizeSA1+nSizeLoj) <> cCliMdtps
			MsgStop(STR0013,STR0012)  //"Matrícula não pertence ao cliente."    //"ATENÇÃO"
			Return .f.		
		Endif		
	Else
		If !ExCpoMDT("SRA",M->TNQ_MAT)
			Return .f.
		EndIf
		If SubStr(SRA->RA_CC,1,nSizeSA1+nSizeLoj) <> cCliMdtps
			Return .f.		
		Endif				
	Endif
	
Else

	If lCpoTNQ
		If nTipCad == 3
			If !EXISTCHAV("TNQ",M->TNQ_MANDAT+M->TNQ_FILMAT+M->TNQ_MAT,nIndTNQ)
				Return .f.
			EndIf
			
			If M->TNQ_INDICA == "2" .And. !MDT660INC() //Função para verificar se o funcionário pode ser reeleito
				Return .F.
			EndIf 
			
		ElseIf nTipCad == 4 .and. Type("cQ_FILMAT") == "C"
			If M->TNQ_FILMAT <> cQ_FILMAT
				If !EXISTCHAV("TNQ",M->TNQ_MANDAT+M->TNQ_FILMAT+M->TNQ_MAT,nIndTNQ)
					Return .f.
				EndIf
			Endif
			If M->TNQ_INDICA == "2" .And. !MDT660INC() //Função para verificar se o funcionário pode ser reeleito
				Return .F.
			EndIf
		Endif
	Else
		If !EXISTCHAV("TNQ",M->TNQ_MANDAT+M->TNQ_MAT)
			Return .f.
		EndIf
	Endif
	If lPasMDT
		If !ExCpoMDT("SRA",M->TNQ_MAT,,.f.)
			MsgStop(STR0011,STR0012)  //"Matrícula de funcionário não existe."  //"ATENÇÃO"
			Return .f.
		EndIf
	Else
		If !ExCpoMDT("SRA",M->TNQ_MAT)
			Return .f.
		EndIf
	Endif
Endif
	
If lMdtMin
	dbSelectArea("SRA")
	dbSetOrder(1)
	If dbSeek(xFilial("SRA")+M->TNQ_MAT)
		cSetor   := SRA->RA_CC
		cAreaC   := NGSeek('TLJ', M->TNQ_MANDAT + cSetor ,1,'TLJ->TLJ_AREA')
		M->TNQ_AREA   := cAreaC
		M->TNQ_NOAREA := NGSeek(cAliasCC, cAreaC ,1,cDesCC)
	Endif
Endif
    
RestArea(aArea)
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CHK660DAT ³ Autor ³ Thiago Olis Machado   ³ Data ³ 03/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se a data for informada > data candidatura           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CHK660DAT()

Local cSeek := xFilial("TNO")+M->TNQ_MANDAT+M->TNQ_MAT

If lSigaMdtps
	
	dDataSai := M->TNQ_DTSAID
	DbSelectArea("TNQ")
	IF !Empty(dDataSai)         
	   DbSelectArea("TNO")
	   DbSetorder(6)
	   DbSeek(xFilial("TNO")+cCliMdtps+M->TNQ_MANDAT+M->TNQ_FILMAT+M->TNQ_MAT)
	   IF M->TNQ_DTSAID < TNO->TNO_DTCAND   
	      Return .f.
	   EndIf
	EndIf

Else

	If lCpoTNO .and. lCpoTNQ
		cSeek := xFilial("TNO")+M->TNQ_MANDAT+M->TNQ_FILMAT+M->TNQ_MAT
	Endif
	
	dDataSai := M->TNQ_DTSAID
	DbSelectArea("TNQ")
	IF !Empty(dDataSai)         
	   DbSelectArea("TNO")
	   DbSetorder(If(lCpoTNO .and. lCpoTNQ,nIndTNQ,1))
	   DbSeek(cSeek)
	   IF M->TNQ_DTSAID < TNO->TNO_DTCAND   
	      Return .f.
	   EndIf
	EndIf

Endif
      
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT660PROC³ Autor ³Denis Hyroshi de Souza ³ Data ³ 10/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclui, altera e exclui os registros                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT660PROC(cAlias,nRecno,nOpcx)
Local nRet
Local aArea := GetArea()
Local cOldFil := cFilAnt
Local lCpoFilFun := If( NGCADICBASE("TNQ_FILMAT","A","TNQ",.F.) , .t. , .f. )
Local cFil1Tmp

Private nTipInd1
Private nTipInd2
Private cTipCand
//Ao chamar pela função MDT660DEMI, deverá ser feito somente a opção de alteração
If IsInCallStack( "MDT660DEMI" ) .And. nOpcx == 3//Verifica se foi chamado pela MDT660DEMI     
	nOpcx := 4 // Muda o nOpcx para Alteração
	SetAltera()    
Endif  

If nOpcx == 3
	bNGGRAVA := {|| CHK660MAN(.t.,3)}
Else
	If lCpoTNQ
		If !Empty(TNQ->TNQ_FILMAT)
			cFilAnt := TNQ->TNQ_FILMAT
		Endif
	Endif
	If nOpcx == 4 .and. lCpoTNQ
		
		//Condição feita, caso for feito a rescisão do funcionário pela rotina GPEM040
		//Pois por essa Rotina o Funcionário é desabilitado
		//------------------------------------------------------
		If SRA->RA_MSBLQL == "1" .And. SRA->RA_SITFOLH == "D"
			lAtu := MsgYesNo( STR0035 +CRLF+; //"Não é possível alterar o Componente, pois o Funcionário não está habilitado. "
							STR0036 ) //"Deseja preencher o campo Data de Saída com a Data de demissão do Funcionário ?"

			If lAtu //Se confirmar preenche com a Data de demissão
				RecLock("TNQ",.F.)   
				TNQ->TNQ_DTSAID := SRA->RA_DEMISSA    
				MsUnlock("TNQ") 
			EndIf
			
			Return .T.
		EndIf
		//------------------------------------------------------
				
		cQ_FILMAT:= TNQ->TNQ_FILMAT
		bNGGRAVA := {|| CHK660MAN(.t.,4)}
	Endif
Endif

nTipInd1 := TNQ->TNQ_INDICA
nRet     := NGCAD01(cAlias,nRecno,nOpcx)
nTipInd2 := TNQ->TNQ_INDICA  
cTipCand := TNQ->TNQ_TIPCOM

cFil1Tmp := cFilAnt
If lCpoFilFun 
	If !Empty(TNQ->TNQ_FILMAT) 
		cFil1Tmp := TNQ->TNQ_FILMAT 
	Endif 
Endif
IF nRet = 1 .And. (nOpcx = 3 .Or. nOpcx = 4)
	ADDCCIP660(TNQ->TNQ_MANDAT, TNQ->TNQ_MAT, cFil1Tmp, TNQ->TNQ_TIPCOM)
EndIf

IF nRet = 1 .And. nOpcx = 5
	DELCCIP660(TNQ->TNQ_MANDAT, TNQ->TNQ_MAT, cFil1Tmp, TNQ->TNQ_TIPCOM)
EndIf

bNGGRAVA := {}
cFilAnt := cOldFil
RestArea(aArea)
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustDic  ³ Autor ³Denis Hyroshi de Souza ³ Data ³ 10/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz alteracoes no dicionario                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustDic()
Local nInd
Local aArea	   := GetArea()	
Local aAreaSX3 := SX3->( GetArea() )
Local aAreaSXB := SXB->( GetArea() )

/*
Criar campo TNQ_FILMAT
Criar indice TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)
Alterar chave unica SX2 TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)
*/

Dbselectarea("SX2")
Dbsetorder(01)
IF DBSEEK("TNQ")
	IF ALLTRIM(SX2->X2_UNICO) <> "TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)"
		RecLock("SX2",.F.)
		SX2->X2_UNICO := "TNQ_FILIAL+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)"
		MsUnLock("SX2")
	ENDIF
Endif

Dbselectarea("SX3")
Dbsetorder(02)
IF DBSEEK("TNQ_FILMAT")
	IF ALLTRIM(SX3->X3_VALID) <> 'MDT660FILF()' .or. ALLTRIM(SX3->X3_F3) <> 'XM0' .or. ALLTRIM(SX3->X3_RELACAO) <> 'cFilAnt'
		RecLock("SX3",.F.)
		SX3->X3_VALID   := 'MDT660FILF()'
		SX3->X3_F3      := 'XM0'
		SX3->X3_RELACAO := 'cFilAnt'
		MsUnLock("SX3")
	ENDIF
Endif
IF DBSEEK("TNQ_MAT")
	IF ALLTRIM(SX3->X3_VALID) <> 'CHK660MAN()'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'CHK660MAN()'
		MsUnLock("SX3")
	ENDIF
	IF ALLTRIM(SX3->X3_F3) <> 'NGQ'
		RecLock("SX3",.F.)
		SX3->X3_F3 := 'NGQ'
		MsUnLock("SX3")
	ENDIF
Endif
IF DBSEEK("TNQ_NOME")
	IF ALLTRIM(SX3->X3_INIBRW) <> "MDT660NOM()"
		RecLock("SX3",.F.)
		SX3->X3_INIBRW := "MDT660NOM()"
		MsUnLock("SX3")
	ENDIF
Endif

aIncSXB := {}
aADD(aIncSXB,{"NGQ   ","1","01","DB",STR0019		,"SRA"								}) //"Funcionarios"
aADD(aIncSXB,{"NGQ   ","2","01","01",STR0020		,"  "								}) //"Matricula"
aADD(aIncSXB,{"NGQ   ","2","02","03",STR0021	 			,"  "								}) //"Nome"
aADD(aIncSXB,{"NGQ   ","4","01","01",STR0020		,"SRA->RA_MAT"						}) //"Matricula"
aADD(aIncSXB,{"NGQ   ","4","01","02",STR0021				,"SRA->RA_NOME"						}) //"Nome"
aADD(aIncSXB,{"NGQ   ","4","02","03",STR0021				,"SRA->RA_NOME"						}) //"Nome"
aADD(aIncSXB,{"NGQ   ","4","02","04",STR0020		,"SRA->RA_MAT"						}) //"Matricula"
aADD(aIncSXB,{"NGQ   ","5","01","  ","  "	  			,"SRA->RA_MAT"						})
aADD(aIncSXB,{"NGQ   ","6","01","  ","  "				,"SRA->RA_FILIAL == M->TNQ_FILMAT"	})

//Deleta toda a consulta caso nao utiliza a tabela SRA
Dbselectarea("SXB")
Dbsetorder(1)
If DbSeek("NGQ   "+"1"+"01"+"DB")
	If Alltrim(SXB->XB_CONTEM) <> "SRA"
		Dbselectarea("SXB")
		Dbsetorder(1)
		DbSeek("NGQ")
		While !Eof() .and. Alltrim(SXB->XB_ALIAS) == "NGQ"
			RecLock("SXB",.f.)
			dbDelete()
			SXB->(MsUnLock())
			dbSkip()
		End
	Endif
Endif

//Deleta pesquisa cadastrada de forma errada no ATUSX
Dbselectarea("SXB")
Dbsetorder(1)
If DbSeek("NGQ   "+"2"+"02"+"02")
	RecLock("SXB",.f.)
	dbDelete()
	SXB->(MsUnLock())
Endif

For nInd := 1 To Len(aIncSXB)
	Dbselectarea("SXB")
	Dbsetorder(1)
	If !DbSeek(aIncSXB[nInd,1]+aIncSXB[nInd,2]+aIncSXB[nInd,3]+aIncSXB[nInd,4])
	   RecLock("SXB",.t.)
	   SXB->XB_ALIAS  := aIncSXB[nInd,1]
	   SXB->XB_TIPO   := aIncSXB[nInd,2]
	   SXB->XB_SEQ    := aIncSXB[nInd,3]
	   SXB->XB_COLUNA := aIncSXB[nInd,4]
	   SXB->XB_DESCRI := aIncSXB[nInd,5]
	   SXB->XB_CONTEM := aIncSXB[nInd,6]
	   MsUnlock("SXB")
	EndIf
Next nInd

RestArea(aAreaSXB)
RestArea(aAreaSX3)
RestArea(aArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT660FILF³ Autor ³Denis Hyroshi de Souza ³ Data ³ 10/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do campo TNQ_FILMAT                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT660FILF()
Local aArea    := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local lRet     := .T.

Dbselectarea("SM0")
IF !Dbseek(cEmpAnt+M->TNQ_FILMAT)
	Help(" ",1,"REGNOIS")
	lRet := .F.
Else
	cFilAnt := M->TNQ_FILMAT
    dbSelectArea("SRA")
	dbSetOrder(01)
	If !dbSeek(xFilial("SRA",cFilAnt)+ M->TNQ_MAT )
		M->TNQ_MAT := Space( Len(SRA->RA_MAT) )
		M->TNQ_NOME := " "
	Else
		M->TNQ_NOME := SRA->RA_NOME
	Endif
EndIF

RestArea(aAreaSM0)
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustDic  ³ Autor ³Denis Hyroshi de Souza ³ Data ³ 10/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz alteracoes no dicionario                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ajust2Dic()
Local aArea	   := GetArea()	
Local aAreaSX3 := SX3->( GetArea() )

Dbselectarea("SX3")
Dbsetorder(02)
IF DBSEEK("TNQ_DTSAID")
	IF ALLTRIM(SX3->X3_VALID) <> 'A660DTCAND()'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A660DTCAND()'
		MsUnLock("SX3")
	ENDIF
Endif

RestArea(aAreaSX3)
RestArea(aArea)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} A660DTCAND
Realizaa validação das datas de entrada e saída do Candidato

@return lRet Lógico Indica se a data informada está correta (.T.) ou não (.F.)

@param nDtVal Numérico Indica qual data se esta validando: 1 - Data de Saída; 2 - Data de Entrada 

@sample A660DTCAND()

@author Denis Hyroshi de Souza Refeito por: Jackson Machado	
@since 12/09/2006 Refeito em: 23/07/2014
/*/
//---------------------------------------------------------------------
Function A660DTCAND( nDtVal )

	Local cSolucao:= ""//Receberá a mensagem de solução de acordo com a data
	Local dDtValid:= StoD( Space( 8 ) )//Receberá a data a ser validada
	Local dDtTmp	:= NGSeek( "SRA" , M->TNQ_MAT , 1 , "SRA->RA_ADMISSA" )//Recebe a data de admissão do Funcionário
	Local lRet		:= .T.//Controle de Retorno
	
	Default nDtVal:= 1
	
	//Define a data que será validada
	If nDtVal == 1//Data de Saída
		dDtValid := M->TNQ_DTSAID
		cSolucao := STR0024//"Favor informar uma Data de Saída maior."
	ElseIf nDtVal == 2//Data de Entrada
		dDtValid := M->TNQ_DTINIC
		cSolucao := STR0025//"Favor informar uma Data de Entrada menor."
	EndIf

	//Verifica se a data é maior que a data de admissão			
	If !Empty(dDtValid) .And. !Empty( M->TNQ_MAT ) .And. ValType( dDtTmp ) == "D"
		If dDtTmp > dDtValid
			MsgStop( STR0014 )  //"A data não pode ser anterior à data de admissão do funcionário."
			lRet := .F.
		Endif
	Endif
	
	//Verifica se o update foi rodado e se a validação anterior está correta
	If lRet .And. NGCADICBASE( "TNQ_DTINIC" , "A" , "TNQ" , .F. )
		//Valida somente quando as duas datas estão preenchidas, verifica se data de entrada é superior a data de saída
		If !Empty( M->TNQ_DTINIC ) .And. !Empty( M->TNQ_DTSAID ) .And. M->TNQ_DTINIC > M->TNQ_DTSAID
				ShowHelpDlg( STR0012 , ;//"Atenção"
								{ STR0023 } , 1 , ;//"Data de Saída não pode ser inferior a Data de Entrada."
								{ cSolucao } , 1 )
				lRet := .F.
		EndIf
	EndIf

Return lRet
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDTA660Leg ³ Autor ³Denis Hyroshi de Souza ³ Data ³12/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Cria uma janela contendo a legenda da mBrowse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA660Leg                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDTA660Leg()

IF Type( "cCadastro" ) == "U"
	Private cCadastro := STR0010  //"Legenda"
EndIF

BrwLegenda(	OemToAnsi(cCadastro)	,;	//Titulo do Cadastro
			OemToAnsi( STR0010 )	,; //"Legenda"
			{;
				{"BR_VERDE"		,OemToAnsi(STR0015)	}	,;  //"Titular - Situação Normal"
				{"BR_VERMELHO"	,OemToAnsi(STR0016)	}	,;  //"Titular - Com mais de 4 faltas"
				{"BR_AZUL"		,OemToAnsi(STR0017)	}	 ;  //"Suplente"
			};
		 )

Return( .T. )
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDTA660Cor ³ Autor ³Denis Hyroshi de Souza ³ Data ³12/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Define cores do  semaforo no browse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA660Cor                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDTA660Cor()
Local aCores	:=	{ { "MDT660TITU(.t.)"  		 , 'BR_VERDE'		},;
					  { "MDT660TITU(.f.)"  		 , 'BR_VERMELHO'	},;
					  { "TNQ->TNQ_TIPCOM == '2'" , 'BR_AZUL' 		}}
Return(aCores)
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   MDT660TITN  ³ Autor ³Denis Hyroshi de Souza ³ Data ³12/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Verifica se o titular esta normal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDT660TITN                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT660TITU(lNormal)

Local nFaltas := 0
lUPDMDTA4 := NGCADICBASE("TNQ_DTINIC","D","TNQ",.F.) //Verifica se existe o campo "TNQ_DTINIC" na base.

If lSigaMdtps

	If TNQ->TNQ_TIPCOM == '1'
		aAreaLeg := GetArea()
		
		dbSelectarea("TNR")
		dbSetorder(2)  //TNR_FILIAL+TNR_CLIENT+TNR_LOJA+TNR_MANDAT+DTOS(TNR_DTREUN)+TNR_HRREUN
		dbSeek(xFilial("TNR")+cCliMdtps+TNQ->TNQ_MANDAT)
		While !eof() .and. xFilial("TNR")+cCliMdtps+TNQ->TNQ_MANDAT == TNR_FILIAL+TNR_CLIENT+TNR_LOJA+TNR_MANDAT .and. nFaltas <= 4
			
			If lUPDMDTA4
				If TNQ->TNQ_DTINIC > TNR->TNR_DTREAL
					dbSelectarea("TNR")
					Dbskip()	
				EndIf 
			EndIf
			
			If TNR->TNR_TIPREU == '1' .and. !Empty(TNR->TNR_DTREAL)
				dbSelectarea("TNS")
				dbSetorder(5)  //TNS_FILIAL+TNS_CLIENT+TNS_LOJA+TNS_MANDAT+DTOS(TNS_DTREUN)+TNS_HRREUN+TNS_MAT
				If !dbSeek(xFilial("TNS")+cCliMdtps+TNR->(TNR_MANDAT+DTOS(TNR_DTREUN)+TNR_HRREUN)+TNQ->TNQ_MAT)
					nFaltas++
				ElseIf TNS->TNS_PRESEN == '3'
					nFaltas++
				Endif
			Endif
			
			dbSelectarea("TNR")
			Dbskip()   
		End
	
		RestArea(aAreaLeg)
	
		If lNormal
			//verificando se é normal (ate 4 faltas)
			Return (nFaltas <= 4)
		Else
			//verificando se tem + de 4 faltas
			Return (nFaltas > 4)
		Endif
	Endif

Else

	If TNQ->TNQ_TIPCOM == '1'
		aAreaLeg := GetArea()
		
		dbSelectarea("TNR")
		dbSetorder(1)
		dbSeek(xFilial("TNR")+TNQ->TNQ_MANDAT)
		While !eof() .and. xFilial("TNR")+TNQ->TNQ_MANDAT == TNR_FILIAL+TNR_MANDAT .and. nFaltas <= 4
			
			If lUPDMDTA4
				If TNQ->TNQ_DTINIC > TNR->TNR_DTREAL
					dbSelectarea("TNR")
					Dbskip()	
				EndIf 
			EndIf
		
			If TNR->TNR_TIPREU == '1' .and. !Empty(TNR->TNR_DTREAL)
				dbSelectarea("TNS")
				dbSetorder(1)
				If !dbSeek(xFilial("TNS")+TNR->(TNR_MANDAT+DTOS(TNR_DTREUN)+TNR_HRREUN)+TNQ->TNQ_MAT)
					nFaltas++
				ElseIf TNS->TNS_PRESEN == '3'
					nFaltas++
				Endif
			Endif
			
			dbSelectarea("TNR")
			Dbskip()
		End
	
		RestArea(aAreaLeg)
	
		If lNormal
			//verificando se é normal (ate 4 faltas)
			Return (nFaltas <= 4)
		Else
			//verificando se tem + de 4 faltas
			Return (nFaltas > 4)
		Endif
	Endif

Endif

Return .f.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ADDCCIP660³ Autor ³Ricardo Dal Ponte      ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao da data de validade da estabilidade no campo       ³±±
±±³          ³RA_DTVTEST referente a CIPA                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ADDCCIP660(cMandato, cCandidato, cFil1Tmp, cTipoEst , lShowMsg )
Local nTipoEst
Local dDataVEsta
Local dDataGrav
Local dDtCand
Local cTiptAux
Local cIntegra := GetMv("MV_MDTGPE")
Local cSup := SuperGetMv( "MV_NG2CSUP" , .F. , "1" )
Local lConsRFX := AliasInDic("RFX") .And. FindFunction("MDTEstFunc") // Variavel de consistencia da RFX
Default lShowMsg := .T.

If cIntegra == "S"
	
	nTipoEst := If( cTipoEst == "1", 8, 9 )
		
	If lSigaMdtPs
		cSeekTNN := xFilial("TNN")+cCliMdtps+cMandato
		cSeekSRA := xFilial("SRA")+cCandidato
	Else
		cSeekTNN := xFilial("TNN")+cMandato
		cSeekSRA := xFilial("SRA",cFil1Tmp)+cCandidato
	EndIf
	
	Dbselectarea("TNN")
	DbSetOrder(1)  //TNN_FILIAL+TNN_MANDAT##TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	If Dbseek(cSeekTNN)
		dDataVEsta := TNN->TNN_DTTERM
		
		
		Dbselectarea("SRA")
		DbSetOrder(1)
		If Dbseek(cSeekSRA) .And. ( cSup == "1" .Or. cTipCand == "1" )
			
			dDataGrav := NGSomaAno( dDataVEsta , 1 )
			
			If Empty(SRA->RA_DTVTEST) .Or. SRA->RA_DTVTEST <= dDataGrav
				RecLock("SRA",.f.)
		
				If Altera .and. nTipInd1 == "2" .and. nTipInd2 == "1"
					SRA->RA_DTVTEST := CTOD("  /  /  ")
					If lShowMsg
						MsgInfo(STR0007)//"A partir deste momento o Candidato para CIPA deixa de ter estabilidade!"
					EndIf
					//Cadastra código na Tabela de estabilidade RFX.
					If lConsRFX
			   			//Busca a data de candidatura do Funcionário
			   			dDtCand		:= NGSeek( "TNO", cMandato + cFil1Tmp + SRA->RA_MAT, 3, "TNO_DTCAND" ) //TNO_FILIAL+TNO_MANDAT+TNO_FILMAT+TNO_MAT+DTOS(TNO_DTCAND)
			   			If !Empty(dDtCand) .And. dDtCand <= dDataGrav //Caso candidatura seja superior a data de termino da estabilidade, não gera
				   			cTiptAux	:= MDTEstFunc( nTipoEst )//Busca o tipo de estabilidade de acordo com o Tipo do Componente (Titular ou Suplente) - Busca se da pelo tipo de estabilidade eSocial ( 08 - Eleito Titular CIPA;\09 - Eleito Suplente CIPA; ) 
				   			If !Empty( cTiptAux )
					   			dbSelectArea( "RFX" )
					   			dbSetOrder( 1 ) //RFX_FILIAL+RFX_MAT+RFX_DTOS(RFX_DATI)+RFX_TPESTB
									If dbSeek( xFilial( "RFX" ) + SRA->RA_MAT + DTOS( dDtCand ) + cTiptAux )//Caso já tenha a estabilidade, remove a estabilidade
										RecLock( "RFX" , .F. )
											RFX->( dbDelete() )
										RFX->( MsUnLock() )
									EndIf
							EndIf
						EndIf
			   		EndIf
			   	Else
			   		If SRA->RA_DTVTEST < dDataGrav .and. nTipInd2 == "2"
						SRA->RA_DTVTEST := dDataGrav
						If lShowMsg
							MsgInfo(STR0008+DTOC(dDataGrav)+"!") //"A partir deste momento o Componente da CIPA terá estabilidade até "
						EndIf
						If lConsRFX
				   			//Busca a data de candidatura do Funcionário
				   			dDtCand		:= NGSeek( "TNO", cMandato + cFil1Tmp + SRA->RA_MAT, 3, "TNO_DTCAND" ) //TNO_FILIAL+TNO_MANDAT+TNO_FILMAT+TNO_MAT+DTOS(TNO_DTCAND)
				   			If !Empty(dDtCand) .And. dDtCand <= dDataGrav //Caso candidatura seja superior a data de termino da estabilidade, não gera
					   			cTiptAux	:= MDTEstFunc( nTipoEst )//Busca o tipo de estabilidade de acordo com o Tipo do Componente (Titular ou Suplente) - Busca se da pelo tipo de estabilidade eSocial ( 08 - Eleito Titular CIPA;\09 - Eleito Suplente CIPA; ) 
					   			If !Empty( cTiptAux )
						   			dbSelectArea( "RFX" )
						   			dbSetOrder( 1 ) //RFX_FILIAL+RFX_MAT+RFX_DTOS(RFX_DATI)+RFX_TPESTB
										If dbSeek( xFilial( "RFX" ) + SRA->RA_MAT + DTOS( dDtCand ) + cTiptAux )//Caso já tenha a estabilidade, altera apenas a data fim
											RecLock( "RFX" , .F. )
										Else
											RecLock( "RFX" , .T. )
										EndIf
										//Caso inclusão, salva os campos chaves
										RFX->RFX_FILIAL	:= xFilial( "RFX" ) // Obrigatório
										RFX->RFX_MAT		:= SRA->RA_MAT // Obrigatório
										RFX->RFX_DATAI	:= dDtCand  // Obrigatório
										If RFX->( FieldPos( "RFX_HORAI" ) ) > 0
											RFX->RFX_HORAI  := "00:00" // Obrigatório
										EndIf
										RFX->RFX_TPESTB	:=	cTiptAux
										RFX->RFX_DATAF	:= dDataGrav
										If RFX->( FieldPos( "RFX_HORAF" ) ) > 0
											RFX->RFX_HORAF := "23:59" 
										EndIf
										RFX->( MsUnLock() )
								EndIf
							EndIf
						EndIf
					EndIf	
				EndIf
				SRA->( MsUnlock() )
			EndIf
		EndIf
	EndIf
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DELCCIP660³ Autor ³Ricardo Dal Ponte      ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exclusao da data de validade da estabilidade no campo       ³±±
±±³          ³RA_DTVTEST referente a CIPA                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DELCCIP660(cMandato, cCandidato, cFil1Tmp, cTipoEst)
Local nTipoEst
Local dDataVEsta
Local dDataGrav
Local dDtCand
Local cTiptAux
Local cIntegra := GetMv("MV_MDTGPE")
Local lConsRFX := AliasInDic("RFX") .And. FindFunction("MDTEstFunc") // Variavel de consistencia da RFX

nTipoEst := If( cTipoEst == "1", 8, 9 )

If cIntegra == "S"
	If lSigaMdtPs
		cSeekTNN := xFilial("TNN")+cCliMdtps+cMandato
		cSeekSRA := xFilial("SRA")+cCandidato
	Else
		cSeekTNN := xFilial("TNN")+cMandato
		cSeekSRA := xFilial("SRA",cFil1Tmp)+cCandidato
	EndIf   
	
	Dbselectarea("TNN")
	DbSetOrder(1)  //TNN_FILIAL+TNN_MANDAT##TNN_FILIAL+TNN_CLIENT+TNN_LOJAC+TNN_MANDAT
	If Dbseek(cSeekTNN)
		dDataVEsta := TNN->TNN_DTTERM
	
		Dbselectarea("SRA")
		DbSetOrder(1)
		If Dbseek(cSeekSRA)
			dDataGrav := NGSomaAno( dDataVEsta , 1 )
			IF SRA->RA_DTVTEST = dDataGrav
				RecLock("SRA",.f.)
				SRA->RA_DTVTEST := CTOD("  /  /  ")
				MsUnlock("SRA")
				MsgInfo(STR0007) //"A partir deste momento o Candidato para CIPA deixa de ter estabilidade!"
				//Atualiza tabela de Estabilidade - RFX			
				If lConsRFX
		   		//Busca a data de candidatura do Funcionário
					dDtCand		:= NGSeek( "TNO", cMandato + cFil1Tmp + SRA->RA_MAT, 3, "TNO_DTCAND" ) //TNO_FILIAL+TNO_MANDAT+TNO_FILMAT+TNO_MAT+DTOS(TNO_DTCAND)
					If !Empty(dDtCand) .And. dDtCand <= dDataGrav //Caso candidatura seja superior a data de termino da estabilidade, não gera
						cTiptAux	:= MDTEstFunc( nTipoEst )//Busca o tipo de estabilidade de acordo com o Tipo do Componente (Titular ou Suplente) - Busca se da pelo tipo de estabilidade eSocial ( 08 - Eleito Titular CIPA;\09 - Eleito Suplente CIPA; )
						If !Empty( cTiptAux )
							dbSelectArea( "RFX" )
							dbSetOrder( 1 ) //RFX_FILIAL+RFX_MAT+RFX_DTOS(RFX_DATI)+RFX_TPESTB
								If dbSeek( xFilial( "RFX" ) + SRA->RA_MAT + DTOS( dDtCand ) + cTiptAux )//Caso já tenha a estabilidade, remove a estabilidade
									RecLock( "RFX" , .F. )
									RFX->( dbDelete() )
									RFX->( MsUnLock() )
								EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf	
Endif

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³29/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef(lPersonal)

Local lSigaMdtPS := SuperGetMv("MV_MDTPS",.F.,"N") == "S"
Local aRotina

Default lPersonal := IsInCallStack( "MDT660DEMI" )//Utiliza para a criação de menu personalizado para alteração do componente da CIPA

If lSigaMdtps
	aRotina := { { STR0001,   "AxPesqui"  , 0 , 1},; //"Pesquisar"
	             { STR0002,   "NGCAD01"   , 0 , 2},; //"Visualizar"
	             { STR0018,   "MDT660COM" , 0 , 4} } //"Componentes CIPA"
Else
	If lPersonal //Menu personalizado    
		aRotina := { { STR0001,   "AxPesqui"  , 0 , 1},; //"Pesquisar"
						{ STR0002,   "MDT660PROC"   , 0 , 2},; //"Visualizar"	                
	             	 	{ STR0004,   "MDT660PROC"  , 0 , 4} } //"Alterar"
	Else
		aRotina :=	{	{ STR0001,	"AxPesqui"    , 0 , 1},; //"Pesquisar"
						{ STR0002,	"MDT660PROC"  , 0 , 2},; //"Visualizar"
						{ STR0003,	"MDT660PROC"  , 0 , 3},; //"Incluir"
						{ STR0004,	"MDT660PROC"  , 0 , 4},; //"Alterar"
						{ STR0005,	"MDT660PROC"  , 0 , 5, 3} } //"Excluir"  

	Endif    
      
Endif           
lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)

If !lPyme
	AAdd( aRotina, { STR0022, "MsDocument", 0, 4 } )  //"Conhecimento"
EndIf  
    
Return aRotina
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT660COM³  Autor ³Andre Perez Alvarez    ³ Data ³ 19/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta um browse com os componentes da CIPA                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT660COM()                                                         

Local aArea	:= GetArea()
Local oldROTINA := aCLONE(aROTINA)
Local oldCad := cCadastro
cCliMdtPs := SA1->A1_COD+SA1->A1_LOJA
nSizeSA1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
nSizeLoj := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))

aRotina :=  { { STR0001,	"AxPesqui"    , 0 , 1},; //"Pesquisar"
              { STR0002,	"MDT660PROC"  , 0 , 2},; //"Visualizar"
              { STR0003,	"MDT660PROC"  , 0 , 3},; //"Incluir"
              { STR0004,	"MDT660PROC"  , 0 , 4},; //"Alterar"
              { STR0005,	"MDT660PROC"  , 0 , 5, 3} } //"Excluir"
              
If TNS->(FieldPos("TNS_PRESEN")) > 0
	aADD(aRotina,{STR0010,"MDTA660Leg", 0 , 6})  //"Legenda"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := OemtoAnsi(STR0006) //"Componentes"
PRIVATE aCHKDEL := {}, bNGGRAVA

aCHOICE := {}
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("TNQ")
While !Eof() .and. SX3->X3_ARQUIVO == "TNQ"
    If SX3->X3_CAMPO != "TNQ_CLIENT" .AND. SX3->X3_CAMPO != "TNQ_LOJA" .AND. SX3->X3_CAMPO != "TNQ_FILIAL"
    	AADD(aCHOICE, SX3->X3_CAMPO)
	Endif
	dbSkip()
End	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TNQ")
Set Filter To TNQ->(TNQ_CLIENT+TNQ_LOJA) == cCliMdtps
DbSetorder(6)  //TNQ_FILIAL+TNQ_CLIENT+TNQ_LOJA+TNQ_MANDAT+TNQ_FILMAT+TNQ_MAT+DTOS(TNQ_DTSAID)
If TNS->(FieldPos("TNS_PRESEN")) > 0
	mBrowse( 6, 1,22,75,"TNQ",,,,,,MDTA660Cor())
Else
	mBrowse( 6, 1,22,75,"TNQ")
Endif

DbSelectArea("TNQ")
DbSetorder(6)
DbSelectArea("TNO")
DbSetorder(6)              

aROTINA := aCLONE(oldROTINA)
RestArea(aArea)
cCadastro := oldCad

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT660NOM³  Autor ³Andre Perez Alvarez    ³ Data ³ 24/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do funcionario no browse da TNQ.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT660NOM()

Local cDesc := ""
Local aArea := GetArea()

cDesc := Posicione("SRA",1,xFilial("SRA",TNQ->TNQ_FILMAT)+TNQ->TNQ_MAT,"RA_NOME")

RestArea(aArea)
Return cDesc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A660DESTIN³ Autor ³Denis Hyroshi de Souza ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Troca F3 do campo TNQ_MAT                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A660DESTIN()
Local aArea := GetArea()

aTROCAF3 := {}

If lSigaMdtPS
	If SuperGetMv("MV_MDTF3CO",.F.,"2") == "1"
		AADD(aTROCAF3,{"TNQ_MAT","MDTTNO"})
	Endif
	If Len(aTROCAF3) == 0
		AADD(aTROCAF3,{"TNQ_MAT","MDTNGQ"})
	Endif
Else
	If SuperGetMv("MV_MDTF3CO",.F.,"2") == "1"
		AADD(aTROCAF3,{"TNQ_MAT","TNO"})
	Endif
	If Len(aTROCAF3) == 0
		If lCpoTNQ
			AADD(aTROCAF3,{"TNQ_MAT","NGQ"})
		Else
			AADD(aTROCAF3,{"TNQ_MAT","SRA"})
		Endif
	Endif
Endif

RestArea(aArea)  
Return .t.   

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT660DEMI
Verifica se o funcionário demitido faz parte da CIPA, " componente "

@author Guilherme Freudenburg
@since 02/09/2014
@sample GPEA010, MDTA660
@return
/*/
//---------------------------------------------------------------------
Function MDT660DEMI()

Local lSigaMdtPS := SuperGetMv("MV_MDTPS",.F.,"N") == "S" 
Local aAreaSRA := GetArea()//Salva o registro posicionado
Local aAreaTNQ
Local nAcao:=0
Local lComp := .F.  
  
If !Empty(M->RA_DEMISSA) .And. !lSigaMdtps//Verifica se a data de demissão esta preenchida
	dbSelectArea("TNQ")
	dbSetOrder(2)//TNQ_FILIAL+TNQ_MAT+TNQ_MANDAT         
	If dbSeek(xFilial("TNQ")+SRA->RA_MAT)//Verifica se funcionário faz parte dos componentes
		aAreaTNQ := GetArea()
		While TNQ->(!Eof()) .And. xFilial("TNQ") == TNQ->TNQ_FILIAL .And. SRA->RA_MAT == TNQ->TNQ_MAT .And. !lComp
			If Empty(TNQ->TNQ_DTSAID)//Verifica se tem algum mandato com a data de saida vazia
				lComp := .T.	
			Endif
			TNQ->(dbSkip())
		End	
		RestArea(aAreaTNQ) 
		If lComp
			nAcao := Aviso(STR0012,STR0026+Alltrim(SRA->RA_NOME)+STR0027,{STR0030,STR0031,STR0032})//O Funcionário ###" é um componente da CIPA, deseja informar a data de Saída Manualmente ou pela data de Demissão ?"  ## Manual ## Demissão ## Sair
			If nAcao == 1//Manualmente
				MDTA660()//Chama rotina de Componentes da cipa
			Endif
			If nAcao == 2//Pela data de Demissão
				While TNQ->(!Eof()) .And. xFilial("TNQ") == TNQ->TNQ_FILIAL .And. SRA->RA_MAT == TNQ->TNQ_MAT
					If Empty(TNQ->TNQ_DTSAID)//Verifica se a data de saida esta vazia
						Reclock('TNQ',.F.)
							TNQ->TNQ_DTSAID:=SRA->RA_DEMISSA//Prenche a data de Saida com o valo da data de Demissão
	   					TNQ->(MsUnLock())    
					Endif
					TNQ->(dbSkip())
				End
			Endif   
		Endif        
	Endif  
Endif

RestArea(aAreaSRA)
   
Return .T.     

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT660SAID  
Verifica se a data de Demissão é menor que a de saida da CIPA

@author Guilherme Freudenburg   
@since 02/09/2014
@sample MDTA660
@return
/*/
//---------------------------------------------------------------------
Function MDT660SAID() 
   
Local lRet:= .T. 
Local aAreaTNQ := GetArea()//Salva o registro posicionado
	
	If !Empty(M->TNQ_DTSAID)//Verifica se a data de saida nao esta vazia
		dbSelectArea("SRA")
		dbSetOrder(1)
		dbSeek(xFilial("SRA")+M->TNQ_MAT)
		If !Empty(SRA->RA_DEMISSA)//Verifica se a data de demissão esta preenchida
			If SRA->RA_DEMISSA <= M->TNQ_DTSAID//Verifica se a data de demissão é menor que a de saida
				ShowHelpDlg(STR0012,{STR0028},1,{STR0029},2)//"ATENÇÃO" ##"A data de Demissão é menor que a de saída do Mandato."##"Favor informar uma data de Saída maior."
				lRet:= .F.
			Endif  
		Endif
	Endif      
RestArea(aAreaTNQ)   
Return lRet  

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT660WHEN
Verifica se o MDTA660 foi chamado pela função MDT660DEMI,
caso isso ocorra fechará os campos.

@param nCmp Numerico Indica qual campo está utilizando o When: 1 - TNQ_TIPCOM, 2 - TNQ_INDICA, 3 - TNQ_INDFUN

@author Guilherme Freudenburg
@since 02/09/2014
@sample MDTA660  
@return
/*/
//---------------------------------------------------------------------
Function MDT660WHEN(nCmp)
Return !( IsInCallStack( "MDT660DEMI" ) )

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT660INC
Verifica se o Membro esta sendo reeleito pela 2º vez consecutiva.
Conforme a lei não é permitido.

@author Jean Pytter da Costa
@since 26/08/2015
@sample MDT660INC  
@return
/*/
//---------------------------------------------------------------------
Function MDT660INC()

	Local aArea		:= GetArea()
	Local lRet		:= .T.
	Local nCont		:= 0 //Contador de reeleições
	Local dMandAnt	:= 0 //Ano do Mandato Anterior do Membro
	Local dMandPost	:= 0 //Ano do Mandato Posterior do Membro
	Local dMandSeg	:= 0 //Data dois anos antes ou depois
	Local dMandPri	:= 0 //Data um ano antes ou depois
	Local lEleito	:= .F. //Se esta sendo eleito, por exemplo entre 2015 e 2017, no caso 2016. 

	cAliasTNN := GetNextAlias()
	cTabTNN := RetSqlName("TNN")
	cTabTNQ := RetSqlName("TNQ")

	//Filtra todos Mandatos que o Membro atual foi eleito por ordem de Data de Inicio
	cIndex := CriaTrab( NIL , .F. )
	cQuery := "SELECT TNN.TNN_FILIAL, TNN.TNN_MANDAT, TNN.TNN_DTINIC, TNQ.TNQ_MAT, TNQ.TNQ_MANDAT"
	cQuery += "FROM " + cTabTNQ + " TNQ "
	cQuery += "INNER JOIN " + cTabTNN + " TNN ON "
	cQuery += 		"TNN.TNN_MANDAT = TNQ.TNQ_MANDAT AND "
	cQuery += 		"TNQ.TNQ_MAT = '" + M->TNQ_MAT + "' AND "
	cQuery += 		"TNN.TNN_FILIAL = '" + xFilial("TNN") + "' AND "
	cQuery += 		"TNN.D_E_L_E_T_ != '*'"
	cQuery += "WHERE "
	cQuery += 		"TNQ.D_E_L_E_T_ != '*' AND TNQ.TNQ_INDICA = '2' "
	cQuery += "ORDER BY TNN.TNN_DTINIC"
	cQuery := ChangeQuery(cQuery)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTNN,.T.,.T.)
					
	DbSelectArea( "TNN" )
	DbSetOrder(1)//TNN_FILIAL+TNN_MANDAT
	If DbSeek( xFilial( "TNN" ) + M->TNQ_MANDAT )
			
		dMandAtu := Year( TNN->TNN_DTINIC ) //Ano do mandato que esta sendo incluso
			
		DbSelectArea( cAliasTNN )
		DbGoTop()
		While !Eof() .And. ( cAliasTNN )->TNQ_MAT == M->TNQ_MAT

			dMandMem := Year( STOD( ( cAliasTNN )->TNN_DTINIC ) ) //Ano em que o membro participou da CIPA

			If ( dMandMem + 2 == dMandAtu .Or. dMandMem - 2 == dMandAtu ) //Verifica se foi eleito dois anos antes ou depois
				nCont++
				dMandSeg := dMandMem
			EndIf
			If ( dMandMem + 1 == dMandAtu .Or. dMandMem - 1 == dMandAtu ) //Verifica se foi eleito um ano antes ou depois
				nCont++
				dMandPri := dMandMem
			EndIf
			
			//Caso estiver sendo incluso um Membro no ano retroativo
			//-------------------
			dMandAnt	:= If( dMandAtu - 1 == dMandMem, dMandMem, dMandAnt ) //Data Anterior ao incluso
			dMandPost	:= If( dMandAtu + 1 == dMandMem, dMandMem, dMandPost ) //Data Posterior ao incluso
			//-------------------
			
			//Verifica se ja foi eleito no ano anterior e posterior
			If dMandAnt + 1 == dMandAtu .And. dMandPost - 1 == dMandAtu
				lEleito := .T.
				exit
			EndIf
			
			//Verifica se no próximo e no outro ano ele é membro, no caso se atual é 2016 e ele ja foi membro em 2017 e 2018
			//No caso esta sendo feito uma inclusão retroativa
			If dMandAtu + 2 == dMandSeg .And. dMandAtu + 1 == dMandPri
				lEleito := .T.
				exit
			EndIf
			
			//Verifica datas retroativas, no caso se atual é 2016 e se ele ja foi membro em 2014 e 2015
			//Não é possivel mais de uma reeleição em anos seguidos.
			If dMandAtu - 2 == dMandSeg .And. dMandAtu - 1 == dMandPri
				lEleito := .T.
				exit
			EndIf 
			
			DbSelectArea( cAliasTNN )
			( cAliasTNN )->( DbSkip() )
		End
		
		//Verifica se data de inclusão esta entre alguma data, por exemplo entre 2014 e 2017.
		//É zerado o contador, pois é possivel incluir.
		If !( lEleito )
			If dMandAnt == 0 .or. dMandPost == 0
				nCont := 0
			EndIf
		EndIf
		
		If nCont > 1 .Or. lEleito
			ShowHelpDlg( STR0012 , ;//"Atenção"
			{ STR0033 } , 1 , ; //"O mandato dos membros eleitos da CIPA terá a duração de um ano, permitida uma reeleição."
			{ STR0034 } , 1 ) //"Selecionar outro membro para o mandato, pois esse membro já foi reeleito uma vez."
			lRet := .F.
		EndIf	

	EndIf	
		
	RestArea(aArea)
	
Return lRet