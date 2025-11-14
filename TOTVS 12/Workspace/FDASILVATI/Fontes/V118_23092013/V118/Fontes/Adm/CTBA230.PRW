#Include "CTBA230.Ch"
#Include "PROTHEUS.Ch"
#Include  "FONT.CH"
#Include  "COLORS.CH"

STATIC __lBlind := IsBlind()
Static lFWCodFil := FindFunction("FWCodFil")
Static lDefTopCTB   := IfDefTopCTB()
Static _nQtdEntid	:= If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
Static lCtbIsCube := FindFunction("CtbIsCube")
//AMARRACAO
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ctba230  ³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Aglutina‡„o de dados Configurada. (Modelo B)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctba230()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ N„o h                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba230(lBat)

Local cCadastro:= STR0001  		//"Consolida‡„o de Empresas / Filiais"

Local cMensagem:= ""

Local nOpca
Local aSays 		:= {}
Local aButtons		:= {}


DEFAULT lBat	:= .F.

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

If Ctb240Emp() //Se estiver na empresa/filial DESTINO (de acordo com o param. MV_CONSOLD
    If __lBlind .Or. lBat
		BatchProcess( 	cCadastro, 	STR0009 + Chr(13) + Chr(10) +;
									STR0010, "CTB230",;
						{ || Ct230Proc(.T.) },;
						{ || .F. }) 
    	Return .T.
    Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de aviso - processar exclusivo			         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMensagem := STR0004+chr(13)  		//"E' melhor que os arquivos associados a"
	cMensagem += STR0005+chr(13)  		//"esta rotina nao  estejam  em  uso  por"
	cMensagem += STR0006+chr(13)  		//"outras esta‡”es."
	cMensagem += STR0007+chr(13)  		//"Fa‡a com que os outros usu rios saiam do"
	cMensagem += STR0008+chr(13)  		//"sistema."
	IF !MsgYesNo(cMensagem,STR0009)		//"ATEN€ŽO"
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01     // Cod. Roteiro Consolidacao                    ³
	//³ mv_par02     // da data                                      ³
	//³ mv_par03     // Ate a data                                   ³
	//³ mv_par04     // Apaga? Periodo/Tudo                   		 ³
	//³ mv_par05     // Escolhe Moeda?                               ³
	//³ mv_par06     // Qual Moeda?                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("CTB230",.f.)
	AADD(aSays,STR0009 )	//Este programa tem como objetivo aglutinar os saldos conforme configurado 
	AADD(aSays,STR0010 )	//pelo usuario na Rotina de Consolidacao.
	AADD(aSays,STR0011 )	//

	AADD(aButtons, { 5,.T.,{|| Pergunte("CTB230",.T. ) } }) 
	AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CtbOk(), FechaBatch(), nOpca:=0 ) }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons,, 160 )

	IF nOpca == 1
		If FindFunction("CTBSERIALI")
			If !CTBSerialI("CTBPROC","OFF")
				Return
			Endif
		EndIf
		Processa({|lEnd| CT230Proc()})
		If FindFunction("CTBSERIALI")
			CTBSerialF("CTBPROC","OFF")
		EndIf
	Endif	
Endif

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ct230Proc³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Inicia o processamento dos arquivos de consolidacao        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Proc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ N„o h                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230Proc(lBat)

Local lRet := .T.
Local cCodigo := mv_par01 //Codigo do Roteiro de Consolidacao
Local cEmpOri := ""
Local cFilOri := ""                  
Local cOrdem  := ""
Local dDataIni:= mv_par02
Local dDataFim:= mv_par03                                                          
Local nMoedas 	:= 0
Local cMoeda 	:= ""                      
Local nRegTotal := 0
Local nRegCT1   := 0
Local nRegCTT   := 0
Local nRegCTD   := 0
Local nRegCTH   := 0
Local aCampos   := {}
Local lDelFisico	:=	GetNewPar('MV_CTB230D',.T.)
Local cCpoDebito	:= ""
Local cCpoCredito	:= ""
Local cCpoChDeb		:= ""
Local cCpoChCre		:= ""
Local nX

#IFDEF TOP
	Local aAlias 	:= {}
	Local cChave   := ""
	Local cQuery	:= ""
	Local nMax		:= 0
	Local i
#ENDIF	

DEFAULT lBat	:= .F.

If mv_par05 == 2						// Considera Moeda Especifica
	aCtbMoeda  	:= CtbMoeda(mv_par06)
	If Empty(aCtbMoeda[1])                       
   	   Help(" ",1,"NOMOEDA")
	   TRB->(DbCloseArea())
	   Return .F.
	EndIf
	nMoedas  := 1
	cMoeda := aCtbMoeda[1]
Else
	nMoedas := __nQuantas
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄC
//³VALIDACAO DE AMARRAÇÕES E BLOQUEIOS DE MOEDA/CALENDARIO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄC
If CtVlDTMoed(dDataIni,dDataFim,mv_par05,mv_par06)
	// Se houver moeda, data ou data em moeda com status bloqueado.
	Return .F.
EndIf

If	!(	MA280FLock("CT1") .And.;
		MA280FLock("CT2") .And.;
		MA280FLock("CT3") .And.;
		MA280FLock("CT4") .And.;
		MA280FLock("CT6") .And.;
		MA280FLock("CT7") .And.;
		MA280FLock("CTC") .And.;
		MA280FLock("CTD") .And.;
		MA280FLock("CTF") .And.;
		MA280FLock("CTI") .And.;
		MA280FLock("CTH") .And.;
		MA280FLock("CTB") .And.;
		MA280FLock("CTT") .And.; 
		MA280FLock("CVX") .And.;
		MA280FLock("CVY") )
     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
     //³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     dbCloseAll()
     OpenFile(SubStr(cNumEmp,1,2))
     Return .T.
Else
	If mv_par04 == 2					// Apaga os arquivos
		#IFDEF TOP	
			If ( TcSrvType()!="AS/400" ) .And. lDelFisico
				aAlias := {"CT2","CT3","CT4","CT6","CT7","CTC","CTF","CTI","CVX","CVY"}
				For i := 1 to Len(aAlias)								
    				nMax := (aAlias[i])->(LastRec())
					cQuery := "DELETE FROM "+RetSqlName(aAlias[i])
					cQuery += " WHERE " 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Executa a string de execucao no banco para os proximos 1024 registro a fim de nao estourar o log do SGBD³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
					For nX := 1 To nMax STEP 1024
						cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+1023,10,0)+""
						TcSqlExec(cQuery+cChave)
					Next nX
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³A tabela eh fechada para restaurar o buffer da aplicacao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea(aAlias[i])
					dbCloseArea()
					ChkFile(aAlias[i],.F.)					
				Next
			Else
	    #ENDIF
				dbSelectArea("CT2")
				RetIndex("CT2")
				Zap
				dbSelectArea("CT3")
				RetIndex("CT3")
				Zap
				dbSelectArea("CT4")
				RetIndex("CT4")
				Zap         
				dbSelectArea("CT6")
				RetIndex("CT6")
				Zap
				dbSelectArea("CT7")
				RetIndex("CT7")
				Zap
				dbSelectArea("CTC")
				RetIndex("CTC")
				Zap
				dbSelectArea("CTF")
				RetIndex("CTF")
				Zap            
				dbSelectArea("CTI")
				RetIndex("CTI")
				Zap
		#IFDEF TOP	
			Endif
		#ENDIF
		DbCloseAll()
		OpenFile(SubStr(cNumEmp,1,2))
	Else						// Zera somente o periodo informado
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Zera valores de saldos no periodo a consolidar     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Ct230Apaga()
	EndIf
EndIf			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica numero de decimais.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
nOldOrd  := IndexOrd()
nOldSX3  := Recno()
dbSetOrder(2)
dbSeek("CT7_DEBITO")
nTamanho  := X3_TAMANHO	
nDecimais := X3_DECIMAL
dbSetOrder(nOldOrd)
DbGoto(nOldSx3)

aCampos		:= {{"DTSALDO","D",8,0},;
  				 {"CONTA","C",Len(CriaVar("CT1_CONTA")),0},;				 		 
				 {"CUSTO","C",Len(CriaVar("CTT_CUSTO")),0},;
				 {"ITEM","C",Len(CriaVar("CTD_ITEM")),0},;						 
 				 {"CLVL","C",Len(CriaVar("CTH_CLVL")),0},;						 
 				 {"DEBITO","N",nTamanho,nDecimais},;						 
 				 {"CREDITO","N",nTamanho,nDecimais},;						         
 				 {"MOEDA","C",Len(CriaVar("CT7_MOEDA")),0},;						 
 				 {"TPSALDO","C",Len(CriaVar("CT7_TPSALD")),0}}

cNomeArq:=CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "TRB", NIL, .F. )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd1	:= CriaTrab(Nil, .F.)
cChave1		:= "DTOS(DTSALDO)+CONTA+CUSTO+ITEM+CLVL+MOEDA+TPSALDO"
IndRegua("TRB",cArqInd1,cChave1,,,STR0015)  //"Selecionando Registros..."
dbClearIndex()

cArqInd2	:= CriaTrab(Nil, .F.)
cChave2		:= "MOEDA+TPSALDO+CONTA+CUSTO+ITEM+CLVL+DTOS(DTSALDO)"
IndRegua("TRB",cArqInd2,cChave2,,,STR0015)  //"Selecionando Registros..."
dbClearIndex() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivo temporario NOVAS ENTIDADES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {}
cCpoChave := "" 

