#include "Protheus.ch"
#include "FIN.ch"   
#INCLUDE "SET.CH"

// Define tamanho de 8 posicoes para os campos de Lote Financeiro
#DEFINE N_TAM_LOTE		8

#define FIN_LAST_UPDATED 		"26/10/2012"
#DEFINE X3_USADO_NAOUSADO 		"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ" 

Function FINEEC()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local aSM0		 := AdmAbreSM0()
Local cArqSx2    := "SX2" + aSM0[1][1] + "0"
Local cIndSx2    := cArqSx2

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}


#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := STR0001 + CRLF +; // //"Atencao !"
STR0002 + CRLF +; // //"Esta rotina ira atualizar os dicionarios de dados"
STR0003 + CRLF +; // //"para a utilizacao das novas funcionalidades do SIGAFIN."
STR0004 // //"Nao devem existir usuarios utilizando o sistema durante a atualizacao!"

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ So continua se conseguir abrir o SX2 como exclusivo          ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ


If lUpdAuto
	Processa({|lEnd| FINProc(@lEnd)},STR0010,STR0011,.F.) //"Processando"###"Aguarde , processando preparacao dos arquivos"
Else
	If Aviso(STR0005 + FIN_LAST_UPDATED, cMens,{"OK",STR0006},3) == 1 .And. OpenSX2Excl(cArqSx2,cIndSx2) // //"Atualizacao de Dados  v. "###"Cancela"
		cMens := STR0007 + CRLF+; // //"Os novos campos serao criados no dicionario de dados"
		STR0008+CRLF+;  //"e nos arquivos do sistema."
		STR0009 //"Confirma a operacao ?"
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ So continua se usuario autorizar criacao no SX3              ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		Processa({|lEnd| FINProc(@lEnd)},STR0010,STR0011,.F.) //"Processando"###"Aguarde , processando preparacao dos arquivos"
	EndIf
Endif

RestArea(aAreaSIX)
RestArea(aAreaSX1)
RestArea(aAreaSX2)
RestArea(aAreaSX3)
RestArea(aAreaSX5)
RestArea(aAreaSX6)
RestArea(aAreaSX7)
RestArea(aAreaSXA)
RestArea(aAreaSXB)
Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINProc   ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FINProc(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local cMask    := STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       := 0
Local nRecAtu  := 0
Local aAreaSM0 := 0
Local aProcEmp := {}   
Local nInc		:= 0
Local aSM0		:= AdmAbreSM0()


Private cTextoLot := ""  

ProcRegua( 1 )
IncProc( STR0013 ) //"Verificando integridade dos dicionarios...."

OpenSm0Excl()

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )
	
	RpcClearEnv()
	OpenSm0Excl()
Next

For nInc := 1 To Len( aSM0 )
	RpcSetType(3)
	RpcSetEnv( aSM0[nInc][1], aSM0[nInc][2] )

	cTexto += Replicate("-",128)+CRLF
	cTexto += STR0014 + aSM0[nInc][1] + STR0015 + aSM0[nInc][2] + "-" + aSM0[nInc][6] + CRLF //"Empresa : "###" Filial : "
	ProcRegua(8)

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Atualiza o dicionario de arquivos.≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	IncProc(STR0017) // //"Analisando Dicionario de Arquivos..."
	cTexto += FINAtuSX2()
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Atualiza o dicionario de dados.≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	IncProc(STR0018) // //"Analisando Dicionario de Dados..."
	cTexto += FINAtuSX3( aSM0[nInc] )
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Atualiza os parametros.≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	IncProc(STR0020) // //"Analisando Parametros..."
	cTexto += FINAtuSX6()
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Atualiza os indices.≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			If !lUpdAuto
				Alert(__GetX31Trace())
				Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
			Endif
			cTexto += STR0030+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	Next nX
	
	// ATUALIZANDO POR ULTIMO OS INDICES
	aArqUpd := {}
	ProcRegua(2)
	IncProc(STR0024) // //"Analisando Indices..."
	cTexto += FINAtuSIX( @aProcEmp, aSM0[nInc][1] )
		
	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			If !lUpdAuto
				Alert(__GetX31Trace())
				Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
			Endif
			cTexto += STR0030+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		EndIf
	Next nX	

	RpcClearEnv()
	OpenSm0Excl()
Next

RpcSetEnv( aSM0[1][1], aSM0[1][2],,,,, { "AE1" } )

cTexto := STR0031+CRLF+cTexto //"Log da atualizacao "

__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
If !lUpdAuto	
	cTexto += cTextoLot	
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	DEFINE MSDIALOG oDlg TITLE STR0032 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	
	
	ACTIVATE MSDIALOG oDlg CENTER
Endif	
Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINAtuSIX ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SIX                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ EXPA1 - Vetor com as empresas jah processadas.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FINAtuSIX(aProcEmp, cCodEmp )
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''            

If (cPaisLoc == "BRA")
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
EndIf

//
// Tabela FIH
//
aAdd( aSIX, { ;
	'FIH'																					, ; //INDICE
	'1'																						, ; //ORDEM
	'FIH_FILIAL+FIH_ENTORI+FIH_PREFOR+FIH_NUMORI+FIH_PARCOR+FIH_TIPOOR+FIH_CFORI+FIH_LOJAOR', ; //CHAVE
	'Ent.Orig+Prf.Orig.+Num.Orig.+Parc.Orig.+Tipo Ori.+Cli/For Ori.+Loj.Ori'				, ; //DESCRICAO
	'Ent.Orig+Prf.Orig.+Num.Orig.+Cuota.Ori.+Tipo Ori.+Cli/Pro Ori.+Suc.Ori'				, ; //DESCSPA
	'Src.Ent.+Src.Pref.+Src.No.+Src.Inst.+Src.Type+Sour.Cus/Sup+Sour.'						, ; //DESCENG
	'S'																						, ; //PROPRI
	''																						, ; //F3
	''																						, ; //NICKNAME
	'S'																						} ) //SHOWPESQ

aAdd( aSIX, { ;
	'FIH'																					, ; //INDICE
	'2'																						, ; //ORDEM
	'FIH_FILIAL+FIH_ENTDES+FIH_PREFDE+FIH_NUMDES+FIH_PARCDE+FIH_TIPODE+FIH_CFDES+FIH_LOJADE', ; //CHAVE
	'Ent.Dest.+Prf.Dest.+Num.Dest.+Pc.Dest.+Tp Dest.+Cli/For Dest+Loja Dest'				, ; //DESCRICAO
	'Ent.Dest.+Prf.Dest.+Num.Dest.+Cuota.Dest.+Tp.Dest.+Cli/Pr+Suc.Dest.'					, ; //DESCSPA
	'Dest.Ent.+Dest.Prf.+Dest.Num.+Dest.Inst.+Dest.Type+Targ.Cus/Sup+Store'					, ; //DESCENG
	'S'																						, ; //PROPRI
	''																						, ; //F3
	''																						, ; //NICKNAME
	'S'																						} ) //SHOWPESQ


If SIX->( MsSeek( "FIH1" ) ) 
	If SIX->CHAVE <> 'FIH_FILIAL+FIH_ENTORI+FIH_PREFOR+FIH_NUMORI+FIH_PARCOR+FIH_TIPOOR+FIH_CFORI+FIH_LOJAOR'
		RecLock("SIX",.F.)
		SIX->CHAVE := "FIH_FILIAL+FIH_ENTORI+FIH_PREFOR+FIH_NUMORI+FIH_PARCOR+FIH_TIPOOR+FIH_CFORI+FIH_LOJAOR"
		SIX->DESCRICAO := "Ent.Orig+Pref.Orig.+Num.Orig.+Parc.Orig.+Tipo Orig.+Cli/For Orig+Loja Orig"
		SIX->( MsUnlock() )
	EndIf
EndIf

If SIX->( MsSeek( "FIH2" ) ) 
	If SIX->CHAVE <> "FIH_FILIAL+FIH_ENTDES+FIH_PREFDE+FIH_NUMDES+FIH_PARCDE+FIH_TIPODE+FIH_CFDES+FIH_LOJADE"
		RecLock("SIX",.F.)
		SIX->CHAVE := "FIH_FILIAL+FIH_ENTDES+FIH_PREFDE+FIH_NUMDES+FIH_PARCDE+FIH_TIPODE+FIH_CFDES+FIH_LOJADE"
		SIX->DESCRICAO := 'Ent.Dest.+Prf.Dest.+Num.Dest.+Pc.Dest.+Tp Dest.+Cli/For Dest+Loja Dest'
		SIX->( MsUnlock() )
	EndIf
EndIf

//
// Tabela FII
//
aAdd( aSIX, { ;
	'FII'																					, ; //INDICE
	'1'																						, ; //ORDEM
	'FII_FILIAL+FII_ENTORI+FII_PREFOR+FII_NUMORI+FII_PARCOR+FII_TIPOOR+FII_CFORI+FII_LOJAOR', ; //CHAVE
	'Ent.Orig+Pref.Orig.+Num.Orig.+Parc.Orig.+Tipo Orig.+Cli/For Orig+Loja Orig'			, ; //DESCRICAO
	'Ent.Orig+Prf.Orig.+Num.Orig.+Cuota.Ori.+Tipo Ori.+Cli/Pro Ori.+Suc.Ori'				, ; //DESCSPA
	'Src.Ent.+Src.Pref.+Src.No.+Src.Inst.+Src.Type+Sour.Cus/Sup+Sour.'						, ; //DESCENG
	'S'																						, ; //PROPRI
	''																						, ; //F3
	''																						, ; //NICKNAME
	'S'																						} ) //SHOWPESQ

aAdd( aSIX, { ;
	'FII'																					, ; //INDICE
	'2'																						, ; //ORDEM
	'FII_FILIAL+FII_ENTDES+FII_PREFDE+FII_NUMDES+FII_PARCDE+FII_TIPODE+FII_CFDES+FII_LOJADE', ; //CHAVE
	'Ent.Dest.+Pref.Dest.+Num.Dest.+Parc.Dest.+Tipo Dest.+Cli/For Dest+Loja Dest'			, ; //DESCRICAO
	'Ent.Dest.+Prf.Dest.+Num.Dest.+Cuota.Dest.+Tp.Dest.+Cli/Pr+Suc.Dest.'					, ; //DESCSPA
	'Dest.Ent.+Dest.Prf.+Dest.Num.+Dest.Inst.+Dest.Type+Targ.Cus/Sup+Store'					, ; //DESCENG
	'S'																						, ; //PROPRI
	''																						, ; //F3
	''																						, ; //NICKNAME
	'S'																						} ) //SHOWPESQ