AADD(aCampos,{"CT2_MOEDLC"	,"C",TamSx3('CT2_MOEDLC')[1],0}) 
AADD(aCampos,{"CT2_DATA" 	,"D",8,0})
AADD(aCampos,{"CT2_TPSALD"	,"C",TamSx3('CT2_TPSALD')[1],0})  
AADD(aCampos,{"CT2_DC"		,"C",TamSx3('CT2_DC')[1],0})  
AADD(aCampos,{"CT2_VALOR"	,"N",TamSx3('CT2_VALOR')[1],TamSx3('CT2_VALOR')[2]}) 
AADD(aCampos,{"CT2_DEBITO"	,"C",TamSx3('CT2_DEBITO')[1],TamSx3('CT2_DEBITO')[2]})  
AADD(aCampos,{"CT2_CREDIT"	,"C",TamSx3('CT2_CREDIT')[1],TamSx3('CT2_CREDIT')[2]})  
AADD(aCampos,{"CT2_CCD"		,"C",TamSx3('CT2_CCD')[1],TamSx3('CT2_CCD')[2]})  
AADD(aCampos,{"CT2_CCC"		,"C",TamSx3('CT2_CCC')[1],TamSx3('CT2_CCC')[2]})  
AADD(aCampos,{"CT2_ITEMD"	,"C",TamSx3('CT2_ITEMD')[1],TamSx3('CT2_ITEMD')[2]}) 
AADD(aCampos,{"CT2_ITEMC"	,"C",TamSx3('CT2_ITEMC')[1],TamSx3('CT2_ITEMC')[2]}) 
AADD(aCampos,{"CT2_CLVLDB"	,"C",TamSx3('CT2_CLVLDB')[1],TamSx3('CT2_CLVLDB')[2]}) 
AADD(aCampos,{"CT2_CLVLCR"	,"C",TamSx3('CT2_CLVLCR')[1],TamSx3('CT2_CLVLCR')[2]}) 

cCpoChDeb	:= "+CT2_DEBITO+CT2_CCD+CT2_ITEMD+CT2_CLVLDB" 
cCpoChCre	:= "+CT2_CREDIT+CT2_CCC+CT2_ITEMC+CT2_CLVLCR"

For nX:=5 To _nQtdEntid 
	cCpoDebito	:= "CT2_EC"+StrZero(nX,2)+"DB"
	cCpoCredito	:= "CT2_EC"+StrZero(nX,2)+"CR"
	AADD(aCampos,{cCpoDebito	,"C",TamSx3(cCpoDebito)[1],0})  
	AADD(aCampos,{cCpoCredito	,"C",TamSx3(cCpoCredito)[1],0}) 	
	cCpoChDeb += "+" + cCpoDebito
	cCpoChCre += "+" + cCpoCredito 	
Next nX

cNomeArqEnt	:= CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArqEnt, "TRB2", NIL, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice Debito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd3	:= CriaTrab(Nil, .F.)
cChave3		:= "CT2_MOEDLC+DTOS(CT2_DATA)+CT2_TPSALD+CT2_DC"+cCpoChDeb
IndRegua("TRB2",cArqInd3,cChave3,,,STR0015)  //"Selecionando Registros..."
dbClearIndex() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice Credito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd4	:= CriaTrab(Nil, .F.)
cChave4		:= "CT2_MOEDLC+DTOS(CT2_DATA)+CT2_TPSALD+CT2_DC"+cCpoChCre
IndRegua("TRB2",cArqInd4,cChave4,,,STR0015)  //"Selecionando Registros..."
dbClearIndex() 

dbSelectArea("TRB2")    
dbSetIndex(cArqInd3+OrdBagExt()) 
dbSetIndex(cArqInd4+OrdBagExt())
dbSetOrder(1)

dbSelectArea("TRB")
dbSetIndex(cArqInd1+OrdBagExt())
dbSetIndex(cArqInd2+OrdBagExt())
dbSetOrder(1)

nRegCT1	  := CT1->(RecCount())
nRegCTD	  := CTD->(RecCount())
nRegCTH	  := CTH->(RecCount())
nRegCTT	  := CTT->(RecCount())

nRegTotal := nRegCT1+nRegCTD+nRegCTh+nRegCTT

If ! lBat
	ProcRegua(nRegTotal)
Endif
	
dbSelectArea("CTB")               
dbSetOrder(2)
dbSeek(xFilial("CTB")+cCodigo)
If Found()                        	
	While !Eof() .And. CTB->CTB_CODIGO == cCodigo
		// Abre SX2 das Empresas Selecionadas - Se elemento em bco -> empresa ja foi aberta
		// anteriormente                         
		Ct230Open(CTB->CTB_EMPORI)
		cFilX		:= CTB->CTB_FILORI
		cEmpOri 	:= CTB->CTB_EMPORI
		cFilOri		:= CTB->CTB_FILORI
		cOrdem  	:= CTB->CTB_ORDEM

		While !Eof() .And. 	CTB->CTB_CODIGO == cCodigo .And. CTB->CTB_ORDEM == cOrdem 	.And.;
						 	CTB->CTB_EMPORI == cEmpOri .And. CTB->CTB_FILORI == cFilOri
			Ct230RCons(dDataIni,dDataFim,cMoeda,nMoedas,cCodigo,cFilX)	

			If !lRet
				Exit
			EndIf	
					
			dbSelectArea("CTB")
			cEmpOri := CTB->CTB_EMPORI
			cFilOri := CTB->CTB_FILORI
			cOrdem	:= CTB->CTB_ORDEM	
			dbSkip()
		End         
	End	            
	Ct230Saldo("CT7",1)			
	Ct230Saldo("CT3",1)
	Ct230Saldo("CT4",1)
	Ct230Saldo("CTI",1)
	If lCtbIsCube .And. CtbIsCube()
		Ct230SldEnt()
	EndIf
Endif

DbSelectArea("CT1")
TRB->(DbCloseArea())
If Select("cNomeArq") = 0
	Ferase( cNomeArq+GetDBExtension() )      
	Ferase( cArqInd1+OrdBagExt() )
	Ferase( cArqInd2+OrdBagExt() )
EndIf

If Select("TRB2") > 0
	DbSelectArea("TRB2")
	TRB2->(DbCloseArea())
	Ferase( cNomeArqEnt+GetDBExtension() )      
	Ferase( cArqInd3+OrdBagExt() )
	Ferase( cArqInd4+OrdBagExt() )
EndIf		

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230Saldo³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera Registro de arquivo de Saldo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Saldo(cAlias,nOrder)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ExpC1 = Alias do Arquivo                                    ³±±
±±³           ³ExpN1 = Ordem                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230Saldo(cAlias,nOrder)

Local aSaveArea 	:= GetArea()         
Local dDtInicial 	:= Criavar("CT7_DATA")
Local nAtuDebAnt    := 0
Local nAtuCrdAnt    := 0
Local nVlAtuDeb     := 0 
Local nVlAtuCrd     := 0
Local nSlDebAnt     := 0
Local nSlCrdAnt    := 0
Local cChave 		:= ""
Local lOk			:= .F.
LocaL cChave1       := ""
LocaL cChave1Ant    := ""

dbSelectArea("TRB")
dbSetOrder(2) 
dbGotop()          
dDtInicial := TRB->DTSALDO
While !Eof()
		
	If cAlias == "CT7" .And. !Empty(TRB->CONTA) .And. Empty(TRB->CUSTO) .And. Empty(TRB->ITEM).And. Empty(TRB->CLVL)
		cChave	:= TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+DTOS(TRB->DTSALDO)
		lOk 	:= .T.
	ElseIf cAlias == "CT3" .And. !Empty(TRB->CUSTO) .And. Empty(TRB->ITEM).And. Empty(TRB->CLVL)
		cChave	:= TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+TRB->CUSTO+DTOS(TRB->DTSALDO)	
		lOk 	:= .T.
	ElseIf cAlias == "CT4" .And. !Empty(TRB->ITEM) .And. Empty(TRB->CLVL)
		cChave	:= TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+TRB->CUSTO+TRB->ITEM+DTOS(TRB->DTSALDO)	
		lOk 	:= .T.		
	ElseIf cAlias == "CTI" .And. !Empty(TRB->CLVL)
		cChave	:= TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+TRB->CUSTO+TRB->ITEM+TRB->CLVL+DTOS(TRB->DTSALDO)	
		lOk 	:= .T.				
	Endif 
	cChave1 := TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+TRB->CUSTO+TRB->ITEM+TRB->CLVL
	
	If lOk
		dbSelectArea(cAlias)
		dbSetOrder(nOrder)
 		DbSeek(xFilial(cAlias)+cChave,.T.)
 		If !Found()
			Reclock(cAlias,.T.)
			If cChave1 == cChave1Ant
				nSlDebAnt := nAtuDebAnt
				nSlCrdAnt := nAtuCrdAnt
				nVlAtuDeb := nSlDebAnt + TRB->DEBITO
				nVlAtuCrd := nSlCrdAnt + TRB->CREDITO
			Else
				nSlDebAnt := 0
				nSlCrdAnt := 0
				nVlAtuDeb := TRB->DEBITO
				nVlAtuCrd := TRB->CREDITO	
			EndIf			
		Else
			Reclock(cAlias,.F.)
			nSlDebAnt := nAtuDebAnt
			nSlCrdAnt := nAtuCrdAnt
			nVlAtuDeb += nSlDebAnt + TRB->DEBITO
			nVlAtuCrd += nSlCrdAnt + TRB->CREDITO			
		Endif
		
		If cAlias == "CT3"
			&(cAlias + "_CUSTO") := TRB->CUSTO
		ElseIf cAlias == "CT4"
			&(cAlias + "_CUSTO") := TRB->CUSTO
			&(cAlias + "_ITEM")	 := TRB->ITEM
		ElseIf cAlias == "CTI"
			&(cAlias + "_CUSTO") := TRB->CUSTO
			&(cAlias + "_ITEM")	 := TRB->ITEM
			&(cAlias + "_CLVL")	 := TRB->CLVL
		Endif			
		
		&(cAlias + "_FILIAL") := xFilial(cAlias)
		&(cAlias + "_CONTA")  := TRB->CONTA
		&(cAlias + "_DATA")   := TRB->DTSALDO
		&(cAlias + "_MOEDA")  := TRB->MOEDA
		&(cAlias + "_TPSALD") := TRB->TPSALDO
		&(cAlias + "_DEBITO") := TRB->DEBITO
		&(cAlias + "_CREDIT") := TRB->CREDITO
		&(cAlias + "_ATUDEB") := nVlAtuDeb
		&(cAlias + "_ATUCRD") := nVlAtuCrd
		&(cAlias + "_ANTDEB") := nSlDebAnt
		&(cAlias + "_ANTCRD") := nSlCrdAnt		
		MsUnlock()
	Endif
	dbSelectArea("TRB")
	lOk := .F.     
	nAtuDebAnt := nVlAtuDeb
	nAtuCrdAnt := nVlAtuCrd
	cChave1Ant := TRB->MOEDA+TRB->TPSALDO+TRB->CONTA+TRB->CUSTO+TRB->ITEM+TRB->CLVL
	dbSkip()