If SIX->( MsSeek( "FII1" ) )
	If SIX->CHAVE <> "FII_FILIAL+FII_ENTORI+FII_PREFOR+FII_NUMORI+FII_PARCOR+FII_TIPOOR+FII_CFORI+FII_LOJAOR"
		RecLock("SIX",.F.)
		SIX->CHAVE := "FII_FILIAL+FII_ENTORI+FII_PREFOR+FII_NUMORI+FII_PARCOR+FII_TIPOOR+FII_CFORI+FII_LOJAOR"
		SIX->DESCRICAO := 'Ent.Orig+Pref.Orig.+Num.Orig.+Parc.Orig.+Tipo Orig.+Cli/For Orig+Loja Orig'
		SIX->( MsUnlock() )
	EndIf
EndIf

If SIX->( MsSeek( "FII2" ) )
	If SIX->CHAVE <> "FII_FILIAL+FII_ENTDES+FII_PREFDE+FII_NUMDES+FII_PARCDE+FII_TIPODE+FII_CFDES+FII_LOJADE"
		RecLock("SIX",.F.)
		SIX->CHAVE := "FII_FILIAL+FII_ENTDES+FII_PREFDE+FII_NUMDES+FII_PARCDE+FII_TIPODE+FII_CFDES+FII_LOJADE"
		SIX->DESCRICAO := 'Ent.Dest.+Pref.Dest.+Num.Dest.+Parc.Dest.+Tipo Dest.+Cli/For Dest+Loja Dest'
		SIX->( MsUnlock() )
	EndIf
EndIf


ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew .Or. !(UPPER(AllTrim(CHAVE))==UPPER(Alltrim(aSIX[i,3])))
			aAdd(aArqUpd,aSIX[i,1])
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc(STR0043) // //"Atualizando Indices..."
	EndIf
Next i
IncProc("Apagando Indices atualizados...")
cTabOk	:= ""
For i := 1 To Len(aArqUpd)
	If !(aArqUpd[i] $ cTabOk ) .And. SX2->( DbSeek( aArqUpd[i] ) )
		cTabOk	+=	aArqUpd[i]+"/"
		cArquivo := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		// Abrindo as tabelas em modo Exclusivo
		If Select( aArqUpd[i]) > 0
			(aArqUpd[i])->( DbCloseArea() )
		EndIf
		ChkFile( aArqUpd[i],.T. )
		dbSelectArea(aArqUpd[i])
		X31IndErase(aArqUpd[i], cArquivo, __cRdd)
		DbCloseArea()
	EndIf
Next i
If lSIX
	cTexto += STR0044+cAlias+CRLF //"Indices atualizados  : "
	AAdd( aProcEmp, cCodEmp )
EndIf

Return cTexto


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINAtuSX2 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX2                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FINAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}
EndIf

//
// Tabela FIH
//
aAdd( aSX2, { ;
	'FIH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'FIH990'																, ; //X2_ARQUIVO
	'Contr. Oper. Contas a Receber'											, ; //X2_NOME
	'Contr. Oper. Contas a Receber'											, ; //X2_NOMESPA
	'Contr. Oper. Contas a Receber'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'E'																		, ; //X2_MODOUN	
	'E'																		} )//X2_MODOEMP

//
// Tabela FII
//
aAdd( aSX2, { ;
	'FII'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'FII990'																, ; //X2_ARQUIVO
	'Contr. Oper. Contas a Pagar'											, ; //X2_NOME
	'Contr. Oper. Contas a Pagar'											, ; //X2_NOMESPA
	'Contr. Oper. Contas a Pagar'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'E'																		, ; //X2_MODOUN	
	'E'																		} )//X2_MODOEMP




dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SE1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINAtuSX3 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX3                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FINAtuSX3( aSM0 )
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3   	:= {}
Local aEstrut	:= {}
Local aSX3Alter := {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias	:= ''
Local cValid 	:= " "
Local aPHelpPor := {}
Local aPHelpEng := {}
Local aPHelpSpa := {}           
Local nInc		:= 0
Local cVldNat	:= ""
Local nTamFor 	:= FinTamSXG("001",TAMSX3("E2_FORNECE")[1])[1]
Local nTamLj  	:= FinTamSXG("002",TAMSX3("E2_LOJA")[1])[1]
Local nTamFil 	:= FinTamSXG("033",TAMSX3("E2_FILIAL")[1])[1]
Local nTamParc	:= FinTamSXG("011",TAMSX3("E2_PARCELA")[1])[1]
Local nTamTit 	:= FinTamSXG("018",TAMSX3("E2_NUM")[1])[1]

Local aJUR	   	:= {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA",;
"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"   ,;
"X3_NIVEL"  ,"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT",;
"X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER",;
"X3_PYME"}
/*exemplo
Aadd(aSX3,{"AFU" ,"21" ,"AFU_TPREAL" ,"C" ,01 ,2 ,"Tp.Apuracao"  ,"Tp.Computo"   ,"Calcul.Type"  ,"Tipo de Apuracao"            ,"Tipo de Computo"          ,"Calculation Type"          ,"@!"                         ,"Pertence('1234')"                                          ,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ" ,""                        ,""    ,1 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,""                          ,""                          ,""                          ,""                                    ,"" ,"" ,"1"})
Aadd(aSX3,{"SRV" ,"43" ,"RV_CUSTEMP" ,"C" ,01 ,2 ,"Agreg.Custo"  ,"Agreg.Costo"  ,"Aggreg.Cost"  ,"Agrega Custo"                ,"Agrega Costo"             ,"Aggreg.Cost"               ,"@!"                         ,"Pertence('12')"                                            ,"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†" ,""                        ,""    ,1 ,""   ,"" ,""  ,""  ,"N" ,""  ,""  ,"" ,"" ,"1=Sim;2=Nao"               ,"1=Si;2=No"                 ,"1=Sim;2=Nao"               ,""                                    ,"" ,"" ,"1"})
*/

//
// Tabela FIH
//
aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'FIH_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FinTamSXG( "033", nTamFil )[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial'																, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'FIH_ENTORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ent.Orig'																, ; //X3_TITULO
	'Ent.Orig'																, ; //X3_TITSPA
	'Src.Ent.'																, ; //X3_TITENG
	'Entidade Origem'														, ; //X3_DESCRIC
	'Entidade Origen'														, ; //X3_DESCSPA
	'Source Entity'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'FIH_PREFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pref.Orig.'															, ; //X3_TITULO
	'Pref.Orig.'															, ; //X3_TITSPA
	'Src.Pref.'																, ; //X3_TITENG
	'Prefixo Origem'														, ; //X3_DESCRIC
	'Prefijo Origen'														, ; //X3_DESCSPA
	'Source Prefix'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'FIH_NUMORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Orig.'																, ; //X3_TITULO
	'Num.Orig.'																, ; //X3_TITSPA
	'Src.No.'																, ; //X3_TITENG
	'Numero Origem'															, ; //X3_DESCRIC
	'Numero Origen'															, ; //X3_DESCSPA
	'Source Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'FIH_PARCOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Parc.Orig.'															, ; //X3_TITULO
	'Cuota.Orig.'															, ; //X3_TITSPA
	'Src.Inst.'																, ; //X3_TITENG
	'Parcela Origem'														, ; //X3_DESCRIC
	'Cuota Origen'															, ; //X3_DESCSPA
	'Source Installment'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'011'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'FIH_TIPOOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Orig.'															, ; //X3_TITULO
	'Tipo Orig.'															, ; //X3_TITSPA
	'Src.Type'																, ; //X3_TITENG
	'Tipo Origem'															, ; //X3_DESCRIC
	'Tipo Origen'															, ; //X3_DESCSPA
	'Source Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'FIH_CFORI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cli/For Orig'															, ; //X3_TITULO
	'Cli/Prov Ori'															, ; //X3_TITSPA
	'Sour.Cus/Sup'															, ; //X3_TITENG
	'Cliente/Fornecedor Origem'												, ; //X3_DESCRIC
	'Cliente/Proveedor Origen'												, ; //X3_DESCSPA
	'Source Customer/Supplier'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'FIH_LOJAOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Orig'																, ; //X3_TITULO
	'Tienda Orig'															, ; //X3_TITSPA
	'Src.Unit'																, ; //X3_TITENG
	'Loja Origem'															, ; //X3_DESCRIC
	'Tienda Origen'															, ; //X3_DESCSPA
	'Source Unit'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'FIH_SEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sequencia'																, ; //X3_TITULO
	'Secuencia'																, ; //X3_TITSPA
	'Sequence'																, ; //X3_TITENG
	'Sequencia'																, ; //X3_DESCRIC
	'Secuencia'																, ; //X3_DESCSPA
	'Sequence'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'FIH_ENTDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ent.Dest.'																, ; //X3_TITULO
	'Ent.Dest.'																, ; //X3_TITSPA
	'Dest. Ent.'															, ; //X3_TITENG
	'Entidade Destino'														, ; //X3_DESCRIC
	'Entidad Destino'														, ; //X3_DESCSPA
	'Desination Entity'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'FIH_PREFDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pref.Dest.'															, ; //X3_TITULO
	'Pref.Dest.'															, ; //X3_TITSPA
	'Dest.Pref.'															, ; //X3_TITENG
	'Prefixo Destino'														, ; //X3_DESCRIC
	'Prefijo Destino'														, ; //X3_DESCSPA
	'Destination Prefix'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'FIH_NUMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Dest.'																, ; //X3_TITULO
	'Num.Dest.'																, ; //X3_TITSPA
	'Dest.Num.'																, ; //X3_TITENG
	'Numero Destino'														, ; //X3_DESCRIC
	'Numero Destino'														, ; //X3_DESCSPA
	'Destination Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'FIH_PARCDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Parc.Dest.'															, ; //X3_TITULO
	'Cuota.Dest.'															, ; //X3_TITSPA
	'Dest.Inst.'															, ; //X3_TITENG
	'Parcela Destino'														, ; //X3_DESCRIC
	'Cuota Destino'															, ; //X3_DESCSPA
	'Destination Installment'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'011'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'FIH_TIPODE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Dest.'															, ; //X3_TITULO
	'Tipo Dest.'															, ; //X3_TITSPA
	'Dest.Type'																, ; //X3_TITENG
	'Tipo Destino'															, ; //X3_DESCRIC
	'Tipo Destino'															, ; //X3_DESCSPA
	'Destination Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'FIH_CFDES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cli/For Dest'															, ; //X3_TITULO
	'Cli/Prov Des'															, ; //X3_TITSPA
	'Targ.Cus/Sup'															, ; //X3_TITENG
	'Cliente/Fornecedor Dest.'												, ; //X3_DESCRIC
	'Cliente/Proveedor Destin'												, ; //X3_DESCSPA
	'Target Customer/ Supplier'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'FIH_LOJADE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Dest'																, ; //X3_TITULO
	'Tienda Dest'															, ; //X3_TITSPA
	'Dest.Store'															, ; //X3_TITENG
	'Loja Destino'															, ; //X3_DESCRIC
	'Tienda Destino'														, ; //X3_DESCSPA
	'Destination Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'FIH_FILDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FinTamSXG( "033", nTamFil )[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Dest'															, ; //X3_TITULO
	'Suc. Dest'																, ; //X3_TITSPA
	'Targ. Branch'															, ; //X3_TITENG
	'Filial do titulo destino'												, ; //X3_DESCRIC
	'Suc.del titulo destino'												, ; //X3_DESCSPA
	'Target bill branch'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'FIH_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina'																, ; //X3_TITULO
	'Rotina'																, ; //X3_TITSPA
	'Rotina'																, ; //X3_TITENG
	'Rotina'																, ; //X3_DESCRIC
	'Rotina'																, ; //X3_DESCSPA
	'Rotina'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FIH'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'FIH_OPERAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operacao'																, ; //X3_TITULO
	'Operacao'																, ; //X3_TITSPA
	'Operacao'																, ; //X3_TITENG
	'Operacao'																, ; //X3_DESCRIC
	'Operacao'																, ; //X3_DESCSPA
	'Operacao'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela FII
//
aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'FII_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FinTamSXG( "033", nTamFil )[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial'																, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'FII_ENTORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ent.Orig'																, ; //X3_TITULO
	'Ent.Orig'																, ; //X3_TITSPA
	'Src.Ent.'																, ; //X3_TITENG
	'Entidade Origem'														, ; //X3_DESCRIC
	'Entidade Origen'														, ; //X3_DESCSPA
	'Source Entity'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'FII_PREFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pref.Orig.'															, ; //X3_TITULO
	'Pref.Orig.'															, ; //X3_TITSPA
	'Src.Pref.'																, ; //X3_TITENG
	'Prefixo Origem'														, ; //X3_DESCRIC
	'Prefijo Origen'														, ; //X3_DESCSPA
	'Source Prefix'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'FII_NUMORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Orig.'																, ; //X3_TITULO
	'Num.Orig.'																, ; //X3_TITSPA
	'Src.No.'																, ; //X3_TITENG
	'Numero Origem'															, ; //X3_DESCRIC
	'Numero Origen'															, ; //X3_DESCSPA
	'Source Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'FII_PARCOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Parc.Orig.'															, ; //X3_TITULO
	'Cuota.Orig.'															, ; //X3_TITSPA
	'Src.Inst.'																, ; //X3_TITENG
	'Parcela Origem'														, ; //X3_DESCRIC
	'Cuota Origen'															, ; //X3_DESCSPA
	'Source Installment'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'011'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'FII_TIPOOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Orig.'															, ; //X3_TITULO
	'Tipo Orig.'															, ; //X3_TITSPA
	'Src.Type'																, ; //X3_TITENG
	'Tipo Origem'															, ; //X3_DESCRIC
	'Tipo Origen'															, ; //X3_DESCSPA
	'Source Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'FII_CFORI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cli/For Orig'															, ; //X3_TITULO
	'Cli/Prov Ori'															, ; //X3_TITSPA
	'Sour.Cus/Sup'															, ; //X3_TITENG
	'Cliente/Fornecedor Origem'												, ; //X3_DESCRIC
	'Cliente/Proveedor Origen'												, ; //X3_DESCSPA
	'Source Customer/Supplier'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'FII_LOJAOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Orig'																, ; //X3_TITULO
	'Tienda Orig'															, ; //X3_TITSPA
	'Src.Unit'																, ; //X3_TITENG
	'Loja Origem'															, ; //X3_DESCRIC
	'Tienda Origen'															, ; //X3_DESCSPA
	'Source Unit'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'FII_SEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sequencia'																, ; //X3_TITULO
	'Secuencia'																, ; //X3_TITSPA
	'Sequence'																, ; //X3_TITENG
	'Sequencia'																, ; //X3_DESCRIC
	'Secuencia'																, ; //X3_DESCSPA
	'Sequence'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'FII_ENTDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ent.Dest.'																, ; //X3_TITULO
	'Ent.Dest.'																, ; //X3_TITSPA
	'Dest. Ent.'															, ; //X3_TITENG
	'Entidade Destino'														, ; //X3_DESCRIC
	'Entidad Destino'														, ; //X3_DESCSPA
	'Desination Entity'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'FII_PREFDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pref.Dest.'															, ; //X3_TITULO
	'Pref.Dest.'															, ; //X3_TITSPA
	'Dest.Pref.'															, ; //X3_TITENG
	'Prefixo Destino'														, ; //X3_DESCRIC
	'Prefijo Destino'														, ; //X3_DESCSPA
	'Destination Prefix'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'FII_NUMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Dest.'																, ; //X3_TITULO
	'Num.Dest.'																, ; //X3_TITSPA
	'Dest.Num.'																, ; //X3_TITENG
	'Numero Destino'														, ; //X3_DESCRIC
	'Numero Destino'														, ; //X3_DESCSPA
	'Destination Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'FII_PARCDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Parc.Dest.'															, ; //X3_TITULO
	'Cuota.Dest.'															, ; //X3_TITSPA
	'Dest.Inst.'															, ; //X3_TITENG
	'Parcela Destino'														, ; //X3_DESCRIC
	'Cuota Destino'															, ; //X3_DESCSPA
	'Destination Installment'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'011'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'FII_TIPODE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Dest.'															, ; //X3_TITULO
	'Tipo Dest.'															, ; //X3_TITSPA
	'Dest.Type'																, ; //X3_TITENG
	'Tipo Destino'															, ; //X3_DESCRIC
	'Tipo Destino'															, ; //X3_DESCSPA
	'Destination Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'FII_CFDES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cli/For Dest'															, ; //X3_TITULO
	'Cli/Prov Des'															, ; //X3_TITSPA
	'Targ.Cus/Sup'															, ; //X3_TITENG
	'Cliente/Fornecedor Dest.'												, ; //X3_DESCRIC
	'Cliente/Proveedor Dest.'												, ; //X3_DESCSPA
	'Target Customer/ Supplier'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'FII_LOJADE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Dest'																, ; //X3_TITULO
	'Tienda Dest'															, ; //X3_TITSPA
	'Dest.Store'															, ; //X3_TITENG
	'Loja Destino'															, ; //X3_DESCRIC
	'Tienda Destino'														, ; //X3_DESCSPA
	'Destination Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'FII_FILDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FinTamSXG( "033", nTamFil )[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Dest'															, ; //X3_TITULO
	'Suc. Dest'																, ; //X3_TITSPA
	'Targ. Branch'															, ; //X3_TITENG
	'Filial do titulo destino'												, ; //X3_DESCRIC
	'Suc.del titulo destino'												, ; //X3_DESCSPA
	'Target bill branch'													, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'FII_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina'																, ; //X3_TITULO
	'Rotina'																, ; //X3_TITSPA
	'Rotina'																, ; //X3_TITENG
	'Rotina'																, ; //X3_DESCRIC
	'Rotina'																, ; //X3_DESCSPA
	'Rotina'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3Alter, { ;
	'FII'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'FII_OPERAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operacao'																, ; //X3_TITULO
	'Operacao'																, ; //X3_TITSPA
	'Operacao'																, ; //X3_TITENG
	'Operacao'																, ; //X3_DESCRIC
	'Operacao'																, ; //X3_DESCSPA
	'Operacao'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	
//
// Tabela SC5
//

aAdd( aSX3Alter, { ;
	'SC5'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'C5_MOEDTIT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Moeda Titulo'															, ; //X3_TITULO
	'Moeda Titulo'															, ; //X3_TITSPA
	'Moeda Titulo'															, ; //X3_TITENG
	'Moeda do Titulo'														, ; //X3_DESCRIC
	'Moeda do Titulo'														, ; //X3_DESCSPA
	'Moeda do Titulo'														, ; //X3_DESCENG
	'@E 99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


//CampoS retiradoS de uso caso exista na base.
//CampoS descontinuadoS.
FINX3Field("F4_TPDUP"  , "X3_USADO", X3_USADO_NAOUSADO)	
FINX3Field("C5_DTTXREF", "X3_USADO", X3_USADO_NAOUSADO)	
FINX3Field("C5_TXREF"  , "X3_USADO", X3_USADO_NAOUSADO)	
FINX3Field("F2_DTTXREF", "X3_USADO", X3_USADO_NAOUSADO)	
FINX3Field("F2_TXREF"  , "X3_USADO", X3_USADO_NAOUSADO)	

aHlpPor := {}
aAdd( aHlpPor, 'Moeda do Titulo a ser gerado do Contas a' )
aAdd( aHlpPor, 'Receber independente do parametro' )
aAdd( aHlpPor, 'MV_MOEDTIT.' )
aAdd( aHlpPor, 'Caso o parametro esteja habilitado com' )
aAdd( aHlpPor, 'geraÁ„o de tÌtulo moeda estrangeira e se' )
aAdd( aHlpPor, 'o campo C5_MOEDTIT estiver como 1, ser·' )
aAdd( aHlpPor, 'criado o titulo com moeda nacional. ' )
aAdd( aHlpPor, 'Qualquer informaÁ„o neste campo' )
aAdd( aHlpPor, 'diferente de 1 ser· criado um tÌtulo' )
aAdd( aHlpPor, 'respeitando o parametro MV_MOEDTIT e o' )
aAdd( aHlpPor, 'campo C5_MOEDA.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp("PFNB_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias)
SetHelp( 'PC5_MOEDTIT', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias )
cTexto += 'Atualizado o Help do campo C5_MOEDTIT' + CRLF

//
// Helps Tabela FIH
//
aHlpPor := {}
aAdd( aHlpPor, 'Campo que armazena a Filial.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_FILIAL  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_FILIAL  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a Entidade de Origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_ENTORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_ENTORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o prefixo origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_PREFOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_PREFOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o numero origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_NUMORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_NUMORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a parcela origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_PARCOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_PARCOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo origem.' )
aHlpEng := {}
aHlpSpa := {}
                
SetHelp( 'PFIH_TIPOOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_TIPOOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o cliente / fornecedor origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_CFORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_CFORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_LOJAOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_LOJAOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'InformaÁ„o que armazena o cÛdigo da' )
aAdd( aHlpPor, 'sequencia da baixa (SE5).' )
aHlpEng := {}
aHlpSpa := {}
          
SetHelp( 'PFIH_SEQ  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_SEQ  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a Entidade de Destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_ENTDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_ENTDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o prefixo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_PREFDE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_PREFDE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o numero destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_NUMDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_NUMDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a parcela destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_PARCDE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_PARCDE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_TIPODE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_TIPODE  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o cliente/fornecedor destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_CFDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_CFDES  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_LOJADE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_LOJADE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a filial do tÌtulo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_FILDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_FILDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a rotina.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_ROTINA  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_ROTINA  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a rotina.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_ROTINA  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_ROTINA  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a operaÁ„o.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFIH_OPERAC  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FIH_OPERAC  ' + CRLF



//
// Helps Tabela FII
//
aHlpPor := {}
aAdd( aHlpPor, 'Campo que armazena a Filial.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_FILIAL  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_FILIAL  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a Entidade de Origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_ENTORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_ENTORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o prefixo origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_PREFOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_PREFOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o numero origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_NUMORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_NUMORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a parcela origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_PARCOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_PARCOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_TIPOOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_TIPOOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o cliente / fornecedor origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_CFORI  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_CFORI  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja origem.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_LOJAOR  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_LOJAOR  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'InformaÁ„o que armazena o cÛdigo da' )
aAdd( aHlpPor, 'sequencia da baixa (SE5).' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_SEQ  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_SEQ  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a Entidade de Destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_ENTDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_ENTDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o prefixo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_PREFDE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_PREFDE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o numero destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_NUMDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_NUMDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a parcela destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_PARCDE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_PARCDE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_TIPODE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_TIPODE  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o cliente/fornecedor destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_CFDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_CFDES  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_LOJADE  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_LOJADE  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a filial do tÌtulo destino.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_FILDES  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_FILDES  ' + CRLF


aHlpPor := {}
aAdd( aHlpPor, 'Informe a rotina.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_ROTINA  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_ROTINA  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a operaÁ„o.' )
aHlpEng := {}
aHlpSpa := {}

SetHelp( 'PFII_OPERAC  ', aHlpPor, aHlpEng, aHlpSpa, .T., @cAlias  )
cTexto += 'Atualizado o Help do campo FII_OPERAC  ' + CRLF



aSort(aSx3,,,{|x,y| x[1]+x[2] < y[1]+y[2]})

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		SX3->(dbSetOrder(2))
		If !dbSeek(aSX3[i,3])
			cAliasAtu := ""
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			//Busco ultima ocorrencia do alias
			cSeqAtu := ProxSX3(aSX3[i][1],aSX3[i][3])

			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If j == 2	//Ordem
					FieldPut(FieldPos(aEstrut[j]),cSeqAtu)				
				ElseIf FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0090) // //"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i

cAlias := ''
aSort(aSX3Alter,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3Alter))

For i:= 1 To Len(aSX3Alter)
	If !Empty(aSX3Alter[i][1])
		If !dbSeek(aSX3Alter[i,3])
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0090) //"Atualizando Dicionario de Dados..."

		Else // Tratamento de alteracao para campos j· existentes
		
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf

			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0 .And. !(aEstrut[j] $ "X3_VLDUSER|X3_NIVEL|")
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0090) //"Atualizando Dicionario de Dados..."
			
		EndIf
	EndIf
Next i

cAlias := ''

// atualizacao para o campo AE8_TPREAL
/* EXEMPLO PARA ACRESCENTAR COMBO BOX
cVar := '1=Custo Medio/FIFO;2=Valor Fixo;3=Folha de Pagamento;4=Nao Calcula'
FINX3Field("AE8_TPREAL", "X3_CBOX" , cVar + ";5=Valor Fixo Mensal", cVar)
FINX3Field("AE8_TPREAL", "X3_VALID", 'Pertence("12345")', 'Pertence("1234")')

// atualizacao para o campo AF9_CNVPRV
cVar:="1=Data Base;2=Data Fixa;3=Tx.Media ( 3 Taxas );4=Tx.Media ( 15 Taxas );5=Data Inicio Prv.;6=Data Final Prv."
FINX3Field("AF9_CNVPRV", "X3_CBOX",  cVar+";7=Informado Usuario", cVar)
FINX3Field("AF9_CNVPRV", "X3_VALID", 'Pertence("1234567")', 'Pertence("123456 ")')
*/

If lSX3
	cTexto := STR0091+cAlias+CRLF //'Tabelas atualizadas : '
EndIf


Return cTexto


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINAtuSX6 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX6                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FINAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local nTamFilial:= FinTamSXG( "033", TamSX3( "E2_FILIAL" )[1] )[1]

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
				"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0093) // //"Atualizando Parametros..."
		EndIf
	EndIf
Next i 

If lSX6
	cTexto := STR0094+cAlias+CRLF //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

Return cTexto


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UpdSIGAFIN≥ Autor ≥ Wagner Mobile Costa   ≥ Data ≥ 31.07.02 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Refaz a sequencia de lancamentos                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ UpdSeqLan - Para execucao a partir do Ap6Rmt               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SigaCtb                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function UpdFINEEC(lAuto)

cArqEmp		:= "SigaMat.Emp"
nModulo		:= 06
__cInterNet := Nil  

DEFAULT lAuto := .F.

PRIVATE cMens := STR0001 + CRLF +; // //"Atencao !"
					STR0002 + CRLF +; // //"Esta rotina ira atualizar os dicionarios de dados"
					STR0003 + CRLF +; // //"para a utilizacao das novas funcionalidades do SIGAFIN."
					STR0004 // //"Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE __lPyme  := .F.

PRIVATE lUpdAuto := lAuto


#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

FINOpenSm0()
DbGoTop()


If lUpdAuto
	lHistorico := .T.
Else	
	lHistorico 	:= MsgYesNo(STR0101 + FIN_LAST_UPDATED + "? "+ CRLF + cMens, STR0102)  //"Deseja efetuar a atualizacao do Dicionario do SIGAFIN v."###"AtenÁ„o"
Endif

lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0103 //"Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ICONIZED;
ON INIT If(lHistorico,(Processa({|lEnd| FINProc(@lEnd)},STR0010,STR0011,.F.) , oMainWnd:End()),oMainWnd:End()) //### //"Processando"###"Aguarde , processando preparacao dos arquivos"


Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FINX3FIELD≥ Autor ≥ Adriano Ueda          ≥ Data ≥ 15/09/04 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Atualiza um determinado campo do SX3                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ cField      - campo do Protheus a ser atualizado           ≥±±
±±≥          ≥ cSX3Field   - campo do SX3 a ser atualizado                ≥±±
±±≥          ≥ cNewValue   - novo valor a ser gravado                     ≥±±
±±≥          ≥ cTestValue  - valor de teste                               ≥±±
±±≥          ≥ bBlockValue - bloco de teste (opcional - nao implementado) ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SigaFIN                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

STATIC Function FINX3Field(cField, cSX3Field, cNewValue, cTestValue, bBlockValue)
Local aAreaSX3 := SX3->(GetArea())
Local lRet := .F.
Local nFieldPos := 0

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

// se o campo nao existe no SX3
If !SX3->(dbSeek(cField))
	RestArea(aAreaSX3)
	Return lRet
EndIf

// se o campo do SX3 nao existe
nFieldPos := SX3->(FieldPos(cSX3Field))

If nFieldPos == 0
	RestArea(aAreaSX3)
	Return lRet
EndIf

If bBlockValue == Nil
	
	// teste por valor
	If cTestValue == Nil
		
		// se o teste nao existe altera o valor
		RecLock("SX3", .F.)
		SX3->(FieldPut(nFieldPos, cNewValue))
		MsUnlock()
		
		RestArea(aAreaSX3)
		lRet := .T.
	Else
		
		// se o teste existe, testa e altera o valor
		If AllTrim(Upper(cTestValue)) == AllTrim(Upper(SX3->(FieldGet(nFieldPos))))
			RecLock("SX3", .F.)
			SX3->(FieldPut(nFieldPos, cNewValue))
			MsUnlock()
			
			RestArea(aAreaSX3)
			lRet := .T.
		EndIf
	EndIf
Else
	
	// teste por bloco - nao implementado
	RestArea(aAreaSX3)
	Return lRet
EndIf

RestArea(aAreaSX3)
Return lRet


User Function UPDFINEEC(lAuto)
	DEFAULT lAuto := .F.
	UPDFINEEC(lAuto)
Return



Static Function FINOpenSM0()
Local nLoop := 0
For nLoop := 1 To 20
	dbUseArea(.T., , "SIGAMAT.EMP", "SM0", .T., .F.)
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen
	Aviso( STR0102, STR0110 , {"Ok"}, 2)		//"Atencao!"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva!"
EndIf

Return lOpen
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ ProxSX3  ≥ Autor ≥ --------------------- ≥ Data ≥ 23/05/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Retorna a prÛxima ordem disponivel no SX3 para o ALIAS     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ ATUALIZACAO SIGACTB                                        ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0  
Local cEmpresa	:= SM0->M0_CODIGO
Local cFilAtu	:= SM0->M0_CODFIL

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha|	aLinha[1] == cAlias		.And.;
												aLinha[3] == cEmpresa	.And.;
												aLinha[4] == cFilAtu })) == 0
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem,cEmpresa,cFilAtu})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥AdmAbreSM0≥ Autor ≥ Orizio                ≥ Data ≥ 22/01/10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Retorna um array com as informacoes das filias das empresas ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo	 ≥FinTamSXG ≥ Autor ≥ Totvs                 ≥ Data ≥ 28/01/10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Retorna o tamanho do grupo de campo 033 	                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao FIN                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FinTamSXG( cGrupo, nTamPad )
Local aRet

DbSelectArea( "SXG" )
SXG->( DbSetOrder( 1 ) )
If SXG->( DbSeek( cGrupo ) )
	nTamPad	:= SXG->XG_SIZE
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
Else
	aRet := { nTamPad, "@!", nTamPad, nTamPad }
EndIf

Return aRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥SetHelp   ∫Autor  ≥Reynaldo Miyashita  ∫ Data ≥  30/11/2011 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Inclui o help de campo/pergunte e grava log na variavel    ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function SetHelp(cCampo ,aHlpPor, aHlpEng, aHlpSpa, lLogic, cTexto)

	cCampo := allTrim(cCampo)
	
	If left(cCampo,2) == "P." .OR. left(cCampo,2) == "S." 
		PutSX1Help( cCampo, aHlpPor, aHlpEng, aHlpSpa, lLogic )
		cCampo := right(cCampo ,Len(cCampo)-2)
		
	Else
		PutSX1Help( cCampo, aHlpPor, aHlpEng, aHlpSpa, lLogic )
		cCampo := Right(cCampo ,Len(cCampo)-1)
		
	EndIf
	cTexto += cCampo+"/ "
	
Return .T.