End
                             
RestArea(aSaveArea)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230Ok   ³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Confirma processamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Ok()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Mensagem para confirmacao                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230OK()

Local cMensagem
Local cCodEmp	:= IIF(FindFunction("FWGRPCompany"), FWGRPCompany(),SM0->M0_CODIGO) 
Local cNomeEmp := IIF(FindFunction("FWFilialName"), FWFilialName(cEmpAnt,cFilAnt,2),SM0->M0_NOME)
Local cCodFil	:= IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
Local cNomeFil	:= IIF(FindFunction("FWFilialName"), FWFilialName(cEmpAnt,cFilAnt,1),SM0->M0_FILIAL)
 
If mv_par01 == 1
	cMensagem := STR0012+chr(13)		//"Os dados da empresa abaixo serao apagados"
	cMensagem += STR0002+cCodEmp+"-"+cNomeEmp+chr(13) //"Empresa : "
	cMensagem += STR0003+cCodFil+"-"+cNomeFil+chr(13)//"Filial  : "
	cMensagem += STR0013				//"Confirma Consolidacao nesta empresa?"
Else
	cMensagem := STR0013+chr(13)  //"Confirma Consolidacao nesta empresa?"
	cMensagem += STR0002+cCodEmp+"-"+cNomeEmp+chr(13) //"Empresa : "
	cMensagem += STR0003+cCodFil+"-"+cNomeFil        //"Filial : "
EndIf

Return MsgYesNo(cMensagem,STR0009)  //"Aten‡„o"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230Open ³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Abre arquivo do SX2                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Open(cEmpresa)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ExpC1 = Codigo da Empresa                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230Open(cEmpresa)

Local cArquivo
Local cIndice
Local cIndexKey

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Seleciona o arquivo SX2 da empresa ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArquivo := "SX2" + cEmpresa + "0"
cIndice  := "SX2" + cEmpresa + "01"
If(! File(Trim(cArquivo)+GetDBExtension() ))
	Final(cArquivo + STR0014)  //" n†o encontrado"
End

If Select("__SX2") <> 0
	dbSelectArea("__SX2")
	dbCloseArea()
EndIf	

dbUseArea(.T.,, cArquivo,"__SX2" , .T., .T.)  
If(! File(Trim(cIndice)+ OrdBagExt()))
	cIndexKey := "X2_CHAVE"
	IndRegua("__SX2",cIndice,cIndexKey,,,STR0015)  //"Selecionando Registros..."
	dbCommitAll()
	dbClearInd()
	dbSetIndex(cIndice+OrdBagExt())
Else
	dbSetIndex(cIndice+OrdBagExt())
Endif
dbSetOrder(1)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230Alias³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Abre arquivo origem                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Alias(cAlias,cModoSX2,cArquivo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ExpC1 = Alias do arquivo                                    ³±±
±±³           ³ExpC2 = Modo de acesso                                      ³±±
±±³           ³ExpC3 = Nome do arquivo                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230Alias(cAlias,cModoSX2,cArquivo,cModoEmp,cModoUni)

Local lRet := .T.

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Seleciona o arquivo a ser processado ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("__SX2")                     
dbSetOrder(1)
dbSeek(cAlias)
cModoSX2 := X2_MODO
If FieldPos("X2_MODOEMP")>0
	cModoEmp := X2_MODOEMP
Else
	cModoEmp := ''
EndIf
If FieldPos("X2_MODOUN")>0
	cModoUni := X2_MODOUN
Else
	cModoUni := ''
EndIf

#IFDEF TOP
	cArquivo := RetArq(__cRdd,Trim(__SX2->X2_ARQUIVO),.T.)
#ELSE
	cArquivo := RetArq(__cRdd,AllTrim(__SX2->X2_PATH)+Trim(__SX2->X2_ARQUIVO),.T.)
	If !MsFile(cArquivo)
		dbCloseArea()
		lRet := .F.
		Help(" ",1,"CT230ERR")					// Erro na abertura do arquivo
	End
	If lRet 
		MsOpenDbf(.T.,__cRdd,cArquivo, "Aglutina", .T., .F.)
		OpenIndx(cAlias,.F.)
	EndIf
#ENDIF

Return lRet	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230Apaga³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Apaga periodo desejado                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230Apaga()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230Apaga()

Local dDataIni := mv_par02
Local dDataFim := mv_par03

#IFDEF TOP
	Local aAlias	:= {}
	Local cChave	:= ""
	Local cQuery	:= ""
	Local Ct220Del	:= ""
	Local nCountReg:= 0
	Local nMax		:= 0
	Local nMin		:= 0
	Local i
#ENDIF

#IFDEF TOP                                         		
	If ( TcSrvType()!="AS/400" )
		aAlias := {"CT2","CT3","CT4","CT6","CT7","CTC","CTF","CTI","CVX","CVY"}
		For i := 1 to Len(aAlias)
		
			dbSelectArea(aAlias[i])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica qual eh o maior e o menor Recno que satisfaca a selecao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Ct220Del	:= "Ct220Del"
			
			cQuery := "SELECT R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName(aAlias[i])
			cQuery += " WHERE " +aAlias[i]+"_FILIAL = '" + xFilial(aAlias[i])+"' AND "
			cQuery += aAlias[i]+"_DATA >= '" + DTOS(dDataIni)+ "' AND "					
			cQuery += aAlias[i]+"_DATA <= '" + DTOS(dDataFim)+ "' AND "					
			cQuery += " D_E_L_E_T_<>'*'"                                       
			cQuery += " ORDER BY RECNO"
			
			cQuery := ChangeQuery(cQuery)
			
			If ( Select ( "Ct220Del" ) <> 0 )
				dbSelectArea ( "Ct220Del" )
				dbCloseArea ()
			Endif			
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),Ct220Del)
			
			dbSelectArea(aAlias[i])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a string de execucao no banco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "DELETE FROM "+RetSqlName(aAlias[i])
			cQuery += " WHERE " + aAlias[i]+"_FILIAL = '" + xFilial(aAlias[i])+"' AND "
			cQuery += aAlias[i]+"_DATA >= '" + DTOS(dDataIni)+ "' AND "					
			cQuery += aAlias[i]+"_DATA <= '" + DTOS(dDataFim)+ "' AND "		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa a string de execucao no banco para os proximos 1024 registro a fim de nao estourar o log do SGBD³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			While Ct220Del->(!Eof())
			
				nMin := (Ct220Del)->RECNO
			
				nCountReg := 0
					
				While Ct220Del->(!Eof()) .and. nCountReg <= 4096
					
					nMax := (Ct220Del)->RECNO
					nCountReg++
					Ct220Del->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
				TcSqlExec(cQuery+cChave)
			
			End						
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A tabela eh fechada para restaurar o buffer da aplicacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(aAlias[i])
			dbCloseArea()
			ChkFile(aAlias[i],.F.)					
		Next
	Endif	
	
#ELSE
	// Lancamentos Contabeis
	dbSelectArea("CT2")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT2->CT2_FILIAL .And.;
			DTOS(CT2->CT2_DATA) <= DTOS(dDataFim)
		RecLock("CT2",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
	
	// Plano de Contas
	dbSelectArea("CT7")
	dbSetOrder(4)
	dbSeek(xFilial("CT7")+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial("CT7") == CT7->CT7_FILIAL .And.;
			DTOS(CT7->CT7_DATA) <= DTOS(dDataFim)
		RecLock("CT7",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Centro de Custo
	dbSelectArea("CT3")
	dbSetOrder(3)
	dbSeek(xFilial("CT3")+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial("CT3") == CT3->CT3_FILIAL .And.;
			DTOS(CT3->CT3_DATA) <= DTOS(dDataFim)
		RecLock("CT3",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Itens Contabeis
	dbSelectArea("CT4")
	dbSetOrder(3)
	dbSeek(xFilial("CT4")+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial("CT4") == CT4->CT4_FILIAL .And.;
			DTOS(CT4->CT4_DATA) <= DTOS(dDataFim)
		RecLock("CT4",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Classe de Valor
	dbSelectArea("CTI")
	dbSetOrder(3)
	dbSeek(xFilial("CTI")+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial("CTI") == CTI->CTI_FILIAL .And.;
			DTOS(CTI->CTI_DATA) <= DTOS(dDataFim)
		RecLock("CTI",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
	
	// Totais de Lote
	dbSelectArea("CT6")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT6->CT6_FILIAL .And.;
			DTOS(CT6->CT6_DATA) <= DTOS(dDataFim)
		RecLock("CT6",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Totais de Documento
	dbSelectArea("CTC")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTC->CTC_FILIAL .And.;
			DTOS(CTC->CTC_DATA) <= DTOS(dDataFim)
		RecLock("CTC",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Numeracao de Lote / Documento
	dbSelectArea("CTF")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTF->CTF_FILIAL .And.;
			DTOS(CTF->CTF_DATA) <= DTOS(dDataFim)
		RecLock("CTF",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
#ENDIF
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230RCons³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Aglutinacao dos saldos de acordo com o rot. consolidacao.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230RCons(dDataIni,dDataFim,cMoeda,nMoedas,cCodigo,cFilX) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ExpD1 = Data Inicial                                        ³±±
±±³           ³ExpD2 = Data Final                                          ³±±
±±³           ³ExpC1 = Moeda                                               ³±±
±±³           ³ExpN1 = Numero de Moedas                                    ³±±
±±³           ³ExpC2 = Codigo da Empresa                                   ³±±
±±³           ³ExpC3 = Codigo da Filial                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230RCons(dDataIni,dDataFim,cMoeda,nMoedas,cCodigo,cFilx)

Local aSaveArea := GetArea()
Local aSaldoCta :=	{}
Local aSaldoItem:=	{}
Local aSaldoCC	:=	{}
Local aSaldoClVl:=	{}
Local lConta 	:= .F.
Local lCusto	:= .F.
Local lItem		:= .F.
Local lClasse	:= .F.
Local cFilAntX  := cFilX
Local dDataAtu 	:= CriaVar("CT7_DATA")
Local cModoSX2 	:= ""
Local cModoEmp	:= ""
Local cModoUni	:= ""
Local cCodCta 	:= ""
Local cCodCC	:= ""
Local cCodItem	:= ""
Local cCodEmp	:= ""
Local cArquivo	:= ""
Local nTamCC	:= Len(CTB->CTB_CTTINI) 
Local nTamItem	:= Len(CTB->CTB_CTDINI) 
Local nTamClVl	:= Len(CTB->CTB_CTHINI) 
Local nCont		:= 0      
Local lCt230Trb	:= ExistBlock("CT230TRB")    
Local lRet		:= .T.

#IFDEF TOP            
	Local cAglutCT7	:= 'CT7'
	Local cAglutCT3	:= 'CT3'
	Local cCondCta 	:= ""
	Local cCondItem	:= ""
	Local cCondCC	:= ""	
#ENDIF	
				 	
// Recarrega variaveis
lConta 	:= .F.
lCusto	:= .F.                   
lItem	:= .F.
lClasse	:= .F.

If (!Empty(CTB->CTB_CTADES).And. !Empty(CTB->CTB_CT1INI) .And. !Empty(CTB->CTB_CT1FIM))	// Saldo a partir da Conta
	lConta := .T.
EndIf
If (!Empty(CTB->CTB_CCDES) .And. !Empty(CTB->CTB_CTTINI) .And. !Empty(CTB->CTB_CTTFIM))// Saldo a partir do C.Custo
	lCusto := .T.
Endif
If (!Empty(CTB->CTB_ITEMDE) .And. !Empty(CTB->CTB_CTDINI) .And. !Empty(CTB->CTB_CTDFIM))	// Saldo a partir do Item
	lItem := .T.
Endif
If (!Empty(CTB->CTB_CLVLDE) .And. !Empty(CTB->CTB_CTHINI) .And. !Empty(CTB->CTB_CTHFIM))		// Saldo a partir da classe
	lClasse := .T.
Endif

cCodemp := CTB->CTB_EMPORI

// Saldos Plano de Contas		           		 	
If lConta                         
	#IFDEF TOP
   		If TcSrvType() != "AS/400"                     

			if lClasse
				Ct230Alias("CTI",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			elseif lItem
				Ct230Alias("CT4",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			elseif lCusto
				Ct230Alias("CT3",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			else
				Ct230Alias("CT7",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			EndIf

			cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)

			For nCont := 1 to nMoedas      	 	
				If mv_par05 == 1
					cMoeda := StrZero(nCont,2)			
				Endif                            

				cAglutCT7 := "cAglutCT7"   		
				
				if lClasse
					cQuery := "SELECT SUM(CTI_DEBITO) DEBITO,"
					cQuery += "SUM(CTI_CREDIT) CREDITO ,"
					cQuery += "SUM(CTI_ANTDEB) ANTDEB ,"
					cQuery += "SUM(CTI_ANTCRD) ANTCRD ,"
					cQuery += "SUM(CTI_ATUDEB) ATUDEB ,"
					cQuery += "SUM(CTI_ATUCRD) ATUCRD ,"
					cQuery += "CTI_DATA DDATAATU "
					cQuery += "FROM "+ cArquivo +" CTI "
					cQuery += "WHERE CTI.CTI_FILIAL='"+cFilX+"' AND "
					cQuery += "CTI.CTI_CLVL>='"+CTB->CTB_CTHINI+"' AND "
					cQuery += "CTI.CTI_CLVL<='"+CTB->CTB_CTHINI+"' AND "				
					If lCusto 
						cQuery += "CTI.CTI_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
						cQuery += "CTI.CTI_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
					Endif           
					If lConta 
						cQuery += "CTI.CTI_CONTA>='"+CTB->CTB_CT1INI+"' AND "
						cQuery += "CTI.CTI_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
					Endif
					If lItem 
						cQuery += "CTI.CTI_ITEM>='"+CTB->CTB_CTDINI+"' AND "
						cQuery += "CTI.CTI_ITEM<='"+CTB->CTB_CTDINI+"' AND "
					Endif           
					cQuery += "CTI.CTI_MOEDA='"+cMoeda+"' AND "
		 			cQuery += "CTI.CTI_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
					cQuery += "CTI.CTI_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
					cQuery += "CTI.D_E_L_E_T_<>'*'"
					cQuery += "GROUP BY CTI_DATA"
				elseif lItem
					cQuery := "SELECT SUM(CT4_DEBITO) DEBITO,"
					cQuery += "SUM(CT4_CREDIT) CREDITO ,"
					cQuery += "SUM(CT4_ANTDEB) ANTDEB ,"
					cQuery += "SUM(CT4_ANTCRD) ANTCRD ,"
					cQuery += "SUM(CT4_ATUDEB) ATUDEB ,"
					cQuery += "SUM(CT4_ATUCRD) ATUCRD ,"
					cQuery += "CT4_DATA DDATAATU "
					cQuery += "FROM "+ cArquivo +" CT4 "
					cQuery += "WHERE CT4.CT4_FILIAL='"+cFilX+"' AND "
					cQuery += "CT4.CT4_ITEM>='"+CTB->CTB_CTDINI+"' AND "
					cQuery += "CT4.CT4_ITEM<='"+CTB->CTB_CTDINI+"' AND "
					If lCusto 
						cQuery += "CT4.CT4_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
						cQuery += "CT4.CT4_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
					Endif           
					If lConta 
						cQuery += "CT4.CT4_CONTA>='"+CTB->CTB_CT1INI+"' AND "
						cQuery += "CT4.CT4_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
					Endif
					cQuery += "CT4.CT4_MOEDA='"+cMoeda+"' AND "
		 			cQuery += "CT4.CT4_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
					cQuery += "CT4.CT4_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
					cQuery += "CT4.D_E_L_E_T_<>'*'"
					cQuery += "GROUP BY CT4_DATA"
				elseif lCusto
					cQuery := "SELECT SUM(CT3_DEBITO) DEBITO,"
					cQuery += "SUM(CT3_CREDIT) CREDITO ,"
					cQuery += "SUM(CT3_ANTDEB) ANTDEB ,"
					cQuery += "SUM(CT3_ANTCRD) ANTCRD ,"
					cQuery += "SUM(CT3_ATUDEB) ATUDEB ,"
					cQuery += "SUM(CT3_ATUCRD) ATUCRD ,"
					cQuery += "CT3_DATA DDATAATU "
					cQuery += "FROM "+ cArquivo +" CT3 "
					cQuery += "WHERE CT3.CT3_FILIAL='"+cFilX+"' AND "
					cQuery += "CT3.CT3_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
					cQuery += "CT3.CT3_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
					If lConta 
						cQuery += "CT3.CT3_CONTA>='"+CTB->CTB_CT1INI+"' AND "
						cQuery += "CT3.CT3_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
					EndIf
					cQuery += "CT3.CT3_MOEDA='"+cMoeda+"' AND "
		 			cQuery += "CT3.CT3_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
					cQuery += "CT3.CT3_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
					cQuery += "CT3.D_E_L_E_T_<>'*'"
					cQuery += "GROUP BY CT3_DATA"
				else
					cQuery := "SELECT SUM(CT7_DEBITO) DEBITO,"
					cQuery += "SUM(CT7_CREDIT) CREDITO ,"
					cQuery += "SUM(CT7_ANTDEB) ANTDEB ,"
					cQuery += "SUM(CT7_ANTCRD) ANTCRD ,"
					cQuery += "SUM(CT7_ATUDEB) ATUDEB ,"
					cQuery += "SUM(CT7_ATUCRD) ATUCRD ,"
					cQuery += "CT7_DATA DDATAATU "
					cQuery += "FROM "+ cArquivo +" CT7 "
					cQuery += "WHERE CT7.CT7_FILIAL='"+cFilX+"' AND "
					cQuery += "CT7.CT7_CONTA>='"+CTB->CTB_CT1INI+"' AND "
					cQuery += "CT7.CT7_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
					cQuery += "CT7.CT7_MOEDA='"+cMoeda+"' AND "
			 		cQuery += "CT7.CT7_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
					cQuery += "CT7.CT7_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
					cQuery += "CT7.D_E_L_E_T_<>'*'"
					cQuery += "GROUP BY CT7_DATA"
				EndIf
				
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAglutCT7,.T.,.F.)
				aTam := TamSx3('CT7_DEBITO')
				TcSetField(cAglutCT7,"DEBITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT7,"CREDITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT7,"ANTDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT7,"ANTCRD","N",aTam[1],aTam[2])
				TcSetField(cAglutCT7,"ATUDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT7,"ATUCRD","N",aTam[1],aTam[2])

				dbSelectArea(cAglutCT7)			                                   
				While !Eof()
					dDataAtu := cAglutCT7->DDATAATU
					AADD(aSaldoCta,(cAglutCT7)->DEBITO) 
					AADD(aSaldoCta,(cAglutCT7)->CREDITO) 
					AADD(aSaldoCta,(cAglutCT7)->ATUDEB) 					
					AADD(aSaldoCta,(cAglutCT7)->ATUCRD) 
					AADD(aSaldoCta,(cAglutCT7)->ANTDEB) 
					AADD(aSaldoCta,(cAglutCT7)->ANTCRD) 															
					cKey := (dDataAtu+CTB->CTB_CTADES+Space(Len(CTB->CTB_CCDES))+Space(Len(CTB->CTB_ITEMDE))+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)

                    If lCt230Trb
                    	lRet := ExecBlock("CT230TRB",.F.,.F.,{CTB->CTB_CTADES,Space(Len(CTB->CTB_CCDES)),Space(Len(CTB->CTB_ITEMDE)),Space(Len(CTB->CTB_CLVLDE))})
                    Endif
                    
					If lRet
						Ct230GrTrb("CT7",cKey,cMoeda,aSaldoCta,dDataAtu)					
					Endif
					
					aSaldoCta := {}                                 
					dbSelectArea(cAglutCT7)
					dbSkip()
				End
				dbSelectArea(cAglutCT7)
				dbCloseArea()      
			Next
		Else
	#ENDIF
		// Abre a area "Aglutina" -> dados origem
		Ct230Alias("CT7",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
		cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)
		For nCont := 1 to nMoedas      	 	
			If mv_par05 == 1
				cMoeda := StrZero(nCont,2)			
			Endif                            
		
			dbSelectArea("Aglutina")
			dbSetOrder(4)
			dbSeek(cFilX+dtos(dDataIni)+CTB->CTB_CT1INI,.T.)

			While !Eof() .And.   Aglutina->CT7_DATA <= dDataFim .And.;
				Aglutina->CT7_DATA >= dDataIni 
				
				If 	Aglutina->CT7_CONTA > CTB->CTB_CT1FIM  .Or. ;
					Aglutina->CT7_CONTA < CTB->CTB_CT1INI
					dbSkip()
		   			Loop
		   		Endif                          
		   		
		   		If Aglutina->CT7_MOEDA <> cMoeda
					dbSkip()
		   			Loop
		   		Endif                          		   		

		   		If Aglutina->CT7_TPSALD <> CTB->CTB_TPSLDO
					dbSkip()
		   			Loop
		   		Endif                          		   		
		
				dDataAtu := Aglutina->CT7_DATA
				//Calculo os Saldos de acordo com o Roteiro de Consolidacao
				aSaldoCta := SldCns("CT7",CTB->CTB_CT1INI,CTB->CTB_CT1FIM,Space(nTamCC),Space(nTamCc),Space(nTamItem),Space(nTamItem),Space(nTamClvl),Space(nTamClvl),dDataAtu,cMoeda,CTB->CTB_TPSLDO,cFilx,.T.,.F.,.F.,.F.)		 
				cKey := (DTOS(dDataAtu)+CTB->CTB_CTADES+Space(Len(CTB->CTB_CCDES))+Space(Len(CTB->CTB_ITEMDE))+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)
				Ct230GrTrb("CT7",cKey,cMoeda,aSaldoCta,dDataAtu)
				aSaldoCta := {}
				dbSelectArea("Aglutina")
				dbSkip()
			End                                                  
		Next        
		cFilX := cFilAntX	
		dbSelectArea("Aglutina")
		dbCloseArea ()
	#IFDEF TOP
		Endif
	#ENDIF
EndIf                
                    

// Saldos Centro de Custo
If lCusto
	#IFDEF TOP
   		If TcSrvType() != "AS/400"                     			
			Ct230Alias("CT3",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)
		
			If lConta 
				cCondCta := "CT3.CT3_CONTA>='"+CTB->CTB_CT1INI+"' AND "
				cCondCta += "CT3.CT3_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
			Else                
				cCondCta := " "
			Endif

			For nCont := 1 to nMoedas      	 	
				If mv_par05 == 1
					cMoeda := StrZero(nCont,2)			
				Endif                            
				cAglutCT3 := "cAglutCT3"   		
				cQuery := "SELECT SUM(CT3_DEBITO) DEBITO,"
				cQuery += "SUM(CT3_CREDIT) CREDITO ,"
				cQuery += "SUM(CT3_ANTDEB) ANTDEB ,"
				cQuery += "SUM(CT3_ANTCRD) ANTCRD ,"
				cQuery += "SUM(CT3_ATUDEB) ATUDEB ,"
				cQuery += "SUM(CT3_ATUCRD) ATUCRD ,"
				cQuery += "CT3_DATA DDATAATU "
				cQuery += "FROM "+ cArquivo +" CT3 "
				cQuery += "WHERE CT3.CT3_FILIAL='"+cFilX+"' AND "
				cQuery += "CT3.CT3_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
				cQuery += "CT3.CT3_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
				cQuery += cCondCta
				cQuery += "CT3.CT3_MOEDA='"+cMoeda+"' AND "
		 		cQuery += "CT3.CT3_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
				cQuery += "CT3.CT3_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
				cQuery += "CT3.D_E_L_E_T_<>'*'"
				cQuery += "GROUP BY CT3_DATA"
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAglutCT3,.T.,.F.)
				
				aTam := TamSx3('CT3_DEBITO')
				TcSetField(cAglutCT3,"DEBITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT3,"CREDITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT3,"ANTDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT3,"ANTCRD","N",aTam[1],aTam[2])
				TcSetField(cAglutCT3,"ATUDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT3,"ATUCRD","N",aTam[1],aTam[2])

				dbSelectArea(cAglutCT3)			                                   
				While !Eof()
					dDataAtu := cAglutCT3->DDATAATU
					AADD(aSaldoCC,(cAglutCT3)->DEBITO) 
					AADD(aSaldoCC,(cAglutCT3)->CREDITO) 
					AADD(aSaldoCC,(cAglutCT3)->ATUDEB) 					
					AADD(aSaldoCC,(cAglutCT3)->ATUCRD) 
					AADD(aSaldoCC,(cAglutCT3)->ANTDEB) 
					AADD(aSaldoCC,(cAglutCT3)->ANTCRD)
					
					cKey := (dDataAtu+CTB->CTB_CTADES+CTB->CTB_CCDES+Space(Len(CTB->CTB_ITEMDE))+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)

                    If lCt230Trb
                    	lRet := ExecBlock("CT230TRB",.F.,.F.,{CTB->CTB_CTADES,CTB->CTB_CCDES,Space(Len(CTB->CTB_ITEMDE)),Space(Len(CTB->CTB_CLVLDE))})
                    Endif
                    
					If lRet
						Ct230GrTrb("CT3",cKey,cMoeda,aSaldoCC,dDataAtu)					
					Endif

					aSaldoCC := {}                                 
					dbSelectArea(cAglutCT3)
					dbSkip()
				End
				dbSelectArea(cAglutCT3)
				dbCloseArea()      
			Next
		Else
	#ENDIF
		// Abre a area "Aglutina" -> dados origem
		Ct230Alias("CT3",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
		cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)

		If lConta 
			cCodCta := CTB->CTB_CTADES
		Else                
			cCodCta := ""
		Endif

		For nCont := 1 to nMoedas      
		 	
			If mv_par05 == 1
				cMoeda := StrZero(nCont,2)			
			Endif                            
	
			dbSelectArea("Aglutina")
			dbSetOrder(3)
			dbSeek(cFilX +dtos(dDataIni)+CTB->CTB_CTTINI,.T.)
	
			While !Eof() .And. Aglutina->CT3_DATA <= dDataFim ;
						.And. Aglutina->CT3_DATA >= dDataIni 
					
				If 	Aglutina->CT3_CUSTO > CTB->CTB_CTTFIM  .Or.;
					Aglutina->CT3_CUSTO < CTB->CTB_CTTINI 
					dbSkip()
					Loop
				Endif	
				
		   		If Aglutina->CT3_MOEDA <> cMoeda
					dbSkip()
		   			Loop
		   		Endif                          		   		

		   		If Aglutina->CT3_TPSALD <> CTB->CTB_TPSLDO
					dbSkip()
		   			Loop
		   		Endif            
	
				dDataAtu := Aglutina->CT3_DATA
				//Calculo os Saldos de acordo com o Roteiro de Consolidacao
				aSaldoCC := SldCns("CT3",CTB->CTB_CT1INI,CTB->CTB_CT1FIM,CTB->CTB_CTTINI,CTB->CTB_CTTFIM,Space(nTamItem),;
								Space(nTamItem),Space(nTamClvl),Space(nTamClVl),dDataAtu,cMoeda,CTB->CTB_TPSLDO,cFilx,lConta,.T.,.F.,.F.)
				cKey := (DTOS(dDataAtu)+CTB->CTB_CTADES+CTB->CTB_CCDES+Space(Len(CTB->CTB_ITEMDE))+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)
				Ct230GrTrb("CT3",cKey,cMoeda,aSaldoCC,dDataAtu)
				aSaldoCC := {}
				dbSelectArea("Aglutina")

			End                                   	
		Next
		cFilX := cFilAntX	
		dbSelectArea("Aglutina")
		dbCloseArea ()
	#IFDEF TOP
		Endif
	#ENDIF
Endif

// Saldos Itens Contabeis
If lItem		                                
	#IFDEF TOP
   		If TcSrvType() != "AS/400"                     			
			Ct230Alias("CT4",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)
		
			If lCusto 
				cCondCC := "CT4.CT4_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
				cCondCC += "CT4.CT4_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
			Else
				cCondCC := ""		
			Endif           
		
			If lConta 
				cCondCta := "CT4.CT4_CONTA>='"+CTB->CTB_CT1INI+"' AND "
				cCondCta += "CT4.CT4_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
			Else                
				cCondCta := " "
			Endif

			For nCont := 1 to nMoedas      	 	
				If mv_par05 == 1
					cMoeda := StrZero(nCont,2)			
				Endif                            
				cAglutCT4 := "cAglutCT4"   		
				cQuery := "SELECT SUM(CT4_DEBITO) DEBITO,"
				cQuery += "SUM(CT4_CREDIT) CREDITO ,"
				cQuery += "SUM(CT4_ANTDEB) ANTDEB ,"
				cQuery += "SUM(CT4_ANTCRD) ANTCRD ,"
				cQuery += "SUM(CT4_ATUDEB) ATUDEB ,"
				cQuery += "SUM(CT4_ATUCRD) ATUCRD ,"
				cQuery += "CT4_DATA DDATAATU "
				cQuery += "FROM "+ cArquivo +" CT4 "
				cQuery += "WHERE CT4.CT4_FILIAL='"+cFilX+"' AND "
				cQuery += "CT4.CT4_ITEM>='"+CTB->CTB_CTDINI+"' AND "
				cQuery += "CT4.CT4_ITEM<='"+CTB->CTB_CTDINI+"' AND "
				cQuery += cCondCC
				cQuery += cCondCta
				cQuery += "CT4.CT4_MOEDA='"+cMoeda+"' AND "
		 		cQuery += "CT4.CT4_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
				cQuery += "CT4.CT4_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
				cQuery += "CT4.D_E_L_E_T_<>'*'"
				cQuery += "GROUP BY CT4_DATA"
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAglutCT4,.T.,.F.)
				
				aTam := TamSx3('CT4_DEBITO')
				TcSetField(cAglutCT4,"DEBITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT4,"CREDITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCT4,"ANTDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT4,"ANTCRD","N",aTam[1],aTam[2])
				TcSetField(cAglutCT4,"ATUDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCT4,"ATUCRD","N",aTam[1],aTam[2])

				dbSelectArea(cAglutCT4)			                                   
				While !Eof()
					dDataAtu := cAglutCT4->DDATAATU
					AADD(aSaldoItem,(cAglutCT4)->DEBITO) 
					AADD(aSaldoItem,(cAglutCT4)->CREDITO) 
					AADD(aSaldoItem,(cAglutCT4)->ATUDEB) 					
					AADD(aSaldoItem,(cAglutCT4)->ATUCRD) 
					AADD(aSaldoItem,(cAglutCT4)->ANTDEB) 
					AADD(aSaldoItem,(cAglutCT4)->ANTCRD)
					
					cKey := (dDataAtu+CTB->CTB_CTADES+CTB->CTB_CCDES+CTB->CTB_ITEMDE+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)

                    If lCt230Trb
                    	lRet := ExecBlock("CT230TRB",.F.,.F.,{CTB->CTB_CTADES,CTB->CTB_CCDES,CTB->CTB_ITEMDE,Space(Len(CTB->CTB_CLVLDE))})
                    Endif
                    
					If lRet
						Ct230GrTrb("CT4",cKey,cMoeda,aSaldoItem,dDataAtu)
					Endif

					aSaldoItem := {}
					dbSelectArea(cAglutCT4)
					dbSkip()
				End
				dbSelectArea(cAglutCT4)
				dbCloseArea()      
			Next
		Else
	#ENDIF
		// Abre a area "Aglutina" -> dados origem
		Ct230Alias("CT4",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
		cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)

		If lCusto 
			cCodCC := CTB->CTB_CCDES
		Else
			cCodCC := ""
		Endif           
	
		If lConta 
			cCodCta := CTB->CTB_CTADES
		Else                
			cCodCta := ""
		Endif
	
		For nCont := 1 to nMoedas      
	 	
	 		If mv_par05 == 1
				cMoeda := StrZero(nCont,2)			
			Endif                            
	
			dbSelectArea("Aglutina")
			dbSetOrder(3)
			dbSeek(cFilX +dtos(dDataIni)+CTB->CTB_CTDINI,.T.)
	
			While !Eof() .And. Aglutina->CT4_DATA <= dDataFim ;
					.And. Aglutina->CT4_DATA >= dDataIni 	
						
				If 	Aglutina->CT4_ITEM > CTB->CTB_CTDFIM .Or.;
					Aglutina->CT4_ITEM < CTB->CTB_CTDINI 
					dbSkip()
					Loop
				Endif	                                 
				
				If Aglutina->CT4_MOEDA <> cMoeda
					dbSkip()
					Loop
				Endif	                                 
				
				If Aglutina->CT4_TPSALD <> CTB->CTB_TPSLDO
					dbSkip()
					Loop
				Endif	                                 
	
				dDataAtu := Aglutina->CT4_DATA
				//Calculo os Saldos de acordo com o Roteiro de Consolidacao
				aSaldoItem := SldCns("CT4",CTB->CTB_CT1INI,CTB->CTB_CT1FIM,CTB->CTB_CTTINI,CTB->CTB_CTTFIM,CTB->CTB_CTDINI,;
								CTB->CTB_CTDFIM,Space(nTamClvl),Space(nTamClVl),dDataAtu,cMoeda,CTB->CTB_TPSLDO,cFilx,;
								lConta,lCusto,.T.,.F.)
				cKey := (DTOS(dDataAtu)+CTB->CTB_CTADES+CTB->CTB_CCDES+CTB->CTB_ITEMDE+Space(Len(CTB->CTB_CLVLDE))+cMoeda+CTB->CTB_TPSLDE)
				Ct230GrTrb("CT4",cKey,cMoeda,aSaldoItem,dDataAtu)
				aSaldoItem := {}
				dbSelectArea("Aglutina")
			End                                   	
		Next
		cFilX := cFilAntX	
		dbSelectArea("Aglutina")
		dbCloseArea ()
	#IFDEF TOP
		Endif
	#ENDIF		
EndIf                               

// Saldos Classe de Valor
If lClasse         
	#IFDEF TOP
		If TcSrvType() != "AS/400"                     			
			Ct230Alias("CTI",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
			cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)
		
			If lCusto 
				cCondCC := "CTI.CTI_CUSTO>='"+CTB->CTB_CTTINI+"' AND "
				cCondCC += "CTI.CTI_CUSTO<='"+CTB->CTB_CTTFIM+"' AND "
			Else
				cCondCC := ""
			Endif           
		
			If lConta 
				cCondCta := "CTI.CTI_CONTA>='"+CTB->CTB_CT1INI+"' AND "
				cCondCta += "CTI.CTI_CONTA<='"+CTB->CTB_CT1FIM+"' AND "
			Else                
				cCondCta := ""
			Endif
		
			If lItem 
				cCondItem := "CTI.CTI_ITEM>='"+CTB->CTB_CTDINI+"' AND "
				cCondItem += "CTI.CTI_ITEM<='"+CTB->CTB_CTDINI+"' AND "
			Else
				cCondItem := ""
			Endif           
	
			For nCont := 1 to nMoedas      	 	
				If mv_par05 == 1
					cMoeda := StrZero(nCont,2)			
				Endif                            
				cAglutCTI := "cAglutCTI"   		
				cQuery := "SELECT SUM(CTI_DEBITO) DEBITO,"
				cQuery += "SUM(CTI_CREDIT) CREDITO ,"
				cQuery += "SUM(CTI_ANTDEB) ANTDEB ,"
				cQuery += "SUM(CTI_ANTCRD) ANTCRD ,"
				cQuery += "SUM(CTI_ATUDEB) ATUDEB ,"
				cQuery += "SUM(CTI_ATUCRD) ATUCRD ,"
				cQuery += "CTI_DATA DDATAATU "
				cQuery += "FROM "+ cArquivo +" CTI "
				cQuery += "WHERE CTI.CTI_FILIAL='"+cFilX+"' AND "
				cQuery += "CTI.CTI_CLVL>='"+CTB->CTB_CTHINI+"' AND "
				cQuery += "CTI.CTI_CLVL<='"+CTB->CTB_CTHINI+"' AND "				
				cQuery += cCondItem
				cQuery += cCondCC
				cQuery += cCondCta
				cQuery += "CTI.CTI_MOEDA='"+cMoeda+"' AND "
		 		cQuery += "CTI.CTI_TPSALD='"+CTB->CTB_TPSLDO+"' AND "
				cQuery += "CTI.CTI_DATA between '"+DTOS(dDataIni)+"' AND '"+DTOS(dDataFim)+ "' AND "
				cQuery += "CTI.D_E_L_E_T_<>'*'"
				cQuery += "GROUP BY CTI_DATA"
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAglutCTI,.T.,.F.)
				
				aTam := TamSx3('CTI_DEBITO')
				TcSetField(cAglutCTI,"DEBITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCTI,"CREDITO","N",aTam[1],aTam[2])
				TcSetField(cAglutCTI,"ANTDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCTI,"ANTCRD","N",aTam[1],aTam[2])
				TcSetField(cAglutCTI,"ATUDEB","N",aTam[1],aTam[2])
				TcSetField(cAglutCTI,"ATUCRD","N",aTam[1],aTam[2])

				dbSelectArea(cAglutCTI)			                                   
				While !Eof()
					dDataAtu := cAglutCTI->DDATAATU
					AADD(aSaldoClvl,(cAglutCTI)->DEBITO) 
					AADD(aSaldoClvl,(cAglutCTI)->CREDITO) 
					AADD(aSaldoClvl,(cAglutCTI)->ATUDEB) 					
					AADD(aSaldoClvl,(cAglutCTI)->ATUCRD) 
					AADD(aSaldoClvl,(cAglutCTI)->ANTDEB) 
					AADD(aSaldoClvl,(cAglutCTI)->ANTCRD)
					
					cKey := (dDataAtu+CTB->CTB_CTADES+CTB->CTB_CCDES+CTB->CTB_ITEMDE+CTB->CTB_CLVLDE+cMoeda+CTB->CTB_TPSLDE)

                    If lCt230Trb
                    	lRet := ExecBlock("CT230TRB",.F.,.F.,{CTB->CTB_CTADES,CTB->CTB_CCDES,CTB->CTB_ITEMDE,CTB->CTB_CLVLDE})
                    Endif
                    
					If lRet
						Ct230GrTrb("CTI",cKey,cMoeda,aSaldoClVl,dDataAtu)
					Endif

					aSaldoClVl:= {}
					dbSelectArea(cAglutCTI)
					dbSkip()
				End
				dbSelectArea(cAglutCTI)
				dbCloseArea()      
			Next
		Else
	#ENDIF
		// Abre a area "Aglutina" -> dados origem
		Ct230Alias("CTI",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
		cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)
	
		If lCusto 
			cCodCC := CTB->CTB_CCDES
		Else
			cCodCC := ""
		Endif           
	
		If lConta 
			cCodCta := CTB->CTB_CTADES
		Else                
			cCodCta := ""
		Endif

		If lItem 
			cCodItem := CTB->CTB_ITEMDE
		Else
			cCodItem := ""
		Endif           

		For nCont := 1 to nMoedas      
	 	
			If mv_par05 == 1
				cMoeda := StrZero(nCont,2)			
			Endif                            
	
			dbSelectArea("Aglutina")
			dbSetOrder(3)
			dbSeek(cFilX +dtos(dDataIni)+CTB->CTB_CTHINI,.T.)
		
			While !Eof() .And. Aglutina->CTI_DATA <= dDataFim ;
						.And. Aglutina->CTI_DATA >= dDataIni 	
					
				If 	Aglutina->CTI_CLVL > CTB->CTB_CTHFIM .Or. ;
					Aglutina->CTI_CLVL < CTB->CTB_CTHINI
					dbSkip()
					Loop
				Endif		

				If Aglutina->CTI_MOEDA <> cMoeda
					dbSkip()
					Loop
				Endif	                                 
				
				If Aglutina->CTI_TPSALD <> CTB->CTB_TPSLDO
					dbSkip()
					Loop
				Endif	                                 
			
				dDataAtu := Aglutina->CTI_DATA
				//Calculo os Saldos de acordo com o Roteiro de Consolidacao
				aSaldoClVl := SldCns("CTI",CTB->CTB_CT1INI,CTB->CTB_CT1FIM,CTB->CTB_CTTINI,CTB->CTB_CTTFIM,CTB->CTB_CTDINI,;
								CTB->CTB_CTDFIM,CTB->CTB_CTHINI,CTB->CTB_CTHFIM,dDataAtu,cMoeda,CTB->CTB_TPSLDO,cFilx,;
								lConta,lCusto,lItem,.T.)
							
				cKey := (DTOS(dDataAtu)+CTB->CTB_CTADES+CTB->CTB_CCDES+CTB->CTB_ITEMDE+CTB->CTB_CLVLDE+cMoeda+CTB->CTB_TPSLDE)
				Ct230GrTrb("CTI",cKey,cMoeda,aSaldoClVl,dDataAtu)
				aSaldoClVl:= {}
				dbSelectArea("Aglutina")
			End                                   	
		Next
		cFilX := cFilAntX		
		dbSelectArea("Aglutina")
		dbCloseArea ()
	#IFDEF TOP
		Endif
	#ENDIF
EndIf
      
// Processamento das outras entidades
If _nQtdEntid > 4
	If GetMv('MV_CTBCUBE',.F.,"0")=="1"
		Ct230Alias("CVX",@cModoSX2,@cArquivo,@cModoEmp,@cModoUni)
		cFilX := CtGetFil(CTB->CTB_EMPORI, CTB->CTB_FILORI, cModoSX2, cModoUni, cModoEmp)

		For nCont := 1 to nMoedas      
 	
			If mv_par05 == 1
				cMoeda := StrZero(nCont,2)			
			Endif   	
	
			Ct230GrEnt(dDataIni,dDataFim,cMoeda,CTB->CTB_TPSLDO,cCodigo,cFilx,cArquivo)

		Next nCont	
		
	Else
		ApMsgInfo('Empresa destino não cadastrado conf. de entidades contabeis.')
	EndIF
EndIf
	

RestArea(aSaveArea)                                                  

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³SldCns    ³ Autor  ³ Simone Mie Sato         ³ Data 10.07.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Aglutinacao dos saldos.                     			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ SldCns(cAlias,cContaIni,cContaFim,cCusIni,cCusFim,cItemIni,³±±
±±³			  ³	cItemFim,cClVlIni,cClVlFim,,dDataAtu,cMoeda,cTpSald,cFilx, ³±±
±±³			  ³	lConta,lCusto,lItem,lClVl)								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³nDebito,nCredito,nAtuDeb,nAtuCrd,nantDeb,nAntCrd            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ExpC1 = Alias do arquivo                                    ³±±
±±³           ³ExpC2 = Conta Inicial                                       ³±±
±±³           ³ExpC3 = Conta Final                                         ³±±
±±³           ³ExpC4 = C.Custo Inicial                                     ³±±
±±³           ³ExpC5 = C.Custo Final                                       ³±±
±±³           ³ExpC6 = Item Inicial                                        ³±±
±±³           ³ExpC7 = Item Final                                          ³±±
±±³           ³ExpC1 = Classe de Valor Inicial                             ³±±
±±³           ³ExpC2 = Classe de Valor Final                               ³±±
±±³           ³ExpD1 = Data                                                ³±±
±±³           ³ExpC9 = Moeda                                               ³±±
±±³           ³ExpC10= Tipo de Saldo                                       ³±±
±±³           ³ExpC11= Filial                                              ³±±
±±³           ³ExpL1 = Define se tem conta ou nao                          ³±±
±±³           ³ExpL2 = Define se tem C.custo ou nao                        ³±±
±±³           ³ExpL3 = Define se tem Item ou nao                           ³±±
±±³           ³ExpL4 = Define se tem Cl.Valor ou nao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SldCns(cAlias,cContaIni,cContafim,cCusIni,cCusFim,cItemIni,cItemFim,cClvlIni,cClVlFim,dDataAtu,cMoeda,cTpSald,cFilX,lConta,lCusto,lItem,lClvl)

Local nDebito	:= 0					// Valor Debito na Data
Local nCredito 	:= 0					// Valor Credito na Data
Local nAtuDeb  	:= 0					// Saldo Atual Devedor
Local nAtuCrd	:= 0					// Saldo Atual Credor
Local nAntDeb	:= 0					// Saldo Anterior Devedor
Local nAntCrd	:= 0					// Saldo Anterior Credor
Local bCond	:= {||.F.}

dbSelectArea("Aglutina")

cTpSald := Iif(Empty(cTpSald),"1",cTpSald)

If cAlias == 'CT7'
	bCond := { || Aglutina->CT7_DATA==dDataAtu .And. Aglutina->CT7_CONTA <= cContaFim }
ElseIf cAlias == 'CT3'                                                                  
	bCond := { || Aglutina->CT3_DATA==dDataAtu .And. Aglutina->CT3_CUSTO <= cCusFim }                   
ElseIf cAlias == 'CT4'
	bCond := { || Aglutina->CT4_DATA==dDataAtu .And. Aglutina->CT4_ITEM <= cItemFim }                
ElseIf cAlias == 'CTI'
	bCond := { || Aglutina->CTI_DATA==dDataAtu .And. Aglutina->CTI_CLVL <= cClvlFim }
Endif

If	Eval(bCond)
                                                   
	While !Eof()							.And.;
		&("Aglutina->"+cAlias+"_FILIAL") == cFilX	.And. Eval(bCond)

		If &("Aglutina->"+cAlias+"_MOEDA") != cMoeda
			dbSkip()
			Loop
		Endif		

		If &("Aglutina->"+cAlias+"_TPSALD") != cTpsald
			dbSkip()
			Loop
		Endif	
		
		If lConta .And. (&("Aglutina->"+cAlias+"_CONTA") < cContaIni .Or. &("Aglutina->"+cAlias+"_CONTA") > cContaFim)	     
			dbSkip()
			Loop
		Endif
		
		If lCusto .And. (&("Aglutina->"+cAlias+"_CUSTO") < cCusIni .Or. &("Aglutina->"+cAlias+"_CUSTO") > cCusFim)	     
			dbSkip()
			Loop
		Endif		
		
		If lItem .And. (&("Aglutina->"+cAlias+"_ITEM") < cItemIni .Or. &("Aglutina->"+cAlias+"_ITEM") > cItemFim)	     
			dbSkip()
			Loop
		Endif		
		
		nDebito		+= &("Aglutina->"+cAlias+"_DEBITO")
		nCredito	+= &("Aglutina->"+cAlias+"_CREDIT")
		nAntDeb     += &("Aglutina->"+cAlias+"_ANTDEB")
		nAntCrd     += &("Aglutina->"+cAlias+"_ANTCRD")
		nAtuDeb	 	+= &("Aglutina->"+cAlias+"_ATUDEB")
		nAtuCrd  	+= &("Aglutina->"+cAlias+"_ATUCRD")	
		Aglutina->(dbSkip())
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno:                                             ³
//³ [1] Debito na Data                                   ³
//³ [2] Credito na Data                                  ³
//³ [3] Saldo Atual Devedor                              ³
//³ [4] Saldo Atual Credor                               ³
//³ [5] Saldo Anterior Devedor                           ³
//³ [6] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      [1]       [2]     [3]      [4]     [5]     [6]       
Return {nDebito,nCredito,nAtuDeb,nAtuCrd,nAntDeb,nAntCrd}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ct230GrTrb                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Simone Mie Sato                          ³ Data ³ 20.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Grava no Arq. de Trabalho os mov. debito/credito.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Ct230GrTrb(cAlias,cChave,cMoeda,aSaldo,dDataAtu)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³           ³ ExpC2 = Chave                                              ³±±
±±³           ³ ExpC3 = Moeda                                              ³±±
±±³           ³ ExpA1 = Array contendo os saldos                           ³±±
±±³           ³ ExpD1 = Data                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct230GrTrb(cAlias,cChave,cMoeda,aSaldo,dDataAtu)

Local aSaveArea := GetArea()         
	
dbSelectArea("TRB")
dbSetOrder(1)
If !DbSeek(cChave) 	 
	Reclock("TRB",.T.)  	
	If cAlias == "CT3"
		TRB->CUSTO	:= CTB->CTB_CCDES
	ElseIf cAlias == "CT4"
		TRB->CUSTO	:= CTB->CTB_CCDES	 		
		TRB->ITEM	:= CTB->CTB_ITEMDE
	ElseIf cAlias == "CTI"
		TRB->CUSTO	:= CTB->CTB_CCDES
		TRB->ITEM	:= CTB->CTB_ITEMDE
		TRB->CLVL	:= CTB->CTB_CLVLDE
    Endif					
	TRB->CONTA  	:= CTB->CTB_CTADEST 
	#IFDEF TOP
		TRB->DTSALDO	:= CTOD(RIGHT(DDATAATU,2)+"/"+SUBS(DDATAATU,5,2)+"/"+LEFT(DDATAATU,4))
	#ELSE
		TRB->DTSALDO	:= DDATAATU
	#ENDIF
	TRB->MOEDA  	:= cMoeda
	TRB->TPSALDO	:= CTB->CTB_TPSLDE
	TRB->DEBITO 	:= aSaldo[1]
	TRB->CREDITO	:= aSaldo[2]
	MsUnlock()
Else
	Reclock("TRB",.F.)   
	If CTB->CTB_IDENT == "1"
		TRB->DEBITO 	+= aSaldo[1]
		TRB->CREDITO	+= aSaldo[2]         
	ElseIf CTB->CTB_IDENT == "2"
		TRB->DEBITO 	-= aSaldo[1]
		TRB->CREDITO 	-= aSaldo[2]
	Endif                                   
	MsUnlock()
Endif		   

RestArea(aSaveArea)

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ct230GrEntºAutor  ³TOTVS               º Data ³  06/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava saldos por entidades                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct230GrEnt(dDataIni,dDataFim,cMoeda,nMoedas,cCodigo,cFilx,cArquivo)
Local aAliasAux := GetArea() 
Local cQuery := "SELECT "
Local nEntid
Local nX		:= 0 
Local cCpo		:= "CVX_NIV"
Local cCampos	:= ""
Local cField	:= "" 
Local aCpos		:= ""
Local nQtdEntid	 
Local nCont 	:= 0 
Local nPos		:= 0 
Local cChave	:= ""
Local cChaveD	:= ""  
Local cChaveC	:= "" 
Local nVlrDeb	:= 0
Local nVlrCre	:= 0 
Local cTipoLanc	:= ""

Local aEntidAux := {} 

Private cCodMoeda:= cMoeda
Static cAliasQry:= GetNextAlias()

If lDefTopCTB  

	aCpos := ARRAY( _nQtdEntid,6 )

	cChaveD :=  'cCodMoeda+DTOS((cAliasQry)->CVX_DATA)+CTB->CTB_TPSLDO+"1"'  
	cChaveC :=  'cCodMoeda+DTOS((cAliasQry)->CVX_DATA)+CTB->CTB_TPSLDO+"2"' 

	For nEntid:=1 To Len(aCpos)
		
		aCpos[nEntid][1] :=cCpo + StrZero(nEntid,2)  
		
		cCampos += Alltrim(aCpos[nEntid][1]) + Iif(nEntid<Len(aCpos),",","")  
		
		If nEntid == 1		
			aCpos[nEntid][2] := "CTB->CTB_CT1INI"
			aCpos[nEntid][3] := "CTB->CTB_CT1FIM"  
			aCpos[nEntid][4] := "CTB->CTB_CTADES" 
			aCpos[nEntid][5] := "CT2_DEBITO" 
			aCpos[nEntid][6] := "CT2_CREDIT"			
			cChave += "+CTB->CTB_CTADES"
		ElseIf nEntid == 2					
			aCpos[nEntid][2] := "CTB->CTB_CTTINI"
			aCpos[nEntid][3] := "CTB->CTB_CTTFIM"
			aCpos[nEntid][4] := "CTB->CTB_CCDES" 
			aCpos[nEntid][5] := "CT2_CCD" 
			aCpos[nEntid][6] := "CT2_CCC"										
			cChave += '+CTB->CTB_CCDES'
		ElseIf nEntid == 3				
			aCpos[nEntid][2] := "CTB->CTB_CTDINI"
			aCpos[nEntid][3] := "CTB->CTB_CTDFIM"              
			aCpos[nEntid][4] := "CTB->CTB_ITEMDE"			
			aCpos[nEntid][5] := "CT2_ITEMD" 
			aCpos[nEntid][6] := "CT2_ITEMC"										
			cChave += '+CTB->CTB_ITEMDE'
		ElseIf nEntid == 4				
			aCpos[nEntid][2] := "CTB->CTB_CTHINI"
			aCpos[nEntid][3] := "CTB->CTB_CTHFIM"		        
			aCpos[nEntid][4] := "CTB->CTB_CLVLDE"			
			aCpos[nEntid][5] := "CT2_CLVLDB" 
			aCpos[nEntid][6] := "CT2_CLVLCR"										
			cChave += '+CTB->CTB_CLVLDE'
		Else	
			aCpos[nEntid][2] := "CTB->CTB_E"+StrZero(nEntid,2)+"INI" 
			aCpos[nEntid][3] := "CTB->CTB_E"+StrZero(nEntid,2)+"FIM"
			aCpos[nEntid][4] := "CTB->CTB_E"+StrZero(nEntid,2)+"DES"							
			aCpos[nEntid][5] := "CT2_EC"+StrZero(nEntid,2)+"DB" 
			aCpos[nEntid][6] := "CT2_EC"+StrZero(nEntid,2)+"CR"						
			cChave += '+CTB->CTB_E'+StrZero(nEntid,2)+'DES'			
		EndIf			

	Next nEntid  
	
	cChaveD += cChave
	cChaveC	+= cChave
	
	cQuery += "CVX_CONFIG,CVX_DATA,CVX_MOEDA,CVX_TPSALD,CVX_SLDCRD,CVX_SLDDEB,"+cCampos
	cQuery += " FROM "+cArquivo +" WHERE CVX_FILIAL = '"+cFilx+"' " 
	cQuery += " AND CVX_CONFIG = '"+StrZero(_nQtdEntid,2)+"' "    
	cQuery += " AND CVX_DATA >= '"+Dtos(dDataIni)+"' "    
	cQuery += " AND CVX_DATA <= '"+Dtos(dDataFim)+"' " 
	cQuery += " AND CVX_MOEDA = '"+cMoeda+"' "  
	cQuery += " AND CVX_TPSALD = '"+CTB->CTB_TPSLDO+"' " 
	                    
	For nX:=1 To Len(aCpos)
		If !Empty(&(aCpos[nX][2])) .And. !Empty(&(aCpos[nX][3]))	 
			cQuery += " AND " + aCpos[nX][1] + " BETWEEN '" + Alltrim(&(aCpos[nX][2])) + "' AND '" + Alltrim(&(aCpos[nX][3]))+ "' "
		EndIf			
	Next nX  
	
	cQuery += " AND D_E_L_E_T_ = ' ' "  
	
	cQuery:= ChangeQuery(cQuery)      
//	Conout(cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .T., .T. )
	TcSetField(cAliasQry,"CVX_DATA","D",8,0) 
	TcSetField(cAliasQry,"CVX_SLDDEB","N",TamSx3("CVX_SLDDEB")[1],TamSx3("CVX_SLDDEB")[2])
	TcSetField(cAliasQry,"CVX_SLDCRD","N",TamSx3("CVX_SLDCRD")[1],TamSx3("CVX_SLDCRD")[2])	
	
	dbSelectArea(cAliasQry)
	dbGoTop()
	
	While (cAliasQry)->(!Eof()) 
	
		nVlrDeb	:= (cAliasQry)->CVX_SLDDEB
		nVlrCre	:= (cAliasQry)->CVX_SLDCRD	
		
//		1=Debito;2=Credito;3=Partida Dobrada
		dbSelectArea('TRB2')  
		
		If nVlrDeb > 0
			dbSetOrder(1)
			If !dbSeek( &(cChaveD) )
				RecLock('TRB2',.T.)
					TRB2->CT2_MOEDLC	:= (cAliasQry)->CVX_MOEDA
					TRB2->CT2_DATA		:= (cAliasQry)->CVX_DATA
					TRB2->CT2_TPSALD	:= (cAliasQry)->CVX_TPSALD 
					TRB2->CT2_DC		:= '1'		
					TRB2->CT2_VALOR		:= nVlrDeb
					For nX:=1 To Len(aCpos)
						TRB2->&(aCpos[nX][5]) := &(aCpos[nX][4])				 
					Next nX							
				MsUnlock() 
			Else
				RecLock('TRB2',.F.)		
					TRB2->CT2_VALOR := TRB2->CT2_VALOR + nVlrDeb 
				MsUnlock()			
			EndIf  
		EndIf
	
		If nVlrCre > 0
			dbSetOrder(2)
			If !dbSeek( &(cChaveC) )
				RecLock('TRB2',.T.)
					TRB2->CT2_MOEDLC	:= (cAliasQry)->CVX_MOEDA
					TRB2->CT2_DATA		:= (cAliasQry)->CVX_DATA
					TRB2->CT2_TPSALD	:= (cAliasQry)->CVX_TPSALD 
					TRB2->CT2_DC		:= '2'		
					TRB2->CT2_VALOR		:= nVlrCre
					For nX:=1 To Len(aCpos)
						TRB2->&(aCpos[nX][6]) := &(aCpos[nX][4])				 
					Next nX							
				MsUnlock() 
			Else
				RecLock('TRB2',.F.)		
					TRB2->CT2_VALOR := TRB2->CT2_VALOR + nVlrCre 
				MsUnlock()			
			EndIf  
		EndIf
		
		(cAliasQry)->(DbSkip())	
	EndDo 
	
	dbSelectArea(cAliasQry)
	dbCloseArea()
	
EndIf

RestArea(aAliasAux)
Return()  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct230SldEnt  Autor ³ TOTVS                   ³ Data 12.05.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera Registro de arquivo de Saldo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct230SldEnt()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³                                                            ³±±
±±³           ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct230SldEnt()
Local aAreaAtu		:= GetArea()  
Local oConjCubos	:= Ctb_Load_Cubes()

dbSelectArea("TRB2")
dbSetOrder(1) 
dbGotop()          
While TRB2->(!Eof())
	Ctb_Run_Cubes(oConjCubos,"TRB2"/*cAliasMov*/,/*cOperacao*/)   //grava saldo nos cubos                          
	TRB2->(DbSkip())
EndDo	

RestArea(aAreaAtu)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CtGetFil  ³ Autor  ³ Marcelo Akama           ³ Data 22/08/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera codigo de filial                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ CtGetFil()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³                                                            ³±±
±±³           ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CtGetFil(cEmp, cFil, cModo, cModoUn, cModoEmp)
Local aSM0		:= AdmAbreSM0()
Local nPos
Local cRet		:= cFil
Local cEmpresa	:= ''
Local cUnidade	:= ''
Local cFilAux	:= ''
Local aMask		:= {}
Local nX

nPos := aScan(aSM0, {|x| x[1]==PADR(cEmp,Len(x[1])) .And. x[2]==PADR(cFil,Len(x[2])) .And. Len(alltrim(cEmp))<=Len(x[1]) .And. Len(alltrim(cFil))<=Len(x[2]) })

If nPos>0
	cEmpresa := IIf(cModoEmp=='E',aSM0[nPos][3],Space(len(aSM0[nPos][3])))
	cUnidade := IIf(cModoUn =='E',aSM0[nPos][4],Space(len(aSM0[nPos][4])))
	cFilAux  := IIf(cModo   =='E',aSM0[nPos][5],Space(len(aSM0[nPos][5])))
	If Empty(aSM0[nPos][9])
		cRet := cFilAux
	Else
		cRet := ''
		aMask := {}
		AADD(aMask,{'E', At(aSM0[nPos][13],aSM0[nPos][9])})
		AADD(aMask,{'U', At(aSM0[nPos][14],aSM0[nPos][9])})
		AADD(aMask,{'F', At(aSM0[nPos][15],aSM0[nPos][9])})
		aMask := ASORT(aMask,,, { |x, y| x[2] < y[2] })
		For nX := 1 to Len(aMask)
			Do Case
				Case aMask[nX][1]=='E'
					cRet += cEmpresa
				Case aMask[nX][1]=='U'
					cRet += cUnidade
				Case aMask[nX][1]=='F'
					cRet += cFilAux
			EndCase
		Next
	EndIf
EndIf

Return cRet
